const express = require("express");
const router = express.Router();
const db = require("../config/db");
const { verifyToken, verifyRole } = require("../middleware/authMiddleware");
const multer = require("multer");
const path = require("path");
const { logActivity, getIpAddress, getUserAgent } = require("../middleware/activityLogger");

// ============================
// HELPER FUNCTIONS
// ============================

// Function untuk calculate late minutes
const calculateLateMinutes = (checkInTime, standardCheckInTime) => {
    const [checkInHour, checkInMin, checkInSec] = checkInTime
        .split(":")
        .map(Number);
    const [standardHour, standardMin, standardSec] = standardCheckInTime
        .split(":")
        .map(Number);

    const checkInTotalSeconds =
        checkInHour * 3600 + checkInMin * 60 + checkInSec;
    const standardTotalSeconds =
        standardHour * 3600 + standardMin * 60 + standardSec;

    const diffSeconds = checkInTotalSeconds - standardTotalSeconds;

    if (diffSeconds <= 0) return 0;
    return Math.ceil(diffSeconds / 60);
};

// ============================
// MULTER CONFIG (Leave attachment: bukti)
// ============================
const leaveStorage = multer.diskStorage({
    destination: (req, file, cb) => {
        cb(null, path.join(__dirname, "../uploads/cuti_izin"));
    },
    filename: (req, file, cb) => {
        const uniqueSuffix = `${Date.now()}-${Math.round(Math.random() * 1e9)}`;
        const ext = path.extname(file.originalname);
        cb(null, `leave-${uniqueSuffix}${ext}`);
    },
});

const leaveFileFilter = (req, file, cb) => {
    const allowed = ["image/jpeg", "image/png", "application/pdf"];
    if (allowed.includes(file.mimetype)) return cb(null, true);
    return cb(new Error("Only PDF/JPG/PNG are allowed for bukti"));
};

const uploadLeave = multer({ storage: leaveStorage, fileFilter: leaveFileFilter });

// Function untuk get working hours berdasarkan employee
const getWorkingHoursByEmployee = async (employeeId) => {
    const [result] = await db
        .promise()
        .query(
            `SELECT wh.* FROM working_hours wh 
             INNER JOIN employees e ON e.working_hours_id = wh.id 
             WHERE e.id = ? LIMIT 1`,
            [employeeId]
        );
    return (
        result[0] || {
            check_in_time: "08:00:00",
            check_out_time: "16:00:00",
            grace_period_minutes: 0,
        }
    );
};

// ============================
// CHECK IN
// ============================
// Pegawai melakukan check in
router.post(
    "/checkin",
    verifyToken,
    verifyRole(["pegawai"]),
    async (req, res) => {
        try {
            const userId = req.user.id;
            const today = new Date().toISOString().split("T")[0]; // Format: YYYY-MM-DD
            const checkInTime = new Date().toTimeString().split(" ")[0]; // Format: HH:MM:SS

            // Cari employee_id berdasarkan user_id
            const [employeeResult] = await db
                .promise()
                .query("SELECT id FROM employees WHERE user_id = ?", [userId]);

            if (employeeResult.length === 0) {
                return res.status(404).json({
                    message: "Employee record not found. Please contact HR.",
                });
            }

            const employeeId = employeeResult[0].id;

            // Cek apakah sudah ada record attendance hari ini
            const [existingAttendance] = await db
                .promise()
                .query(
                    "SELECT * FROM attendance WHERE employee_id = ? AND date = ?",
                    [employeeId, today]
                );

            if (existingAttendance.length > 0) {
                // Jika sudah check-in hari ini
                if (existingAttendance[0].check_in) {
                    return res.status(400).json({
                        message: "You have already checked in today",
                        check_in: existingAttendance[0].check_in,
                        is_late: existingAttendance[0].is_late,
                        late_minutes: existingAttendance[0].late_minutes,
                    });
                }
            }

            // Get working hours configuration for this employee
            const workingHours = await getWorkingHoursByEmployee(employeeId);

            // Calculate if late
            const lateMinutes = calculateLateMinutes(
                checkInTime,
                workingHours.check_in_time
            );
            const isLate =
                lateMinutes > (workingHours.grace_period_minutes || 0);

            // Insert atau update attendance record
            if (existingAttendance.length === 0) {
                // Buat record baru
                await db.promise().query(
                    `INSERT INTO attendance (employee_id, date, check_in, status, is_late, late_minutes, created_at) 
                 VALUES (?, ?, ?, 'hadir', ?, ?, NOW())`,
                    [
                        employeeId,
                        today,
                        checkInTime,
                        isLate ? 1 : 0,
                        lateMinutes,
                    ]
                );
            } else {
                // Update record yang sudah ada
                await db.promise().query(
                    `UPDATE attendance SET check_in = ?, status = 'hadir', is_late = ?, late_minutes = ?
                 WHERE employee_id = ? AND date = ?`,
                    [
                        checkInTime,
                        isLate ? 1 : 0,
                        lateMinutes,
                        employeeId,
                        today,
                    ]
                );
            }

            res.status(200).json({
                message: isLate
                    ? "Check-in successful but LATE"
                    : "Check-in successful",
                employee_id: employeeId,
                date: today,
                check_in: checkInTime,
                is_late: isLate,
                late_minutes: lateMinutes,
                standard_check_in: workingHours.check_in_time,
            });
        } catch (error) {
            console.error(error);
            res.status(500).json({ message: "Server error" });
        }
    }
);

// ============================
// CHECK OUT
// ============================
// Pegawai melakukan check out
router.post(
    "/checkout",
    verifyToken,
    verifyRole(["pegawai"]),
    async (req, res) => {
        try {
            const userId = req.user.id;
            const today = new Date().toISOString().split("T")[0];
            const checkOutTime = new Date().toTimeString().split(" ")[0];

            // Cari employee_id berdasarkan user_id
            const [employeeResult] = await db
                .promise()
                .query("SELECT id FROM employees WHERE user_id = ?", [userId]);

            if (employeeResult.length === 0) {
                return res.status(404).json({
                    message: "Employee record not found. Please contact HR.",
                });
            }

            const employeeId = employeeResult[0].id;

            // Cek apakah sudah ada record attendance hari ini
            const [existingAttendance] = await db
                .promise()
                .query(
                    "SELECT * FROM attendance WHERE employee_id = ? AND date = ?",
                    [employeeId, today]
                );

            if (existingAttendance.length === 0) {
                return res.status(400).json({
                    message:
                        "No check-in record found for today. Please check in first.",
                });
            }

            // Cek apakah sudah check-in
            if (!existingAttendance[0].check_in) {
                return res.status(400).json({
                    message: "Please check in first before checking out.",
                });
            }

            // Cek apakah sudah check-out
            if (existingAttendance[0].check_out) {
                return res.status(400).json({
                    message: "You have already checked out today",
                    check_out: existingAttendance[0].check_out,
                });
            }

            // Calculate working hours
            const [checkInHour, checkInMin] = existingAttendance[0].check_in
                .toString()
                .split(":")
                .map(Number);
            const [checkOutHour, checkOutMin] = checkOutTime
                .split(":")
                .map(Number);

            const checkInTotalMinutes = checkInHour * 60 + checkInMin;
            const checkOutTotalMinutes = checkOutHour * 60 + checkOutMin;
            const workingHoursDecimal = (
                (checkOutTotalMinutes - checkInTotalMinutes) /
                60
            ).toFixed(2);

            // Update check_out dan working_hours
            await db
                .promise()
                .query(
                    "UPDATE attendance SET check_out = ?, working_hours = ? WHERE employee_id = ? AND date = ?",
                    [checkOutTime, workingHoursDecimal, employeeId, today]
                );

            res.status(200).json({
                message: "Check-out successful",
                employee_id: employeeId,
                date: today,
                check_in: existingAttendance[0].check_in,
                check_out: checkOutTime,
                is_late: existingAttendance[0].is_late,
                late_minutes: existingAttendance[0].late_minutes,
                working_hours: parseFloat(workingHoursDecimal),
            });
        } catch (error) {
            console.error(error);
            res.status(500).json({ message: "Server error" });
        }
    }
);

// ============================
// GET TODAY'S ATTENDANCE STATUS
// ============================
// Cek status absensi hari ini
router.get("/today", verifyToken, verifyRole(["pegawai"]), async (req, res) => {
    try {
        const userId = req.user.id;
        const today = new Date().toISOString().split("T")[0];

        // Cari employee_id berdasarkan user_id
        const [employeeResult] = await db
            .promise()
            .query("SELECT id FROM employees WHERE user_id = ?", [userId]);

        if (employeeResult.length === 0) {
            return res.status(404).json({
                message: "Employee record not found. Please contact HR.",
            });
        }

        const employeeId = employeeResult[0].id;

        // Ambil data attendance hari ini
        const [attendanceResult] = await db
            .promise()
            .query(
                "SELECT * FROM attendance WHERE employee_id = ? AND date = ?",
                [employeeId, today]
            );

        if (attendanceResult.length === 0) {
            return res.status(200).json({
                message: "No attendance record for today",
                date: today,
                check_in: null,
                check_out: null,
                status: null,
                is_late: false,
                late_minutes: 0,
                working_hours: null,
            });
        }

        const attendance = attendanceResult[0];
        res.status(200).json({
            message: "Attendance status for today",
            date: attendance.date,
            check_in: attendance.check_in,
            check_out: attendance.check_out,
            status: attendance.status,
            is_late: attendance.is_late,
            late_minutes: attendance.late_minutes,
            working_hours: attendance.working_hours,
        });
    } catch (error) {
        console.error(error);
        res.status(500).json({ message: "Server error" });
    }
});

// ============================
// GET MY ATTENDANCE HISTORY
// ============================
// Pegawai melihat riwayat absensi sendiri
router.get(
    "/my-history",
    verifyToken,
    verifyRole(["pegawai"]),
    async (req, res) => {
        try {
            const userId = req.user.id;
            const { month, year, limit = 30 } = req.query;

            // Cari employee_id berdasarkan user_id
            const [employeeResult] = await db
                .promise()
                .query("SELECT id FROM employees WHERE user_id = ?", [userId]);

            if (employeeResult.length === 0) {
                return res.status(404).json({
                    message: "Employee record not found. Please contact HR.",
                });
            }

            const employeeId = employeeResult[0].id;

            // Build query dengan filter optional
            let query = "SELECT * FROM attendance WHERE employee_id = ?";
            const params = [employeeId];

            if (month && year) {
                query += " AND MONTH(date) = ? AND YEAR(date) = ?";
                params.push(month, year);
            }

            query += " ORDER BY date DESC LIMIT ?";
            params.push(parseInt(limit));

            const [attendanceHistory] = await db.promise().query(query, params);

            res.status(200).json({
                message: "Attendance history retrieved successfully",
                total: attendanceHistory.length,
                data: attendanceHistory,
            });
        } catch (error) {
            console.error(error);
            res.status(500).json({ message: "Server error" });
        }
    }
);

// ============================
// GET ATTENDANCE SUMMARY (Late & Absent Days)
// ============================
// Ringkasan absensi - hari terlambat, tidak hadir, dll
router.get(
    "/my-summary",
    verifyToken,
    verifyRole(["pegawai"]),
    async (req, res) => {
        try {
            const userId = req.user.id;
            const { month, year } = req.query;

            // Cari employee_id berdasarkan user_id
            const [employeeResult] = await db
                .promise()
                .query("SELECT id FROM employees WHERE user_id = ?", [userId]);

            if (employeeResult.length === 0) {
                return res.status(404).json({
                    message: "Employee record not found. Please contact HR.",
                });
            }

            const employeeId = employeeResult[0].id;

            // Build query dengan filter optional
            let query = `
                SELECT 
                    COUNT(*) as total_days,
                    SUM(CASE WHEN is_late = 1 THEN 1 ELSE 0 END) as late_days,
                    SUM(CASE WHEN status = 'alpha' THEN 1 ELSE 0 END) as absent_days,
                    SUM(CASE WHEN status = 'hadir' THEN 1 ELSE 0 END) as present_days,
                    SUM(CASE WHEN status = 'izin' THEN 1 ELSE 0 END) as permission_days,
                    SUM(CASE WHEN status = 'sakit' THEN 1 ELSE 0 END) as sick_days,
                    SUM(late_minutes) as total_late_minutes,
                    AVG(working_hours) as avg_working_hours
                FROM attendance 
                WHERE employee_id = ?`;
            const params = [employeeId];

            if (month && year) {
                query += " AND MONTH(date) = ? AND YEAR(date) = ?";
                params.push(month, year);
            }

            const [summary] = await db.promise().query(query, params);

            res.status(200).json({
                message: "Attendance summary retrieved successfully",
                period: month && year ? `${month}/${year}` : "all",
                data: summary[0],
            });
        } catch (error) {
            console.error(error);
            res.status(500).json({ message: "Server error" });
        }
    }
);

// ============================
// GET ALL EMPLOYEES ATTENDANCE (HR/Atasan/Admin/Finance)
// ============================
// HR, Atasan, Admin, atau Finance melihat absensi semua pegawai
router.get(
    "/all",
    verifyToken,
    verifyRole(["hr", "atasan", "admin", "finance"]),
    async (req, res) => {
        try {
            const { date, month, year, employee_id } = req.query;

            let query = `
            SELECT a.*, e.employee_code, u.name as employee_name
            FROM attendance a
            JOIN employees e ON a.employee_id = e.id
            JOIN users u ON e.user_id = u.id
            WHERE 1=1
        `;
            const params = [];

            if (date) {
                query += " AND a.date = ?";
                params.push(date);
            }

            if (month && year) {
                query += " AND MONTH(a.date) = ? AND YEAR(a.date) = ?";
                params.push(month, year);
            }

            if (employee_id) {
                query += " AND a.employee_id = ?";
                params.push(employee_id);
            }

            query += " ORDER BY a.date DESC, u.name ASC";

            const [attendanceData] = await db.promise().query(query, params);

            res.status(200).json({
                message: "Attendance data retrieved successfully",
                total: attendanceData.length,
                data: attendanceData,
            });
        } catch (error) {
            console.error(error);
            res.status(500).json({ message: "Server error" });
        }
    }
);

// ============================
// GET ATTENDANCE SUMMARY FOR ALL EMPLOYEES (HR/Admin)
// ============================
// Ringkasan absensi semua pegawai per bulan
router.get(
    "/summary/all",
    verifyToken,
    verifyRole(["hr", "admin", "finance"]),
    async (req, res) => {
        try {
            const { month, year } = req.query;

            let query = `
                SELECT 
                    e.id as employee_id,
                    e.employee_code,
                    u.name as employee_name,
                    COUNT(*) as total_days,
                    SUM(CASE WHEN a.is_late = 1 THEN 1 ELSE 0 END) as late_days,
                    SUM(CASE WHEN a.status = 'alpha' THEN 1 ELSE 0 END) as absent_days,
                    SUM(CASE WHEN a.status = 'hadir' THEN 1 ELSE 0 END) as present_days,
                    SUM(CASE WHEN a.status = 'izin' THEN 1 ELSE 0 END) as permission_days,
                    SUM(CASE WHEN a.status = 'sakit' THEN 1 ELSE 0 END) as sick_days,
                    SUM(a.late_minutes) as total_late_minutes,
                    AVG(a.working_hours) as avg_working_hours
                FROM attendance a
                JOIN employees e ON a.employee_id = e.id
                JOIN users u ON e.user_id = u.id
                WHERE 1=1`;

            const params = [];

            if (month && year) {
                query += " AND MONTH(a.date) = ? AND YEAR(a.date) = ?";
                params.push(month, year);
            }

            query +=
                " GROUP BY e.id, e.employee_code, u.name ORDER BY u.name ASC";

            const [summaryData] = await db.promise().query(query, params);

            res.status(200).json({
                message:
                    "Attendance summary for all employees retrieved successfully",
                period: month && year ? `${month}/${year}` : "all",
                total_employees: summaryData.length,
                data: summaryData,
            });
        } catch (error) {
            console.error(error);
            res.status(500).json({ message: "Server error" });
        }
    }
);

// ============================
// UPDATE ATTENDANCE STATUS (HR/Atasan/Admin/Finance)
// ============================
// HR, Atasan, Admin, atau Finance mengubah status absensi (misal: izin, sakit, alpha)
router.put(
    "/:id/status",
    verifyToken,
    verifyRole(["hr", "atasan", "admin", "finance"]),
    async (req, res) => {
        try {
            const { id } = req.params;
            const { status } = req.body;

            const validStatuses = ["hadir", "izin", "sakit", "alpha"];
            if (!status || !validStatuses.includes(status)) {
                return res.status(400).json({
                    message:
                        "Invalid status. Valid statuses: hadir, izin, sakit, alpha",
                });
            }

            // Cek apakah attendance record ada
            const [existingAttendance] = await db
                .promise()
                .query("SELECT * FROM attendance WHERE id = ?", [id]);

            if (existingAttendance.length === 0) {
                return res
                    .status(404)
                    .json({ message: "Attendance record not found" });
            }

            // Update status
            await db
                .promise()
                .query("UPDATE attendance SET status = ? WHERE id = ?", [
                    status,
                    id,
                ]);

            res.status(200).json({
                message: "Attendance status updated successfully",
                id: id,
                status: status,
            });
        } catch (error) {
            console.error(error);
            res.status(500).json({ message: "Server error" });
        }
    }
);

// ============================
// SUBMIT LEAVE REQUEST (Pegawai)
// ============================
// Pegawai submit cuti/izin/sakit
router.post(
    "/leave-request",
    verifyToken,
    verifyRole(["pegawai"]),
    uploadLeave.single("bukti"),
    async (req, res) => {
        try {
            const userId = req.user.id;
            const { leave_type, start_date, end_date, reason } = req.body;

            // Validasi input
            if (!leave_type || !start_date || !end_date || !reason) {
                return res.status(400).json({
                    message:
                        "leave_type, start_date, end_date, and reason are required",
                });
            }
                // Path bukti (optional) jika diupload
                const buktiPath = req.file
                    ? `uploads/cuti_izin/${req.file.filename}`
                    : null;


            // Validasi leave_type
            const validLeaveTypes = [
                "cuti_tahunan",
                "cuti_sakit",
                "cuti_melahirkan",
                "izin",
            ];
            if (!validLeaveTypes.includes(leave_type)) {
                return res.status(400).json({
                    message:
                        "Invalid leave_type. Valid types: cuti_tahunan, cuti_sakit, cuti_melahirkan, izin",
                });
            }

            // Cari employee_id berdasarkan user_id
            const [employeeResult] = await db
                .promise()
                .query("SELECT id, remaining_leave_quota FROM employees WHERE user_id = ?", [userId]);

            if (employeeResult.length === 0) {
                return res.status(404).json({
                    message: "Employee record not found. Please contact HR.",
                });
            }

            const employeeId = employeeResult[0].id;
            const remainingQuota = employeeResult[0].remaining_leave_quota || 0;

            // Hitung total hari
            const startDateObj = new Date(start_date);
            const endDateObj = new Date(end_date);
            const diffTime = Math.abs(endDateObj - startDateObj);
            const totalDays = Math.ceil(diffTime / (1000 * 60 * 60 * 24)) + 1;

            // Validasi kuota cuti untuk cuti_tahunan dan izin
            if (["cuti_tahunan", "izin"].includes(leave_type)) {
                if (totalDays > remainingQuota) {
                    return res.status(400).json({
                        message: `Insufficient leave quota. You have ${remainingQuota} days remaining, but requested ${totalDays} days.`,
                        remaining_quota: remainingQuota,
                        requested_days: totalDays,
                    });
                }
            }

            // Insert leave request
            const [result] = await db.promise().query(
                `INSERT INTO leave_requests 
                (employee_id, leave_type, start_date, end_date, total_days, reason, bukti, status, created_at) 
                VALUES (?, ?, ?, ?, ?, ?, ?, 'pending', NOW())`,
                [
                    employeeId,
                    leave_type,
                    start_date,
                    end_date,
                    totalDays,
                    reason,
                    buktiPath,
                ]
            );

            res.status(201).json({
                message: "Leave request submitted successfully",
                request_id: result.insertId,
                leave_type,
                start_date,
                end_date,
                total_days: totalDays,
                status: "pending",
            });
        } catch (error) {
            console.error(error);
            res.status(500).json({ message: "Server error" });
        }
    }
);

// ============================
// GET MY LEAVE REQUESTS (Pegawai)
// ============================
// Pegawai melihat leave request sendiri
router.get(
    "/my-leave-requests",
    verifyToken,
    verifyRole(["pegawai"]),
    async (req, res) => {
        try {
            const userId = req.user.id;
            const { status } = req.query;

            // Cari employee_id berdasarkan user_id
            const [employeeResult] = await db
                .promise()
                .query("SELECT id FROM employees WHERE user_id = ?", [userId]);

            if (employeeResult.length === 0) {
                return res.status(404).json({
                    message: "Employee record not found. Please contact HR.",
                });
            }

            const employeeId = employeeResult[0].id;

            // Build query
            let query = `
                SELECT lr.*, 
                       u_approver.name as approved_by_name
                FROM leave_requests lr
                LEFT JOIN employees e_approver ON lr.approved_by = e_approver.id
                LEFT JOIN users u_approver ON e_approver.user_id = u_approver.id
                WHERE lr.employee_id = ?
            `;
            const params = [employeeId];

            if (status) {
                query += " AND lr.status = ?";
                params.push(status);
            }

            query += " ORDER BY lr.created_at DESC";

            const [leaveRequests] = await db.promise().query(query, params);

            res.status(200).json({
                message: "Leave requests retrieved successfully",
                total: leaveRequests.length,
                data: leaveRequests,
            });
        } catch (error) {
            console.error(error);
            res.status(500).json({ message: "Server error" });
        }
    }
);

// ============================
// GET ALL LEAVE REQUESTS (HR/Atasan/Admin)
// ============================
// HR/Atasan melihat semua leave request
router.get(
    "/leave-requests",
    verifyToken,
    verifyRole(["hr", "atasan", "admin"]),
    async (req, res) => {
        try {
            const { status, employee_id } = req.query;

            // Build query
            let query = `
                SELECT lr.*, 
                       e.employee_code,
                       u.name as employee_name,
                       u_approver.name as approved_by_name
                FROM leave_requests lr
                JOIN employees e ON lr.employee_id = e.id
                JOIN users u ON e.user_id = u.id
                LEFT JOIN employees e_approver ON lr.approved_by = e_approver.id
                LEFT JOIN users u_approver ON e_approver.user_id = u_approver.id
                WHERE 1=1
            `;
            const params = [];

            if (status) {
                query += " AND lr.status = ?";
                params.push(status);
            }

            if (employee_id) {
                query += " AND lr.employee_id = ?";
                params.push(employee_id);
            }

            query += " ORDER BY lr.created_at DESC";

            const [leaveRequests] = await db.promise().query(query, params);

            res.status(200).json({
                message: "Leave requests retrieved successfully",
                total: leaveRequests.length,
                data: leaveRequests,
            });
        } catch (error) {
            console.error(error);
            res.status(500).json({ message: "Server error" });
        }
    }
);

// ============================
// APPROVE/REJECT LEAVE REQUEST (HR/Atasan)
// ============================
// HR/Atasan approve atau reject leave request
router.put(
    "/leave-request/:id",
    verifyToken,
    verifyRole(["hr", "atasan"]),
    async (req, res) => {
        try {
            const { id } = req.params;
            const { status } = req.body;
            const userId = req.user.id;

            // Validasi status
            if (!status || !["approved", "rejected"].includes(status)) {
                return res.status(400).json({
                    message:
                        "Invalid status. Valid statuses: approved, rejected",
                });
            }

            // Cek apakah leave request ada
            const [leaveRequestResult] = await db
                .promise()
                .query("SELECT * FROM leave_requests WHERE id = ?", [id]);

            if (leaveRequestResult.length === 0) {
                return res.status(404).json({
                    message: "Leave request not found",
                });
            }

            const leaveRequest = leaveRequestResult[0];

            // Cek jika sudah di-approve/reject
            if (leaveRequest.status !== "pending") {
                return res.status(400).json({
                    message: `Leave request already ${leaveRequest.status}`,
                });
            }

            // Cari employee_id dari user yang approve
            const [approverResult] = await db
                .promise()
                .query("SELECT id FROM employees WHERE user_id = ?", [userId]);

            const approverId =
                approverResult.length > 0 ? approverResult[0].id : null;

            // Update status leave request
            await db.promise().query(
                `UPDATE leave_requests 
                SET status = ?, approved_by = ?, approved_at = NOW(), updated_at = NOW() 
                WHERE id = ?`,
                [status, approverId, id]
            );

            // Jika approved, create attendance records untuk setiap hari
            if (status === "approved") {
                const startDate = new Date(leaveRequest.start_date);
                const endDate = new Date(leaveRequest.end_date);

                // Map leave_type ke attendance status
                let attendanceStatus;
                if (leaveRequest.leave_type === "cuti_sakit") {
                    attendanceStatus = "sakit";
                } else if (leaveRequest.leave_type === "izin") {
                    attendanceStatus = "izin";
                } else {
                    attendanceStatus = "izin"; // cuti_tahunan dan cuti_melahirkan jadi izin
                }

                // Loop untuk setiap hari dalam range
                for (
                    let date = new Date(startDate);
                    date <= endDate;
                    date.setDate(date.getDate() + 1)
                ) {
                    const dateStr = date.toISOString().split("T")[0];

                    // Cek apakah sudah ada attendance di tanggal tersebut
                    const [existingAttendance] = await db
                        .promise()
                        .query(
                            "SELECT id FROM attendance WHERE employee_id = ? AND date = ?",
                            [leaveRequest.employee_id, dateStr]
                        );

                    if (existingAttendance.length === 0) {
                        // Insert attendance record baru
                        await db.promise().query(
                            `INSERT INTO attendance 
                            (employee_id, date, status, notes, created_at) 
                            VALUES (?, ?, ?, ?, NOW())`,
                            [
                                leaveRequest.employee_id,
                                dateStr,
                                attendanceStatus,
                                `${leaveRequest.leave_type}: ${leaveRequest.reason}`,
                            ]
                        );
                    } else {
                        // Update attendance yang sudah ada
                        await db.promise().query(
                            `UPDATE attendance 
                            SET status = ?, notes = ? 
                            WHERE employee_id = ? AND date = ?`,
                            [
                                attendanceStatus,
                                `${leaveRequest.leave_type}: ${leaveRequest.reason}`,
                                leaveRequest.employee_id,
                                dateStr,
                            ]
                        );
                    }
                }

                // Deduct from leave quota for cuti_tahunan and izin
                if (["cuti_tahunan", "izin"].includes(leaveRequest.leave_type)) {
                    await db.promise().query(
                        `UPDATE employees 
                        SET remaining_leave_quota = remaining_leave_quota - ? 
                        WHERE id = ?`,
                        [leaveRequest.total_days, leaveRequest.employee_id]
                    );
                }
            }

            res.status(200).json({
                message: `Leave request ${status} successfully`,
                request_id: id,
                status: status,
            });
        } catch (error) {
            console.error(error);
            res.status(500).json({ message: "Server error" });
        }
    }
);

module.exports = router;
