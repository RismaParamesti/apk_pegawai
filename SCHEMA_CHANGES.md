# Database Schema Update - Multi-Role Auth System

## Overview
Sistem autentikasi telah diperbarui untuk mendukung struktur database dengan multiple roles per user.

## Database Structure

### Tabel `users`
- `id` (INT, PK, Auto-increment)
- `name` (VARCHAR 100, NOT NULL)
- `email` (VARCHAR 100, UNIQUE, NOT NULL)
- `username` (VARCHAR 50, UNIQUE, NOT NULL)
- `password` (VARCHAR 255, NOT NULL - hashed)
- `phone` (VARCHAR 20, NULL)
- `photo` (VARCHAR 255, NULL)
- `status` (ENUM: 'active', 'inactive', 'pending', default: 'active')
- `created_at` (TIMESTAMP, auto)
- `updated_at` (TIMESTAMP, auto)

### Tabel `roles`
- `id` (INT, PK, Auto-increment)
- `name` (VARCHAR 50, UNIQUE, NOT NULL)
- `description` (VARCHAR 255, NULL)
- `created_at` (TIMESTAMP, auto)

**Default Roles:**
- admin
- atasan
- pegawai
- hr
- finance
- kandidat

### Tabel `user_roles` (Many-to-Many Junction)
- `id` (INT, PK, Auto-increment)
- `user_id` (INT, FK → users.id, ON DELETE CASCADE)
- `role_id` (INT, FK → roles.id, ON DELETE CASCADE)
- `created_at` (TIMESTAMP, auto)
- UNIQUE KEY: (user_id, role_id)

## API Changes

### Register Staff
**POST** `/register/staff`

**Request Body:**
```json
{
  "name": "John Doe",
  "email": "john@example.com",
  "username": "johndoe",
  "password": "securePassword123",
  "phone": "08123456789",
  "photo": "photo_url.jpg",
  "status": "active",
  "roles": ["pegawai", "atasan"]
}
```

**Response:**
```json
{
  "message": "User registered successfully",
  "token": "jwt_token_here",
  "user_id": 1
}
```

### Register Candidate
**POST** `/register/candidate`

**Request Body:**
```json
{
  "name": "Jane Smith",
  "email": "jane@example.com",
  "username": "janesmith",
  "password": "securePassword123",
  "phone": "08987654321",
  "photo": "photo_url.jpg"
}
```

**Response:**
```json
{
  "message": "Candidate registered successfully",
  "token": "jwt_token_here",
  "user_id": 2
}
```

> Note: Kandidat akan otomatis mendapat role 'kandidat' dan status 'pending'

### Login
**POST** `/login`

**Request Body:**
```json
{
  "email": "john@example.com",
  "password": "securePassword123"
}
```

**Response:**
```json
{
  "token": "jwt_token_here",
  "roles": ["pegawai", "atasan"],
  "name": "John Doe",
  "email": "john@example.com",
  "username": "johndoe",
  "user_id": 1,
  "phone": "08123456789",
  "photo": "photo_url.jpg",
  "status": "active"
}
```

## Middleware Updates

### verifyRole
Middleware baru untuk verifikasi peran:

```javascript
const { verifyToken, verifyRole } = require("../middleware/authMiddleware");

// Gunakan untuk melindungi route yang memerlukan role tertentu
router.post("/admin-only", verifyToken, verifyRole(["admin"]), (req, res) => {
  // Handle admin-only endpoint
});

// Untuk multiple roles
router.get("/staff-area", verifyToken, verifyRole(["pegawai", "atasan", "admin"]), (req, res) => {
  // Handle endpoint accessible by staff
});
```

## JWT Token Structure

Token sekarang membawa informasi roles dalam bentuk array:

```javascript
{
  id: 1,
  roles: ["pegawai", "atasan"],
  iat: 1234567890,
  exp: 1234571490
}
```

## Setup Instructions

1. **Import SQL Migration:**
   ```sql
   source database/migration.sql;
   ```

2. **Update `.env` file (if needed):**
   ```
   DB_HOST=localhost
   DB_USER=root
   DB_PASSWORD=password
   DB_NAME=apk_pegawai
   JWT_SECRET=your_secret_key
   ```

3. **Test Endpoints:**
   - Register staff dengan multiple roles
   - Register candidate (akan otomatis jadi pending + role kandidat)
   - Login dan verify token mengandung semua roles

## Notes

- Password di-hash menggunakan bcryptjs dengan salt rounds 10
- Email dan username harus unik
- Candidate status default adalah 'pending' sampai di-approve admin
- Staff status default adalah 'active'
- Setiap user bisa memiliki multiple roles
- Token JWT berlaku 1 jam
- Endpoint register staff memerlukan autentikasi dengan role admin

## Role Normalization

- Hierarchical roles (admin, atasan, hr, finance) otomatis mencakup role `pegawai`.
- Saat register staff, sistem akan menambahkan `pegawai` jika salah satu hierarchical role dipilih.
- Saat login, roles pada token juga dinormalisasi sehingga `pegawai` selalu hadir untuk hierarchical roles.

### Backfill Existing Data
Untuk data user lama yang sudah memiliki salah satu hierarchical roles namun belum memiliki `pegawai`, jalankan patch SQL berikut:

```sql
-- Run this once to backfill 'pegawai' role for existing users
source backend/database/patch_add_pegawai.sql;
```

Patch akan menambahkan entri `user_roles` untuk `pegawai` hanya jika belum ada.
