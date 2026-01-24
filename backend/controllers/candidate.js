const express = require("express");
const router = express.Router();
const db = require("../config/db");
const bcrypt = require("bcryptjs");
const { verifyToken, verifyRole } = require("../middleware/authMiddleware");
const multer = require("multer");
const path = require("path");

// ============================
// MULTER CONFIG (Candidate documents)
// ============================
const candidateStorage = multer.diskStorage({
    destination: (req, file, cb) => {
        cb(null, path.join(__dirname, "../uploads/candidate_documents"));
    },
    filename: (req, file, cb) => {
        const uniqueSuffix = `${Date.now()}-${Math.round(Math.random() * 1e9)}`;
        const ext = path.extname(file.originalname);
        cb(null, `${file.fieldname}-${uniqueSuffix}${ext}`);
    },
});

const candidateFileFilter = (req, file, cb) => {
    const allowed = ["image/jpeg", "image/png", "application/pdf"];
    if (allowed.includes(file.mimetype)) return cb(null, true);
    return cb(new Error("Only PDF/JPG/PNG are allowed"));
};

const uploadCandidateDocs = multer({
    storage: candidateStorage,
    fileFilter: candidateFileFilter,
});

// ============================
// GET CANDIDATE PROFILE (Own data)
// ============================
router.get("/profile", verifyToken, verifyRole(["kandidat"]), async (req, res) => {
    try {
        const [candidates] = await db.promise().query(
            "SELECT * FROM candidates WHERE user_id = ?",
            [req.user.id]
        );

        if (candidates.length === 0) {
            return res.status(404).json({ message: "Candidate profile not found" });
        }

        res.json({ candidate: candidates[0] });
    } catch (error) {
        console.error(error);
        res.status(500).json({ message: "Server error" });
    }
});

// ============================
// UPDATE CANDIDATE PROFILE (Own data)
// ============================
router.put(
    "/profile",
    verifyToken,
    verifyRole(["kandidat"]),
    uploadCandidateDocs.fields([
        { name: "resume", maxCount: 1 },
        { name: "ktp_document", maxCount: 1 },
        { name: "diploma_document", maxCount: 1 },
    ]),
    async (req, res) => {
        try {
            const {
                gender,
                birth_place,
                date_of_birth,
                marital_status,
                nationality,
                address,
                nik,
                npwp,
                bank_account,
                account_holder_name,
                bank_name,
                bpjs_number,
            } = req.body;

            // Get candidate by user_id
            const [candidate] = await db.promise().query(
                "SELECT id FROM candidates WHERE user_id = ?",
                [req.user.id]
            );

            if (candidate.length === 0) {
                return res.status(404).json({ message: "Candidate profile not found" });
            }

            const candidateId = candidate[0].id;

            // Handle file uploads
            const resumePath = req.files && req.files.resume
                ? `uploads/candidate_documents/${req.files.resume[0].filename}`
                : null;
            const ktpPath = req.files && req.files.ktp_document
                ? `uploads/candidate_documents/${req.files.ktp_document[0].filename}`
                : null;
            const diplomaPath = req.files && req.files.diploma_document
                ? `uploads/candidate_documents/${req.files.diploma_document[0].filename}`
                : null;

            await db.promise().query(
                `UPDATE candidates SET
                    gender = COALESCE(?, gender),
                    birth_place = COALESCE(?, birth_place),
                    date_of_birth = COALESCE(?, date_of_birth),
                    marital_status = COALESCE(?, marital_status),
                    nationality = COALESCE(?, nationality),
                    address = COALESCE(?, address),
                    nik = COALESCE(?, nik),
                    npwp = COALESCE(?, npwp),
                    bank_account = COALESCE(?, bank_account),
                    account_holder_name = COALESCE(?, account_holder_name),
                    bank_name = COALESCE(?, bank_name),
                    bpjs_number = COALESCE(?, bpjs_number),
                    resume = COALESCE(?, resume),
                    ktp_document = COALESCE(?, ktp_document),
                    diploma_document = COALESCE(?, diploma_document),
                    updated_at = NOW()
                WHERE id = ?`,
                [
                    gender, birth_place, date_of_birth, marital_status, nationality,
                    address, nik, npwp, bank_account, account_holder_name, bank_name,
                    bpjs_number, resumePath, ktpPath, diplomaPath, candidateId
                ]
            );

            res.json({ message: "Profile updated successfully" });
        } catch (error) {
            console.error(error);
            res.status(500).json({ message: "Server error" });
        }
    }
);

// ============================
// APPLY TO JOB (Candidate)
// ============================
router.post("/apply", verifyToken, verifyRole(["kandidat"]), async (req, res) => {
    try {
        const { job_opening_id, cover_letter } = req.body;

        if (!job_opening_id) {
            return res.status(400).json({ message: "job_opening_id is required" });
        }

        // Get candidate by user_id
        const [candidate] = await db.promise().query(
            "SELECT id, name, email FROM candidates WHERE user_id = ?",
            [req.user.id]
        );

        if (candidate.length === 0) {
            return res.status(404).json({ message: "Candidate profile not found" });
        }

        const candidateId = candidate[0].id;

        // Check if job opening exists and is open
        const [job] = await db.promise().query(
            "SELECT * FROM job_openings WHERE id = ? AND status = 'open'",
            [job_opening_id]
        );

        if (job.length === 0) {
            return res.status(404).json({ message: "Job opening not found or closed" });
        }

        // Check deadline
        if (job[0].deadline && new Date(job[0].deadline) < new Date()) {
            return res.status(400).json({ message: "Application deadline has passed" });
        }

        // Check if already applied
        const [existing] = await db.promise().query(
            "SELECT id FROM applications WHERE job_opening_id = ? AND candidate_id = ?",
            [job_opening_id, candidateId]
        );

        if (existing.length > 0) {
            return res.status(409).json({ message: "You have already applied to this job" });
        }

        const [result] = await db.promise().query(
            `INSERT INTO applications (
                job_opening_id, candidate_id, cover_letter, status, submitted_at
            ) VALUES (?, ?, ?, 'submitted', NOW())`,
            [job_opening_id, candidateId, cover_letter]
        );

        // Update application count
        await db.promise().query(
            "UPDATE candidates SET application_count = application_count + 1, status = 'active' WHERE id = ?",
            [candidateId]
        );

        res.status(201).json({
            message: "Application submitted successfully",
            application_id: result.insertId,
        });
    } catch (error) {
        console.error(error);
        res.status(500).json({ message: "Server error" });
    }
});

// ============================
// GET MY APPLICATIONS (Candidate)
// ============================
router.get("/applications", verifyToken, verifyRole(["kandidat"]), async (req, res) => {
    try {
        // Get candidate by user_id
        const [candidate] = await db.promise().query(
            "SELECT id FROM candidates WHERE user_id = ?",
            [req.user.id]
        );

        if (candidate.length === 0) {
            return res.status(404).json({ message: "Candidate profile not found" });
        }

        const candidateId = candidate[0].id;

        const query = `
            SELECT a.*, jo.title AS job_title, jo.location, jo.employment_type,
                   p.name AS position_name, p.level,
                   d.name AS department_name
            FROM applications a
            JOIN job_openings jo ON a.job_opening_id = jo.id
            JOIN positions p ON jo.position_id = p.id
            JOIN departments d ON p.department_id = d.id
            WHERE a.candidate_id = ?
            ORDER BY a.submitted_at DESC
        `;

        const [applications] = await db.promise().query(query, [candidateId]);

        res.json({ applications, total: applications.length });
    } catch (error) {
        console.error(error);
        res.status(500).json({ message: "Server error" });
    }
});

// ============================
// GET SINGLE APPLICATION STATUS (Candidate)
// ============================
router.get("/applications/:id", verifyToken, verifyRole(["kandidat"]), async (req, res) => {
    try {
        const { id } = req.params;

        // Get candidate by user_id
        const [candidate] = await db.promise().query(
            "SELECT id FROM candidates WHERE user_id = ?",
            [req.user.id]
        );

        if (candidate.length === 0) {
            return res.status(404).json({ message: "Candidate profile not found" });
        }

        const candidateId = candidate[0].id;

        const query = `
            SELECT a.*, jo.title AS job_title, jo.description, jo.location, jo.employment_type,
                   p.name AS position_name, p.level,
                   d.name AS department_name,
                   i.scheduled_date, i.meeting_link, i.location AS interview_location,
                   i.interview_type, i.result AS interview_result, i.status AS interview_status
            FROM applications a
            JOIN job_openings jo ON a.job_opening_id = jo.id
            JOIN positions p ON jo.position_id = p.id
            JOIN departments d ON p.department_id = d.id
            LEFT JOIN interviews i ON a.id = i.application_id
            WHERE a.id = ? AND a.candidate_id = ?
        `;

        const [applications] = await db.promise().query(query, [id, candidateId]);

        if (applications.length === 0) {
            return res.status(404).json({ message: "Application not found" });
        }

        res.json({ application: applications[0] });
    } catch (error) {
        console.error(error);
        res.status(500).json({ message: "Server error" });
    }
});

// ============================
// WITHDRAW APPLICATION (Candidate)
// ============================
router.put("/applications/:id/withdraw", verifyToken, verifyRole(["kandidat"]), async (req, res) => {
    try {
        const { id } = req.params;

        // Get candidate by user_id
        const [candidate] = await db.promise().query(
            "SELECT id FROM candidates WHERE user_id = ?",
            [req.user.id]
        );

        if (candidate.length === 0) {
            return res.status(404).json({ message: "Candidate profile not found" });
        }

        const candidateId = candidate[0].id;

        const [application] = await db.promise().query(
            "SELECT * FROM applications WHERE id = ? AND candidate_id = ?",
            [id, candidateId]
        );

        if (application.length === 0) {
            return res.status(404).json({ message: "Application not found" });
        }

        if (['accepted', 'rejected', 'withdrawn'].includes(application[0].status)) {
            return res.status(400).json({ message: "Cannot withdraw this application" });
        }

        await db.promise().query(
            "UPDATE applications SET status = 'withdrawn' WHERE id = ?",
            [id]
        );

        res.json({ message: "Application withdrawn successfully" });
    } catch (error) {
        console.error(error);
        res.status(500).json({ message: "Server error" });
    }
});

// ========================================
// HR/ADMIN ENDPOINTS
// ========================================

// ============================
// GET ALL APPLICATIONS (HR/Admin)
// ============================
router.get("/admin/applications", verifyToken, verifyRole(["hr", "admin"]), async (req, res) => {
    try {
        const { status, job_opening_id } = req.query;

        let query = `
            SELECT a.*, c.name AS candidate_name, c.email AS candidate_email, c.phone AS candidate_phone,
                   jo.title AS job_title, p.name AS position_name,
                   e.full_name AS reviewer_name
            FROM applications a
            JOIN candidates c ON a.candidate_id = c.id
            JOIN job_openings jo ON a.job_opening_id = jo.id
            JOIN positions p ON jo.position_id = p.id
            LEFT JOIN employees e ON a.reviewed_by = e.id
        `;

        const conditions = [];
        const params = [];

        if (status) {
            conditions.push("a.status = ?");
            params.push(status);
        }

        if (job_opening_id) {
            conditions.push("a.job_opening_id = ?");
            params.push(job_opening_id);
        }

        if (conditions.length > 0) {
            query += " WHERE " + conditions.join(" AND ");
        }

        query += " ORDER BY a.submitted_at DESC";

        const [applications] = await db.promise().query(query, params);

        res.json({ applications, total: applications.length });
    } catch (error) {
        console.error(error);
        res.status(500).json({ message: "Server error" });
    }
});

// ============================
// UPDATE APPLICATION STATUS (HR/Admin)
// ============================
router.put("/admin/applications/:id/status", verifyToken, verifyRole(["hr", "admin"]), async (req, res) => {
    try {
        const { id } = req.params;
        const { status, admin_notes } = req.body;

        const validStatuses = ['submitted', 'reviewing', 'shortlisted', 'interview_scheduled', 'interviewed', 'accepted', 'rejected'];
        if (!status || !validStatuses.includes(status)) {
            return res.status(400).json({ message: "Invalid status" });
        }

        const [application] = await db.promise().query(
            "SELECT * FROM applications WHERE id = ?",
            [id]
        );

        if (application.length === 0) {
            return res.status(404).json({ message: "Application not found" });
        }

        // Get employee_id
        const [employee] = await db.promise().query(
            "SELECT id FROM employees WHERE user_id = ?",
            [req.user.id]
        );

        const reviewerId = employee.length > 0 ? employee[0].id : null;

        await db.promise().query(
            `UPDATE applications 
             SET status = ?, admin_notes = ?, reviewed_by = ?, reviewed_at = NOW()
             WHERE id = ?`,
            [status, admin_notes || null, reviewerId, id]
        );

        res.json({ message: `Application status updated to ${status}` });
    } catch (error) {
        console.error(error);
        res.status(500).json({ message: "Server error" });
    }
});

// ============================
// SCHEDULE INTERVIEW (HR/Admin)
// ============================
router.post("/admin/applications/:id/schedule-interview", verifyToken, verifyRole(["hr", "admin"]), async (req, res) => {
    try {
        const { id } = req.params;
        const {
            interview_type,
            scheduled_date,
            duration_minutes,
            meeting_link,
            location,
        } = req.body;

        if (!scheduled_date) {
            return res.status(400).json({ message: "scheduled_date is required" });
        }

        const [application] = await db.promise().query(
            "SELECT * FROM applications WHERE id = ?",
            [id]
        );

        if (application.length === 0) {
            return res.status(404).json({ message: "Application not found" });
        }

        // Get employee_id as interviewer
        const [employee] = await db.promise().query(
            "SELECT id FROM employees WHERE user_id = ?",
            [req.user.id]
        );

        const interviewerId = employee.length > 0 ? employee[0].id : null;

        const [result] = await db.promise().query(
            `INSERT INTO interviews (
                application_id, interview_type, scheduled_date, duration_minutes,
                meeting_link, location, interviewer_id, status, created_at
            ) VALUES (?, ?, ?, ?, ?, ?, ?, 'scheduled', NOW())`,
            [
                id, interview_type || 'video', scheduled_date, duration_minutes || 60,
                meeting_link, location, interviewerId
            ]
        );

        // Update application status
        await db.promise().query(
            "UPDATE applications SET status = 'interview_scheduled' WHERE id = ?",
            [id]
        );

        res.status(201).json({
            message: "Interview scheduled successfully",
            interview_id: result.insertId,
        });
    } catch (error) {
        console.error(error);
        res.status(500).json({ message: "Server error" });
    }
});

// ============================
// UPDATE INTERVIEW RESULT (HR/Admin)
// ============================
router.put("/admin/interviews/:id/result", verifyToken, verifyRole(["hr", "admin"]), async (req, res) => {
    try {
        const { id } = req.params;
        const { interviewer_notes, rating, result, status } = req.body;

        const [interview] = await db.promise().query(
            "SELECT * FROM interviews WHERE id = ?",
            [id]
        );

        if (interview.length === 0) {
            return res.status(404).json({ message: "Interview not found" });
        }

        await db.promise().query(
            `UPDATE interviews SET
                interviewer_notes = COALESCE(?, interviewer_notes),
                rating = COALESCE(?, rating),
                result = COALESCE(?, result),
                status = COALESCE(?, status)
             WHERE id = ?`,
            [interviewer_notes, rating, result, status || 'completed', id]
        );

        // If interview completed, update application status
        if (status === 'completed') {
            await db.promise().query(
                "UPDATE applications SET status = 'interviewed' WHERE id = ?",
                [interview[0].application_id]
            );
        }

        res.json({ message: "Interview result updated successfully" });
    } catch (error) {
        console.error(error);
        res.status(500).json({ message: "Server error" });
    }
});

// ============================
// GET ALL CANDIDATES (HR/Admin)
// ============================
router.get("/admin/candidates", verifyToken, verifyRole(["hr", "admin"]), async (req, res) => {
    try {
        const { status } = req.query;

        let query = "SELECT * FROM candidates";
        const params = [];

        if (status) {
            query += " WHERE status = ?";
            params.push(status);
        }

        query += " ORDER BY created_at DESC";

        const [candidates] = await db.promise().query(query, params);

        res.json({ candidates, total: candidates.length });
    } catch (error) {
        console.error(error);
        res.status(500).json({ message: "Server error" });
    }
});

// ============================
// GET SINGLE CANDIDATE (HR/Admin)
// ============================
router.get("/admin/candidates/:id", verifyToken, verifyRole(["hr", "admin"]), async (req, res) => {
    try {
        const { id } = req.params;

        const [candidates] = await db.promise().query(
            "SELECT * FROM candidates WHERE id = ?",
            [id]
        );

        if (candidates.length === 0) {
            return res.status(404).json({ message: "Candidate not found" });
        }

        // Get applications for this candidate
        const [applications] = await db.promise().query(
            `SELECT a.*, jo.title AS job_title, p.name AS position_name
             FROM applications a
             JOIN job_openings jo ON a.job_opening_id = jo.id
             JOIN positions p ON jo.position_id = p.id
             WHERE a.candidate_id = ?
             ORDER BY a.submitted_at DESC`,
            [id]
        );

        res.json({ candidate: candidates[0], applications });
    } catch (error) {
        console.error(error);
        res.status(500).json({ message: "Server error" });
    }
});

// ============================
// CONVERT CANDIDATE TO EMPLOYEE (HR/Admin)
// ============================
router.post("/admin/candidates/:id/convert", verifyToken, verifyRole(["hr", "admin"]), async (req, res) => {
    try {
        const { id } = req.params;
        const {
            username,
            password,
            position_id,
            join_date,
            basic_salary,
            employment_status,
            working_hours_id,
        } = req.body;

        if (!username || !password || !position_id || !join_date) {
            return res.status(400).json({
                message: "username, password, position_id, and join_date are required",
            });
        }

        // Get candidate data
        const [candidates] = await db.promise().query(
            "SELECT * FROM candidates WHERE id = ?",
            [id]
        );

        if (candidates.length === 0) {
            return res.status(404).json({ message: "Candidate not found" });
        }

        const candidate = candidates[0];

        // Check accepted applications
        const [acceptedApp] = await db.promise().query(
            "SELECT id FROM applications WHERE candidate_id = ? AND status = 'accepted'",
            [id]
        );

        if (acceptedApp.length === 0) {
            return res.status(400).json({
                message: "Candidate must have at least one accepted application",
            });
        }

        // Check if username or email already exists
        const [existingUser] = await db.promise().query(
            "SELECT id FROM users WHERE username = ? OR email = ?",
            [username, candidate.email]
        );

        if (existingUser.length > 0) {
            return res.status(409).json({
                message: "Username or email already exists",
            });
        }

        // Hash password
        const hashedPassword = await bcrypt.hash(password, 10);

        // Generate employee code
        const [lastEmployee] = await db.promise().query(
            "SELECT employee_code FROM employees ORDER BY id DESC LIMIT 1"
        );

        let newEmployeeCode = "EMP001";
        if (lastEmployee.length > 0 && lastEmployee[0].employee_code) {
            const lastCode = lastEmployee[0].employee_code;
            const numPart = parseInt(lastCode.replace("EMP", "")) + 1;
            newEmployeeCode = `EMP${String(numPart).padStart(3, "0")}`;
        }

        // Create user
        const [userResult] = await db.promise().query(
            `INSERT INTO users (name, email, username, password, phone, status, created_at)
             VALUES (?, ?, ?, ?, ?, 'active', NOW())`,
            [candidate.name, candidate.email, username, hashedPassword, candidate.phone]
        );

        const userId = userResult.insertId;

        // Assign pegawai role
        const [roleData] = await db.promise().query(
            "SELECT id FROM roles WHERE name = 'pegawai'"
        );

        if (roleData.length > 0) {
            await db.promise().query(
                "INSERT INTO user_roles (user_id, role_id) VALUES (?, ?)",
                [userId, roleData[0].id]
            );
        }

        // Create employee from candidate data
        const [employeeResult] = await db.promise().query(
            `INSERT INTO employees (
                user_id, employee_code, full_name, gender, birth_place, date_of_birth,
                marital_status, nationality, address, phone, email, nik, npwp,
                bank_account, account_holder_name, bank_name, bpjs_number,
                ktp_document, diploma_document, position_id, join_date,
                basic_salary, employment_status, working_hours_id, created_at
            ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, NOW())`,
            [
                userId, newEmployeeCode, candidate.name, candidate.gender,
                candidate.birth_place, candidate.date_of_birth, candidate.marital_status,
                candidate.nationality, candidate.address, candidate.phone, candidate.email,
                candidate.nik, candidate.npwp, candidate.bank_account,
                candidate.account_holder_name, candidate.bank_name, candidate.bpjs_number,
                candidate.ktp_document, candidate.diploma_document, position_id, join_date,
                basic_salary || candidate.expected_salary, employment_status || "permanent",
                working_hours_id || 1,
            ]
        );

        // Mark candidate as converted
        await db.promise().query(
            "UPDATE candidates SET status = 'inactive' WHERE id = ?",
            [id]
        );

        res.status(201).json({
            message: "Candidate converted to employee successfully",
            user_id: userId,
            employee_id: employeeResult.insertId,
            employee_code: newEmployeeCode,
        });
    } catch (error) {
        console.error(error);
        res.status(500).json({ message: "Server error" });
    }
});

module.exports = router;
