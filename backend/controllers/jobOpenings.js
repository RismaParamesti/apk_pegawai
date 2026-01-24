const express = require("express");
const router = express.Router();
const db = require("../config/db");
const { verifyToken, verifyRole } = require("../middleware/authMiddleware");

// ============================
// GET ALL JOB OPENINGS (Public)
// ============================
router.get("/", async (req, res) => {
    try {
        const { status, position_id } = req.query;

        let query = `
            SELECT jo.*, p.name AS position_name, p.level, d.name AS department_name
            FROM job_openings jo
            JOIN positions p ON jo.position_id = p.id
            JOIN departments d ON p.department_id = d.id
        `;
        
        const conditions = [];
        const params = [];

        if (status) {
            conditions.push("jo.status = ?");
            params.push(status);
        } else {
            // By default only show open positions
            conditions.push("jo.status = 'open'");
        }

        if (position_id) {
            conditions.push("jo.position_id = ?");
            params.push(position_id);
        }

        // Filter deadline yang belum lewat
        conditions.push("(jo.deadline IS NULL OR jo.deadline >= CURDATE())");

        if (conditions.length > 0) {
            query += " WHERE " + conditions.join(" AND ");
        }

        query += " ORDER BY jo.created_at DESC";

        const [jobs] = await db.promise().query(query, params);

        res.json({ jobs, total: jobs.length });
    } catch (error) {
        console.error(error);
        res.status(500).json({ message: "Server error" });
    }
});

// ============================
// GET SINGLE JOB OPENING (Public)
// ============================
router.get("/:id", async (req, res) => {
    try {
        const { id } = req.params;

        const query = `
            SELECT jo.*, p.name AS position_name, p.level, p.base_salary, 
                   d.name AS department_name, d.description AS department_description
            FROM job_openings jo
            JOIN positions p ON jo.position_id = p.id
            JOIN departments d ON p.department_id = d.id
            WHERE jo.id = ?
        `;

        const [jobs] = await db.promise().query(query, [id]);

        if (jobs.length === 0) {
            return res.status(404).json({ message: "Job opening not found" });
        }

        res.json({ job: jobs[0] });
    } catch (error) {
        console.error(error);
        res.status(500).json({ message: "Server error" });
    }
});

// ============================
// CREATE JOB OPENING (HR/Admin)
// ============================
router.post("/", verifyToken, verifyRole(["hr", "admin"]), async (req, res) => {
    try {
        const {
            position_id,
            title,
            description,
            requirements,
            responsibilities,
            quota,
            employment_type,
            salary_range_min,
            salary_range_max,
            location,
            deadline,
            status,
        } = req.body;

        if (!position_id || !title) {
            return res.status(400).json({
                message: "position_id and title are required",
            });
        }

        // Validate position exists
        const [position] = await db.promise().query(
            "SELECT id FROM positions WHERE id = ?",
            [position_id]
        );

        if (position.length === 0) {
            return res.status(404).json({ message: "Position not found" });
        }

        // Get employee_id of creator
        const [employee] = await db.promise().query(
            "SELECT id FROM employees WHERE user_id = ?",
            [req.user.id]
        );

        const createdBy = employee.length > 0 ? employee[0].id : null;

        const [result] = await db.promise().query(
            `INSERT INTO job_openings (
                position_id, title, description, requirements, responsibilities, 
                quota, employment_type, salary_range_min, salary_range_max, 
                location, deadline, status, created_by, created_at
            ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, NOW())`,
            [
                position_id, title, description, requirements, responsibilities,
                quota || 1, employment_type || 'permanent', salary_range_min,
                salary_range_max, location, deadline, status || 'open', createdBy
            ]
        );

        res.status(201).json({
            message: "Job opening created successfully",
            job_id: result.insertId,
        });
    } catch (error) {
        console.error(error);
        res.status(500).json({ message: "Server error" });
    }
});

// ============================
// UPDATE JOB OPENING (HR/Admin)
// ============================
router.put("/:id", verifyToken, verifyRole(["hr", "admin"]), async (req, res) => {
    try {
        const { id } = req.params;
        const {
            title,
            description,
            requirements,
            responsibilities,
            quota,
            employment_type,
            salary_range_min,
            salary_range_max,
            location,
            deadline,
            status,
        } = req.body;

        const [job] = await db.promise().query(
            "SELECT * FROM job_openings WHERE id = ?",
            [id]
        );

        if (job.length === 0) {
            return res.status(404).json({ message: "Job opening not found" });
        }

        await db.promise().query(
            `UPDATE job_openings SET
                title = COALESCE(?, title),
                description = COALESCE(?, description),
                requirements = COALESCE(?, requirements),
                responsibilities = COALESCE(?, responsibilities),
                quota = COALESCE(?, quota),
                employment_type = COALESCE(?, employment_type),
                salary_range_min = COALESCE(?, salary_range_min),
                salary_range_max = COALESCE(?, salary_range_max),
                location = COALESCE(?, location),
                deadline = COALESCE(?, deadline),
                status = COALESCE(?, status)
            WHERE id = ?`,
            [
                title, description, requirements, responsibilities, quota,
                employment_type, salary_range_min, salary_range_max, location,
                deadline, status, id
            ]
        );

        res.json({ message: "Job opening updated successfully" });
    } catch (error) {
        console.error(error);
        res.status(500).json({ message: "Server error" });
    }
});

// ============================
// DELETE JOB OPENING (HR/Admin)
// ============================
router.delete("/:id", verifyToken, verifyRole(["hr", "admin"]), async (req, res) => {
    try {
        const { id } = req.params;

        const [job] = await db.promise().query(
            "SELECT * FROM job_openings WHERE id = ?",
            [id]
        );

        if (job.length === 0) {
            return res.status(404).json({ message: "Job opening not found" });
        }

        await db.promise().query("DELETE FROM job_openings WHERE id = ?", [id]);

        res.json({ message: "Job opening deleted successfully" });
    } catch (error) {
        console.error(error);
        res.status(500).json({ message: "Server error" });
    }
});

module.exports = router;
