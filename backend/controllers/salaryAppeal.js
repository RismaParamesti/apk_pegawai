const express = require("express");
const router = express.Router();
const path = require("path");
const multer = require("multer");
const db = require("../config/db");
const { verifyToken, verifyRole } = require("../middleware/authMiddleware");

// ============================
// MULTER SETUP - Supporting Documents
// ============================
const storage = multer.diskStorage({
    destination: (req, file, cb) => {
        cb(null, path.join(__dirname, "../uploads/banding_gaji"));
    },
    filename: (req, file, cb) => {
        const uniqueSuffix = `${Date.now()}-${Math.round(Math.random() * 1e9)}`;
        const ext = path.extname(file.originalname);
        cb(null, `appeal-${uniqueSuffix}${ext}`);
    },
});

const fileFilter = (req, file, cb) => {
    const allowed = ["image/jpeg", "image/png", "application/pdf"];
    if (allowed.includes(file.mimetype)) return cb(null, true);
    return cb(new Error("Only PDF/JPG/PNG are allowed"));
};

const upload = multer({ storage, fileFilter });

// ============================
// HELPERS
// ============================
const getEmployeeIdByUser = async (userId) => {
    const [rows] = await db
        .promise()
        .query("SELECT id FROM employees WHERE user_id = ?", [userId]);
    return rows.length ? rows[0].id : null;
};

// ============================
// Pegawai submit salary appeal (banding gaji)
// ============================
router.post(
    "/",
    verifyToken,
    verifyRole(["pegawai"]),
    upload.single("supporting_documents"),
    async (req, res) => {
        try {
            const userId = req.user.id;
            const employeeId = await getEmployeeIdByUser(userId);

            if (!employeeId) {
                return res
                    .status(404)
                    .json({ message: "Employee record not found" });
            }

            const { payroll_id, reason, expected_amount } = req.body;

            if (!payroll_id || !reason) {
                return res.status(400).json({
                    message: "payroll_id and reason are required",
                });
            }

            // Validasi payroll exists dan published
            const [payrollCheck] = await db
                .promise()
                .query(
                    "SELECT id, employee_id, status, appeal_status FROM payrolls WHERE id = ?",
                    [payroll_id]
                );

            if (payrollCheck.length === 0) {
                return res.status(404).json({ message: "Payroll not found" });
            }

            const payroll = payrollCheck[0];

            // Validasi: hanya employee yang punya payroll yang bisa banding
            if (payroll.employee_id !== employeeId) {
                return res
                    .status(403)
                    .json({ message: "You can only appeal your own payroll" });
            }

            // Validasi: payroll harus sudah published
            if (payroll.status !== "published") {
                return res.status(400).json({
                    message: "You can only appeal published payroll",
                });
            }

            // Validasi: belum ada appeal yang pending
            if (payroll.appeal_status === "pending") {
                return res.status(400).json({
                    message:
                        "There is already a pending appeal for this payroll",
                });
            }

            const supportingDoc = req.file
                ? `uploads/banding_gaji/${req.file.filename}`
                : null;

            // Insert salary appeal
            await db.promise().query(
                `INSERT INTO salary_appeals 
                (employee_id, payroll_id, reason, expected_amount, supporting_documents, status, created_at) 
                VALUES (?, ?, ?, ?, ?, 'pending', NOW())`,
                [
                    employeeId,
                    payroll_id,
                    reason,
                    expected_amount || null,
                    supportingDoc,
                ]
            );

            // Update payroll appeal_status ke pending
            await db
                .promise()
                .query(
                    "UPDATE payrolls SET appeal_status = 'pending', updated_at = NOW() WHERE id = ?",
                    [payroll_id]
                );

            res.status(201).json({
                message: "Salary appeal submitted successfully",
            });
        } catch (error) {
            console.error(error);
            res.status(500).json({ message: "Server error" });
        }
    }
);

// ============================
// Pegawai lihat salary appeals miliknya
// ============================
router.get("/my", verifyToken, verifyRole(["pegawai"]), async (req, res) => {
    try {
        const employeeId = await getEmployeeIdByUser(req.user.id);
        if (!employeeId) {
            return res
                .status(404)
                .json({ message: "Employee record not found" });
        }

        const [rows] = await db.promise().query(
            `SELECT sa.*, p.period_month, p.period_year, p.net_salary, p.status as payroll_status
             FROM salary_appeals sa
             JOIN payrolls p ON sa.payroll_id = p.id
             WHERE sa.employee_id = ?
             ORDER BY sa.created_at DESC`,
            [employeeId]
        );

        res.json({ data: rows });
    } catch (error) {
        console.error(error);
        res.status(500).json({ message: "Server error" });
    }
});

// ============================
// HR/Admin lihat semua salary appeals
// ============================
router.get("/", verifyToken, verifyRole(["hr", "admin"]), async (req, res) => {
    try {
        const [rows] = await db.promise().query(
            `SELECT sa.*, 
                        e.employee_code, u.name as employee_name,
                        p.period_month, p.period_year, p.net_salary, p.basic_salary
                 FROM salary_appeals sa
                 JOIN employees e ON sa.employee_id = e.id
                 JOIN users u ON e.user_id = u.id
                 JOIN payrolls p ON sa.payroll_id = p.id
                 ORDER BY sa.created_at DESC`
        );

        res.json({ data: rows });
    } catch (error) {
        console.error(error);
        res.status(500).json({ message: "Server error" });
    }
});

// ============================
// HR approve/reject salary appeal
// ============================
router.put("/:id/review", verifyToken, verifyRole(["hr"]), async (req, res) => {
    try {
        const { id } = req.params;
        const { action, review_notes } = req.body; // action: approve | reject

        if (!action || !["approve", "reject"].includes(action)) {
            return res
                .status(400)
                .json({ message: "Action must be approve or reject" });
        }

        const userId = req.user.id;
        const reviewerId = await getEmployeeIdByUser(userId);

        if (!reviewerId) {
            return res
                .status(404)
                .json({ message: "Reviewer employee record not found" });
        }

        // Get appeal info
        const [appealRows] = await db
            .promise()
            .query(
                "SELECT id, payroll_id, status FROM salary_appeals WHERE id = ?",
                [id]
            );

        if (appealRows.length === 0) {
            return res.status(404).json({ message: "Salary appeal not found" });
        }

        const appeal = appealRows[0];

        if (appeal.status !== "pending") {
            return res.status(400).json({
                message: "Only pending appeals can be reviewed",
            });
        }

        const newStatus = action === "approve" ? "approved" : "rejected";

        // Update salary appeal
        await db.promise().query(
            `UPDATE salary_appeals 
                 SET status = ?, reviewed_by = ?, review_notes = ?, reviewed_at = NOW(), updated_at = NOW()
                 WHERE id = ?`,
            [newStatus, reviewerId, review_notes || null, id]
        );

        // Update payroll appeal_status
        await db
            .promise()
            .query(
                `UPDATE payrolls SET appeal_status = ?, updated_at = NOW() WHERE id = ?`,
                [newStatus, appeal.payroll_id]
            );

        res.json({
            message: `Salary appeal ${newStatus}`,
            next_step:
                action === "approve"
                    ? "Finance should create new payroll slip"
                    : "Employee can claim the original payroll",
        });
    } catch (error) {
        console.error(error);
        res.status(500).json({ message: "Server error" });
    }
});

// ============================
// Finance create new payroll slip after appeal approved
// ============================
router.post(
    "/:appeal_id/create-revised-payroll",
    verifyToken,
    verifyRole(["finance", "admin"]),
    async (req, res) => {
        try {
            const { appeal_id } = req.params;
            const { final_amount, notes } = req.body;

            if (!final_amount) {
                return res
                    .status(400)
                    .json({ message: "final_amount is required" });
            }

            // Get appeal info
            const [appealRows] = await db.promise().query(
                `SELECT sa.id, sa.payroll_id, sa.status, sa.expected_amount,
                        p.employee_id, p.period_month, p.period_year
                 FROM salary_appeals sa
                 JOIN payrolls p ON sa.payroll_id = p.id
                 WHERE sa.id = ?`,
                [appeal_id]
            );

            if (appealRows.length === 0) {
                return res
                    .status(404)
                    .json({ message: "Salary appeal not found" });
            }

            const appeal = appealRows[0];

            if (appeal.status !== "approved") {
                return res.status(400).json({
                    message: "Only approved appeals can have revised payroll",
                });
            }

            // Update payroll final_amount
            await db.promise().query(
                `UPDATE payrolls 
                 SET final_amount = ?, updated_at = NOW()
                 WHERE id = ?`,
                [final_amount, appeal.payroll_id]
            );

            res.json({
                message: "Revised payroll created successfully",
                payroll_id: appeal.payroll_id,
                final_amount: parseFloat(final_amount),
            });
        } catch (error) {
            console.error(error);
            res.status(500).json({ message: "Server error" });
        }
    }
);

module.exports = router;
