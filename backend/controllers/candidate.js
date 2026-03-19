const express = require("express");
const router = express.Router();
const db = require("../config/db");
const bcrypt = require("bcryptjs");
const { verifyToken, verifyRole } = require("../middleware/authMiddleware");
const multer = require("multer");
const path = require("path");
const fs = require("fs");
const { getRequiredDocuments, validateDocuments, DOCUMENT_FIELD_METADATA } = require("../utils/documentRequirements");

// ============================
// MULTER CONFIG (Candidate documents) - Organized by candidate & application
// ============================

// Helper function to generate safe folder name dari candidate name
const generateSafeFolderName = (name) => {
    if (!name) return "candidate_unknown";
    return name
        .toLowerCase()
        .trim()
        .replace(/\s+/g, "_") // Replace spaces with underscore
        .replace(/[^a-z0-9_]/g, "") // Remove special characters
        .substring(0, 50); // Truncate to 50 chars max
};

// Helper function to migrate candidate folder jika nama berubah
const migrateCandidateFolderIfNeeded = async (userId, newName) => {
    try {
        // Get current candidate folder name dari database
        const [currentData] = await db.promise().query(
            `SELECT a.cv_file FROM applications a
             JOIN candidates c ON a.candidate_id = c.id
             WHERE c.user_id = ?
             LIMIT 1`,
            [userId]
        );

        if (currentData.length === 0) {
            // Tidak ada aplikasi yang ada, jadi tidak perlu migrate
            return;
        }

        // Extract current folder name dari path
        const currentPath = currentData[0].cv_file;
        if (!currentPath) return;

        const pathParts = currentPath.split('/');
        const oldFolderName = pathParts[2]; // uploads/candidate_documents/{folderName}/...
        const newFolderName = generateSafeFolderName(newName);

        if (oldFolderName === newFolderName) {
            // Nama folder sudah sama, tidak perlu migrate
            return;
        }

        // Mulai migration
        const uploadsBaseDir = path.join(__dirname, "../uploads/candidate_documents");
        const oldFolderPath = path.join(uploadsBaseDir, oldFolderName);
        const newFolderPath = path.join(uploadsBaseDir, newFolderName);

        // Check apakah folder lama ada
        if (!fs.existsSync(oldFolderPath)) {
            console.warn(`Old folder tidak ditemukan: ${oldFolderPath}`);
            return;
        }

        // Jika folder baru sudah ada, merge dengan hati-hati
        if (fs.existsSync(newFolderPath)) {
            // Copy files dari old ke new (overwrite files)
            const copyDir = (src, dest) => {
                const files = fs.readdirSync(src);
                files.forEach(file => {
                    const srcFile = path.join(src, file);
                    const destFile = path.join(dest, file);
                    if (fs.lstatSync(srcFile).isDirectory()) {
                        if (!fs.existsSync(destFile)) {
                            fs.mkdirSync(destFile, { recursive: true });
                        }
                        copyDir(srcFile, destFile);
                    } else {
                        fs.copyFileSync(srcFile, destFile);
                    }
                });
            };
            copyDir(oldFolderPath, newFolderPath);
        } else {
            // Rename folder
            fs.renameSync(oldFolderPath, newFolderPath);
        }

        // Update semua paths di database untuk candidate ini
        const [allApplications] = await db.promise().query(
            `SELECT a.id, a.cv_file, a.portfolio_file, a.ijazah_file, 
                    a.transcript_file, a.certificate_file, a.ktp_file, 
                    a.photo_file, a.design_portfolio_file, a.marketing_campaign_file
             FROM applications a
             JOIN candidates c ON a.candidate_id = c.id
             WHERE c.user_id = ?`,
            [userId]
        );

        // Update paths untuk setiap aplikasi
        for (const app of allApplications) {
            const updates = {};
            const fieldsToUpdate = [
                'cv_file', 'portfolio_file', 'ijazah_file', 'transcript_file',
                'certificate_file', 'ktp_file', 'photo_file', 'design_portfolio_file',
                'marketing_campaign_file'
            ];

            fieldsToUpdate.forEach(field => {
                if (app[field]) {
                    // Replace old folder name dengan new folder name dalam path
                    updates[field] = app[field].replace(
                        `candidate_documents/${oldFolderName}/`,
                        `candidate_documents/${newFolderName}/`
                    );
                }
            });

            // Update database
            if (Object.keys(updates).length > 0) {
                const setClause = Object.keys(updates)
                    .map(key => `${key} = ?`)
                    .join(', ');
                const values = Object.values(updates);
                values.push(app.id);

                await db.promise().query(
                    `UPDATE applications SET ${setClause} WHERE id = ?`,
                    values
                );
            }
        }

        // Update routes photo jika ada di users table
        const [userWithPhoto] = await db.promise().query(
            `SELECT photo FROM users WHERE id = ?`,
            [userId]
        );

        if (userWithPhoto.length > 0 && userWithPhoto[0].photo) {
            const oldPhotoPath = userWithPhoto[0].photo;
            if (oldPhotoPath.includes(`/${oldFolderName}/`)) {
                const newPhotoPath = oldPhotoPath.replace(
                    `candidate_documents/${oldFolderName}/`,
                    `candidate_documents/${newFolderName}/`
                );
                await db.promise().query(
                    `UPDATE users SET photo = ? WHERE id = ?`,
                    [newPhotoPath, userId]
                );
            }
        }

        console.log(`Successfully migrated folder from ${oldFolderName} to ${newFolderName}`);
    } catch (error) {
        console.error('Error during folder migration:', error);
        // Jangan throw error, just log - jangan interrupt profile update
    }
};

// Helper function to get application folder name
const getApplicationFolderName = (positionName, date) => {
    const safePosition = (positionName || "lamaran")
        .toLowerCase()
        .trim()
        .replace(/\s+/g, "")
        .replace(/[^a-z0-9]/g, "")
        .substring(0, 30);
    
    const dateStr = date ? new Date(date).toLocaleDateString('id-ID').replace(/\//g, '') : new Date().toLocaleDateString('id-ID').replace(/\//g, '');
    return `Lamaran${safePosition.charAt(0).toUpperCase() + safePosition.slice(1)}_${dateStr}`;
};

// MULTER FOR PROFILE PHOTO (candidates/profile)
const profilePhotoStorage = multer.diskStorage({
    destination: async (req, file, cb) => {
        try {
            // Get candidate info
            const [candidate] = await db.promise().query(
                `SELECT c.id, u.name FROM candidates c 
                 JOIN users u ON c.user_id = u.id 
                 WHERE c.user_id = ?`,
                [req.user.id]
            );
            
            if (!candidate || candidate.length === 0) {
                return cb(new Error("Candidate not found"));
            }
            
            const candidateName = generateSafeFolderName(candidate[0].name);
            const targetDir = path.join(
                __dirname, 
                "../uploads/candidate_documents", 
                candidateName, 
                "profile_photo"
            );
            
            fs.mkdirSync(targetDir, { recursive: true });
            req.candidatePath = `${candidateName}/profile_photo`;
            cb(null, targetDir);
        } catch (error) {
            cb(error);
        }
    },
    filename: (req, file, cb) => {
        const uniqueSuffix = `${Date.now()}-${Math.round(Math.random() * 1e9)}`;
        const ext = path.extname(file.originalname);
        cb(null, `profile${ext}`);
    },
});

// MULTER FOR APPLICATION DOCUMENTS
const applicationDocsStorage = multer.diskStorage({
    destination: async (req, file, cb) => {
        try {
            // Get candidate info
            const [candidate] = await db.promise().query(
                `SELECT c.id, u.name FROM candidates c 
                 JOIN users u ON c.user_id = u.id 
                 WHERE c.user_id = ?`,
                [req.user.id]
            );
            
            if (!candidate || candidate.length === 0) {
                return cb(new Error("Candidate not found"));
            }
            
            // Get job opening info untuk position name
            const jobId = req.body.job_opening_id;
            const [job] = await db.promise().query(
                `SELECT jo.id, p.name as position_name FROM job_openings jo
                 LEFT JOIN positions p ON jo.position_id = p.id
                 WHERE jo.id = ?`,
                [jobId]
            );
            
            const candidateName = generateSafeFolderName(candidate[0].name);
            const positionName = job && job.length > 0 ? job[0].position_name : "lamaran";
            const appFolderName = getApplicationFolderName(positionName, new Date());
            
            const targetDir = path.join(
                __dirname,
                "../uploads/candidate_documents",
                candidateName,
                appFolderName
            );
            
            fs.mkdirSync(targetDir, { recursive: true });
            req.candidatePath = `${candidateName}/${appFolderName}`;
            cb(null, targetDir);
        } catch (error) {
            cb(error);
        }
    },
    filename: (req, file, cb) => {
        const uniqueSuffix = `${Date.now()}-${Math.round(Math.random() * 1e9)}`;
        const ext = path.extname(file.originalname);
        cb(null, `${file.fieldname}-${uniqueSuffix}${ext}`);
    },
});

const candidateFileFilter = (req, file, cb) => {
    // Izinkan berbagai format file
    const allowed = [
        "image/jpeg", "image/png", "image/jpg",
        "application/pdf",
        "application/msword",
        "application/vnd.openxmlformats-officedocument.wordprocessingml.document",
        "application/zip",
        "application/x-zip-compressed"
    ];
    if (allowed.includes(file.mimetype)) return cb(null, true);
    return cb(new Error("File type not allowed"));
};

const uploadProfilePhoto = multer({
    storage: profilePhotoStorage,
    fileFilter: candidateFileFilter,
});

const uploadApplicationDocs = multer({
    storage: applicationDocsStorage,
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
// ============================
// UPDATE CANDIDATE PROFILE - Full profile dengan semua fields
// ============================
router.put(
    "/profile",
    verifyToken,
    verifyRole(["kandidat"]),
    async (req, res) => {
        try {
            const {
                name,
                email,
                phone,
                gender,
                birth_place,
                date_of_birth,
                marital_status,
                nationality,
                address,
                nik,
                npwp,
                education_level,
                university,
                major,
                graduation_year,
                linkedin,
                portfolio,
                expected_salary,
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

            // Update candidate profile
            await db.promise().query(
                `UPDATE candidates SET
                    name = COALESCE(?, name),
                    email = COALESCE(?, email),
                    phone = COALESCE(?, phone),
                    gender = COALESCE(?, gender),
                    birth_place = COALESCE(?, birth_place),
                    date_of_birth = COALESCE(?, date_of_birth),
                    marital_status = COALESCE(?, marital_status),
                    nationality = COALESCE(?, nationality),
                    address = COALESCE(?, address),
                    nik = COALESCE(?, nik),
                    npwp = COALESCE(?, npwp),
                    education_level = COALESCE(?, education_level),
                    university = COALESCE(?, university),
                    major = COALESCE(?, major),
                    graduation_year = COALESCE(?, graduation_year),
                    linkedin = COALESCE(?, linkedin),
                    portfolio = COALESCE(?, portfolio),
                    expected_salary = COALESCE(?, expected_salary),
                    updated_at = NOW()
                WHERE id = ?`,
                [
                    name, email, phone, gender, birth_place, date_of_birth,
                    marital_status, nationality, address, nik, npwp,
                    education_level, university, major, graduation_year,
                    linkedin, portfolio, expected_salary, candidateId
                ]
            );

            // If name was updated, migrate candidate folder if needed
            if (name) {
                try {
                    await migrateCandidateFolderIfNeeded(req.user.id, name);
                } catch (migrationError) {
                    // Log migration error but don't fail the profile update
                    console.error("Folder migration error:", migrationError);
                }
            }

            res.json({ message: "Profile updated successfully" });
        } catch (error) {
            console.error(error);
            res.status(500).json({ message: "Server error" });
        }
    }
);

// ============================
// UPLOAD PROFILE PHOTO
// ============================
router.post(
    "/upload-photo",
    verifyToken,
    verifyRole(["kandidat"]),
    uploadProfilePhoto.single("photo"),
    async (req, res) => {
        try {
            if (!req.file) {
                return res.status(400).json({ message: "No file uploaded" });
            }

            // Get candidate by user_id
            const [candidate] = await db.promise().query(
                "SELECT id, user_id FROM candidates WHERE user_id = ?",
                [req.user.id]
            );

            if (candidate.length === 0) {
                return res.status(404).json({ message: "Candidate profile not found" });
            }

            const candidateId = candidate[0].id;
            const photoPath = `uploads/candidate_documents/${req.candidatePath}/${req.file.filename}`;

            // Update user photo field
            await db.promise().query(
                "UPDATE users SET photo = ? WHERE id = ?",
                [photoPath, req.user.id]
            );

            res.json({
                message: "Profile photo uploaded successfully",
                photo: photoPath,
                filename: req.file.filename
            });
        } catch (error) {
            console.error(error);
            res.status(500).json({ message: "Server error" });
        }
    }
);

// ============================
// APPLY TO JOB (Candidate) - With file uploads
// ============================
router.post(
    "/apply",
    verifyToken,
    verifyRole(["kandidat"]),
    uploadApplicationDocs.fields([
        { name: "cv_file", maxCount: 1 },
        { name: "ktp_file", maxCount: 1 },
        { name: "photo_file", maxCount: 1 },
        { name: "ijazah_file", maxCount: 1 },
        { name: "transcript_file", maxCount: 1 },
        { name: "certificate_file", maxCount: 1 },
        { name: "experience_letter_file", maxCount: 1 },
        { name: "reference_letter_file", maxCount: 1 },
        { name: "skck_file", maxCount: 1 },
        { name: "portfolio_file", maxCount: 1 },
        { name: "github_link", maxCount: 1 },
        { name: "design_link", maxCount: 1 },
        { name: "youtube_link", maxCount: 1 },
        { name: "marketing_portfolio_link", maxCount: 1 },
        { name: "campaign_link", maxCount: 1 },
    ]),
    async (req, res) => {
        try {
            const { job_opening_id, cover_letter } = req.body;

            if (!job_opening_id) {
                return res.status(400).json({ message: "job_opening_id is required" });
            }

            // Get candidate by user_id
            const [candidate] = await db.promise().query(
                "SELECT id FROM candidates WHERE user_id = ?",
                [req.user.id]
            );

            if (candidate.length === 0) {
                return res.status(404).json({ message: "Candidate profile not found" });
            }

            const candidateId = candidate[0].id;

            // Check if job opening exists and is open + get position details
            const [job] = await db.promise().query(
                `SELECT jo.*, p.name as position_name FROM job_openings jo
                 LEFT JOIN positions p ON jo.position_id = p.id
                 WHERE jo.id = ? AND jo.status = 'open'`,
                [job_opening_id]
            );

            if (job.length === 0) {
                return res.status(404).json({ message: "Job opening not found or closed" });
            }

            const jobData = job[0];

            // Check deadline
            if (jobData.deadline && new Date(jobData.deadline) < new Date()) {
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

            // Get required documents untuk posisi ini
            const documentRequirements = getRequiredDocuments(jobData.position_name);
            
            // Helper function to build file path
            const buildFilePath = (fieldName) => {
                if (req.files && req.files[fieldName]) {
                    return `uploads/candidate_documents/${req.candidatePath}/${req.files[fieldName][0].filename}`;
                }
                return null;
            };
            
            // Validate uploaded documents
            const uploadedFiles = {};
            const filePaths = {};
            
            // Build paths untuk semua file fields (dokumen yang di-upload)
            const fileFields = [
                'cv_file', 'ktp_file', 'photo_file', 'ijazah_file', 'transcript_file',
                'certificate_file', 'experience_letter_file', 'reference_letter_file', 'skck_file',
                'portfolio_file'
            ];
            
            fileFields.forEach(field => {
                const filePath = buildFilePath(field);
                if (filePath) {
                    uploadedFiles[field] = filePath;
                    filePaths[field] = filePath;
                }
            });
            
            // Handle URL fields
            const urlFields = ['github_link', 'design_link', 'youtube_link', 'marketing_portfolio_link', 'campaign_link'];
            urlFields.forEach(field => {
                if (req.body[field]) {
                    uploadedFiles[field] = req.body[field];
                    filePaths[field] = req.body[field];
                }
            });

            // Validation
            const validation = validateDocuments(jobData.position_name, uploadedFiles);
            
            if (!validation.isValid) {
                // Return error dengan informasi dokumen yang diperlukan
                return res.status(400).json({
                    message: "Missing required documents",
                    missingDocuments: validation.missingDocuments.map(docType => ({
                        fieldName: docType,
                        label: DOCUMENT_FIELD_METADATA[docType]?.label || docType,
                        description: DOCUMENT_FIELD_METADATA[docType]?.description || ""
                    })),
                    requiredCount: validation.requiredCount,
                    uploadedCount: validation.uploadedCount
                });
            }

            const [result] = await db.promise().query(
                `INSERT INTO applications (
                    job_opening_id, candidate_id, cover_letter,
                    cv_file, ktp_file, photo_file, ijazah_file, transcript_file,
                    certificate_file, experience_letter_file, reference_letter_file, skck_file,
                    portfolio_file, github_link, design_link, youtube_link,
                    marketing_portfolio_link, campaign_link,
                    status, documents_uploaded_at, submitted_at
                ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 'submitted', NOW(), NOW())`,
                [
                    job_opening_id, candidateId, cover_letter || '',
                    filePaths.cv_file || null,
                    filePaths.ktp_file || null,
                    filePaths.photo_file || null,
                    filePaths.ijazah_file || null,
                    filePaths.transcript_file || null,
                    filePaths.certificate_file || null,
                    filePaths.experience_letter_file || null,
                    filePaths.reference_letter_file || null,
                    filePaths.skck_file || null,
                    filePaths.portfolio_file || null,
                    filePaths.github_link || null,
                    filePaths.design_link || null,
                    filePaths.youtube_link || null,
                    filePaths.marketing_portfolio_link || null,
                    filePaths.campaign_link || null
                ]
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
    }
);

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
                   d.name AS department_name,
                   i.id AS interview_id,
                   i.interview_type,
                   i.scheduled_date,
                   i.meeting_link,
                   i.location AS interview_location,
                   i.result,
                   i.status AS interview_status
            FROM applications a
            JOIN job_openings jo ON a.job_opening_id = jo.id
            JOIN positions p ON jo.position_id = p.id
            JOIN departments d ON p.department_id = d.id
            LEFT JOIN interviews i ON a.id = i.application_id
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
