// Import library yang dibutuhkan
const express = require("express");
const router = express.Router();
const bcrypt = require("bcryptjs"); // keamanan bash
const jwt = require("jsonwebtoken"); // token
const db = require("../config/db"); // config database
require("dotenv").config(); // Load variabel lingkungan dari .env
const tokenBlacklist = require("../middleware/tokenBlacklist");
const { verifyToken, verifyRole } = require("../middleware/authMiddleware");
const {
    logActivity,
    getIpAddress,
    getUserAgent,
} = require("../middleware/activityLogger");

// ============================
// REGISTER STAFF (admin only)
// ============================
// Hanya admin yang boleh membuat akun pegawai
router.post(
    "/register/staff",
    verifyToken,
    verifyRole(["admin"]),
    async (req, res) => {
        // Ambil data dari body request (user + employee data)
        const {
            name,
            email,
            username,
            password,
            roles,
            phone,
            photo,
            status,
            // Employee data
            full_name,
            gender,
            birth_place,
            date_of_birth,
            marital_status,
            nationality,
            address,
            phone: emp_phone,
            email: emp_email,
            nik,
            npwp,
            bank_account,
            account_holder_name,
            bank_name,
            bpjs_number,
            position_id,
            join_date,
            basic_salary,
            employment_status,
        } = req.body;

        // Validasi input dasar untuk user
        if (
            !name ||
            !email ||
            !username ||
            !password ||
            !roles ||
            !Array.isArray(roles) ||
            roles.length === 0
        ) {
            return res.status(400).json({
                message:
                    "Name, email, username, password, and roles (array) are required",
            });
        }

        // Validasi input untuk employee
        if (!position_id || !join_date) {
            return res.status(400).json({
                message:
                    "position_id and join_date are required for employee data",
            });
        }

        // Validasi role hanya untuk role pegawai (bukan kandidat)
        const validRoles = ["admin", "atasan", "pegawai", "hr", "finance"];
        if (!roles.every((r) => validRoles.includes(r))) {
            return res.status(400).json({ message: "Invalid role" });
        }

        // Normalisasi peran: semua role (admin, atasan, hr, finance) harus juga memiliki 'pegawai'
        const hierarchicalRoles = ["admin", "atasan", "hr", "finance"];
        const normalizedRolesSet = new Set(roles);
        const hasHierarchyRole = Array.from(normalizedRolesSet).some((r) =>
            hierarchicalRoles.includes(r),
        );
        if (hasHierarchyRole) {
            normalizedRolesSet.add("pegawai");
        }
        const finalRoles = Array.from(normalizedRolesSet);

        try {
            // Cek apakah email sudah terdaftar
            const [existingUser] = await db
                .promise()
                .query("SELECT * FROM users WHERE email = ?", [email]);

            if (existingUser.length > 0) {
                return res
                    .status(409)
                    .json({ message: "Email already registered" });
            }

            // Cek apakah username sudah terdaftar
            const [existingUsername] = await db
                .promise()
                .query("SELECT * FROM users WHERE username = ?", [username]);

            if (existingUsername.length > 0) {
                return res
                    .status(409)
                    .json({ message: "Username already registered" });
            }

            // Validasi position_id exists
            const [positionCheck] = await db
                .promise()
                .query("SELECT id, base_salary FROM positions WHERE id = ?", [
                    position_id,
                ]);

            if (positionCheck.length === 0) {
                return res.status(400).json({ message: "Invalid position_id" });
            }

            // Gunakan base_salary dari position jika basic_salary tidak diberikan
            const finalBasicSalary =
                basic_salary || positionCheck[0].base_salary;

            // Generate employee_code otomatis (format: EMP001, EMP002, dst)
            const [lastEmployee] = await db
                .promise()
                .query(
                    "SELECT employee_code FROM employees ORDER BY id DESC LIMIT 1",
                );

            let newEmployeeCode = "EMP001";
            if (lastEmployee.length > 0 && lastEmployee[0].employee_code) {
                const lastCode = lastEmployee[0].employee_code;
                const numPart = parseInt(lastCode.replace("EMP", "")) || 0;
                newEmployeeCode = `EMP${String(numPart + 1).padStart(3, "0")}`;
            }

            // Enkripsi password
            const hashedPassword = await bcrypt.hash(password, 10);

            // Query untuk insert user baru
            const userSql = `
      INSERT INTO users (
        name, email, username, password, phone, photo, status, created_at, updated_at
      ) VALUES (?, ?, ?, ?, ?, ?, ?, NOW(), NOW())
    `;

            const userValues = [
                name,
                email,
                username,
                hashedPassword,
                phone || null,
                photo || null,
                status || "active",
            ];

            // Simpan user ke database
            const [userResult] = await db.promise().query(userSql, userValues);
            const userId = userResult.insertId;

            // Simpan roles ke tabel user_roles (sudah dinormalisasi)
            for (const role of finalRoles) {
                const [roleData] = await db
                    .promise()
                    .query("SELECT id FROM roles WHERE name = ?", [role]);

                if (roleData.length > 0) {
                    const roleId = roleData[0].id;
                    await db
                        .promise()
                        .query(
                            "INSERT INTO user_roles (user_id, role_id) VALUES (?, ?)",
                            [userId, roleId],
                        );
                }
            }

            // Simpan employee ke database
            const employeeSql = `
      INSERT INTO employees (
        user_id, employee_code, full_name, gender, birth_place, date_of_birth, 
        marital_status, nationality, address, phone, email, 
        nik, npwp, bank_account, account_holder_name, bank_name, bpjs_number,
        position_id, join_date, basic_salary, employment_status, working_hours_id, 
        created_at, updated_at
      ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, NOW(), NOW())
    `;

            const employeeValues = [
                userId,
                newEmployeeCode,
                full_name || name,
                gender || null,
                birth_place || null,
                date_of_birth || null,
                marital_status || null,
                nationality || "Indonesian",
                address || null,
                emp_phone || phone || null,
                emp_email || email || null,
                nik || null,
                npwp || null,
                bank_account || null,
                account_holder_name || null,
                bank_name || null,
                bpjs_number || null,
                position_id,
                join_date,
                finalBasicSalary,
                employment_status || "permanent",
                1, // Default working_hours_id (shift standard 08:00-16:00)
            ];

            const [employeeResult] = await db
                .promise()
                .query(employeeSql, employeeValues);
            const employeeId = employeeResult.insertId;

            // Generate JWT token dengan roles final
            const token = jwt.sign(
                { id: userId, roles: finalRoles },
                process.env.JWT_SECRET,
                {
                    expiresIn: "1h",
                },
            );

            // Log successful staff registration
            await logActivity({
                userId: req.user.id,
                username: req.user.username,
                role: req.user.role,
                action: "CREATE",
                module: "auth",
                description: `Created new staff account: ${full_name || name} (${username})`,
                newValues: {
                    username: username,
                    email: email,
                    full_name: full_name || name,
                    position_id: position_id,
                    employment_status: employment_status || "permanent",
                    roles: finalRoles,
                },
                ipAddress: getIpAddress(req),
                userAgent: getUserAgent(req),
            });

            // Kirim response sukses dengan data lengkap
            res.status(201).json({
                message: "Staff registered successfully",
                token,
                user_id: userId,
                employee_id: employeeId,
                employee_code: newEmployeeCode,
            });
        } catch (error) {
            console.error(error);
            // Log failed staff registration
            await logActivity({
                userId: req.user.id,
                username: req.user.username,
                role: req.user.role,
                action: "CREATE",
                module: "auth",
                description: `Failed to create new staff account`,
                newValues: req.body,
                ipAddress: getIpAddress(req),
                userAgent: getUserAgent(req),
                status: "failed",
                errorMessage: error.message,
            });
            res.status(500).json({ message: "Server error" });
        }
    },
);

// ============================
// REGISTER KANDIDAT (self-service)
// ============================
router.post("/register/candidate", async (req, res) => {
    const { name, email, username, password, phone, photo } = req.body;

    if (!name || !email || !username || !password) {
        return res.status(400).json({
            message: "Name, email, username, and password are required",
        });
    }

    try {
        const [existingUser] = await db
            .promise()
            .query("SELECT * FROM users WHERE email = ?", [email]);

        if (existingUser.length > 0) {
            return res
                .status(409)
                .json({ message: "Email already registered" });
        }

        // Cek apakah username sudah terdaftar
        const [existingUsername] = await db
            .promise()
            .query("SELECT * FROM users WHERE username = ?", [username]);

        if (existingUsername.length > 0) {
            return res
                .status(409)
                .json({ message: "Username already registered" });
        }

        const hashedPassword = await bcrypt.hash(password, 10);

        const userSql = `
      INSERT INTO users (
        name, email, username, password, phone, photo, status, created_at, updated_at
      ) VALUES (?, ?, ?, ?, ?, ?, ?, NOW(), NOW())
    `;

        const userValues = [
            name,
            email,
            username,
            hashedPassword,
            phone || null,
            photo || null,
            "pending",
        ];

        const [userResult] = await db.promise().query(userSql, userValues);
        const userId = userResult.insertId;

        // Assign kandidat role
        const [roleData] = await db
            .promise()
            .query("SELECT id FROM roles WHERE name = ?", ["kandidat"]);

        if (roleData.length > 0) {
            const roleId = roleData[0].id;
            await db
                .promise()
                .query(
                    "INSERT INTO user_roles (user_id, role_id) VALUES (?, ?)",
                    [userId, roleId],
                );
        }

        // Create candidate profile linked to user
        await db.promise().query(
            `INSERT INTO candidates (user_id, name, email, phone, status, created_at) 
             VALUES (?, ?, ?, ?, 'registered', NOW())`,
            [userId, name, email, phone || null],
        );

        const token = jwt.sign(
            { id: userId, roles: ["kandidat"] },
            process.env.JWT_SECRET,
            { expiresIn: "1h" },
        );

        res.status(201).json({
            message: "Candidate registered successfully",
            token,
            user_id: userId,
        });
    } catch (error) {
        console.error(error);
        res.status(500).json({ message: "Server error" });
    }
});

// ============================
// LOGIN
// ============================
router.post("/login", async (req, res) => {
    const { email, password } = req.body;

    if (!email || !password) {
        return res
            .status(400)
            .json({ message: "Email and password are required" });
    }

    try {
        // Cek user berdasarkan email
        const [userResults] = await db
            .promise()
            .query("SELECT * FROM users WHERE email = ?", [email]);

        // Jika user tidak ditemukan
        if (userResults.length === 0) {
            // Log failed login attempt
            await logActivity({
                userId: 0,
                username: email,
                role: "unknown",
                action: "LOGIN",
                module: "auth",
                description: `Failed login attempt - user not found`,
                ipAddress: getIpAddress(req),
                userAgent: getUserAgent(req),
                status: "failed",
                errorMessage: "User not found",
            });
            return res.status(404).json({ message: "User not found" });
        }

        const user = userResults[0];

        // Bandingkan password input dengan password hash di database
        const match = await bcrypt.compare(password, user.password);

        if (!match) {
            // Log failed login attempt - wrong password
            await logActivity({
                userId: user.id,
                username: user.username,
                role: "unknown",
                action: "LOGIN",
                module: "auth",
                description: `Failed login attempt - invalid password`,
                ipAddress: getIpAddress(req),
                userAgent: getUserAgent(req),
                status: "failed",
                errorMessage: "Invalid password",
            });
            return res.status(401).json({ message: "Invalid password" });
        }

        // Ambil roles dari tabel user_roles
        const [userRolesResults] = await db.promise().query(
            `SELECT r.name FROM roles r 
                 JOIN user_roles ur ON r.id = ur.role_id 
                 WHERE ur.user_id = ?`,
            [user.id],
        );

        let roles = userRolesResults.map((row) => row.name);

        // Normalisasi peran saat login: pastikan 'pegawai' selalu ada
        const hierarchicalRoles = ["admin", "atasan", "hr", "finance"];
        const normalizedRolesSet = new Set(roles);
        const hasHierarchyRole = Array.from(normalizedRolesSet).some((r) =>
            hierarchicalRoles.includes(r),
        );
        if (hasHierarchyRole) {
            normalizedRolesSet.add("pegawai");
        }
        const finalRoles = Array.from(normalizedRolesSet);

        // Buat token JWT
        const token = jwt.sign(
            { id: user.id, roles: finalRoles },
            process.env.JWT_SECRET,
            {
                expiresIn: "1h",
            },
        );

        // Log successful login
        await logActivity({
            userId: user.id,
            username: user.username,
            role: finalRoles[0] || "pegawai",
            action: "LOGIN",
            module: "auth",
            description: `Successful login`,
            ipAddress: getIpAddress(req),
            userAgent: getUserAgent(req),
            status: "success",
        });

        // Kirim data user beserta token
        res.json({
            token,
            roles: finalRoles,
            name: user.name,
            email: user.email,
            username: user.username,
            user_id: user.id,
            phone: user.phone,
            photo: user.photo,
            status: user.status,
        });
    } catch (error) {
        console.error(error);
        // Log login error
        await logActivity({
            userId: 0,
            username: req.body.email || "unknown",
            role: "unknown",
            action: "LOGIN",
            module: "auth",
            description: `Login error`,
            ipAddress: getIpAddress(req),
            userAgent: getUserAgent(req),
            status: "failed",
            errorMessage: error.message,
        });
        res.status(500).json({ message: "Server error" });
    }
});

// ============================
// LOGOUT
// ============================
router.post("/logout", verifyToken, async (req, res) => {
    const token = req.headers["authorization"]?.split(" ")[1];
    if (!token) {
        return res.status(400).json({ message: "No token provided" });
    }

    try {
        // Log logout
        await logActivity({
            userId: req.user.id,
            username: req.user.username || "unknown",
            role: req.user.roles?.[0] || "unknown",
            action: "LOGOUT",
            module: "auth",
            description: `User logged out`,
            ipAddress: getIpAddress(req),
            userAgent: getUserAgent(req),
        });

        tokenBlacklist.push(token); // Tambahkan token ke blacklist
        res.json({ message: "Logged out successfully" });
    } catch (error) {
        console.error(error);
        res.status(500).json({ message: "Error during logout" });
    }
});

// ============================
// ADMIN RESET PASSWORD (jika pegawai lupa password)
// ============================
router.put(
    "/reset-password/:userId",
    verifyToken,
    verifyRole(["admin"]),
    async (req, res) => {
        const { userId } = req.params;
        const { newPassword } = req.body;

        if (!newPassword) {
            return res
                .status(400)
                .json({ message: "New password is required" });
        }

        if (newPassword.length < 6) {
            return res.status(400).json({
                message: "Password must be at least 6 characters",
            });
        }

        try {
            // Cek apakah user exists
            const [userCheck] = await db
                .promise()
                .query("SELECT id, name FROM users WHERE id = ?", [userId]);

            if (userCheck.length === 0) {
                return res.status(404).json({ message: "User not found" });
            }

            // Hash password baru
            const hashedPassword = await bcrypt.hash(newPassword, 10);

            // Update password (admin tidak perlu tahu password lama)
            await db
                .promise()
                .query(
                    "UPDATE users SET password = ?, updated_at = NOW() WHERE id = ?",
                    [hashedPassword, userId],
                );

            res.json({
                message: "Password reset successfully",
                user: userCheck[0].name,
            });
        } catch (error) {
            console.error(error);
            res.status(500).json({ message: "Server error" });
        }
    },
);

module.exports = router;
