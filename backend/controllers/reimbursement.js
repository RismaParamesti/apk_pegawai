const express = require("express");
const router = express.Router();
const path = require("path");
const multer = require("multer");
const db = require("../config/db");
const { verifyToken, verifyRole } = require("../middleware/authMiddleware");

// ============================
// MULTER SETUP
// ============================
const storage = multer.diskStorage({
    destination: (req, file, cb) => {
        cb(null, path.join(__dirname, "../uploads/reimbursements"));
    },
    filename: (req, file, cb) => {
        const uniqueSuffix = `${Date.now()}-${Math.round(Math.random() * 1e9)}`;
        const ext = path.extname(file.originalname);
        cb(null, `reimbursement-${uniqueSuffix}${ext}`);
    },
});

const fileFilter = (req, file, cb) => {
    const allowed = ["image/jpeg", "image/png", "application/pdf"]; // pdf, jpg, png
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
// PEGawai submit reimbursement
// ============================
router.post(
    "/",
    verifyToken,
    verifyRole(["pegawai"]),
    upload.single("attachment"),
    async (req, res) => {
        try {
            const userId = req.user.id;
            const employeeId = await getEmployeeIdByUser(userId);
            if (!employeeId) {
                return res
                    .status(404)
                    .json({ message: "Employee record not found" });
            }

            const { reimbursement_type, amount, description } = req.body;

            if (!reimbursement_type || !amount || !description) {
                return res.status(400).json({
                    message:
                        "reimbursement_type, amount, and description are required",
                });
            }

            if (!req.file) {
                return res
                    .status(400)
                    .json({ message: "Attachment file is required" });
            }

            const attachmentPath = `uploads/reimbursements/${req.file.filename}`;

            await db.promise().query(
                `INSERT INTO reimbursements (
                    employee_id, reimbursement_type, amount, description, attachment, status,
                    created_at, updated_at
                ) VALUES (?, ?, ?, ?, ?, 'pending', NOW(), NOW())`,
                [employeeId, reimbursement_type, amount, description, attachmentPath]
            );

            res.status(201).json({
                message: "Reimbursement submitted successfully",
            });
        } catch (error) {
            console.error(error);
            res.status(500).json({ message: "Server error" });
        }
    }
);

// ============================
// Pegawai melihat reimbursement miliknya
// ============================
router.get(
    "/my",
    verifyToken,
    verifyRole(["pegawai"]),
    async (req, res) => {
        try {
            const employeeId = await getEmployeeIdByUser(req.user.id);
            if (!employeeId) {
                return res
                    .status(404)
                    .json({ message: "Employee record not found" });
            }

            const [rows] = await db
                .promise()
                .query(
                    `SELECT * FROM reimbursements WHERE employee_id = ? ORDER BY created_at DESC`,
                    [employeeId]
                );

            res.json({ data: rows });
        } catch (error) {
            console.error(error);
            res.status(500).json({ message: "Server error" });
        }
    }
);

// ============================
// Admin/HR/Finance/Atasan melihat semua reimbursement
// ============================
router.get(
    "/",
    verifyToken,
    verifyRole(["admin", "hr", "finance", "atasan"]),
    async (req, res) => {
        try {
            const [rows] = await db.promise().query(
                `SELECT r.*, e.employee_code, u.name as employee_name
                 FROM reimbursements r
                 JOIN employees e ON r.employee_id = e.id
                 JOIN users u ON e.user_id = u.id
                 ORDER BY r.created_at DESC`
            );

            res.json({ data: rows });
        } catch (error) {
            console.error(error);
            res.status(500).json({ message: "Server error" });
        }
    }
);

// ============================
// Atasan approve/reject reimbursement (level 1 approval)
// ============================
router.put(
    "/:id/approve",
    verifyToken,
    verifyRole(["atasan"]),
    async (req, res) => {
        try {
            const { id } = req.params;
            const { action } = req.body; // action: approve | reject
            if (!action || !["approve", "reject"].includes(action)) {
                return res
                    .status(400)
                    .json({ message: "Action must be approve or reject" });
            }

            const [rows] = await db
                .promise()
                .query("SELECT status FROM reimbursements WHERE id = ?", [id]);

            if (!rows.length) {
                return res.status(404).json({ message: "Reimbursement not found" });
            }

            if (rows[0].status !== "pending") {
                return res.status(400).json({ message: "Only pending can be processed" });
            }

            const newStatus = action === "approve" ? "approved" : "rejected";
            await db.promise().query(
                `UPDATE reimbursements 
                 SET status = ?, approved_by = ?, approved_at = NOW(), updated_at = NOW() 
                 WHERE id = ?`,
                [newStatus, req.user.id, id]
            );

            res.json({ message: `Reimbursement ${newStatus}` });
        } catch (error) {
            console.error(error);
            res.status(500).json({ message: "Server error" });
        }
    }
);

// ============================
// HR validate administrasi (level 2) -> included_in_payroll
// ============================
router.put(
    "/:id/validate",
    verifyToken,
    verifyRole(["hr"]),
    async (req, res) => {
        try {
            const { id } = req.params;
            const { action } = req.body; // approve | reject

            if (!action || !["approve", "reject"].includes(action)) {
                return res
                    .status(400)
                    .json({ message: "Action must be approve or reject" });
            }

            const [rows] = await db
                .promise()
                .query("SELECT status FROM reimbursements WHERE id = ?", [id]);

            if (!rows.length) {
                return res.status(404).json({ message: "Reimbursement not found" });
            }

            if (rows[0].status !== "approved") {
                return res.status(400).json({ message: "Only approved items can be validated" });
            }

            const newStatus = action === "approve" ? "included_in_payroll" : "rejected";
            await db.promise().query(
                `UPDATE reimbursements SET status = ?, updated_at = NOW() WHERE id = ?`,
                [newStatus, id]
            );

            res.json({ message: `Reimbursement ${newStatus}` });
        } catch (error) {
            console.error(error);
            res.status(500).json({ message: "Server error" });
        }
    }
);

module.exports = router;
