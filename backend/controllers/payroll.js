const express = require("express");
const router = express.Router();
const db = require("../config/db");
const { verifyToken, verifyRole } = require("../middleware/authMiddleware");
const { logActivity, getIpAddress, getUserAgent } = require("../middleware/activityLogger");

// ============================
// CONFIGURATION
// ============================
// Konfigurasi deduction untuk keterlambatan
const LATE_DEDUCTION_CONFIG = {
    per_minute: 5000, // Rp 5.000 per menit terlambat
    // Atau bisa menggunakan persentase dari salary harian
    per_hour_percentage: 0.02, // 2% dari gaji per jam
};

// Default nilai (fallback) bila settings di DB tidak tersedia
const DEFAULT_ALLOWANCE_CONFIG = {
    transport_per_day: 50000,
    meal_per_day: 25000,
    health_percentage: 0.01,
    bpjs_percentage: 0.01,
};

const getAllowanceSettings = async () => {
    try {
        const [rows] = await db
            .promise()
            .query(
                "SELECT transport_per_day, meal_per_day, health_percentage, bpjs_percentage FROM payroll_settings ORDER BY id ASC LIMIT 1"
            );
        if (rows.length === 0) return DEFAULT_ALLOWANCE_CONFIG;
        return {
            transport_per_day: Number(rows[0].transport_per_day),
            meal_per_day: Number(rows[0].meal_per_day),
            health_percentage: Number(rows[0].health_percentage),
            bpjs_percentage: Number(rows[0].bpjs_percentage),
        };
    } catch (e) {
        return DEFAULT_ALLOWANCE_CONFIG;
    }
};

// ============================
// HELPER FUNCTIONS
// ============================

// Calculate late deduction berdasarkan total late minutes dan working hours
const calculateLateDeduction = (
    totalLateMinutes,
    baseSalary,
    workingHoursPerDay = 8
) => {
    if (!totalLateMinutes || totalLateMinutes === 0) return 0;

    // Kalkulasi dengan percentage dari gaji harian
    const dailySalary = baseSalary / 30; // Asumsi 30 hari kerja per bulan
    const hourlyRate = dailySalary / workingHoursPerDay; // Working hours bisa berbeda per shift
    const deduction =
        (totalLateMinutes / 60) *
        hourlyRate *
        LATE_DEDUCTION_CONFIG.per_hour_percentage;

    return Math.round(deduction);
};

// Calculate absent deduction
const calculateAbsentDeduction = (absentDays, baseSalary) => {
    if (!absentDays || absentDays === 0) return 0;

    const dailySalary = baseSalary / 30; // Asumsi 30 hari kerja per bulan
    const deduction = absentDays * dailySalary;

    return Math.round(deduction);
};

// ============================
// CREATE/GENERATE PAYROLL
// ============================
// HR/Admin membuat payroll untuk employee tertentu di periode tertentu
router.post(
    "/generate",
    verifyToken,
    verifyRole(["hr", "admin", "finance"]),
    async (req, res) => {
        try {
            const {
                employee_id,
                period_month,
                period_year,
                bonus = 0,
                other_allowance = 0,
                tax_deduction = 0,
                other_deduction = 0,
            } = req.body;

            if (!employee_id || !period_month || !period_year) {
                return res.status(400).json({
                    message:
                        "employee_id, period_month, and period_year are required",
                });
            }

            // Get employee data dengan working hours info
            const [employeeData] = await db.promise().query(
                `SELECT e.id, e.basic_salary, u.name, wh.check_in_time, wh.check_out_time
                     FROM employees e 
                     JOIN users u ON e.user_id = u.id
                     LEFT JOIN working_hours wh ON e.working_hours_id = wh.id
                     WHERE e.id = ?`,
                [employee_id]
            );

            if (employeeData.length === 0) {
                return res.status(404).json({ message: "Employee not found" });
            }

            const employee = employeeData[0];
            const baseSalary = parseFloat(employee.basic_salary);

            // Calculate working hours per day dari shift employee
            let workingHoursPerDay = 8; // default 8 jam
            if (employee.check_in_time && employee.check_out_time) {
                const [inHour, inMin, inSec] = employee.check_in_time
                    .toString()
                    .split(":")
                    .map(Number);
                const [outHour, outMin, outSec] = employee.check_out_time
                    .toString()
                    .split(":")
                    .map(Number);

                const inTotalMin = inHour * 60 + inMin;
                const outTotalMin = outHour * 60 + outMin;
                workingHoursPerDay = (outTotalMin - inTotalMin) / 60; // Konversi ke jam
            }

                        // Ambil settings tunjangan dari DB
                        const SETTINGS = await getAllowanceSettings();

                        // Hitung hari hadir (check-in) untuk tunjangan harian
            const [presenceResult] = await db.promise().query(
                `SELECT COUNT(*) AS present_days
                 FROM attendance
                 WHERE employee_id = ?
                   AND MONTH(date) = ?
                   AND YEAR(date) = ?
                   AND status = 'hadir'
                   AND check_in IS NOT NULL`,
                [employee_id, period_month, period_year]
            );

            const presentDays = presenceResult[0].present_days || 0;

            // Get attendance summary untuk periode tersebut
            // Hanya ALPHA yang dihitung sebagai absent (tidak hadir tanpa keterangan)
            // Sakit, Izin, Cuti yang sudah disetujui = TIDAK ADA POTONGAN
            const [attendanceSummary] = await db.promise().query(
                `
                    SELECT 
                        SUM(CASE WHEN is_late = 1 THEN late_minutes ELSE 0 END) as total_late_minutes,
                        SUM(CASE WHEN status = 'alpha' THEN 1 ELSE 0 END) as total_alpha_days,
                        SUM(CASE WHEN status = 'sakit' THEN 1 ELSE 0 END) as total_sakit_days,
                        SUM(CASE WHEN status = 'izin' THEN 1 ELSE 0 END) as total_izin_days,
                        COUNT(CASE WHEN status IN ('alpha', 'sakit', 'izin') THEN 1 END) as total_absent_with_reason
                    FROM attendance 
                    WHERE employee_id = ? AND MONTH(date) = ? AND YEAR(date) = ?
                    `,
                [employee_id, period_month, period_year]
            );

            const totalLateMinutes =
                attendanceSummary[0].total_late_minutes || 0;
            // Hanya ALPHA yang jadi potongan, sakit & izin tidak dipotong
            const totalAlphaDays = attendanceSummary[0].total_alpha_days || 0;
            const totalSakitDays = attendanceSummary[0].total_sakit_days || 0;
            const totalIzinDays = attendanceSummary[0].total_izin_days || 0;

            // Hitung tunjangan & potongan tetap
            const transportAllowance = presentDays * SETTINGS.transport_per_day;
            const mealAllowance = presentDays * SETTINGS.meal_per_day;
            const healthAllowance = Number(
                (baseSalary * SETTINGS.health_percentage).toFixed(2)
            );

            const parsedBonus = Number(bonus) || 0;
            const parsedOtherAllowance = Number(other_allowance) || 0;
            const allowanceTotal =
                transportAllowance +
                mealAllowance +
                healthAllowance +
                parsedBonus +
                parsedOtherAllowance;

            const bpjsDeduction = Number(
                (baseSalary * SETTINGS.bpjs_percentage).toFixed(2)
            );
            const parsedTaxDeduction = Number(tax_deduction) || 0;
            const parsedOtherDeduction = Number(other_deduction) || 0;

            // Calculate deductions dengan working hours yang sesuai shift
            const lateDeduction = calculateLateDeduction(
                totalLateMinutes,
                baseSalary,
                workingHoursPerDay
            );
            const absentDeduction = calculateAbsentDeduction(
                totalAlphaDays,
                baseSalary
            );

            // Get reimbursements yang sudah approved untuk periode ini
            const [reimbursements] = await db.promise().query(
                `
                    SELECT SUM(amount) as total_reimbursement 
                    FROM reimbursements 
                    WHERE employee_id = ? 
                      AND status IN ('approved','included_in_payroll')
                      AND DATE_FORMAT(created_at, '%Y-%m') = ?
                    `,
                [
                    employee_id,
                    `${period_year}-${String(period_month).padStart(2, "0")}`,
                ]
            );

            const totalReimbursement =
                reimbursements[0].total_reimbursement || 0;

            // Hitung komponen gaji
            const grossSalary = baseSalary + allowanceTotal;
            const totalIncome = grossSalary + totalReimbursement;

            const totalDeduction =
                lateDeduction +
                absentDeduction +
                bpjsDeduction +
                parsedTaxDeduction +
                parsedOtherDeduction;

            const netSalary = totalIncome - totalDeduction;

            // Check if payroll already exists for this employee & period
            const [existingPayroll] = await db
                .promise()
                .query(
                    "SELECT id FROM payrolls WHERE employee_id = ? AND period_month = ? AND period_year = ?",
                    [employee_id, period_month, period_year]
                );

            let payrollId;

            if (existingPayroll.length > 0) {
                // Update existing payroll
                payrollId = existingPayroll[0].id;
                await db.promise().query(
                    `UPDATE payrolls 
                     SET basic_salary = ?, allowance = ?, reimbursement_total = ?, 
                         transport_allowance = ?, meal_allowance = ?, health_allowance = ?, bonus = ?, other_allowance = ?, gross_salary = ?,
                         late_deduction = ?, absent_deduction = ?, bpjs_deduction = ?, tax_deduction = ?, other_deduction = ?, deduction = ?, total_income = ?,
                         total_late_days = 0, total_absent_days = ?, total_sakit_days = ?, total_izin_days = ?, present_days = ?, net_salary = ?
                     WHERE id = ?`,
                    [
                        baseSalary,
                        allowanceTotal,
                        totalReimbursement,
                        transportAllowance,
                        mealAllowance,
                        healthAllowance,
                        parsedBonus,
                        parsedOtherAllowance,
                        grossSalary,
                        lateDeduction,
                        absentDeduction,
                        bpjsDeduction,
                        parsedTaxDeduction,
                        parsedOtherDeduction,
                        totalDeduction,
                        totalIncome,
                        totalAlphaDays,
                        totalSakitDays,
                        totalIzinDays,
                        presentDays,
                        netSalary,
                        payrollId,
                    ]
                );
            } else {
                // Create new payroll
                const [result] = await db.promise().query(
                    `INSERT INTO payrolls 
                     (employee_id, period_month, period_year, basic_salary, allowance, transport_allowance, meal_allowance, health_allowance, bonus, other_allowance, gross_salary,
                      reimbursement_total, late_deduction, absent_deduction, bpjs_deduction, tax_deduction, other_deduction, deduction, total_income,
                      total_late_days, total_absent_days, total_sakit_days, total_izin_days, present_days, net_salary, status)
                     VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 'draft')`,
                    [
                        employee_id,
                        period_month,
                        period_year,
                        baseSalary,
                        allowanceTotal,
                        transportAllowance,
                        mealAllowance,
                        healthAllowance,
                        parsedBonus,
                        parsedOtherAllowance,
                        grossSalary,
                        totalReimbursement,
                        lateDeduction,
                        absentDeduction,
                        bpjsDeduction,
                        parsedTaxDeduction,
                        parsedOtherDeduction,
                        totalDeduction,
                        totalIncome,
                        0,
                        totalAlphaDays,
                        totalSakitDays,
                        totalIzinDays,
                        presentDays,
                        netSalary,
                    ]
                );
                payrollId = result.insertId;
            }

            // Tandai reimbursements sudah dimasukkan ke payroll ini
            await db.promise().query(
                `UPDATE reimbursements 
                 SET status = 'included_in_payroll', payroll_id = ? 
                 WHERE employee_id = ? 
                   AND status IN ('approved','included_in_payroll')
                   AND DATE_FORMAT(created_at, '%Y-%m') = ?`,
                [
                    payrollId,
                    employee_id,
                    `${period_year}-${String(period_month).padStart(2, "0")}`,
                ]
            );

            // Log payroll generation
            await logActivity({
                userId: req.user.id,
                username: req.user.username,
                role: req.user.roles?.[0] || req.user.role,
                action: "CREATE",
                module: "payroll",
                description: `Generated payroll for employee ID: ${employee_id}, Period: ${period_month}/${period_year}`,
                newValues: {
                    employee_id,
                    period_month,
                    period_year,
                    net_salary: netSalary,
                    status: existingPayroll.length > 0 ? "updated" : "created",
                },
                ipAddress: getIpAddress(req),
                userAgent: getUserAgent(req),
            });

            res.status(200).json({
                message: "Payroll generated successfully",
                payroll_id: payrollId,
                employee: {
                    id: employee.id,
                    name: employee.name,
                },
                period: `${period_month}/${period_year}`,
                details: {
                    basic_salary: baseSalary,
                    present_days: presentDays,
                    allowances: {
                        transport: transportAllowance,
                        meal: mealAllowance,
                        health: healthAllowance,
                        bonus: parsedBonus,
                        other: parsedOtherAllowance,
                        total: allowanceTotal,
                    },
                    reimbursement_total: totalReimbursement,
                    income: {
                        gross_salary: grossSalary,
                        total_income: totalIncome,
                    },
                    late_deduction: lateDeduction,
                    absent_deduction: absentDeduction,
                    bpjs_deduction: bpjsDeduction,
                    tax_deduction: parsedTaxDeduction,
                    other_deduction: parsedOtherDeduction,
                    total_deduction: totalDeduction,
                    net_salary: netSalary,
                    attendance_summary: {
                        total_late_minutes: totalLateMinutes,
                        total_alpha_days: totalAlphaDays,
                        total_sakit_days: totalSakitDays,
                        total_izin_days: totalIzinDays,
                    },
                },
            });
        } catch (error) {
            console.error(error);
            // Log payroll generation error
            await logActivity({
                userId: req.user.id,
                username: req.user.username,
                role: req.user.roles?.[0] || req.user.role,
                action: "CREATE",
                module: "payroll",
                description: `Failed to generate payroll for employee ID: ${req.body.employee_id}`,
                ipAddress: getIpAddress(req),
                userAgent: getUserAgent(req),
                status: "failed",
                errorMessage: error.message,
            });
            res.status(500).json({ message: "Server error" });
        }
    }
);

// ============================
// GET PAYROLL
// ============================
// Lihat detail payroll
router.get(
    "/:id",
    verifyToken,
    verifyRole(["hr", "admin", "finance", "pegawai"]),
    async (req, res) => {
        try {
            const { id } = req.params;
            const userId = req.user.id;

            // Get payroll data
            const [payrollData] = await db.promise().query(
                `
                    SELECT p.*, e.id as employee_id, e.employee_code, u.name as employee_name,
                           wh.shift_name, wh.check_in_time, wh.check_out_time
                    FROM payrolls p
                    JOIN employees e ON p.employee_id = e.id
                    JOIN users u ON e.user_id = u.id
                    LEFT JOIN working_hours wh ON e.working_hours_id = wh.id
                    WHERE p.id = ?
                    `,
                [id]
            );

            if (payrollData.length === 0) {
                return res.status(404).json({ message: "Payroll not found" });
            }

            const payroll = payrollData[0];

            // Jika pegawai, hanya bisa lihat payroll sendiri
            if (req.user.role === "pegawai") {
                const [userEmployee] = await db
                    .promise()
                    .query("SELECT id FROM employees WHERE user_id = ?", [
                        userId,
                    ]);

                if (
                    userEmployee.length === 0 ||
                    userEmployee[0].id !== payroll.employee_id
                ) {
                    return res.status(403).json({
                        message: "You can only view your own payroll",
                    });
                }
            }

            res.status(200).json({
                message: "Payroll data retrieved successfully",
                data: payroll,
            });
        } catch (error) {
            console.error(error);
            res.status(500).json({ message: "Server error" });
        }
    }
);

// ============================
// GET PAYROLL BY EMPLOYEE & PERIOD
// ============================
router.get(
    "/employee/:employee_id",
    verifyToken,
    verifyRole(["hr", "admin", "finance", "pegawai"]),
    async (req, res) => {
        try {
            const { employee_id } = req.params;
            const { month, year } = req.query;

            let query = `
                SELECT p.*, e.employee_code, u.name as employee_name,
                       wh.shift_name, wh.check_in_time, wh.check_out_time
                FROM payrolls p
                JOIN employees e ON p.employee_id = e.id
                JOIN users u ON e.user_id = u.id
                LEFT JOIN working_hours wh ON e.working_hours_id = wh.id
                WHERE p.employee_id = ?
            `;
            const params = [employee_id];

            if (month && year) {
                query += " AND p.period_month = ? AND p.period_year = ?";
                params.push(month, year);
            }

            query += " ORDER BY p.period_year DESC, p.period_month DESC";

            const [payrollData] = await db.promise().query(query, params);

            res.status(200).json({
                message: "Payroll data retrieved successfully",
                total: payrollData.length,
                data: payrollData,
            });
        } catch (error) {
            console.error(error);
            res.status(500).json({ message: "Server error" });
        }
    }
);

// ============================
// PUBLISH PAYROLL
// ============================
// HR/Finance mempublikasikan payroll
router.put(
    "/:id/publish",
    verifyToken,
    verifyRole(["hr", "admin", "finance"]),
    async (req, res) => {
        try {
            const { id } = req.params;

            // Check payroll exists
            const [payroll] = await db
                .promise()
                .query("SELECT * FROM payrolls WHERE id = ?", [id]);

            if (payroll.length === 0) {
                return res.status(404).json({ message: "Payroll not found" });
            }

            // Update status to published
            await db
                .promise()
                .query(
                    "UPDATE payrolls SET status = 'published', published_at = NOW() WHERE id = ?",
                    [id]
                );

            res.status(200).json({
                message: "Payroll published successfully",
                id: id,
            });
        } catch (error) {
            console.error(error);
            res.status(500).json({ message: "Server error" });
        }
    }
);

// ============================
// CLAIM PAYROLL
// ============================
// Pegawai mengklaim payroll yang sudah di-publish
router.put(
    "/:id/claim",
    verifyToken,
    verifyRole(["pegawai"]),
    async (req, res) => {
        try {
            const { id } = req.params;
            const userId = req.user.id;

            // Get payroll and check ownership
            const [payroll] = await db.promise().query(
                `
                    SELECT p.*, e.id as employee_id FROM payrolls p
                    JOIN employees e ON p.employee_id = e.id
                    WHERE p.id = ? AND e.user_id = ?
                    `,
                [id, userId]
            );

            if (payroll.length === 0) {
                return res.status(404).json({
                    message: "Payroll not found or not yours",
                });
            }

            if (payroll[0].status !== "published") {
                return res.status(400).json({
                    message: "Payroll must be published before claiming",
                });
            }

            // Validasi appeal status - tidak bisa claim jika ada pending appeal
            if (payroll[0].appeal_status === "pending") {
                return res.status(400).json({
                    message: "Cannot claim payroll with pending salary appeal. Wait for HR review.",
                });
            }

            // Update status to claimed
            await db
                .promise()
                .query(
                    "UPDATE payrolls SET status = 'claimed', claimed_at = NOW() WHERE id = ?",
                    [id]
                );

            res.status(200).json({
                message: "Payroll claimed successfully",
                id: id,
            });
        } catch (error) {
            console.error(error);
            res.status(500).json({ message: "Server error" });
        }
    }
);

module.exports = router;
