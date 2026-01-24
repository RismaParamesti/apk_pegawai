const express = require("express");
const router = express.Router();
const db = require("../config/db");
const { verifyToken, verifyRole } = require("../middleware/authMiddleware");

// ============================
// Atasan Dashboard
// ============================
router.get("/", verifyToken, verifyRole(["atasan"]), async (req, res) => {
    try {
        const today = new Date().toISOString().split("T")[0];
        const currentMonth = new Date().getMonth() + 1;
        const currentYear = new Date().getFullYear();

        // 1. Team Members (bawahan atasan)
        // Asumsi: atasan bisa lihat semua employee atau bisa difilter berdasarkan department
        const [teamStats] = await db.promise().query(`
            SELECT 
                COUNT(*) as total_team_members,
                SUM(CASE WHEN employment_status = 'permanent' THEN 1 ELSE 0 END) as permanent,
                SUM(CASE WHEN employment_status = 'contract' THEN 1 ELSE 0 END) as contract
            FROM employees
        `);

        // 2. Team Attendance Today
        const [attendanceToday] = await db.promise().query(
            `SELECT 
                COUNT(DISTINCT employee_id) as present,
                SUM(CASE WHEN is_late = 1 THEN 1 ELSE 0 END) as late,
                SUM(CASE WHEN status = 'alpha' THEN 1 ELSE 0 END) as alpha
            FROM attendance 
            WHERE date = ?`,
            [today]
        );

        // 3. Pending Leave Requests (yang perlu diapprove atasan)
        const [pendingLeaves] = await db.promise().query(
            `SELECT lr.*, e.employee_code, u.name as employee_name
             FROM leave_requests lr
             JOIN employees e ON lr.employee_id = e.id
             JOIN users u ON e.user_id = u.id
             WHERE lr.status = 'pending'
             ORDER BY lr.created_at DESC
             LIMIT 10`
        );

        // 4. Pending Reimbursements (yang perlu diapprove atasan)
        const [pendingReimbursements] = await db.promise().query(
            `SELECT r.*, e.employee_code, u.name as employee_name
             FROM reimbursements r
             JOIN employees e ON r.employee_id = e.id
             JOIN users u ON e.user_id = u.id
             WHERE r.status = 'pending'
             ORDER BY r.created_at DESC
             LIMIT 10`
        );

        // 5. Team Attendance Summary (bulan ini)
        const [monthlyAttendance] = await db.promise().query(
            `SELECT 
                COUNT(*) as total_records,
                SUM(CASE WHEN status = 'hadir' THEN 1 ELSE 0 END) as hadir,
                SUM(CASE WHEN status = 'sakit' THEN 1 ELSE 0 END) as sakit,
                SUM(CASE WHEN status = 'izin' THEN 1 ELSE 0 END) as izin,
                SUM(CASE WHEN status = 'alpha' THEN 1 ELSE 0 END) as alpha,
                SUM(CASE WHEN is_late = 1 THEN 1 ELSE 0 END) as total_late
            FROM attendance 
            WHERE MONTH(date) = ? AND YEAR(date) = ?`,
            [currentMonth, currentYear]
        );

        // 6. Top Late Employees (bulan ini)
        const [topLateEmployees] = await db.promise().query(
            `SELECT e.employee_code, u.name, 
                    COUNT(*) as late_count,
                    SUM(a.late_minutes) as total_late_minutes
             FROM attendance a
             JOIN employees e ON a.employee_id = e.id
             JOIN users u ON e.user_id = u.id
             WHERE a.is_late = 1 
               AND MONTH(a.date) = ? AND YEAR(a.date) = ?
             GROUP BY e.id, e.employee_code, u.name
             ORDER BY late_count DESC
             LIMIT 10`,
            [currentMonth, currentYear]
        );

        // 7. Recent Approved/Rejected Actions
        const [recentActions] = await db.promise().query(
            `SELECT 'leave' as type, lr.id, e.employee_code, u.name as employee_name,
                    lr.leave_type as detail, lr.status, lr.approved_at as action_date
             FROM leave_requests lr
             JOIN employees e ON lr.employee_id = e.id
             JOIN users u ON e.user_id = u.id
             WHERE lr.status IN ('approved', 'rejected')
             ORDER BY lr.approved_at DESC
             LIMIT 5`
        );

        res.json({
            team_overview: {
                total_members: teamStats[0].total_team_members,
                permanent: teamStats[0].permanent,
                contract: teamStats[0].contract,
            },
            attendance_today: {
                present: attendanceToday[0]?.present || 0,
                late: attendanceToday[0]?.late || 0,
                alpha: attendanceToday[0]?.alpha || 0,
                absent:
                    teamStats[0].total_team_members -
                    (attendanceToday[0]?.present || 0),
            },
            pending_approvals: {
                leave_requests: pendingLeaves.length,
                reimbursements: pendingReimbursements.length,
                total: pendingLeaves.length + pendingReimbursements.length,
            },
            attendance_summary: monthlyAttendance[0],
            pending_items: {
                leaves: pendingLeaves,
                reimbursements: pendingReimbursements,
            },
            performance_alerts: {
                top_late_employees: topLateEmployees,
            },
            recent_actions: recentActions,
        });
    } catch (error) {
        console.error(error);
        res.status(500).json({ message: "Server error" });
    }
});

module.exports = router;
