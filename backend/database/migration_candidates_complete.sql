-- ============================================================
-- MIGRATION: Update candidates table for complete recruitment data
-- Date: January 15, 2026
-- ============================================================

ALTER TABLE `candidates`
  ADD COLUMN `gender` ENUM('male','female','other') DEFAULT NULL AFTER `phone`,
  ADD COLUMN `birth_place` VARCHAR(100) DEFAULT NULL AFTER `gender`,
  ADD COLUMN `date_of_birth` DATE DEFAULT NULL AFTER `birth_place`,
  ADD COLUMN `marital_status` ENUM('single','married','divorced','widowed') DEFAULT NULL AFTER `date_of_birth`,
  ADD COLUMN `nationality` VARCHAR(100) DEFAULT 'Indonesian' AFTER `marital_status`,
  ADD COLUMN `address` TEXT DEFAULT NULL AFTER `nationality`,
  ADD COLUMN `nik` VARCHAR(20) UNIQUE DEFAULT NULL AFTER `address`,
  ADD COLUMN `npwp` VARCHAR(20) DEFAULT NULL AFTER `nik`,
  ADD COLUMN `bank_account` VARCHAR(30) DEFAULT NULL AFTER `npwp`,
  ADD COLUMN `account_holder_name` VARCHAR(150) DEFAULT NULL AFTER `bank_account`,
  ADD COLUMN `bank_name` VARCHAR(100) DEFAULT NULL AFTER `account_holder_name`,
  ADD COLUMN `bpjs_number` VARCHAR(20) DEFAULT NULL AFTER `bank_name`,
  ADD COLUMN `ktp_document` VARCHAR(255) DEFAULT NULL AFTER `resume`,
  ADD COLUMN `diploma_document` VARCHAR(255) DEFAULT NULL AFTER `ktp_document`,
  ADD COLUMN `expected_salary` DECIMAL(12,2) DEFAULT NULL AFTER `position_applied`,
  ADD COLUMN `interviewed_by` INT(11) DEFAULT NULL AFTER `status`,
  ADD COLUMN `interview_date` DATETIME DEFAULT NULL AFTER `interviewed_by`,
  ADD COLUMN `interview_notes` TEXT DEFAULT NULL AFTER `interview_date`,
  ADD COLUMN `updated_at` DATETIME DEFAULT current_timestamp() ON UPDATE current_timestamp() AFTER `created_at`,
  MODIFY `email` VARCHAR(100) UNIQUE NOT NULL,
  MODIFY `name` VARCHAR(100) NOT NULL,
  MODIFY `status` ENUM('applied','interview','accepted','rejected') DEFAULT 'applied',
  ADD INDEX idx_nik (nik),
  ADD INDEX idx_status (status),
  ADD KEY interviewed_by (interviewed_by);
