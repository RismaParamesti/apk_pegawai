const express = require("express");
const router = express.Router();
const db = require("../config/db");
const bcrypt = require("bcryptjs");
const { verifyToken, verifyRole } = require("../middleware/authMiddleware");

// ============================
// GET user profile (lengkap dengan data employee)
// ============================
router.get("/", verifyToken, async (req, res) => {
    const userId = req.user.id;

    try {
        // Ambil data user
        const [userResults] = await db
            .promise()
            .query(
                "SELECT id, name, email, username, phone, photo, status, created_at FROM users WHERE id = ?",
                [userId]
            );

        if (userResults.length === 0) {
            return res.status(404).json({ message: "User not found" });
        }

        const user = userResults[0];

        // Ambil data employee jika ada
        const [employeeResults] = await db.promise().query(
            `SELECT e.*, p.name as position_name, p.level, d.name as department_name
       FROM employees e
       LEFT JOIN positions p ON e.position_id = p.id
       LEFT JOIN departments d ON p.department_id = d.id
       WHERE e.user_id = ?`,
            [userId]
        );

        // Ambil roles
        const [rolesResults] = await db.promise().query(
            `SELECT r.name FROM roles r 
       JOIN user_roles ur ON r.id = ur.role_id 
       WHERE ur.user_id = ?`,
            [userId]
        );

        const roles = rolesResults.map((r) => r.name);

        res.json({
            user,
            employee: employeeResults[0] || null,
            roles,
        });
    } catch (error) {
        console.error(error);
        res.status(500).json({ message: "Server error" });
    }
});

// ============================
// PUT update user profile (pegawai update profil sendiri)
// ============================
router.put("/", verifyToken, async (req, res) => {
    const userId = req.user.id;
    const { name, email, phone, photo } = req.body;

    // Validasi input
    if (!name || !email) {
        return res.status(400).json({ message: "Name and email are required" });
    }

    try {
        // Cek apakah email sudah dipakai user lain
        const [existingUser] = await db
            .promise()
            .query("SELECT id FROM users WHERE email = ? AND id != ?", [
                email,
                userId,
            ]);

        if (existingUser.length > 0) {
            return res
                .status(409)
                .json({ message: "Email already used by another user" });
        }

        // Update user profile
        const updateUserQuery = `
      UPDATE users 
      SET name = ?, email = ?, phone = ?, photo = ?, updated_at = NOW()
      WHERE id = ?
    `;

        await db
            .promise()
            .query(updateUserQuery, [name, email, phone, photo, userId]);

        // Update full_name di employee jika ada
        await db
            .promise()
            .query(
                "UPDATE employees SET full_name = ?, updated_at = NOW() WHERE user_id = ?",
                [name, userId]
            );

        res.json({ message: "Profile updated successfully" });
    } catch (error) {
        console.error(error);
        res.status(500).json({ message: "Server error" });
    }
});

// ============================
// PUT update password (pegawai ganti password sendiri)
// ============================
router.put("/password", verifyToken, async (req, res) => {
    const userId = req.user.id;
    const { oldPassword, newPassword } = req.body;

    if (!oldPassword || !newPassword) {
        return res
            .status(400)
            .json({ message: "Old and new password are required" });
    }

    if (newPassword.length < 6) {
        return res
            .status(400)
            .json({ message: "New password must be at least 6 characters" });
    }

    try {
        // Ambil password lama dari database
        const [userResults] = await db
            .promise()
            .query("SELECT password FROM users WHERE id = ?", [userId]);

        if (userResults.length === 0) {
            return res.status(404).json({ message: "User not found" });
        }

        const user = userResults[0];

        // Cek password lama cocok
        const isMatch = await bcrypt.compare(oldPassword, user.password);
        if (!isMatch) {
            return res
                .status(400)
                .json({ message: "Old password is incorrect" });
        }

        // Hash password baru
        const hashedPassword = await bcrypt.hash(newPassword, 10);

        // Update password di database
        await db
            .promise()
            .query(
                "UPDATE users SET password = ?, updated_at = NOW() WHERE id = ?",
                [hashedPassword, userId]
            );

        res.json({ message: "Password updated successfully" });
    } catch (error) {
        console.error(error);
        res.status(500).json({ message: "Server error" });
    }
});

// ============================
// GET Dashboard/Status Summary (Pegawai)
// ============================
// Pegawai melihat semua status: gaji, reimbursement, banding gaji, izin/cuti
router.get(
    "/dashboard",
    verifyToken,
    verifyRole(["pegawai"]),
    async (req, res) => {
        const userId = req.user.id;

        try {
            // Get employee_id
            const [employeeResult] = await db
                .promise()
                .query("SELECT id FROM employees WHERE user_id = ?", [userId]);

            if (employeeResult.length === 0) {
                return res
                    .status(404)
                    .json({ message: "Employee record not found" });
            }

            const employeeId = employeeResult[0].id;

            // 1. Payroll Status (3 terakhir)
            const [payrolls] = await db.promise().query(
                `SELECT id, period_month, period_year, net_salary, final_amount, 
                    status, appeal_status, published_at, claimed_at
             FROM payrolls 
             WHERE employee_id = ? 
             ORDER BY period_year DESC, period_month DESC 
             LIMIT 3`,
                [employeeId]
            );

            // 2. Reimbursement Status (pending & approved yang belum masuk payroll)
            const [reimbursements] = await db.promise().query(
                `SELECT id, reimbursement_type, amount, description, status, 
                    created_at, approved_at, payroll_id
             FROM reimbursements 
             WHERE employee_id = ? 
               AND status IN ('pending', 'approved', 'included_in_payroll')
             ORDER BY created_at DESC 
             LIMIT 5`,
                [employeeId]
            );

            // 3. Salary Appeals Status
            const [salaryAppeals] = await db.promise().query(
                `SELECT sa.id, sa.payroll_id, sa.reason, sa.expected_amount, 
                    sa.status, sa.review_notes, sa.created_at, sa.reviewed_at,
                    p.period_month, p.period_year, p.net_salary
             FROM salary_appeals sa
             JOIN payrolls p ON sa.payroll_id = p.id
             WHERE sa.employee_id = ?
             ORDER BY sa.created_at DESC 
             LIMIT 5`,
                [employeeId]
            );

            // 4. Leave Requests Status
            const [leaveRequests] = await db.promise().query(
                `SELECT id, leave_type, start_date, end_date, total_days, 
                    reason, status, created_at, approved_at
             FROM leave_requests 
             WHERE employee_id = ?
             ORDER BY created_at DESC 
             LIMIT 5`,
                [employeeId]
            );

            // Summary counts
            const summary = {
                pending_reimbursements: reimbursements.filter(
                    (r) => r.status === "pending"
                ).length,
                pending_leave_requests: leaveRequests.filter(
                    (l) => l.status === "pending"
                ).length,
                pending_salary_appeals: salaryAppeals.filter(
                    (s) => s.status === "pending"
                ).length,
                unpublished_payrolls: payrolls.filter(
                    (p) => p.status === "draft"
                ).length,
                unclaimed_payrolls: payrolls.filter(
                    (p) => p.status === "published"
                ).length,
            };

            res.json({
                summary,
                payrolls,
                reimbursements,
                salary_appeals: salaryAppeals,
                leave_requests: leaveRequests,
            });
        } catch (error) {
            console.error(error);
            res.status(500).json({ message: "Server error" });
        }
    }
);

module.exports = router;
