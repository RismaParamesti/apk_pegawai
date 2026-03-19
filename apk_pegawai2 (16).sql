-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 19, 2026 at 08:47 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `apk_pegawai2`
--

-- --------------------------------------------------------

--
-- Table structure for table `activity_logs`
--

CREATE TABLE `activity_logs` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `username` varchar(100) NOT NULL,
  `role` varchar(50) NOT NULL,
  `action` varchar(100) NOT NULL,
  `module` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `old_values` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`old_values`)),
  `new_values` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`new_values`)),
  `ip_address` varchar(50) DEFAULT NULL,
  `user_agent` varchar(255) DEFAULT NULL,
  `status` varchar(20) DEFAULT 'success',
  `error_message` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `activity_logs`
--

INSERT INTO `activity_logs` (`id`, `user_id`, `username`, `role`, `action`, `module`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `status`, `error_message`, `created_at`, `updated_at`) VALUES
(1, 4, 'admin1', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', 'success', NULL, '2026-02-18 15:12:45', '2026-02-18 15:12:45'),
(2, 4, 'admin1', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', 'success', NULL, '2026-02-20 06:54:13', '2026-02-20 06:54:13'),
(3, 4, 'admin1', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', 'success', NULL, '2026-02-20 08:45:30', '2026-02-20 08:45:30'),
(4, 4, 'admin', 'admin', 'UPDATE', 'users', 'Updated user ID: 3', NULL, '{\"roles\":[\"hr\",\"finance\"],\"status\":\"active\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', 'success', NULL, '2026-02-20 08:45:58', '2026-02-20 08:45:58'),
(5, 4, 'admin', 'admin', 'UPDATE', 'users', 'Updated user ID: 3', NULL, '{\"roles\":[\"hr\",\"pegawai\"],\"status\":\"active\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', 'success', NULL, '2026-02-20 08:47:15', '2026-02-20 08:47:15'),
(6, 4, 'admin1', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', 'success', NULL, '2026-02-20 08:48:58', '2026-02-20 08:48:58'),
(7, 4, 'unknown', 'admin', 'LOGOUT', 'auth', 'User logged out', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', 'success', NULL, '2026-02-20 08:59:36', '2026-02-20 08:59:36'),
(8, 4, 'admin1', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', 'success', NULL, '2026-02-20 09:00:15', '2026-02-20 09:00:15'),
(9, 4, 'unknown', 'admin', 'LOGOUT', 'auth', 'User logged out', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', 'success', NULL, '2026-02-20 09:21:41', '2026-02-20 09:21:41'),
(10, 5, 'shafira', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', 'success', NULL, '2026-02-20 09:21:48', '2026-02-20 09:21:48'),
(11, 5, 'shafira', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', 'success', NULL, '2026-02-20 09:24:07', '2026-02-20 09:24:07'),
(12, 4, 'admin1', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', 'success', NULL, '2026-02-20 09:25:15', '2026-02-20 09:25:15'),
(13, 4, 'admin', 'admin', 'UPDATE', 'users', 'Updated user ID: 5', NULL, '{\"roles\":[\"pegawai\"],\"status\":\"active\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', 'success', NULL, '2026-02-20 09:25:29', '2026-02-20 09:25:29'),
(14, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', 'success', NULL, '2026-02-20 09:26:24', '2026-02-20 09:26:24'),
(15, 4, 'admin1', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-20 14:19:26', '2026-02-20 14:19:26'),
(16, 4, 'admin', 'admin', 'UPDATE', 'users', 'Updated user ID: 4', NULL, '{\"roles\":[\"admin\",\"pegawai\",\"hr\",\"finance\",\"atasan\"],\"status\":\"active\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-20 14:19:41', '2026-02-20 14:19:41'),
(17, 4, 'admin1', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-20 14:20:41', '2026-02-20 14:20:41'),
(18, 4, 'admin1', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-20 14:23:50', '2026-02-20 14:23:50'),
(19, 4, 'admin', 'admin', 'DELETE', 'users', 'Deleted user ID: 6', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-20 14:23:58', '2026-02-20 14:23:58'),
(20, 4, 'admin', 'admin', 'UPDATE', 'users', 'Updated user ID: 2', NULL, '{\"roles\":[\"pegawai\"],\"status\":\"inactive\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-20 14:24:55', '2026-02-20 14:24:55'),
(21, 4, 'admin', 'admin', 'UPDATE', 'users', 'Updated user ID: 4', NULL, '{\"roles\":[\"admin\",\"hr\",\"pegawai\"],\"status\":\"active\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-20 14:25:53', '2026-02-20 14:25:53'),
(22, 4, 'unknown', 'admin', 'LOGOUT', 'auth', 'User logged out', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-20 14:26:22', '2026-02-20 14:26:22'),
(23, 4, 'admin1', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-20 14:26:32', '2026-02-20 14:26:32'),
(24, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-20 15:33:48', '2026-02-20 15:33:48'),
(25, 5, 'unknown', 'pegawai', 'LOGOUT', 'auth', 'User logged out', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-20 15:41:18', '2026-02-20 15:41:18'),
(26, 4, 'admin1', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-20 15:41:28', '2026-02-20 15:41:28'),
(27, 4, 'unknown', 'admin', 'LOGOUT', 'auth', 'User logged out', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-20 15:49:07', '2026-02-20 15:49:07'),
(28, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-20 15:49:16', '2026-02-20 15:49:16'),
(29, 5, 'unknown', 'pegawai', 'LOGOUT', 'auth', 'User logged out', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-20 15:49:26', '2026-02-20 15:49:26'),
(30, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-20 16:37:42', '2026-02-20 16:37:42'),
(31, 5, 'unknown', 'pegawai', 'LOGOUT', 'auth', 'User logged out', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-20 16:46:43', '2026-02-20 16:46:43'),
(32, 4, 'admin1', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-20 16:46:55', '2026-02-20 16:46:55'),
(33, 4, 'unknown', 'admin', 'LOGOUT', 'auth', 'User logged out', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-20 16:47:23', '2026-02-20 16:47:23'),
(34, 4, 'admin1', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-21 07:09:25', '2026-02-21 07:09:25'),
(35, 4, 'unknown', 'admin', 'LOGOUT', 'auth', 'User logged out', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-21 07:09:46', '2026-02-21 07:09:46'),
(36, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-21 07:09:57', '2026-02-21 07:09:57'),
(37, 5, 'unknown', 'pegawai', 'LOGOUT', 'auth', 'User logged out', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-21 07:10:08', '2026-02-21 07:10:08'),
(38, 4, 'admin1', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-21 07:16:10', '2026-02-21 07:16:10'),
(39, 4, 'unknown', 'admin', 'LOGOUT', 'auth', 'User logged out', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-21 07:36:21', '2026-02-21 07:36:21'),
(40, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-21 07:36:32', '2026-02-21 07:36:32'),
(41, 5, 'unknown', 'pegawai', 'LOGOUT', 'auth', 'User logged out', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-21 07:36:41', '2026-02-21 07:36:41'),
(42, 4, 'admin1', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-21 07:36:51', '2026-02-21 07:36:51'),
(43, 4, 'admin', 'admin', 'UPDATE', 'users', 'Updated user ID: 5', NULL, '{\"roles\":[\"pegawai\",\"hr\",\"finance\",\"atasan\",\"admin\"],\"status\":\"active\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-21 07:37:11', '2026-02-21 07:37:11'),
(44, 4, 'unknown', 'admin', 'LOGOUT', 'auth', 'User logged out', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-21 07:37:16', '2026-02-21 07:37:16'),
(45, 5, 'shafira', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-21 07:37:27', '2026-02-21 07:37:27'),
(46, 5, 'unknown', 'admin', 'LOGOUT', 'auth', 'User logged out', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-21 07:38:28', '2026-02-21 07:38:28'),
(47, 4, 'admin1', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-21 07:38:37', '2026-02-21 07:38:37'),
(48, 4, 'unknown', 'admin', 'LOGOUT', 'auth', 'User logged out', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-21 07:38:58', '2026-02-21 07:38:58'),
(49, 4, 'admin1', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-21 08:01:18', '2026-02-21 08:01:18'),
(50, 4, 'unknown', 'admin', 'LOGOUT', 'auth', 'User logged out', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-21 08:01:28', '2026-02-21 08:01:28'),
(51, 4, 'admin1', 'unknown', 'LOGIN', 'auth', 'Failed login attempt - invalid password', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'failed', 'Invalid password', '2026-02-21 08:01:43', '2026-02-21 08:01:43'),
(52, 4, 'admin1', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-21 08:01:48', '2026-02-21 08:01:48'),
(53, 4, 'admin', 'admin', 'UPDATE', 'users', 'Updated user ID: 4', NULL, '{\"roles\":[\"admin\"],\"status\":\"active\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-21 08:01:57', '2026-02-21 08:01:57'),
(54, 4, 'unknown', 'admin', 'LOGOUT', 'auth', 'User logged out', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-21 08:02:07', '2026-02-21 08:02:07'),
(55, 5, 'shafira', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-21 08:02:18', '2026-02-21 08:02:18'),
(56, 5, 'unknown', 'admin', 'LOGOUT', 'auth', 'User logged out', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-21 08:02:50', '2026-02-21 08:02:50'),
(57, 4, 'admin1', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-21 08:03:00', '2026-02-21 08:03:00'),
(58, 4, 'admin', 'admin', 'UPDATE', 'users', 'Updated user ID: 4', NULL, '{\"roles\":[\"admin\"],\"status\":\"active\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-21 08:03:10', '2026-02-21 08:03:10'),
(59, 4, 'unknown', 'admin', 'LOGOUT', 'auth', 'User logged out', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-21 08:03:16', '2026-02-21 08:03:16'),
(60, 4, 'admin1', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-21 08:03:23', '2026-02-21 08:03:23'),
(61, 4, 'unknown', 'admin', 'LOGOUT', 'auth', 'User logged out', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-21 08:05:34', '2026-02-21 08:05:34'),
(62, 4, 'admin1', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-21 08:05:42', '2026-02-21 08:05:42'),
(63, 4, 'unknown', 'admin', 'LOGOUT', 'auth', 'User logged out', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-21 08:05:49', '2026-02-21 08:05:49'),
(64, 4, 'admin1', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-21 08:29:21', '2026-02-21 08:29:21'),
(65, 4, 'unknown', 'admin', 'LOGOUT', 'auth', 'User logged out', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-21 08:29:27', '2026-02-21 08:29:27'),
(66, 5, 'shafira', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-21 16:15:06', '2026-02-21 16:15:06'),
(67, 5, 'shafira', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-21 16:19:58', '2026-02-21 16:19:58'),
(68, 5, 'unknown', 'admin', 'LOGOUT', 'auth', 'User logged out', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-21 16:35:34', '2026-02-21 16:35:34'),
(69, 5, 'shafira', 'unknown', 'LOGIN', 'auth', 'Failed login attempt - invalid password', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'failed', 'Invalid password', '2026-02-21 16:35:46', '2026-02-21 16:35:46'),
(70, 5, 'shafira', 'unknown', 'LOGIN', 'auth', 'Failed login attempt - invalid password', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'failed', 'Invalid password', '2026-02-21 16:35:48', '2026-02-21 16:35:48'),
(71, 5, 'shafira', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-21 16:35:54', '2026-02-21 16:35:54'),
(72, 5, 'shafira', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-21 16:36:53', '2026-02-21 16:36:53'),
(73, 5, 'shafira', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-21 16:40:05', '2026-02-21 16:40:05'),
(74, 5, 'shafira', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-21 16:40:31', '2026-02-21 16:40:31'),
(75, 5, 'shafira', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-21 16:41:17', '2026-02-21 16:41:17'),
(76, 4, 'admin1', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-21 16:42:23', '2026-02-21 16:42:23'),
(77, 4, 'unknown', 'admin', 'LOGOUT', 'auth', 'User logged out', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-21 16:42:31', '2026-02-21 16:42:31'),
(78, 5, 'shafira', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-21 16:42:57', '2026-02-21 16:42:57'),
(79, 5, 'unknown', 'admin', 'LOGOUT', 'auth', 'User logged out', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-21 16:45:06', '2026-02-21 16:45:06'),
(80, 5, 'shafira', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-21 16:45:15', '2026-02-21 16:45:15'),
(81, 5, 'unknown', 'admin', 'LOGOUT', 'auth', 'User logged out', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-21 16:45:36', '2026-02-21 16:45:36'),
(82, 5, 'shafira', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-21 16:51:12', '2026-02-21 16:51:12'),
(83, 5, 'unknown', 'admin', 'LOGOUT', 'auth', 'User logged out', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-21 16:51:56', '2026-02-21 16:51:56'),
(84, 4, 'admin1', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-22 14:13:39', '2026-02-22 14:13:39'),
(85, 4, 'unknown', 'admin', 'LOGOUT', 'auth', 'User logged out', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-22 14:14:15', '2026-02-22 14:14:15'),
(86, 5, 'shafira', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-22 14:14:25', '2026-02-22 14:14:25'),
(87, 5, 'unknown', 'admin', 'LOGOUT', 'auth', 'User logged out', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-22 14:15:57', '2026-02-22 14:15:57'),
(88, 4, 'admin1', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-22 14:16:06', '2026-02-22 14:16:06'),
(89, 4, 'unknown', 'admin', 'LOGOUT', 'auth', 'User logged out', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-22 14:17:26', '2026-02-22 14:17:26'),
(90, 7, 'aku', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-22 14:17:36', '2026-02-22 14:17:36'),
(91, 7, 'unknown', 'finance', 'LOGOUT', 'auth', 'User logged out', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-22 14:17:46', '2026-02-22 14:17:46'),
(92, 4, 'admin1', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-22 14:17:55', '2026-02-22 14:17:55'),
(93, 4, 'unknown', 'admin', 'LOGOUT', 'auth', 'User logged out', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-22 14:20:06', '2026-02-22 14:20:06'),
(94, 8, 'user3', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-22 14:20:13', '2026-02-22 14:20:13'),
(95, 8, 'unknown', 'hr', 'LOGOUT', 'auth', 'User logged out', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-22 14:20:20', '2026-02-22 14:20:20'),
(96, 4, 'admin1', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-22 14:20:30', '2026-02-22 14:20:30'),
(97, 4, 'unknown', 'admin', 'LOGOUT', 'auth', 'User logged out', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-22 14:46:27', '2026-02-22 14:46:27'),
(98, 8, 'user3', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-22 14:46:43', '2026-02-22 14:46:43'),
(99, 8, 'unknown', 'hr', 'LOGOUT', 'auth', 'User logged out', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-22 14:46:48', '2026-02-22 14:46:48'),
(100, 7, 'aku', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-22 14:46:57', '2026-02-22 14:46:57'),
(101, 7, 'unknown', 'finance', 'LOGOUT', 'auth', 'User logged out', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-22 14:47:02', '2026-02-22 14:47:02'),
(102, 4, 'admin1', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-22 15:07:55', '2026-02-22 15:07:55'),
(103, 4, 'admin1', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-22 16:34:30', '2026-02-22 16:34:30'),
(104, 4, 'unknown', 'admin', 'LOGOUT', 'auth', 'User logged out', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-22 16:34:46', '2026-02-22 16:34:46'),
(105, 5, 'shafira', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-22 16:34:56', '2026-02-22 16:34:56'),
(106, 5, 'unknown', 'admin', 'LOGOUT', 'auth', 'User logged out', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-22 16:35:11', '2026-02-22 16:35:11'),
(107, 4, 'admin1', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-23 08:33:02', '2026-02-23 08:33:02'),
(108, 4, 'unknown', 'admin', 'LOGOUT', 'auth', 'User logged out', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-23 08:33:17', '2026-02-23 08:33:17'),
(109, 5, 'shafira', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-23 08:33:32', '2026-02-23 08:33:32'),
(110, 4, 'admin1', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-23 08:51:27', '2026-02-23 08:51:27'),
(111, 5, 'shafira', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-23 09:00:03', '2026-02-23 09:00:03'),
(112, 5, 'shafira', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-23 09:19:20', '2026-02-23 09:19:20'),
(113, 5, 'shafira', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-23 09:29:41', '2026-02-23 09:29:41'),
(114, 5, 'shafira', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-23 12:29:09', '2026-02-23 12:29:09'),
(115, 4, 'admin1', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-23 12:33:34', '2026-02-23 12:33:34'),
(116, 5, 'shafira', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-23 12:57:00', '2026-02-23 12:57:00'),
(117, 5, 'shafira', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-23 14:25:06', '2026-02-23 14:25:06'),
(118, 8, 'user3', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-23 14:47:14', '2026-02-23 14:47:14'),
(119, 5, 'shafira', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-24 06:15:21', '2026-02-24 06:15:21'),
(120, 5, 'shafira', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-24 07:18:26', '2026-02-24 07:18:26'),
(121, 5, 'shafira', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-24 08:58:58', '2026-02-24 08:58:58'),
(122, 5, 'shafira', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-24 10:01:26', '2026-02-24 10:01:26'),
(123, 5, 'shafira', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-24 14:55:35', '2026-02-24 14:55:35'),
(124, 5, 'shafira', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-25 08:52:28', '2026-02-25 08:52:28'),
(125, 5, 'shafira', 'admin', 'CREATE', 'auth', 'Created new staff account: user4 (user4)', NULL, '{\"username\":\"user4\",\"email\":\"user4@gmail.com\",\"full_name\":\"user4\",\"position_id\":10,\"employment_status\":\"permanent\",\"roles\":[\"pegawai\"]}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-25 09:11:00', '2026-02-25 09:11:00'),
(126, 9, 'user4', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-25 09:11:39', '2026-02-25 09:11:39'),
(127, 5, 'shafira', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-25 09:12:01', '2026-02-25 09:12:01'),
(128, 9, 'user4', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-25 09:48:43', '2026-02-25 09:48:43'),
(129, 5, 'shafira', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-25 09:49:20', '2026-02-25 09:49:20'),
(130, 5, 'shafira', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-25 09:50:16', '2026-02-25 09:50:16'),
(131, 5, 'shafira', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-25 15:32:27', '2026-02-25 15:32:27'),
(132, 9, 'user4', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-25 15:32:47', '2026-02-25 15:32:47'),
(133, 5, 'shafira', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-25 15:34:17', '2026-02-25 15:34:17'),
(134, 9, 'user4', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-25 15:42:30', '2026-02-25 15:42:30'),
(135, 5, 'shafira', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-25 15:43:03', '2026-02-25 15:43:03'),
(136, 9, 'user4', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-25 15:47:21', '2026-02-25 15:47:21'),
(137, 5, 'shafira', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-25 16:31:03', '2026-02-25 16:31:03'),
(138, 5, 'shafira', 'unknown', 'LOGIN', 'auth', 'Failed login attempt - invalid password', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'failed', 'Invalid password', '2026-02-25 17:19:28', '2026-02-25 17:19:28'),
(139, 5, 'shafira', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-25 17:19:29', '2026-02-25 17:19:29'),
(140, 5, 'shafira', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-25 17:30:39', '2026-02-25 17:30:39'),
(141, 5, 'shafira', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-26 07:31:15', '2026-02-26 07:31:15'),
(142, 5, 'shafira', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-26 08:12:10', '2026-02-26 08:12:10'),
(143, 5, 'shafira', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-26 09:25:14', '2026-02-26 09:25:14'),
(144, 5, 'admin', 'admin', 'UPDATE', 'users', 'Updated user ID: 8', NULL, '{\"name\":\"user3\",\"email\":\"user3@gmail.com\",\"username\":\"user3\",\"phone\":\"08324209432\",\"status\":\"active\",\"roles\":[\"pegawai\"]}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-26 09:45:36', '2026-02-26 09:45:36'),
(145, 5, 'admin', 'admin', 'UPDATE', 'users', 'Updated user ID: 7', NULL, '{\"name\":\"aku\",\"email\":\"user2@gmail.com\",\"username\":\"aku\",\"phone\":\"0824019248\",\"status\":\"active\",\"roles\":[\"pegawai\"]}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-26 09:45:41', '2026-02-26 09:45:41'),
(146, 5, 'admin', 'admin', 'UPDATE', 'users', 'Updated user ID: 5', NULL, '{\"name\":\"shafira\",\"email\":\"shafira@gmail.com\",\"username\":\"shafira\",\"phone\":\"0911097213921\",\"status\":\"active\",\"roles\":[\"pegawai\"]}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-26 09:45:52', '2026-02-26 09:45:52'),
(147, 5, 'admin', 'admin', 'UPDATE', 'users', 'Updated user ID: 3', NULL, '{\"name\":\"Gita Safitri\",\"email\":\"gitasafitri@otakkanan.co.id\",\"username\":\"gita safitri\",\"phone\":\"22222222\",\"status\":\"active\",\"roles\":[\"pegawai\"]}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-26 09:46:04', '2026-02-26 09:46:04'),
(148, 5, 'admin', 'admin', 'UPDATE', 'users', 'Updated user ID: 1', NULL, '{\"name\":\"Dimas Setia Budi\",\"email\":\"dimassetiabudi@otakkanan.co.id\",\"username\":\"dimas\",\"phone\":\"08111111111\",\"status\":\"active\",\"roles\":[\"pegawai\"]}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-26 09:46:10', '2026-02-26 09:46:10'),
(149, 4, 'admin1', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-26 09:47:24', '2026-02-26 09:47:24'),
(150, 4, 'admin1', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-26 11:25:06', '2026-02-26 11:25:06'),
(151, 4, 'admin1', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-26 12:28:56', '2026-02-26 12:28:56'),
(152, 4, 'admin1', 'admin', 'UPDATE', 'employees', 'Updated employee data for ID: 5', NULL, '{\"full_name\":\"shafira\",\"gender\":\"female\",\"birth_place\":\"Jember\",\"date_of_birth\":\"2003-04-27\",\"marital_status\":\"single\",\"nationality\":\"Indonesian\",\"address\":\"GWA 1\",\"position_id\":11,\"join_date\":\"2026-02-19\",\"basic_salary\":6000000,\"employment_status\":\"permanent\",\"phone\":\"0911097213921\",\"email\":\"shafira@gmail.com\",\"nik\":\"9012840194819041\",\"npwp\":\"092438\",\"bank_account\":\"0291840219\",\"account_holder_name\":\"Reihan Rachma Shafira\",\"bank_name\":\"BNI\",\"bpjs_number\":\"9082018421\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-26 12:49:02', '2026-02-26 12:49:02'),
(153, 4, 'admin1', 'admin', 'CREATE', 'auth', 'Created new staff account: user5 (user5)', NULL, '{\"username\":\"user5\",\"email\":\"user5@gmail.com\",\"full_name\":\"user5\",\"position_id\":3,\"employment_status\":\"permanent\",\"roles\":[\"pegawai\",\"atasan\"]}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-26 12:58:36', '2026-02-26 12:58:36'),
(154, 4, 'admin1', 'admin', 'UPDATE', 'employees', 'Updated employee data for ID: 10', NULL, '{\"full_name\":\"user5\",\"gender\":\"female\",\"birth_place\":\"\",\"date_of_birth\":\"\",\"marital_status\":\"\",\"nationality\":\"Indonesian\",\"address\":\"\",\"position_id\":3,\"join_date\":\"2026-02-25\",\"basic_salary\":10000000,\"employment_status\":\"permanent\",\"phone\":\"-\",\"email\":\"user5@gmail.com\",\"nik\":\"87807087078\",\"npwp\":\"\",\"bank_account\":\"\",\"account_holder_name\":\"\",\"bank_name\":\"\",\"bpjs_number\":\"\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-26 12:59:35', '2026-02-26 12:59:35'),
(155, 4, 'admin1', 'admin', 'UPDATE', 'employees', 'Updated employee data for ID: 5', NULL, '{\"full_name\":\"shafira\",\"gender\":\"female\",\"birth_place\":\"Jember\",\"date_of_birth\":\"2003-04-26\",\"marital_status\":\"single\",\"nationality\":\"Indonesian\",\"address\":\"GWA 1\",\"position_id\":\"11\",\"join_date\":\"2026-02-18\",\"basic_salary\":\"6000000.00\",\"employment_status\":\"permanent\",\"phone\":\"0911097213921\",\"email\":\"shafira@gmail.com\",\"nik\":\"9012840194819041\",\"npwp\":\"092438\",\"bank_account\":\"0291840219\",\"account_holder_name\":\"Reihan Rachma Shafira\",\"bank_name\":\"BNI\",\"bpjs_number\":\"9082018421\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-26 13:07:23', '2026-02-26 13:07:23'),
(156, 4, 'admin1', 'admin', 'CREATE', 'auth', 'Created new staff account: user6 (user6)', NULL, '{\"username\":\"user6\",\"email\":\"user6@gmail.com\",\"full_name\":\"user6\",\"position_id\":2,\"employment_status\":\"permanent\",\"roles\":[\"pegawai\",\"admin\"]}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-26 13:11:44', '2026-02-26 13:11:44'),
(157, 4, 'admin1', 'admin', 'UPDATE', 'employees', 'Updated employee data for ID: 11', NULL, '{}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-26 13:11:44', '2026-02-26 13:11:44'),
(158, 4, 'admin1', 'admin', 'UPDATE', 'employees', 'Updated employee data for ID: 11', NULL, '{\"full_name\":\"user6\",\"gender\":\"\",\"birth_place\":\"\",\"date_of_birth\":\"\",\"marital_status\":\"\",\"nationality\":\"Indonesian\",\"address\":\"\",\"position_id\":2,\"join_date\":\"2026-02-25\",\"basic_salary\":5000000,\"employment_status\":\"permanent\",\"phone\":\"-\",\"email\":\"user6@gmail.com\",\"nik\":\"\",\"npwp\":\"\",\"bank_account\":\"\",\"account_holder_name\":\"\",\"bank_name\":\"\",\"bpjs_number\":\"\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-26 13:13:37', '2026-02-26 13:13:37'),
(159, 4, 'admin1', 'admin', 'UPDATE', 'employees', 'Updated employee data for ID: 11', NULL, '{\"full_name\":\"user6\",\"gender\":\"\",\"birth_place\":\"\",\"date_of_birth\":\"\",\"marital_status\":\"\",\"nationality\":\"Indonesian\",\"address\":\"\",\"position_id\":2,\"join_date\":\"2026-02-24\",\"basic_salary\":7000000,\"employment_status\":\"permanent\",\"phone\":\"-\",\"email\":\"user6@gmail.com\",\"nik\":\"\",\"npwp\":\"\",\"bank_account\":\"\",\"account_holder_name\":\"\",\"bank_name\":\"\",\"bpjs_number\":\"\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-26 13:13:59', '2026-02-26 13:13:59'),
(160, 4, 'admin1', 'admin', 'DELETE', 'employees', 'Deleted employee ID: 11', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-26 13:16:23', '2026-02-26 13:16:23'),
(161, 4, 'admin1', 'admin', 'DELETE', 'employees', 'Deleted employee ID: 10', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-26 13:17:08', '2026-02-26 13:17:08'),
(162, 4, 'admin', 'admin', 'UPDATE', 'users', 'Updated user ID: 9', NULL, '{\"status\":\"active\",\"roles\":[\"pegawai\",\"hr\"]}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-26 13:22:29', '2026-02-26 13:22:29'),
(163, 4, 'admin1', 'admin', 'UPDATE', 'employees', 'Updated employee data for ID: 9', NULL, '{\"position_id\":10}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-26 13:22:29', '2026-02-26 13:22:29');
INSERT INTO `activity_logs` (`id`, `user_id`, `username`, `role`, `action`, `module`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `status`, `error_message`, `created_at`, `updated_at`) VALUES
(164, 4, 'admin', 'admin', 'UPDATE', 'users', 'Updated user ID: 9', NULL, '{\"status\":\"active\",\"roles\":[\"pegawai\"]}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-26 13:22:43', '2026-02-26 13:22:43'),
(165, 4, 'admin1', 'admin', 'UPDATE', 'employees', 'Updated employee data for ID: 9', NULL, '{\"position_id\":10}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-26 13:22:43', '2026-02-26 13:22:43'),
(166, 4, 'admin', 'admin', 'UPDATE', 'users', 'Updated user ID: 5', NULL, '{\"status\":\"active\",\"roles\":[\"pegawai\",\"hr\",\"finance\",\"atasan\"]}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-26 13:22:54', '2026-02-26 13:22:54'),
(167, 4, 'admin1', 'admin', 'UPDATE', 'employees', 'Updated employee data for ID: 5', NULL, '{\"position_id\":11}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-26 13:22:54', '2026-02-26 13:22:54'),
(168, 4, 'admin1', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-26 15:24:10', '2026-02-26 15:24:10'),
(169, 5, 'shafira', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-26 15:32:13', '2026-02-26 15:32:13'),
(170, 5, 'shafira', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-26 15:35:35', '2026-02-26 15:35:35'),
(171, 4, 'admin1', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-26 15:43:03', '2026-02-26 15:43:03'),
(172, 4, 'admin1', 'unknown', 'LOGIN', 'auth', 'Failed login attempt - invalid password', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'failed', 'Invalid password', '2026-02-26 15:50:06', '2026-02-26 15:50:06'),
(173, 4, 'admin1', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-26 15:50:08', '2026-02-26 15:50:08'),
(174, 4, 'admin1', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-26 15:56:02', '2026-02-26 15:56:02'),
(175, 4, 'admin1', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-26 15:59:09', '2026-02-26 15:59:09'),
(176, 4, 'admin1', 'unknown', 'LOGIN', 'auth', 'Failed login attempt - invalid password', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'failed', 'Invalid password', '2026-02-26 16:02:31', '2026-02-26 16:02:31'),
(177, 4, 'admin1', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-26 16:02:50', '2026-02-26 16:02:50'),
(178, 4, 'admin1', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-26 16:03:19', '2026-02-26 16:03:19'),
(179, 4, 'admin1', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-26 16:07:19', '2026-02-26 16:07:19'),
(180, 4, 'admin1', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-26 16:14:52', '2026-02-26 16:14:52'),
(181, 4, 'admin1', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-26 16:22:37', '2026-02-26 16:22:37'),
(182, 4, 'admin1', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-26 16:23:06', '2026-02-26 16:23:06'),
(183, 4, 'admin1', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-26 16:23:24', '2026-02-26 16:23:24'),
(184, 4, 'admin1', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-26 16:24:32', '2026-02-26 16:24:32'),
(185, 5, 'shafira', 'unknown', 'LOGIN', 'auth', 'Failed login attempt - invalid password', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'failed', 'Invalid password', '2026-02-26 16:25:41', '2026-02-26 16:25:41'),
(186, 5, 'shafira', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-26 16:25:46', '2026-02-26 16:25:46'),
(187, 9, 'user4', 'unknown', 'LOGIN', 'auth', 'Failed login attempt - invalid password', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'failed', 'Invalid password', '2026-02-26 17:09:33', '2026-02-26 17:09:33'),
(188, 9, 'user4', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-26 17:09:35', '2026-02-26 17:09:35'),
(189, 8, 'user3', 'unknown', 'LOGIN', 'auth', 'Failed login attempt - invalid password', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'failed', 'Invalid password', '2026-02-26 17:09:59', '2026-02-26 17:09:59'),
(190, 8, 'user3', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-26 17:10:02', '2026-02-26 17:10:02'),
(191, 5, 'shafira', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-26 17:27:56', '2026-02-26 17:27:56'),
(192, 5, 'shafira', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 06:45:34', '2026-02-27 06:45:34'),
(193, 4, 'admin1', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 06:46:37', '2026-02-27 06:46:37'),
(194, 4, 'admin', 'admin', 'UPDATE', 'users', 'Updated user ID: 8', NULL, '{\"status\":\"active\",\"roles\":[\"pegawai\",\"atasan\"]}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 06:51:51', '2026-02-27 06:51:51'),
(195, 4, 'admin1', 'admin', 'UPDATE', 'employees', 'Updated employee data for ID: 8', NULL, '{\"position_id\":3}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 06:51:51', '2026-02-27 06:51:51'),
(196, 4, 'admin1', 'admin', 'UPDATE', 'employees', 'Updated employee data for ID: 7', NULL, '{\"full_name\":\"aku\",\"gender\":\"\",\"birth_place\":\"\",\"date_of_birth\":\"\",\"marital_status\":\"\",\"nationality\":\"Indonesian\",\"address\":\"\",\"position_id\":7,\"join_date\":\"2026-02-21\",\"basic_salary\":6000000,\"employment_status\":\"permanent\",\"phone\":\"0824019248\",\"email\":\"user2@gmail.com\",\"nik\":\"\",\"npwp\":\"\",\"bank_account\":\"\",\"account_holder_name\":\"\",\"bank_name\":\"\",\"bpjs_number\":\"\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 06:52:43', '2026-02-27 06:52:43'),
(197, 4, 'admin1', 'admin', 'UPDATE', 'employees', 'Updated employee data for ID: 5', NULL, '{\"full_name\":\"shafira\",\"gender\":\"female\",\"birth_place\":\"Jember\",\"date_of_birth\":\"2003-04-25\",\"marital_status\":\"single\",\"nationality\":\"Indonesian\",\"address\":\"GWA 1\",\"position_id\":5,\"join_date\":\"2026-02-17\",\"basic_salary\":6000000,\"employment_status\":\"permanent\",\"phone\":\"0911097213921\",\"email\":\"shafira@gmail.com\",\"nik\":\"9012840194819041\",\"npwp\":\"092438\",\"bank_account\":\"0291840219\",\"account_holder_name\":\"Reihan Rachma Shafira\",\"bank_name\":\"BNI\",\"bpjs_number\":\"9082018421\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 06:53:07', '2026-02-27 06:53:07'),
(198, 4, 'admin', 'admin', 'UPDATE', 'users', 'Updated user ID: 5', NULL, '{\"status\":\"active\",\"roles\":[\"pegawai\"]}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 06:53:17', '2026-02-27 06:53:17'),
(199, 4, 'admin1', 'admin', 'UPDATE', 'employees', 'Updated employee data for ID: 5', NULL, '{\"position_id\":5}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 06:53:17', '2026-02-27 06:53:17'),
(200, 4, 'admin', 'admin', 'UPDATE', 'users', 'Updated user ID: 7', NULL, '{\"status\":\"active\",\"roles\":[\"pegawai\",\"atasan\"]}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 06:53:52', '2026-02-27 06:53:52'),
(201, 4, 'admin1', 'admin', 'UPDATE', 'employees', 'Updated employee data for ID: 7', NULL, '{\"position_id\":7}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 06:53:52', '2026-02-27 06:53:52'),
(202, 4, 'admin', 'admin', 'UPDATE', 'users', 'Updated user ID: 9', NULL, '{\"status\":\"active\",\"roles\":[\"pegawai\",\"finance\",\"atasan\"]}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 06:54:00', '2026-02-27 06:54:00'),
(203, 4, 'admin1', 'admin', 'UPDATE', 'employees', 'Updated employee data for ID: 9', NULL, '{\"position_id\":10}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 06:54:00', '2026-02-27 06:54:00'),
(204, 4, 'admin1', 'admin', 'UPDATE', 'employees', 'Updated employee data for ID: 2', NULL, '{\"full_name\":\"Dimas Setia Budi\",\"gender\":\"\",\"birth_place\":\"\",\"date_of_birth\":\"\",\"marital_status\":\"\",\"nationality\":\"Indonesian\",\"address\":\"\",\"position_id\":6,\"join_date\":\"\",\"basic_salary\":7000000,\"employment_status\":\"permanent\",\"phone\":\"08111111111\",\"email\":\"dimassetiabudi@otakkanan.co.id\",\"nik\":\"\",\"npwp\":\"\",\"bank_account\":\"\",\"account_holder_name\":\"\",\"bank_name\":\"\",\"bpjs_number\":\"\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 06:58:36', '2026-02-27 06:58:36'),
(205, 4, 'admin', 'admin', 'UPDATE', 'users', 'Updated user ID: 1', NULL, '{\"status\":\"active\",\"roles\":[\"pegawai\"]}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 06:58:36', '2026-02-27 06:58:36'),
(206, 4, 'admin1', 'admin', 'UPDATE', 'employees', 'Updated employee data for ID: 3', NULL, '{\"full_name\":\"Gita Safitri\",\"gender\":\"\",\"birth_place\":\"\",\"date_of_birth\":\"\",\"marital_status\":\"\",\"nationality\":\"Indonesian\",\"address\":\"\",\"position_id\":6,\"join_date\":\"2026-01-11\",\"basic_salary\":5000000,\"employment_status\":\"permanent\",\"phone\":\"22222222\",\"email\":\"gitasafitri@otakkanan.co.id\",\"nik\":\"\",\"npwp\":\"\",\"bank_account\":\"\",\"account_holder_name\":\"\",\"bank_name\":\"\",\"bpjs_number\":\"\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 06:58:48', '2026-02-27 06:58:48'),
(207, 4, 'admin', 'admin', 'UPDATE', 'users', 'Updated user ID: 3', NULL, '{\"status\":\"active\",\"roles\":[\"pegawai\"]}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 06:58:48', '2026-02-27 06:58:48'),
(208, 4, 'admin1', 'admin', 'UPDATE', 'employees', 'Updated employee data for ID: 1', NULL, '{\"full_name\":\"Yuliana Putri \",\"gender\":\"\",\"birth_place\":\"\",\"date_of_birth\":\"\",\"marital_status\":\"\",\"nationality\":\"Indonesian\",\"address\":\"\",\"position_id\":6,\"join_date\":\"2026-01-11\",\"basic_salary\":5000000,\"employment_status\":\"permanent\",\"phone\":\"08123456789\",\"email\":\"yulianaputri@otakkanan.co.id\",\"nik\":\"\",\"npwp\":\"\",\"bank_account\":\"\",\"account_holder_name\":\"\",\"bank_name\":\"\",\"bpjs_number\":\"\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 07:10:34', '2026-02-27 07:10:34'),
(209, 4, 'admin', 'admin', 'UPDATE', 'users', 'Updated user ID: 2', NULL, '{\"name\":\"Yuliana Putri \",\"email\":\"yulianaputri@otakkanan.co.id\",\"username\":\"yuliana putri\",\"phone\":\"08123456789\",\"status\":\"inactive\",\"roles\":[\"pegawai\"]}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 07:10:34', '2026-02-27 07:10:34'),
(210, 4, 'admin1', 'admin', 'UPDATE', 'employees', 'Updated employee data for ID: 2', NULL, '{\"full_name\":\"Dimas Setia Budi\",\"gender\":\"\",\"birth_place\":\"\",\"date_of_birth\":\"\",\"marital_status\":\"\",\"nationality\":\"Indonesian\",\"address\":\"\",\"position_id\":6,\"join_date\":\"\",\"basic_salary\":5000000,\"employment_status\":\"permanent\",\"phone\":\"08111111111\",\"email\":\"dimassetiabudi@otakkanan.co.id\",\"nik\":\"\",\"npwp\":\"\",\"bank_account\":\"\",\"account_holder_name\":\"\",\"bank_name\":\"\",\"bpjs_number\":\"\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 07:10:45', '2026-02-27 07:10:45'),
(211, 4, 'admin', 'admin', 'UPDATE', 'users', 'Updated user ID: 1', NULL, '{\"name\":\"Dimas Setia Budi\",\"email\":\"dimassetiabudi@otakkanan.co.id\",\"username\":\"dimas\",\"phone\":\"08111111111\",\"status\":\"active\",\"roles\":[\"pegawai\"]}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 07:10:45', '2026-02-27 07:10:45'),
(212, 4, 'admin1', 'admin', 'UPDATE', 'employees', 'Updated employee data for ID: 5', NULL, '{\"full_name\":\"shafira\",\"gender\":\"female\",\"birth_place\":\"Jember\",\"date_of_birth\":\"2003-04-24\",\"marital_status\":\"single\",\"nationality\":\"Indonesian\",\"address\":\"GWA 1\",\"position_id\":5,\"join_date\":\"2026-02-16\",\"basic_salary\":7000000,\"employment_status\":\"permanent\",\"phone\":\"0911097213921\",\"email\":\"shafira@gmail.com\",\"nik\":\"9012840194819041\",\"npwp\":\"092438\",\"bank_account\":\"0291840219\",\"account_holder_name\":\"Reihan Rachma Shafira\",\"bank_name\":\"BNI\",\"bpjs_number\":\"9082018421\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 07:11:46', '2026-02-27 07:11:46'),
(213, 4, 'admin', 'admin', 'UPDATE', 'users', 'Updated user ID: 5', NULL, '{\"name\":\"shafira\",\"email\":\"shafira@gmail.com\",\"username\":\"shafira\",\"phone\":\"0911097213921\",\"status\":\"active\",\"roles\":[\"pegawai\"]}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 07:11:46', '2026-02-27 07:11:46'),
(214, 4, 'admin1', 'admin', 'UPDATE', 'employees', 'Updated employee data for ID: 9', NULL, '{\"full_name\":\"user4\",\"gender\":\"\",\"birth_place\":\"\",\"date_of_birth\":\"\",\"marital_status\":\"\",\"nationality\":\"Indonesian\",\"address\":\"\",\"position_id\":10,\"join_date\":\"2026-02-24\",\"basic_salary\":9000000,\"employment_status\":\"permanent\",\"phone\":\"-\",\"email\":\"user4@gmail.com\",\"nik\":\"\",\"npwp\":\"\",\"bank_account\":\"\",\"account_holder_name\":\"\",\"bank_name\":\"\",\"bpjs_number\":\"\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 07:12:03', '2026-02-27 07:12:03'),
(215, 4, 'admin', 'admin', 'UPDATE', 'users', 'Updated user ID: 9', NULL, '{\"name\":\"user4\",\"email\":\"user4@gmail.com\",\"username\":\"user4\",\"phone\":\"-\",\"status\":\"active\",\"roles\":[\"pegawai\",\"finance\",\"atasan\"]}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 07:12:03', '2026-02-27 07:12:03'),
(216, 4, 'admin1', 'admin', 'UPDATE', 'employees', 'Updated employee data for ID: 8', NULL, '{\"full_name\":\"user3\",\"gender\":\"male\",\"birth_place\":\"\",\"date_of_birth\":\"\",\"marital_status\":\"\",\"nationality\":\"Indonesian\",\"address\":\"\",\"position_id\":4,\"join_date\":\"2026-02-21\",\"basic_salary\":8000000,\"employment_status\":\"permanent\",\"phone\":\"08324209432\",\"email\":\"user3@gmail.com\",\"nik\":\"\",\"npwp\":\"\",\"bank_account\":\"\",\"account_holder_name\":\"\",\"bank_name\":\"\",\"bpjs_number\":\"\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 07:12:26', '2026-02-27 07:12:26'),
(217, 4, 'admin', 'admin', 'UPDATE', 'users', 'Updated user ID: 8', NULL, '{\"name\":\"user3\",\"email\":\"user3@gmail.com\",\"username\":\"user3\",\"phone\":\"08324209432\",\"status\":\"active\",\"roles\":[\"pegawai\"]}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 07:12:26', '2026-02-27 07:12:26'),
(218, 4, 'admin1', 'admin', 'UPDATE', 'employees', 'Updated employee data for ID: 8', NULL, '{\"full_name\":\"user3\",\"gender\":\"male\",\"birth_place\":\"\",\"date_of_birth\":\"\",\"marital_status\":\"\",\"nationality\":\"Indonesian\",\"address\":\"\",\"position_id\":3,\"join_date\":\"2026-02-20\",\"basic_salary\":10000000,\"employment_status\":\"permanent\",\"phone\":\"08324209432\",\"email\":\"user3@gmail.com\",\"nik\":\"\",\"npwp\":\"\",\"bank_account\":\"\",\"account_holder_name\":\"\",\"bank_name\":\"\",\"bpjs_number\":\"\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 07:12:43', '2026-02-27 07:12:43'),
(219, 4, 'admin', 'admin', 'UPDATE', 'users', 'Updated user ID: 8', NULL, '{\"name\":\"user3\",\"email\":\"user3@gmail.com\",\"username\":\"user3\",\"phone\":\"08324209432\",\"status\":\"active\",\"roles\":[\"pegawai\",\"atasan\"]}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 07:12:43', '2026-02-27 07:12:43'),
(220, 4, 'admin1', 'admin', 'UPDATE', 'employees', 'Updated employee data for ID: 8', NULL, '{\"full_name\":\"user3\",\"gender\":\"male\",\"birth_place\":\"\",\"date_of_birth\":\"\",\"marital_status\":\"\",\"nationality\":\"Indonesian\",\"address\":\"\",\"position_id\":3,\"join_date\":\"2026-02-19\",\"basic_salary\":10000000,\"employment_status\":\"permanent\",\"phone\":\"08324209432\",\"email\":\"user3@gmail.com\",\"nik\":\"\",\"npwp\":\"\",\"bank_account\":\"\",\"account_holder_name\":\"\",\"bank_name\":\"\",\"bpjs_number\":\"\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 07:14:46', '2026-02-27 07:14:46'),
(221, 4, 'admin', 'admin', 'UPDATE', 'users', 'Updated user ID: 8', NULL, '{\"name\":\"user3\",\"email\":\"user3@gmail.com\",\"username\":\"user3\",\"phone\":\"08324209432\",\"status\":\"active\",\"roles\":[\"pegawai\",\"atasan\"]}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 07:14:46', '2026-02-27 07:14:46'),
(222, 4, 'admin1', 'admin', 'UPDATE', 'employees', 'Updated employee data for ID: 7', NULL, '{\"full_name\":\"aku\",\"gender\":\"\",\"birth_place\":\"\",\"date_of_birth\":\"\",\"marital_status\":\"\",\"nationality\":\"Indonesian\",\"address\":\"\",\"position_id\":7,\"join_date\":\"2026-02-20\",\"basic_salary\":9000000,\"employment_status\":\"permanent\",\"phone\":\"0824019248\",\"email\":\"user2@gmail.com\",\"nik\":\"\",\"npwp\":\"\",\"bank_account\":\"\",\"account_holder_name\":\"\",\"bank_name\":\"\",\"bpjs_number\":\"\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 07:14:54', '2026-02-27 07:14:54'),
(223, 4, 'admin', 'admin', 'UPDATE', 'users', 'Updated user ID: 7', NULL, '{\"name\":\"aku\",\"email\":\"user2@gmail.com\",\"username\":\"aku\",\"phone\":\"0824019248\",\"status\":\"active\",\"roles\":[\"pegawai\",\"atasan\"]}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 07:14:54', '2026-02-27 07:14:54'),
(224, 8, 'user3', 'unknown', 'LOGIN', 'auth', 'Failed login attempt - invalid password', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'failed', 'Invalid password', '2026-02-27 07:36:07', '2026-02-27 07:36:07'),
(225, 8, 'user3', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 07:36:11', '2026-02-27 07:36:11'),
(226, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 07:36:44', '2026-02-27 07:36:44'),
(227, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 07:55:21', '2026-02-27 07:55:21'),
(228, 8, 'user3', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 07:57:23', '2026-02-27 07:57:23'),
(229, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 07:58:59', '2026-02-27 07:58:59'),
(230, 8, 'user3', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 08:11:10', '2026-02-27 08:11:10'),
(231, 4, 'admin1', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 08:16:52', '2026-02-27 08:16:52'),
(232, 4, 'admin1', 'admin', 'CREATE', 'auth', 'Created new staff account: HR (user5)', NULL, '{\"username\":\"user5\",\"email\":\"user5@gmail.com\",\"full_name\":\"HR\",\"position_id\":12,\"employment_status\":\"permanent\",\"roles\":[\"pegawai\",\"atasan\",\"hr\"]}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 08:18:28', '2026-02-27 08:18:28'),
(233, 4, 'admin1', 'admin', 'CREATE', 'auth', 'Created new staff account: DIREKTUR (user6)', NULL, '{\"username\":\"user6\",\"email\":\"user6@gmail.com\",\"full_name\":\"DIREKTUR\",\"position_id\":1,\"employment_status\":\"permanent\",\"roles\":[\"pegawai\",\"admin\"]}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 08:28:56', '2026-02-27 08:28:56'),
(234, 4, 'admin1', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 08:29:23', '2026-02-27 08:29:23'),
(235, 4, 'admin', 'admin', 'UPDATE', 'users', 'Updated user ID: 13', NULL, '{\"status\":\"active\",\"roles\":[\"pegawai\",\"admin\"]}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 08:29:34', '2026-02-27 08:29:34'),
(236, 4, 'admin1', 'admin', 'UPDATE', 'employees', 'Updated employee data for ID: 13', NULL, '{\"position_id\":2}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 08:29:34', '2026-02-27 08:29:34'),
(237, 13, 'user6', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 08:29:46', '2026-02-27 08:29:46'),
(238, 4, 'admin1', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 12:15:17', '2026-02-27 12:15:17'),
(239, 13, 'user6', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 12:17:08', '2026-02-27 12:17:08'),
(240, 8, 'user3', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 12:24:02', '2026-02-27 12:24:02'),
(241, 13, 'user6', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 12:24:59', '2026-02-27 12:24:59'),
(242, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 12:25:37', '2026-02-27 12:25:37'),
(243, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 12:25:54', '2026-02-27 12:25:54'),
(244, 8, 'user3', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 12:26:15', '2026-02-27 12:26:15'),
(245, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 12:26:48', '2026-02-27 12:26:48'),
(246, 13, 'user6', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 12:27:06', '2026-02-27 12:27:06'),
(247, 8, 'user3', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 12:30:15', '2026-02-27 12:30:15'),
(248, 4, 'admin1', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 13:10:16', '2026-02-27 13:10:16'),
(249, 8, 'user3', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 13:11:02', '2026-02-27 13:11:02'),
(250, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 13:11:22', '2026-02-27 13:11:22'),
(251, 5, 'shafira', 'unknown', 'LOGIN', 'auth', 'Failed login attempt - invalid password', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'failed', 'Invalid password', '2026-02-27 13:36:28', '2026-02-27 13:36:28'),
(252, 5, 'shafira', 'unknown', 'LOGIN', 'auth', 'Failed login attempt - invalid password', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'failed', 'Invalid password', '2026-02-27 13:36:30', '2026-02-27 13:36:30'),
(253, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 13:36:36', '2026-02-27 13:36:36'),
(254, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 14:06:39', '2026-02-27 14:06:39'),
(255, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 15:12:04', '2026-02-27 15:12:04'),
(256, 3, 'gita safitri', 'unknown', 'LOGIN', 'auth', 'Failed login attempt - invalid password', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'failed', 'Invalid password', '2026-02-27 15:23:15', '2026-02-27 15:23:15'),
(257, 3, 'gita safitri', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 15:23:56', '2026-02-27 15:23:56'),
(258, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 15:26:15', '2026-02-27 15:26:15'),
(259, 8, 'user3', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 15:38:46', '2026-02-27 15:38:46'),
(260, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 15:39:08', '2026-02-27 15:39:08'),
(261, 13, 'user6', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 15:39:24', '2026-02-27 15:39:24'),
(262, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 15:39:44', '2026-02-27 15:39:44'),
(263, 8, 'user3', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 15:40:05', '2026-02-27 15:40:05'),
(264, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 15:40:26', '2026-02-27 15:40:26'),
(265, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 15:40:45', '2026-02-27 15:40:45'),
(266, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 15:41:47', '2026-02-27 15:41:47'),
(267, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 15:44:33', '2026-02-27 15:44:33'),
(268, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 15:44:46', '2026-02-27 15:44:46'),
(269, 13, 'user6', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 15:45:59', '2026-02-27 15:45:59'),
(270, 8, 'user3', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 15:52:55', '2026-02-27 15:52:55'),
(271, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 15:53:11', '2026-02-27 15:53:11'),
(272, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 15:53:23', '2026-02-27 15:53:23'),
(273, 13, 'user6', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 15:54:43', '2026-02-27 15:54:43'),
(274, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 15:55:01', '2026-02-27 15:55:01'),
(275, 13, 'user6', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 15:59:28', '2026-02-27 15:59:28'),
(276, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 16:01:11', '2026-02-27 16:01:11'),
(277, 13, 'user6', 'unknown', 'LOGIN', 'auth', 'Failed login attempt - invalid password', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'failed', 'Invalid password', '2026-02-27 16:03:53', '2026-02-27 16:03:53'),
(278, 13, 'user6', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-27 16:03:59', '2026-02-27 16:03:59'),
(279, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 07:01:49', '2026-02-28 07:01:49'),
(280, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 07:02:31', '2026-02-28 07:02:31'),
(281, 13, 'user6', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 07:35:30', '2026-02-28 07:35:30'),
(282, 3, 'gita safitri', 'unknown', 'LOGIN', 'auth', 'Failed login attempt - invalid password', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'failed', 'Invalid password', '2026-02-28 07:38:17', '2026-02-28 07:38:17'),
(283, 3, 'gita safitri', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 07:38:20', '2026-02-28 07:38:20'),
(284, 8, 'user3', 'unknown', 'LOGIN', 'auth', 'Failed login attempt - invalid password', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'failed', 'Invalid password', '2026-02-28 07:38:59', '2026-02-28 07:38:59'),
(285, 8, 'user3', 'unknown', 'LOGIN', 'auth', 'Failed login attempt - invalid password', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'failed', 'Invalid password', '2026-02-28 07:39:00', '2026-02-28 07:39:00'),
(286, 8, 'user3', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 07:39:04', '2026-02-28 07:39:04'),
(287, 3, 'gita safitri', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 07:40:22', '2026-02-28 07:40:22'),
(288, 8, 'user3', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 07:41:11', '2026-02-28 07:41:11'),
(289, 13, 'user6', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 07:49:32', '2026-02-28 07:49:32'),
(290, 8, 'user3', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 07:50:44', '2026-02-28 07:50:44'),
(291, 8, 'user3', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 07:51:05', '2026-02-28 07:51:05'),
(292, 13, 'user6', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 07:55:54', '2026-02-28 07:55:54'),
(293, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 07:58:19', '2026-02-28 07:58:19'),
(294, 13, 'user6', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 08:00:40', '2026-02-28 08:00:40'),
(295, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 08:10:58', '2026-02-28 08:10:58'),
(296, 8, 'user3', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 08:11:54', '2026-02-28 08:11:54'),
(297, 13, 'user6', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 08:13:41', '2026-02-28 08:13:41'),
(298, 8, 'user3', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 08:24:26', '2026-02-28 08:24:26'),
(299, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 08:24:43', '2026-02-28 08:24:43'),
(300, 12, 'user5', 'unknown', 'LOGIN', 'auth', 'Failed login attempt - invalid password', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'failed', 'Invalid password', '2026-02-28 08:25:45', '2026-02-28 08:25:45'),
(301, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 08:25:50', '2026-02-28 08:25:50'),
(302, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 08:33:10', '2026-02-28 08:33:10'),
(303, 13, 'user6', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 08:43:46', '2026-02-28 08:43:46'),
(304, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 08:44:36', '2026-02-28 08:44:36'),
(305, 13, 'user6', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 08:45:13', '2026-02-28 08:45:13'),
(306, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 08:45:25', '2026-02-28 08:45:25'),
(307, 13, 'user6', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 08:45:59', '2026-02-28 08:45:59'),
(308, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 08:46:56', '2026-02-28 08:46:56'),
(309, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 08:52:03', '2026-02-28 08:52:03'),
(310, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 08:58:01', '2026-02-28 08:58:01'),
(311, 8, 'user3', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 09:01:45', '2026-02-28 09:01:45'),
(312, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 09:02:12', '2026-02-28 09:02:12');
INSERT INTO `activity_logs` (`id`, `user_id`, `username`, `role`, `action`, `module`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `status`, `error_message`, `created_at`, `updated_at`) VALUES
(313, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 09:02:43', '2026-02-28 09:02:43'),
(314, 8, 'user3', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 09:05:14', '2026-02-28 09:05:14'),
(315, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 09:07:30', '2026-02-28 09:07:30'),
(316, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 09:07:41', '2026-02-28 09:07:41'),
(317, 8, 'user3', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 09:17:13', '2026-02-28 09:17:13'),
(318, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 09:18:01', '2026-02-28 09:18:01'),
(319, 8, 'user3', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 09:19:11', '2026-02-28 09:19:11'),
(320, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 09:20:44', '2026-02-28 09:20:44'),
(321, 8, 'user3', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 09:23:43', '2026-02-28 09:23:43'),
(322, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 09:24:19', '2026-02-28 09:24:19'),
(323, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 09:24:35', '2026-02-28 09:24:35'),
(324, 13, 'user6', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 09:44:03', '2026-02-28 09:44:03'),
(325, 8, 'user3', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 09:55:24', '2026-02-28 09:55:24'),
(326, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 09:55:49', '2026-02-28 09:55:49'),
(327, 13, 'user6', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 09:58:56', '2026-02-28 09:58:56'),
(328, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 10:03:22', '2026-02-28 10:03:22'),
(329, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 10:03:50', '2026-02-28 10:03:50'),
(330, 13, 'user6', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 10:05:52', '2026-02-28 10:05:52'),
(331, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 10:07:15', '2026-02-28 10:07:15'),
(332, 8, 'user3', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 10:08:10', '2026-02-28 10:08:10'),
(333, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 10:08:23', '2026-02-28 10:08:23'),
(334, 12, 'user5', 'unknown', 'LOGIN', 'auth', 'Failed login attempt - invalid password', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'failed', 'Invalid password', '2026-02-28 10:08:36', '2026-02-28 10:08:36'),
(335, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 10:08:43', '2026-02-28 10:08:43'),
(336, 13, 'user6', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 10:09:06', '2026-02-28 10:09:06'),
(337, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 10:09:42', '2026-02-28 10:09:42'),
(338, 13, 'user6', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 10:11:29', '2026-02-28 10:11:29'),
(339, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 10:12:37', '2026-02-28 10:12:37'),
(340, 13, 'user6', 'unknown', 'LOGIN', 'auth', 'Failed login attempt - invalid password', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'failed', 'Invalid password', '2026-02-28 10:14:21', '2026-02-28 10:14:21'),
(341, 13, 'user6', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 10:14:25', '2026-02-28 10:14:25'),
(342, 12, 'user5', 'unknown', 'LOGIN', 'auth', 'Failed login attempt - invalid password', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'failed', 'Invalid password', '2026-02-28 10:14:42', '2026-02-28 10:14:42'),
(343, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 10:14:49', '2026-02-28 10:14:49'),
(344, 13, 'user6', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 10:15:56', '2026-02-28 10:15:56'),
(345, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 10:16:14', '2026-02-28 10:16:14'),
(346, 13, 'user6', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 10:26:23', '2026-02-28 10:26:23'),
(347, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 10:26:37', '2026-02-28 10:26:37'),
(348, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 10:27:48', '2026-02-28 10:27:48'),
(349, 8, 'user3', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 10:32:17', '2026-02-28 10:32:17'),
(350, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 10:33:42', '2026-02-28 10:33:42'),
(351, 13, 'user6', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 10:34:10', '2026-02-28 10:34:10'),
(352, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 10:34:22', '2026-02-28 10:34:22'),
(353, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 10:37:35', '2026-02-28 10:37:35'),
(354, 8, 'user3', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 10:38:38', '2026-02-28 10:38:38'),
(355, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 10:40:26', '2026-02-28 10:40:26'),
(356, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 10:40:59', '2026-02-28 10:40:59'),
(357, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 14:35:45', '2026-02-28 14:35:45'),
(358, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 14:48:23', '2026-02-28 14:48:23'),
(359, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 14:50:45', '2026-02-28 14:50:45'),
(360, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 14:52:43', '2026-02-28 14:52:43'),
(361, 8, 'user3', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 14:52:58', '2026-02-28 14:52:58'),
(362, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 14:59:47', '2026-02-28 14:59:47'),
(363, 3, 'gita safitri', 'unknown', 'LOGIN', 'auth', 'Failed login attempt - invalid password', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'failed', 'Invalid password', '2026-02-28 15:32:51', '2026-02-28 15:32:51'),
(364, 3, 'gita safitri', 'unknown', 'LOGIN', 'auth', 'Failed login attempt - invalid password', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'failed', 'Invalid password', '2026-02-28 15:32:55', '2026-02-28 15:32:55'),
(365, 3, 'gita safitri', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 15:32:58', '2026-02-28 15:32:58'),
(366, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 15:45:05', '2026-02-28 15:45:05'),
(367, 9, 'user4', 'finance', 'CREATE', 'payroll', 'Generated payroll for employee ID: 5, Period: 2/2026', NULL, '{\"employee_id\":5,\"period_month\":2,\"period_year\":2026,\"net_salary\":729499924318,\"status\":\"created\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 16:13:07', '2026-02-28 16:13:07'),
(368, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 16:18:02', '2026-02-28 16:18:02'),
(369, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 16:19:41', '2026-02-28 16:19:41'),
(370, 9, 'user4', 'finance', 'CREATE', 'payroll', 'Generated payroll for employee ID: 5, Period: 2/2026', NULL, '{\"employee_id\":5,\"period_month\":2,\"period_year\":2026,\"net_salary\":729499714318,\"status\":\"created\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 16:33:02', '2026-02-28 16:33:02'),
(371, 9, 'user4', 'finance', 'CREATE', 'payroll', 'Generated payroll for employee ID: 5, Period: 2/2026', NULL, '{\"employee_id\":5,\"period_month\":2,\"period_year\":2026,\"net_salary\":7009318,\"status\":\"created\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 16:58:40', '2026-02-28 16:58:40'),
(372, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-02-28 17:20:51', '2026-02-28 17:20:51'),
(373, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-01 07:51:15', '2026-03-01 07:51:15'),
(374, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-01 08:56:51', '2026-03-01 08:56:51'),
(375, 9, 'user4', 'finance', 'CREATE', 'payroll', 'Generated payroll for employee ID: 5, Period: 2/2026', NULL, '{\"employee_id\":5,\"period_month\":2,\"period_year\":2026,\"net_salary\":7009318,\"status\":\"created\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-01 09:09:58', '2026-03-01 09:09:58'),
(376, 9, 'user4', 'finance', 'CREATE', 'payroll', 'Generated payroll for employee ID: 5, Period: 2/2026', NULL, '{\"employee_id\":5,\"period_month\":2,\"period_year\":2026,\"net_salary\":7009318,\"status\":\"created\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-01 09:13:00', '2026-03-01 09:13:00'),
(377, 9, 'user4', 'finance', 'CREATE', 'payroll', 'Generated payroll for employee ID: 5, Period: 2/2026', NULL, '{\"employee_id\":5,\"period_month\":2,\"period_year\":2026,\"net_salary\":7009318,\"status\":\"created\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-01 09:23:56', '2026-03-01 09:23:56'),
(378, 9, 'user4', 'finance', 'CREATE', 'payroll', 'Generated payroll for employee ID: 5, Period: 2/2026', NULL, '{\"employee_id\":5,\"period_month\":2,\"period_year\":2026,\"net_salary\":8284318,\"status\":\"created\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-01 09:30:04', '2026-03-01 09:30:04'),
(379, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-01 09:41:29', '2026-03-01 09:41:29'),
(380, 9, 'user4', 'finance', 'CREATE', 'payroll', 'Generated payroll for employee ID: 5, Period: 2/2026', NULL, '{\"employee_id\":5,\"period_month\":2,\"period_year\":2026,\"net_salary\":8284318,\"status\":\"created\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-01 09:55:46', '2026-03-01 09:55:46'),
(381, 9, 'user4', 'finance', 'CREATE', 'payroll', 'Generated payroll for employee ID: 5, Period: 2/2026', NULL, '{\"employee_id\":5,\"period_month\":2,\"period_year\":2026,\"net_salary\":8284318,\"status\":\"created\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-01 09:58:44', '2026-03-01 09:58:44'),
(382, 9, 'user4', 'finance', 'CREATE', 'payroll', 'Generated payroll for employee ID: 5, Period: 2/2026', NULL, '{\"employee_id\":5,\"period_month\":2,\"period_year\":2026,\"net_salary\":8284318,\"status\":\"created\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-01 10:02:11', '2026-03-01 10:02:11'),
(383, 9, 'user4', 'finance', 'CREATE', 'payroll', 'Generated payroll for employee ID: 5, Period: 2/2026', NULL, '{\"employee_id\":5,\"period_month\":2,\"period_year\":2026,\"net_salary\":8284318,\"status\":\"updated\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-01 10:06:09', '2026-03-01 10:06:09'),
(384, 9, 'user4', 'finance', 'CREATE', 'payroll', 'Generated payroll for employee ID: 5, Period: 2/2026', NULL, '{\"employee_id\":5,\"period_month\":2,\"period_year\":2026,\"net_salary\":8384318,\"status\":\"updated\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-01 10:14:06', '2026-03-01 10:14:06'),
(385, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-01 10:14:52', '2026-03-01 10:14:52'),
(386, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-01 12:38:48', '2026-03-01 12:38:48'),
(387, 8, 'user3', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-01 14:49:26', '2026-03-01 14:49:26'),
(388, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-01 14:50:50', '2026-03-01 14:50:50'),
(389, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-01 14:53:31', '2026-03-01 14:53:31'),
(390, 13, 'user6', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-01 14:54:46', '2026-03-01 14:54:46'),
(391, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-01 14:54:56', '2026-03-01 14:54:56'),
(392, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-01 15:04:35', '2026-03-01 15:04:35'),
(393, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-01 15:12:12', '2026-03-01 15:12:12'),
(394, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-01 15:12:31', '2026-03-01 15:12:31'),
(395, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-01 15:13:29', '2026-03-01 15:13:29'),
(396, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-01 15:20:34', '2026-03-01 15:20:34'),
(397, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-01 15:21:04', '2026-03-01 15:21:04'),
(398, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-01 15:32:55', '2026-03-01 15:32:55'),
(399, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-01 15:52:49', '2026-03-01 15:52:49'),
(400, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-02 10:18:40', '2026-03-02 10:18:40'),
(401, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-02 11:38:01', '2026-03-02 11:38:01'),
(402, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-02 11:51:24', '2026-03-02 11:51:24'),
(403, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-02 11:51:58', '2026-03-02 11:51:58'),
(404, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-02 11:53:56', '2026-03-02 11:53:56'),
(405, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-02 12:10:53', '2026-03-02 12:10:53'),
(406, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-02 12:11:07', '2026-03-02 12:11:07'),
(407, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-02 12:12:16', '2026-03-02 12:12:16'),
(408, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-02 12:29:45', '2026-03-02 12:29:45'),
(409, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-02 12:35:11', '2026-03-02 12:35:11'),
(410, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-02 12:35:35', '2026-03-02 12:35:35'),
(411, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-02 15:07:50', '2026-03-02 15:07:50'),
(412, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-02 15:27:45', '2026-03-02 15:27:45'),
(413, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-02 15:28:13', '2026-03-02 15:28:13'),
(414, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-02 16:03:35', '2026-03-02 16:03:35'),
(415, 8, 'user3', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-02 16:11:29', '2026-03-02 16:11:29'),
(416, 9, 'user4', 'unknown', 'LOGIN', 'auth', 'Failed login attempt - invalid password', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'failed', 'Invalid password', '2026-03-02 16:11:48', '2026-03-02 16:11:48'),
(417, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-02 16:11:50', '2026-03-02 16:11:50'),
(418, 8, 'user3', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-02 16:13:59', '2026-03-02 16:13:59'),
(419, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-02 16:17:46', '2026-03-02 16:17:46'),
(420, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-02 16:33:10', '2026-03-02 16:33:10'),
(421, 8, 'user3', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-02 16:35:45', '2026-03-02 16:35:45'),
(422, 8, 'user3', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-02 16:36:44', '2026-03-02 16:36:44'),
(423, 13, 'user6', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-02 16:42:35', '2026-03-02 16:42:35'),
(424, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-02 16:43:37', '2026-03-02 16:43:37'),
(425, 8, 'user3', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-02 17:10:32', '2026-03-02 17:10:32'),
(426, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-03 10:39:47', '2026-03-03 10:39:47'),
(427, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-03 10:41:53', '2026-03-03 10:41:53'),
(428, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-03 10:43:08', '2026-03-03 10:43:08'),
(429, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-03 10:48:44', '2026-03-03 10:48:44'),
(430, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-03 14:23:10', '2026-03-03 14:23:10'),
(431, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-03 14:23:51', '2026-03-03 14:23:51'),
(432, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-03 14:43:36', '2026-03-03 14:43:36'),
(433, 8, 'user3', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-03 14:44:33', '2026-03-03 14:44:33'),
(434, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-03 14:46:19', '2026-03-03 14:46:19'),
(435, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-03 14:47:02', '2026-03-03 14:47:02'),
(436, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-03 14:48:08', '2026-03-03 14:48:08'),
(437, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-03 15:49:22', '2026-03-03 15:49:22'),
(438, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-03 16:00:20', '2026-03-03 16:00:20'),
(439, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-03 16:24:33', '2026-03-03 16:24:33'),
(440, 9, 'user4', 'finance', 'CREATE', 'payroll', 'Generated payroll for employee ID: 5, Period: 2/2026', NULL, '{\"employee_id\":5,\"period_month\":2,\"period_year\":2026,\"net_salary\":8434318,\"status\":\"created\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-03 16:24:56', '2026-03-03 16:24:56'),
(441, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-03 16:25:36', '2026-03-03 16:25:36'),
(442, 8, 'user3', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-03 16:27:24', '2026-03-03 16:27:24'),
(443, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-03 16:27:38', '2026-03-03 16:27:38'),
(444, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-03 16:29:05', '2026-03-03 16:29:05'),
(445, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-03 16:30:48', '2026-03-03 16:30:48'),
(446, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-04 07:27:49', '2026-03-04 07:27:49'),
(447, 12, 'user5', 'unknown', 'LOGIN', 'auth', 'Failed login attempt - invalid password', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'failed', 'Invalid password', '2026-03-04 07:34:47', '2026-03-04 07:34:47'),
(448, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-04 07:34:51', '2026-03-04 07:34:51'),
(449, 9, 'user4', 'unknown', 'LOGIN', 'auth', 'Failed login attempt - invalid password', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'failed', 'Invalid password', '2026-03-04 07:35:28', '2026-03-04 07:35:28'),
(450, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-04 07:35:31', '2026-03-04 07:35:31'),
(451, 8, 'user3', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-04 07:36:51', '2026-03-04 07:36:51'),
(452, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-04 07:37:23', '2026-03-04 07:37:23'),
(453, 8, 'user3', 'unknown', 'LOGIN', 'auth', 'Failed login attempt - invalid password', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'failed', 'Invalid password', '2026-03-04 07:37:55', '2026-03-04 07:37:55'),
(454, 8, 'user3', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-04 07:37:57', '2026-03-04 07:37:57'),
(455, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-04 07:38:20', '2026-03-04 07:38:20'),
(456, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-04 07:39:08', '2026-03-04 07:39:08'),
(457, 8, 'user3', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-04 07:40:31', '2026-03-04 07:40:31'),
(458, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-04 07:43:52', '2026-03-04 07:43:52'),
(459, 9, 'user4', 'finance', 'CREATE', 'payroll', 'Generated payroll for employee ID: 5, Period: 2/2026', NULL, '{\"employee_id\":5,\"period_month\":2,\"period_year\":2026,\"net_salary\":9434318,\"status\":\"created\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-04 07:52:20', '2026-03-04 07:52:20'),
(460, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-04 09:08:20', '2026-03-04 09:08:20'),
(461, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-04 09:10:50', '2026-03-04 09:10:50'),
(462, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-04 09:19:30', '2026-03-04 09:19:30'),
(463, 8, 'user3', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-04 09:20:02', '2026-03-04 09:20:02'),
(464, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-04 09:53:15', '2026-03-04 09:53:15'),
(465, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-04 09:55:32', '2026-03-04 09:55:32'),
(466, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-04 09:57:05', '2026-03-04 09:57:05'),
(467, 8, 'user3', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-04 10:09:47', '2026-03-04 10:09:47'),
(468, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-04 10:10:17', '2026-03-04 10:10:17'),
(469, 9, 'user4', 'finance', 'CREATE', 'payroll', 'Generated payroll for employee ID: 5, Period: 2/2026', NULL, '{\"employee_id\":5,\"period_month\":2,\"period_year\":2026,\"net_salary\":8221753,\"status\":\"created\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-04 10:18:06', '2026-03-04 10:18:06'),
(470, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-04 10:19:21', '2026-03-04 10:19:21'),
(471, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-04 10:20:35', '2026-03-04 10:20:35'),
(472, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-04 10:23:31', '2026-03-04 10:23:31'),
(473, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-04 10:25:58', '2026-03-04 10:25:58'),
(474, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-04 10:26:22', '2026-03-04 10:26:22'),
(475, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-04 10:31:40', '2026-03-04 10:31:40'),
(476, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-04 13:39:51', '2026-03-04 13:39:51'),
(477, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-04 14:10:16', '2026-03-04 14:10:16'),
(478, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-04 14:10:41', '2026-03-04 14:10:41'),
(479, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-04 14:57:36', '2026-03-04 14:57:36'),
(480, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-04 15:04:08', '2026-03-04 15:04:08'),
(481, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-04 15:06:00', '2026-03-04 15:06:00'),
(482, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-04 15:13:05', '2026-03-04 15:13:05'),
(483, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-04 15:13:45', '2026-03-04 15:13:45');
INSERT INTO `activity_logs` (`id`, `user_id`, `username`, `role`, `action`, `module`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `status`, `error_message`, `created_at`, `updated_at`) VALUES
(484, 8, 'user3', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-04 15:20:11', '2026-03-04 15:20:11'),
(485, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-04 15:23:05', '2026-03-04 15:23:05'),
(486, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-04 15:23:24', '2026-03-04 15:23:24'),
(487, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-04 15:35:46', '2026-03-04 15:35:46'),
(488, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-04 15:36:52', '2026-03-04 15:36:52'),
(489, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-04 15:41:33', '2026-03-04 15:41:33'),
(490, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-04 15:42:00', '2026-03-04 15:42:00'),
(491, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-04 15:48:46', '2026-03-04 15:48:46'),
(492, 9, 'user4', 'unknown', 'LOGIN', 'auth', 'Failed login attempt - invalid password', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'failed', 'Invalid password', '2026-03-04 15:49:11', '2026-03-04 15:49:11'),
(493, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-04 15:49:13', '2026-03-04 15:49:13'),
(494, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-04 15:56:49', '2026-03-04 15:56:49'),
(495, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-04 15:57:57', '2026-03-04 15:57:57'),
(496, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-04 16:08:29', '2026-03-04 16:08:29'),
(497, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-04 16:16:40', '2026-03-04 16:16:40'),
(498, 9, 'user4', 'unknown', 'LOGIN', 'auth', 'Failed login attempt - invalid password', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'failed', 'Invalid password', '2026-03-04 16:19:16', '2026-03-04 16:19:16'),
(499, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-04 16:19:18', '2026-03-04 16:19:18'),
(500, 8, 'user3', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-04 16:20:20', '2026-03-04 16:20:20'),
(501, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-04 16:20:36', '2026-03-04 16:20:36'),
(502, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-04 16:20:51', '2026-03-04 16:20:51'),
(503, 9, 'user4', 'finance', 'CREATE', 'payroll', 'Generated payroll for employee ID: 5, Period: 2/2026', NULL, '{\"employee_id\":5,\"period_month\":2,\"period_year\":2026,\"net_salary\":8221753,\"status\":\"created\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-04 16:21:19', '2026-03-04 16:21:19'),
(504, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-04 16:21:32', '2026-03-04 16:21:32'),
(505, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-04 16:25:26', '2026-03-04 16:25:26'),
(506, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-04 16:26:33', '2026-03-04 16:26:33'),
(507, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-04 16:28:16', '2026-03-04 16:28:16'),
(508, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-04 16:29:10', '2026-03-04 16:29:10'),
(509, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-04 16:29:33', '2026-03-04 16:29:33'),
(510, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-04 16:29:43', '2026-03-04 16:29:43'),
(511, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-04 16:29:57', '2026-03-04 16:29:57'),
(512, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-04 16:30:33', '2026-03-04 16:30:33'),
(513, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-04 16:30:52', '2026-03-04 16:30:52'),
(514, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-04 16:31:08', '2026-03-04 16:31:08'),
(515, 13, 'user6', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-05 14:31:24', '2026-03-05 14:31:24'),
(516, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-05 14:40:33', '2026-03-05 14:40:33'),
(517, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-05 14:52:01', '2026-03-05 14:52:01'),
(518, 9, 'user4', 'unknown', 'LOGIN', 'auth', 'Failed login attempt - invalid password', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'failed', 'Invalid password', '2026-03-05 15:00:48', '2026-03-05 15:00:48'),
(519, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-05 15:00:49', '2026-03-05 15:00:49'),
(520, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-05 15:09:35', '2026-03-05 15:09:35'),
(521, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-05 15:15:06', '2026-03-05 15:15:06'),
(522, 9, 'user4', 'finance', 'CREATE', 'payroll', 'Generated payroll for employee ID: 12, Period: 2/2026', NULL, '{\"employee_id\":12,\"period_month\":2,\"period_year\":2026,\"net_salary\":10545000,\"status\":\"created\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-05 15:16:56', '2026-03-05 15:16:56'),
(523, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-05 15:17:27', '2026-03-05 15:17:27'),
(524, 13, 'user6', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-05 15:19:25', '2026-03-05 15:19:25'),
(525, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-05 15:19:55', '2026-03-05 15:19:55'),
(526, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-05 15:24:57', '2026-03-05 15:24:57'),
(527, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-05 15:25:19', '2026-03-05 15:25:19'),
(528, 13, 'user6', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-05 15:28:13', '2026-03-05 15:28:13'),
(529, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-05 15:29:04', '2026-03-05 15:29:04'),
(530, 13, 'user6', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-05 15:34:37', '2026-03-05 15:34:37'),
(531, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-05 15:36:26', '2026-03-05 15:36:26'),
(532, 9, 'user4', 'finance', 'CREATE', 'payroll', 'Generated payroll for employee ID: 12, Period: 2/2026', NULL, '{\"employee_id\":12,\"period_month\":2,\"period_year\":2026,\"net_salary\":10495000,\"status\":\"created\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-05 15:46:58', '2026-03-05 15:46:58'),
(533, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-05 15:48:30', '2026-03-05 15:48:30'),
(534, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-05 15:50:22', '2026-03-05 15:50:22'),
(535, 13, 'user6', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-05 15:50:37', '2026-03-05 15:50:37'),
(536, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-05 15:51:24', '2026-03-05 15:51:24'),
(537, 13, 'user6', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-05 15:51:38', '2026-03-05 15:51:38'),
(538, 9, 'user4', 'unknown', 'LOGIN', 'auth', 'Failed login attempt - invalid password', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'failed', 'Invalid password', '2026-03-05 15:52:24', '2026-03-05 15:52:24'),
(539, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-05 15:52:27', '2026-03-05 15:52:27'),
(540, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-05 15:57:43', '2026-03-05 15:57:43'),
(541, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-05 15:58:10', '2026-03-05 15:58:10'),
(542, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-05 15:58:31', '2026-03-05 15:58:31'),
(543, 8, 'user3', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-06 14:44:09', '2026-03-06 14:44:09'),
(544, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-06 14:45:08', '2026-03-06 14:45:08'),
(545, 8, 'user3', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-06 15:26:42', '2026-03-06 15:26:42'),
(546, 13, 'user6', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-06 15:41:38', '2026-03-06 15:41:38'),
(547, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-06 15:49:14', '2026-03-06 15:49:14'),
(548, 13, 'user6', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-06 15:50:43', '2026-03-06 15:50:43'),
(549, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-06 15:51:12', '2026-03-06 15:51:12'),
(550, 13, 'user6', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-06 15:57:01', '2026-03-06 15:57:01'),
(551, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-06 15:58:05', '2026-03-06 15:58:05'),
(552, 13, 'user6', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-06 15:59:31', '2026-03-06 15:59:31'),
(553, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-06 16:00:41', '2026-03-06 16:00:41'),
(554, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-06 16:06:50', '2026-03-06 16:06:50'),
(555, 9, 'user4', 'finance', 'CREATE', 'payroll', 'Generated payroll for employee ID: 13, Period: 2/2026', NULL, '{\"employee_id\":13,\"period_month\":2,\"period_year\":2026,\"net_salary\":10000000,\"status\":\"created\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-06 16:08:35', '2026-03-06 16:08:35'),
(556, 13, 'user6', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-06 16:08:58', '2026-03-06 16:08:58'),
(557, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-06 16:09:58', '2026-03-06 16:09:58'),
(558, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-06 16:11:48', '2026-03-06 16:11:48'),
(559, 13, 'user6', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-06 16:12:17', '2026-03-06 16:12:17'),
(560, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-06 16:36:16', '2026-03-06 16:36:16'),
(561, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-06 16:40:28', '2026-03-06 16:40:28'),
(562, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-06 16:43:47', '2026-03-06 16:43:47'),
(563, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-06 17:15:12', '2026-03-06 17:15:12'),
(564, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-06 17:42:59', '2026-03-06 17:42:59'),
(565, 12, 'user5', 'unknown', 'LOGIN', 'auth', 'Failed login attempt - invalid password', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'failed', 'Invalid password', '2026-03-06 17:43:21', '2026-03-06 17:43:21'),
(566, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-06 17:43:22', '2026-03-06 17:43:22'),
(567, 5, 'shafira', 'unknown', 'LOGIN', 'auth', 'Failed login attempt - invalid password', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'failed', 'Invalid password', '2026-03-06 17:51:55', '2026-03-06 17:51:55'),
(568, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-06 17:51:56', '2026-03-06 17:51:56'),
(569, 8, 'user3', 'unknown', 'LOGIN', 'auth', 'Failed login attempt - invalid password', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'failed', 'Invalid password', '2026-03-07 15:07:24', '2026-03-07 15:07:24'),
(570, 8, 'user3', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-07 15:07:27', '2026-03-07 15:07:27'),
(571, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-07 15:07:56', '2026-03-07 15:07:56'),
(572, 8, 'user3', 'unknown', 'LOGIN', 'auth', 'Blocked login - account inactive', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'failed', 'Account inactive', '2026-03-07 15:12:29', '2026-03-07 15:12:29'),
(573, 8, 'user3', 'unknown', 'LOGIN', 'auth', 'Blocked login - account inactive', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'failed', 'Account inactive', '2026-03-07 15:12:43', '2026-03-07 15:12:43'),
(574, 8, 'user3', 'unknown', 'LOGIN', 'auth', 'Blocked login - account inactive', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'failed', 'Account inactive', '2026-03-07 15:12:44', '2026-03-07 15:12:44'),
(575, 8, 'user3', 'unknown', 'LOGIN', 'auth', 'Blocked login - account inactive', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'failed', 'Account inactive', '2026-03-07 15:14:21', '2026-03-07 15:14:21'),
(576, 8, 'user3', 'unknown', 'LOGIN', 'auth', 'Blocked login - account inactive', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'failed', 'Account inactive', '2026-03-07 15:16:19', '2026-03-07 15:16:19'),
(577, 8, 'user3', 'unknown', 'LOGIN', 'auth', 'Blocked login - account inactive', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'failed', 'Account inactive', '2026-03-07 15:16:20', '2026-03-07 15:16:20'),
(578, 8, 'user3', 'unknown', 'LOGIN', 'auth', 'Blocked login - account inactive', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'failed', 'Account inactive', '2026-03-07 15:18:05', '2026-03-07 15:18:05'),
(579, 8, 'user3', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-07 15:26:23', '2026-03-07 15:26:23'),
(580, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-07 15:27:37', '2026-03-07 15:27:37'),
(581, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-07 15:31:54', '2026-03-07 15:31:54'),
(582, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-07 15:37:55', '2026-03-07 15:37:55'),
(583, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-07 16:08:36', '2026-03-07 16:08:36'),
(584, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-07 16:14:13', '2026-03-07 16:14:13'),
(585, 13, 'user6', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-07 16:15:55', '2026-03-07 16:15:55'),
(586, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-07 16:39:04', '2026-03-07 16:39:04'),
(587, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-07 16:58:26', '2026-03-07 16:58:26'),
(588, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-07 17:04:02', '2026-03-07 17:04:02'),
(589, 9, 'user4', 'finance', 'CREATE', 'payroll', 'Generated payroll for employee ID: 9, Period: 2/2026', NULL, '{\"employee_id\":9,\"period_month\":2,\"period_year\":2026,\"net_salary\":13223850,\"status\":\"created\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-07 17:13:39', '2026-03-07 17:13:39'),
(590, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-07 17:15:05', '2026-03-07 17:15:05'),
(591, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-07 17:16:07', '2026-03-07 17:16:07'),
(592, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-07 17:16:33', '2026-03-07 17:16:33'),
(593, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-07 17:19:19', '2026-03-07 17:19:19'),
(594, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-07 17:20:46', '2026-03-07 17:20:46'),
(595, 13, 'user6', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-07 17:32:55', '2026-03-07 17:32:55'),
(596, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-07 17:33:08', '2026-03-07 17:33:08'),
(597, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-07 17:46:30', '2026-03-07 17:46:30'),
(598, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-07 17:58:18', '2026-03-07 17:58:18'),
(599, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-08 09:32:13', '2026-03-08 09:32:13'),
(600, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-08 09:33:05', '2026-03-08 09:33:05'),
(601, 13, 'user6', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-08 09:51:59', '2026-03-08 09:51:59'),
(602, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-08 09:52:13', '2026-03-08 09:52:13'),
(603, 13, 'user6', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-08 10:02:50', '2026-03-08 10:02:50'),
(604, 13, 'user6', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-08 10:03:33', '2026-03-08 10:03:33'),
(605, 12, 'user5', 'unknown', 'LOGIN', 'auth', 'Failed login attempt - invalid password', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'failed', 'Invalid password', '2026-03-08 10:08:12', '2026-03-08 10:08:12'),
(606, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-08 10:08:17', '2026-03-08 10:08:17'),
(607, 13, 'user6', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-08 10:13:29', '2026-03-08 10:13:29'),
(608, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-08 10:14:58', '2026-03-08 10:14:58'),
(609, 13, 'user6', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-08 10:26:27', '2026-03-08 10:26:27'),
(610, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-08 10:27:31', '2026-03-08 10:27:31'),
(611, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-08 13:56:05', '2026-03-08 13:56:05'),
(612, 12, 'user5', 'atasan', 'CREATE', 'auth', 'Created new staff account: user7 (user7)', NULL, '{\"username\":\"user7\",\"email\":\"user7@gmail.com\",\"full_name\":\"user7\",\"position_id\":6,\"employment_status\":\"intern\",\"roles\":[\"pegawai\"]}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-08 14:00:39', '2026-03-08 14:00:39'),
(613, 12, 'user5', 'hr', 'UPDATE', 'employees', 'Updated employee data for ID: 1', NULL, '{\"full_name\":\"Yuliana Putri \",\"gender\":\"\",\"birth_place\":\"\",\"date_of_birth\":\"\",\"marital_status\":\"\",\"nationality\":\"Indonesian\",\"address\":\"\",\"position_id\":9,\"join_date\":\"2026-01-10\",\"basic_salary\":7000000,\"employment_status\":\"permanent\",\"phone\":\"08123456789\",\"email\":\"yulianaputri@otakkanan.co.id\",\"nik\":\"\",\"npwp\":\"\",\"bank_account\":\"\",\"account_holder_name\":\"\",\"bank_name\":\"\",\"bpjs_number\":\"\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-08 14:01:05', '2026-03-08 14:01:05'),
(614, 12, 'user5', 'hr', 'UPDATE', 'employees', 'Updated employee data for ID: 1', NULL, '{\"full_name\":\"Yuliana Putri \",\"gender\":\"\",\"birth_place\":\"\",\"date_of_birth\":\"\",\"marital_status\":\"\",\"nationality\":\"Indonesian\",\"address\":\"\",\"position_id\":4,\"join_date\":\"2026-01-09\",\"basic_salary\":8000000,\"employment_status\":\"permanent\",\"phone\":\"08123456789\",\"email\":\"yulianaputri@otakkanan.co.id\",\"nik\":\"\",\"npwp\":\"\",\"bank_account\":\"\",\"account_holder_name\":\"\",\"bank_name\":\"\",\"bpjs_number\":\"\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-08 14:01:20', '2026-03-08 14:01:20'),
(615, 12, 'user5', 'hr', 'UPDATE', 'employees', 'Updated employee data for ID: 2', NULL, '{\"full_name\":\"Dimas Setia Budi\",\"gender\":\"\",\"birth_place\":\"\",\"date_of_birth\":\"\",\"marital_status\":\"\",\"nationality\":\"Indonesian\",\"address\":\"\",\"position_id\":9,\"join_date\":\"\",\"basic_salary\":7000000,\"employment_status\":\"permanent\",\"phone\":\"08111111111\",\"email\":\"dimassetiabudi@otakkanan.co.id\",\"nik\":\"\",\"npwp\":\"\",\"bank_account\":\"\",\"account_holder_name\":\"\",\"bank_name\":\"\",\"bpjs_number\":\"\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-08 14:03:09', '2026-03-08 14:03:09'),
(616, 12, 'user5', 'hr', 'UPDATE', 'employees', 'Updated employee data for ID: 3', NULL, '{\"full_name\":\"Gita Safitri\",\"gender\":\"\",\"birth_place\":\"\",\"date_of_birth\":\"\",\"marital_status\":\"\",\"nationality\":\"Indonesian\",\"address\":\"\",\"position_id\":4,\"join_date\":\"2026-01-10\",\"basic_salary\":8000000,\"employment_status\":\"permanent\",\"phone\":\"22222222\",\"email\":\"gitasafitri@otakkanan.co.id\",\"nik\":\"\",\"npwp\":\"\",\"bank_account\":\"\",\"account_holder_name\":\"\",\"bank_name\":\"\",\"bpjs_number\":\"\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-08 14:03:31', '2026-03-08 14:03:31'),
(617, 12, 'user5', 'hr', 'DELETE', 'employees', 'Deleted employee ID: 14', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-08 14:06:41', '2026-03-08 14:06:41'),
(618, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-08 14:19:40', '2026-03-08 14:19:40'),
(619, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-08 14:19:57', '2026-03-08 14:19:57'),
(620, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-08 15:19:59', '2026-03-08 15:19:59'),
(621, 13, 'user6', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-10 15:23:08', '2026-03-10 15:23:08'),
(622, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-10 15:23:33', '2026-03-10 15:23:33'),
(623, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-10 15:27:56', '2026-03-10 15:27:56'),
(624, 5, 'unknown', 'pegawai', 'LOGOUT', 'auth', 'User logged out', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-10 15:28:01', '2026-03-10 15:28:01'),
(625, 15, 'user1', 'kandidat', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-10 15:29:08', '2026-03-10 15:29:08'),
(626, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-10 15:31:35', '2026-03-10 15:31:35'),
(627, 13, 'user6', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-10 15:31:51', '2026-03-10 15:31:51'),
(628, 12, 'user5', 'unknown', 'LOGIN', 'auth', 'Failed login attempt - invalid password', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'failed', 'Invalid password', '2026-03-10 15:34:38', '2026-03-10 15:34:38'),
(629, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-10 15:34:42', '2026-03-10 15:34:42'),
(630, 13, 'user6', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-10 15:50:55', '2026-03-10 15:50:55'),
(631, 13, 'user6', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-10 16:19:51', '2026-03-10 16:19:51'),
(632, 13, 'user6', 'admin', 'CREATE', 'auth', 'Created new staff account: user7 (user7)', NULL, '{\"username\":\"user7\",\"email\":\"user7@gmail.com\",\"full_name\":\"user7\",\"position_id\":13,\"employment_status\":\"permanent\",\"roles\":[\"pegawai\"]}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-10 16:20:42', '2026-03-10 16:20:42'),
(633, 13, 'user6', 'admin', 'DELETE', 'employees', 'Deleted employee ID: 15', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-10 16:20:46', '2026-03-10 16:20:46'),
(634, 13, 'admin', 'admin', 'RESTORE', 'employees', 'Restored employees ID: 15 from activity log ID: 633', NULL, '{\"activity_log_id\":633,\"target_id\":15}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-10 16:20:53', '2026-03-10 16:20:53'),
(635, 13, 'admin', 'admin', 'RESTORE', 'employees', 'Restored employees ID: 15 from activity log ID: 633', NULL, '{\"activity_log_id\":633,\"target_id\":15}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-10 16:21:08', '2026-03-10 16:21:08'),
(636, 13, 'admin', 'admin', 'RESTORE', 'employees', 'Restored employees ID: 14 from activity log ID: 617', NULL, '{\"activity_log_id\":617,\"target_id\":14}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-10 16:23:53', '2026-03-10 16:23:53'),
(637, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-10 16:32:10', '2026-03-10 16:32:10'),
(638, 13, 'user6', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-10 16:57:20', '2026-03-10 16:57:20'),
(639, 8, 'user3', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-10 17:04:12', '2026-03-10 17:04:12'),
(640, 9, 'user4', 'unknown', 'LOGIN', 'auth', 'Failed login attempt - invalid password', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'failed', 'Invalid password', '2026-03-10 17:42:54', '2026-03-10 17:42:54'),
(641, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-10 17:42:57', '2026-03-10 17:42:57'),
(642, 13, 'user6', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-12 14:37:10', '2026-03-12 14:37:10'),
(643, 13, 'user6', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-12 15:38:44', '2026-03-12 15:38:44'),
(644, 9, 'user4', 'unknown', 'LOGIN', 'auth', 'Failed login attempt - invalid password', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'failed', 'Invalid password', '2026-03-12 15:50:27', '2026-03-12 15:50:27'),
(645, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-12 15:50:30', '2026-03-12 15:50:30'),
(646, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-12 15:50:49', '2026-03-12 15:50:49'),
(647, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-13 06:06:26', '2026-03-13 06:06:26'),
(648, 13, 'user6', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-13 06:26:50', '2026-03-13 06:26:50'),
(649, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-13 06:27:08', '2026-03-13 06:27:08');
INSERT INTO `activity_logs` (`id`, `user_id`, `username`, `role`, `action`, `module`, `description`, `old_values`, `new_values`, `ip_address`, `user_agent`, `status`, `error_message`, `created_at`, `updated_at`) VALUES
(650, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-13 08:16:01', '2026-03-13 08:16:01'),
(651, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-13 09:52:21', '2026-03-13 09:52:21'),
(652, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-13 12:59:32', '2026-03-13 12:59:32'),
(653, 16, 'user7', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-13 13:01:03', '2026-03-13 13:01:03'),
(654, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-13 13:03:28', '2026-03-13 13:03:28'),
(655, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-13 14:09:20', '2026-03-13 14:09:20'),
(656, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-13 15:10:33', '2026-03-13 15:10:33'),
(657, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-13 16:11:21', '2026-03-13 16:11:21'),
(658, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-13 17:22:13', '2026-03-13 17:22:13'),
(659, 9, 'user4', 'finance', 'CREATE', 'payroll', 'Generated payroll for employee ID: 5, Period: 2/2026', NULL, '{\"employee_id\":5,\"period_month\":2,\"period_year\":2026,\"net_salary\":10521753,\"status\":\"updated\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-13 17:43:21', '2026-03-13 17:43:21'),
(660, 9, 'user4', 'finance', 'CREATE', 'payroll', 'Generated payroll for employee ID: 15, Period: 2/2026', NULL, '{\"employee_id\":15,\"period_month\":2,\"period_year\":2026,\"net_salary\":1918333,\"status\":\"created\"}', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-13 17:44:16', '2026-03-13 17:44:16'),
(661, 8, 'user3', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-13 18:08:10', '2026-03-13 18:08:10'),
(662, 13, 'user6', 'admin', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-13 18:09:00', '2026-03-13 18:09:00'),
(663, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-13 18:10:48', '2026-03-13 18:10:48'),
(664, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-14 07:42:53', '2026-03-14 07:42:53'),
(665, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-14 13:15:53', '2026-03-14 13:15:53'),
(666, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-14 13:23:58', '2026-03-14 13:23:58'),
(667, 8, 'user3', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-14 15:00:00', '2026-03-14 15:00:00'),
(668, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-14 16:25:13', '2026-03-14 16:25:13'),
(669, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-14 16:42:36', '2026-03-14 16:42:36'),
(670, 12, 'user5', 'unknown', 'LOGIN', 'auth', 'Failed login attempt - invalid password', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'failed', 'Invalid password', '2026-03-14 17:30:36', '2026-03-14 17:30:36'),
(671, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-14 17:30:39', '2026-03-14 17:30:39'),
(672, 12, 'user5', 'hr', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-14 17:48:08', '2026-03-14 17:48:08'),
(673, 16, 'user7', 'kandidat', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-15 07:45:39', '2026-03-15 07:45:39'),
(674, 16, 'user7', 'kandidat', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36 Edg/145.0.0.0', 'success', NULL, '2026-03-15 07:46:05', '2026-03-15 07:46:05'),
(675, 16, 'user7', 'kandidat', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36 Edg/146.0.0.0', 'success', NULL, '2026-03-15 14:51:19', '2026-03-15 14:51:19'),
(676, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36 Edg/146.0.0.0', 'success', NULL, '2026-03-15 15:44:01', '2026-03-15 15:44:01'),
(684, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36 Edg/146.0.0.0', 'success', NULL, '2026-03-16 07:17:39', '2026-03-16 07:17:39'),
(686, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36 Edg/146.0.0.0', 'success', NULL, '2026-03-16 07:29:52', '2026-03-16 07:29:52'),
(689, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36 Edg/146.0.0.0', 'success', NULL, '2026-03-16 09:28:21', '2026-03-16 09:28:21'),
(695, 19, 'user9', 'kandidat', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36 Edg/146.0.0.0', 'success', NULL, '2026-03-16 17:09:28', '2026-03-16 17:09:28'),
(696, 19, 'user9', 'kandidat', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36 Edg/146.0.0.0', 'success', NULL, '2026-03-16 17:30:40', '2026-03-16 17:30:40'),
(697, 19, 'user9', 'kandidat', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36 Edg/146.0.0.0', 'success', NULL, '2026-03-16 18:34:15', '2026-03-16 18:34:15'),
(698, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36 Edg/146.0.0.0', 'success', NULL, '2026-03-16 18:39:27', '2026-03-16 18:39:27'),
(699, 9, 'user4', 'unknown', 'LOGIN', 'auth', 'Failed login attempt - invalid password', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36 Edg/146.0.0.0', 'failed', 'Invalid password', '2026-03-16 18:39:50', '2026-03-16 18:39:50'),
(700, 9, 'user4', 'finance', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36 Edg/146.0.0.0', 'success', NULL, '2026-03-16 18:39:55', '2026-03-16 18:39:55'),
(701, 19, 'user9', 'kandidat', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36 Edg/146.0.0.0', 'success', NULL, '2026-03-17 10:12:36', '2026-03-17 10:12:36'),
(702, 19, 'user9', 'kandidat', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36 Edg/146.0.0.0', 'success', NULL, '2026-03-17 10:48:29', '2026-03-17 10:48:29'),
(703, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36 Edg/146.0.0.0', 'success', NULL, '2026-03-17 10:57:53', '2026-03-17 10:57:53'),
(704, 5, 'shafira', 'pegawai', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36 Edg/146.0.0.0', 'success', NULL, '2026-03-17 10:58:06', '2026-03-17 10:58:06'),
(705, 19, 'user9', 'kandidat', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36 Edg/146.0.0.0', 'success', NULL, '2026-03-17 14:14:59', '2026-03-17 14:14:59'),
(706, 19, 'user9', 'kandidat', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36 Edg/146.0.0.0', 'success', NULL, '2026-03-17 15:28:01', '2026-03-17 15:28:01'),
(707, 19, 'user9', 'kandidat', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36 Edg/146.0.0.0', 'success', NULL, '2026-03-17 15:30:35', '2026-03-17 15:30:35'),
(708, 19, 'user9', 'kandidat', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36 Edg/146.0.0.0', 'success', NULL, '2026-03-17 17:07:29', '2026-03-17 17:07:29'),
(709, 19, 'user9', 'kandidat', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36 Edg/146.0.0.0', 'success', NULL, '2026-03-17 17:28:18', '2026-03-17 17:28:18'),
(710, 19, 'user9', 'kandidat', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36 Edg/146.0.0.0', 'success', NULL, '2026-03-17 17:40:32', '2026-03-17 17:40:32'),
(711, 19, 'user9', 'kandidat', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36 Edg/146.0.0.0', 'success', NULL, '2026-03-17 18:00:58', '2026-03-17 18:00:58'),
(712, 19, 'user9', 'kandidat', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36 Edg/146.0.0.0', 'success', NULL, '2026-03-17 19:44:36', '2026-03-17 19:44:36'),
(713, 19, 'user9', 'kandidat', 'LOGIN', 'auth', 'Successful login', NULL, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36 Edg/146.0.0.0', 'success', NULL, '2026-03-19 07:40:27', '2026-03-19 07:40:27');

-- --------------------------------------------------------

--
-- Table structure for table `applications`
--

CREATE TABLE `applications` (
  `id` int(11) NOT NULL,
  `candidate_id` int(11) NOT NULL,
  `job_opening_id` int(11) NOT NULL,
  `cover_letter` text DEFAULT NULL,
  `cv_file` varchar(255) DEFAULT NULL,
  `portfolio_file` varchar(255) DEFAULT NULL,
  `ijazah_file` varchar(255) DEFAULT NULL,
  `transcript_file` varchar(255) DEFAULT NULL,
  `certificate_file` varchar(255) DEFAULT NULL,
  `ktp_file` varchar(255) DEFAULT NULL,
  `photo_file` varchar(255) DEFAULT NULL,
  `reference_letter_file` varchar(255) DEFAULT NULL,
  `experience_letter_file` varchar(255) DEFAULT NULL,
  `skck_file` varchar(255) DEFAULT NULL,
  `other_document` varchar(255) DEFAULT NULL,
  `github_link` varchar(255) DEFAULT NULL,
  `design_link` varchar(255) DEFAULT NULL,
  `youtube_link` varchar(255) DEFAULT NULL,
  `marketing_portfolio_link` varchar(255) DEFAULT NULL,
  `campaign_link` varchar(255) DEFAULT NULL,
  `status` enum('submitted','screening','lolos_dokumen','wawancara','diterima','ditolak') DEFAULT 'submitted',
  `admin_notes` text DEFAULT NULL,
  `submitted_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `reviewed_at` timestamp NULL DEFAULT NULL,
  `reviewed_by` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` timestamp NULL DEFAULT NULL,
  `deleted_by` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `attendance`
--

CREATE TABLE `attendance` (
  `id` int(11) NOT NULL,
  `employee_id` int(11) NOT NULL,
  `date` date NOT NULL,
  `check_in` time DEFAULT NULL,
  `check_out` time DEFAULT NULL,
  `status` enum('hadir','izin','sakit','alpha','libur') DEFAULT NULL,
  `is_late` tinyint(1) DEFAULT 0,
  `late_minutes` int(11) DEFAULT 0,
  `working_hours` decimal(5,2) DEFAULT NULL,
  `overtime_hours` decimal(5,2) DEFAULT 0.00,
  `notes` text DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `attendance`
--

INSERT INTO `attendance` (`id`, `employee_id`, `date`, `check_in`, `check_out`, `status`, `is_late`, `late_minutes`, `working_hours`, `overtime_hours`, `notes`, `created_at`, `updated_at`) VALUES
(1, 3, '2026-01-13', '16:20:31', '16:22:13', 'hadir', 1, 501, 0.03, 0.00, NULL, '2026-01-13 16:20:31', '2026-01-13 09:22:13'),
(2, 5, '2026-02-20', '08:00:00', '16:00:00', 'hadir', 0, 0, 8.00, 0.00, NULL, '2026-02-20 22:39:20', '2026-03-04 09:22:54'),
(3, 5, '2026-02-21', '08:00:00', '16:00:00', 'hadir', 0, 0, 8.00, 0.00, NULL, '2026-02-21 14:38:10', '2026-03-04 09:22:44'),
(4, 5, '2026-02-24', '13:33:24', '16:10:12', 'hadir', 1, 334, 2.62, 0.00, NULL, '2026-02-24 13:33:24', '2026-02-24 09:10:12'),
(5, 9, '2026-02-25', '07:45:00', '16:10:00', 'hadir', 1, 492, 6.35, 0.00, NULL, '2026-02-25 16:11:46', '2026-03-07 17:12:43'),
(7, 9, '2026-02-02', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-25 23:30:14', '2026-03-07 17:12:43'),
(8, 9, '2026-02-03', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-25 23:30:14', '2026-03-07 17:12:43'),
(9, 9, '2026-02-04', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-25 23:30:14', '2026-03-07 17:12:43'),
(10, 9, '2026-02-05', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-25 23:30:14', '2026-03-07 17:12:43'),
(12, 9, '2026-02-06', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-25 23:30:14', '2026-03-07 17:12:43'),
(13, 9, '2026-02-07', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-25 23:30:14', '2026-03-07 17:12:43'),
(15, 9, '2026-02-09', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-25 23:30:14', '2026-03-07 17:12:43'),
(16, 9, '2026-02-10', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-25 23:30:14', '2026-03-07 17:12:43'),
(17, 9, '2026-02-11', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-25 23:30:14', '2026-03-07 17:12:43'),
(18, 9, '2026-02-12', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-25 23:30:14', '2026-03-07 17:12:43'),
(20, 9, '2026-02-13', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-25 23:30:14', '2026-03-07 17:12:43'),
(22, 9, '2026-02-14', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-25 23:30:14', '2026-03-07 17:12:43'),
(23, 9, '2026-02-16', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-25 23:30:14', '2026-03-07 17:12:43'),
(24, 9, '2026-02-17', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-25 23:30:14', '2026-03-07 17:12:43'),
(25, 9, '2026-02-18', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-25 23:30:14', '2026-03-07 17:12:43'),
(26, 9, '2026-02-19', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-25 23:30:14', '2026-03-07 17:12:43'),
(27, 9, '2026-02-20', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-25 23:30:14', '2026-03-07 17:12:43'),
(29, 9, '2026-02-21', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-25 23:30:14', '2026-03-07 17:12:43'),
(30, 9, '2026-02-23', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-25 23:30:14', '2026-03-07 17:12:43'),
(31, 9, '2026-02-24', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-25 23:30:14', '2026-03-07 17:12:43'),
(32, 5, '2026-02-02', '08:00:00', '16:00:00', 'hadir', 0, 0, 8.00, 0.00, NULL, '2026-02-25 23:31:09', '2026-03-04 09:20:51'),
(33, 5, '2026-02-03', '08:00:00', '16:00:00', 'hadir', 0, 0, 8.00, 0.00, NULL, '2026-02-25 23:31:09', '2026-03-04 09:23:23'),
(34, 5, '2026-02-04', '08:00:00', '16:00:00', 'hadir', 0, 0, 8.00, 0.00, NULL, '2026-02-25 23:31:09', '2026-03-04 09:23:26'),
(35, 5, '2026-02-05', '08:00:00', '16:00:00', 'hadir', 0, 0, 8.00, 0.00, NULL, '2026-02-25 23:31:09', '2026-03-04 09:23:32'),
(36, 5, '2026-02-06', '08:00:00', '16:00:00', 'hadir', 0, 0, 8.00, 0.00, NULL, '2026-02-25 23:31:09', '2026-03-04 09:23:37'),
(37, 5, '2026-02-07', '08:00:00', '16:00:00', 'hadir', 0, 0, 8.00, 0.00, NULL, '2026-02-25 23:31:09', '2026-03-04 09:23:40'),
(38, 5, '2026-02-09', '08:00:00', '16:00:00', 'hadir', 0, 0, 8.00, 0.00, NULL, '2026-02-25 23:31:09', '2026-03-04 09:24:08'),
(39, 5, '2026-02-10', '08:00:00', '16:00:00', 'hadir', 0, 0, 8.00, 0.00, NULL, '2026-02-25 23:31:09', '2026-03-04 09:24:12'),
(40, 5, '2026-02-11', '08:00:00', '16:00:00', 'hadir', 0, 0, 8.00, 0.00, NULL, '2026-02-25 23:31:09', '2026-03-04 09:24:16'),
(41, 5, '2026-02-12', '08:00:00', '16:00:00', 'hadir', 0, 0, 8.00, 0.00, NULL, '2026-02-25 23:31:09', '2026-03-04 09:24:25'),
(42, 5, '2026-02-13', '08:00:00', '16:00:00', 'hadir', 0, 0, 8.00, 0.00, NULL, '2026-02-25 23:31:09', '2026-03-04 09:24:39'),
(43, 5, '2026-02-14', '08:00:00', '16:00:00', 'hadir', 0, 0, 8.00, 0.00, NULL, '2026-02-25 23:31:09', '2026-03-04 10:10:02'),
(44, 5, '2026-02-16', NULL, NULL, 'libur', NULL, NULL, NULL, NULL, NULL, '2026-02-25 23:31:09', '2026-03-04 09:52:24'),
(45, 5, '2026-02-17', NULL, NULL, 'libur', NULL, NULL, NULL, NULL, NULL, '2026-02-25 23:31:09', '2026-03-04 09:52:51'),
(46, 5, '2026-02-18', '08:00:00', '16:00:00', 'hadir', 0, 0, 8.00, 0.00, NULL, '2026-02-25 23:31:09', '2026-03-04 09:26:23'),
(47, 5, '2026-02-19', '08:00:00', '16:00:00', 'hadir', 0, 0, 8.00, 0.00, NULL, '2026-02-25 23:31:09', '2026-03-04 09:22:28'),
(48, 5, '2026-02-23', '08:00:00', '16:00:00', 'hadir', 0, 0, 8.00, 0.00, NULL, '2026-02-25 23:31:09', '2026-03-04 09:24:41'),
(49, 5, '2026-02-25', '08:00:00', '16:00:00', 'hadir', 0, 0, 8.00, 0.00, 'izin: acara nikah keluarga', '2026-02-26 00:51:14', '2026-03-04 09:25:45'),
(50, 9, '2026-02-26', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-27 00:09:36', '2026-03-07 17:12:43'),
(51, 8, '2026-02-02', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-27 00:10:03', '2026-03-07 15:14:19'),
(52, 8, '2026-02-03', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-27 00:10:03', '2026-03-07 15:14:19'),
(53, 8, '2026-02-04', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-27 00:10:03', '2026-03-07 15:14:19'),
(54, 8, '2026-02-05', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-27 00:10:03', '2026-03-07 15:14:19'),
(55, 8, '2026-02-06', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-27 00:10:03', '2026-03-07 15:14:19'),
(56, 8, '2026-02-07', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-27 00:10:03', '2026-03-07 15:14:19'),
(57, 8, '2026-02-09', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-27 00:10:03', '2026-03-07 15:14:19'),
(58, 8, '2026-02-10', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-27 00:10:03', '2026-03-07 15:14:19'),
(59, 8, '2026-02-11', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-27 00:10:03', '2026-03-07 15:14:19'),
(60, 8, '2026-02-12', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-27 00:10:03', '2026-03-07 15:14:19'),
(61, 8, '2026-02-13', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-27 00:10:03', '2026-03-07 15:14:19'),
(62, 8, '2026-02-14', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-27 00:10:03', '2026-03-07 15:14:19'),
(63, 8, '2026-02-16', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-27 00:10:03', '2026-03-07 15:14:19'),
(64, 8, '2026-02-17', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-27 00:10:03', '2026-03-07 15:14:19'),
(65, 8, '2026-02-18', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-27 00:10:03', '2026-03-07 15:14:19'),
(66, 8, '2026-02-19', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-27 00:10:03', '2026-03-07 15:14:19'),
(67, 8, '2026-02-20', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-27 00:10:03', '2026-03-07 15:14:19'),
(68, 8, '2026-02-21', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-27 00:10:03', '2026-03-07 15:14:19'),
(69, 8, '2026-02-23', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-27 00:10:03', '2026-03-07 15:14:19'),
(70, 8, '2026-02-24', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-27 00:10:03', '2026-03-07 15:14:19'),
(71, 8, '2026-02-25', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-27 00:10:03', '2026-03-07 15:14:19'),
(72, 8, '2026-02-26', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, 'cuti_sakit: sakit demam', '2026-02-27 00:10:03', '2026-03-07 15:14:19'),
(73, 5, '2026-02-26', NULL, NULL, 'izin', NULL, NULL, NULL, NULL, 'izin: acara nikah keluarga', '2026-02-27 00:28:17', '2026-03-04 09:30:32'),
(74, 5, '2026-02-27', NULL, NULL, 'izin', NULL, NULL, NULL, NULL, 'izin: acara nikah keluarga', '2026-02-27 14:58:22', '2026-03-04 09:30:00'),
(75, 13, '2026-02-02', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-02-27 15:30:01', '2026-02-27 08:30:01'),
(76, 13, '2026-02-03', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-02-27 15:30:01', '2026-02-27 08:30:01'),
(77, 13, '2026-02-04', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-02-27 15:30:01', '2026-02-27 08:30:01'),
(78, 13, '2026-02-05', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-02-27 15:30:01', '2026-02-27 08:30:01'),
(79, 13, '2026-02-06', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-02-27 15:30:01', '2026-02-27 08:30:01'),
(80, 13, '2026-02-07', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-02-27 15:30:01', '2026-02-27 08:30:01'),
(81, 13, '2026-02-09', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-02-27 15:30:01', '2026-02-27 08:30:01'),
(82, 13, '2026-02-10', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-02-27 15:30:01', '2026-02-27 08:30:01'),
(83, 13, '2026-02-11', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-02-27 15:30:01', '2026-02-27 08:30:01'),
(84, 13, '2026-02-12', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-02-27 15:30:01', '2026-02-27 08:30:01'),
(85, 13, '2026-02-13', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-02-27 15:30:01', '2026-02-27 08:30:01'),
(86, 13, '2026-02-14', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-02-27 15:30:01', '2026-02-27 08:30:01'),
(87, 13, '2026-02-16', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-02-27 15:30:01', '2026-02-27 08:30:01'),
(88, 13, '2026-02-17', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-02-27 15:30:01', '2026-02-27 08:30:01'),
(89, 13, '2026-02-18', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-02-27 15:30:01', '2026-02-27 08:30:01'),
(90, 13, '2026-02-19', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-02-27 15:30:01', '2026-02-27 08:30:01'),
(91, 13, '2026-02-20', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-02-27 15:30:01', '2026-02-27 08:30:01'),
(92, 13, '2026-02-21', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-02-27 15:30:01', '2026-02-27 08:30:01'),
(93, 13, '2026-02-23', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-02-27 15:30:01', '2026-02-27 08:30:01'),
(94, 13, '2026-02-24', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-02-27 15:30:01', '2026-02-27 08:30:01'),
(95, 13, '2026-02-25', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-02-27 15:30:01', '2026-02-27 08:30:01'),
(96, 13, '2026-02-26', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-02-27 15:30:01', '2026-02-27 08:30:01'),
(97, 3, '2026-02-02', NULL, NULL, 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-27 22:23:57', '2026-02-28 14:54:04'),
(98, 3, '2026-02-03', NULL, NULL, 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-27 22:23:57', '2026-02-28 14:55:17'),
(99, 3, '2026-02-04', NULL, NULL, 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-27 22:23:57', '2026-02-28 14:56:35'),
(100, 3, '2026-02-05', NULL, NULL, 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-27 22:23:57', '2026-02-28 14:56:54'),
(101, 3, '2026-02-06', NULL, NULL, 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-27 22:23:57', '2026-02-28 14:57:35'),
(102, 3, '2026-02-07', NULL, NULL, 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-27 22:23:57', '2026-02-28 14:57:59'),
(103, 3, '2026-02-09', NULL, NULL, 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-27 22:23:57', '2026-02-28 14:59:09'),
(104, 3, '2026-02-10', NULL, NULL, 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-27 22:23:57', '2026-02-28 14:57:07'),
(105, 3, '2026-02-11', NULL, NULL, 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-27 22:23:57', '2026-02-28 14:59:05'),
(106, 3, '2026-02-12', NULL, NULL, 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-27 22:23:57', '2026-02-28 14:58:16'),
(107, 3, '2026-02-13', NULL, NULL, 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-27 22:23:57', '2026-02-28 14:59:01'),
(108, 3, '2026-02-14', NULL, NULL, 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-27 22:23:57', '2026-02-28 14:58:39'),
(109, 3, '2026-02-16', NULL, NULL, 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-27 22:23:57', '2026-02-28 14:56:38'),
(110, 3, '2026-02-17', NULL, NULL, 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-27 22:23:57', '2026-02-28 14:58:58'),
(111, 3, '2026-02-18', NULL, NULL, 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-27 22:23:57', '2026-02-28 14:55:08'),
(112, 3, '2026-02-19', NULL, NULL, 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-27 22:23:57', '2026-02-28 14:54:58'),
(113, 3, '2026-02-20', NULL, NULL, 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-27 22:23:57', '2026-02-28 14:54:50'),
(114, 3, '2026-02-21', NULL, NULL, 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-27 22:23:57', '2026-02-28 14:54:40'),
(115, 3, '2026-02-23', NULL, NULL, 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-27 22:23:57', '2026-02-28 14:54:28'),
(116, 3, '2026-02-24', NULL, NULL, 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-27 22:23:57', '2026-02-28 14:54:23'),
(117, 3, '2026-02-25', NULL, NULL, 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-27 22:23:57', '2026-02-28 14:54:19'),
(118, 3, '2026-02-26', NULL, NULL, 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-27 22:23:57', '2026-02-28 14:54:11'),
(119, 13, '2026-02-27', NULL, NULL, 'izin', 0, 0, NULL, 0.00, 'izin: ya', '2026-02-27 23:00:19', '2026-02-27 16:10:28'),
(120, 3, '2026-02-27', NULL, NULL, 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-28 14:38:20', '2026-02-28 14:53:46'),
(121, 8, '2026-02-27', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-28 14:39:05', '2026-03-07 15:14:19'),
(122, 3, '2026-02-28', NULL, NULL, 'sakit', 0, 0, NULL, 0.00, 'cuti_sakit: masuk rs', '2026-02-28 14:39:30', '2026-02-28 07:39:30'),
(123, 8, '2026-02-28', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, 'cuti_sakit: masuk rs', '2026-02-28 14:50:36', '2026-03-07 15:14:19'),
(126, 13, '2026-02-28', NULL, NULL, 'izin', 0, 0, NULL, 0.00, 'izin: izin', '2026-02-28 15:02:54', '2026-02-28 08:02:54'),
(127, 5, '2026-03-02', NULL, NULL, 'sakit', 0, 0, NULL, 0.00, 'cuti_sakit: izin', '2026-02-28 15:12:27', '2026-02-28 08:12:27'),
(128, 8, '2026-03-02', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, 'izin: nonton konser', '2026-02-28 15:24:16', '2026-03-07 15:14:19'),
(129, 13, '2026-03-04', NULL, NULL, 'izin', 0, 0, NULL, 0.00, 'izin: nonton konser', '2026-02-28 15:44:26', '2026-02-28 08:44:26'),
(130, 9, '2026-02-27', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-28 15:45:30', '2026-03-07 17:12:43'),
(131, 12, '2026-02-02', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-28 16:56:08', '2026-03-05 15:14:24'),
(132, 12, '2026-02-03', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-28 16:56:08', '2026-03-05 15:14:24'),
(133, 12, '2026-02-04', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-28 16:56:08', '2026-03-05 15:14:24'),
(134, 12, '2026-02-05', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-28 16:56:08', '2026-03-05 15:14:24'),
(135, 12, '2026-02-06', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-28 16:56:08', '2026-03-05 15:14:24'),
(136, 12, '2026-02-07', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-28 16:56:08', '2026-03-05 15:14:24'),
(137, 12, '2026-02-09', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-28 16:56:08', '2026-03-05 15:14:24'),
(138, 12, '2026-02-10', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-28 16:56:08', '2026-03-05 15:14:24'),
(139, 12, '2026-02-11', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-28 16:56:08', '2026-03-05 15:14:24'),
(140, 12, '2026-02-12', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-28 16:56:08', '2026-03-05 15:14:24'),
(141, 12, '2026-02-13', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-28 16:56:08', '2026-03-05 15:14:24'),
(142, 12, '2026-02-14', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-28 16:56:08', '2026-03-05 15:14:24'),
(143, 12, '2026-02-16', NULL, NULL, 'libur', 0, 0, NULL, 0.00, NULL, '2026-02-28 16:56:08', '2026-03-05 15:44:57'),
(144, 12, '2026-02-17', NULL, NULL, 'libur', 0, 0, NULL, 0.00, NULL, '2026-02-28 16:56:08', '2026-03-05 15:45:52'),
(145, 12, '2026-02-18', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-28 16:56:08', '2026-03-05 15:14:24'),
(146, 12, '2026-02-19', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-28 16:56:08', '2026-03-05 15:14:24'),
(147, 12, '2026-02-20', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-28 16:56:08', '2026-03-05 15:14:24'),
(148, 12, '2026-02-21', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-28 16:56:08', '2026-03-05 15:14:24'),
(149, 12, '2026-02-23', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-28 16:56:08', '2026-03-05 15:14:24'),
(150, 12, '2026-02-24', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-28 16:56:08', '2026-03-05 15:14:24'),
(151, 12, '2026-02-25', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-28 16:56:08', '2026-03-05 15:14:24'),
(152, 12, '2026-02-26', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-28 16:56:08', '2026-03-05 15:14:24'),
(153, 12, '2026-02-27', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-02-28 16:56:08', '2026-03-05 15:14:24'),
(154, 5, '2026-02-28', NULL, NULL, 'izin', NULL, NULL, NULL, NULL, NULL, '2026-03-02 23:26:45', '2026-03-04 09:29:09'),
(157, 9, '2026-03-02', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-03 00:09:58', '2026-03-07 17:12:43'),
(158, 8, '2026-03-03', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:36:51', '2026-03-07 15:14:19'),
(161, 5, '2026-03-03', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:37:24', '2026-03-04 07:43:15'),
(162, 13, '2026-03-02', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:42', '2026-03-04 07:48:42'),
(163, 13, '2026-03-03', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:42', '2026-03-04 07:48:42'),
(164, 1, '2026-03-02', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:42', '2026-03-04 07:48:42'),
(165, 1, '2026-03-03', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:42', '2026-03-04 07:48:42'),
(166, 2, '2026-03-02', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:42', '2026-03-04 07:48:42'),
(167, 2, '2026-03-03', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:42', '2026-03-04 07:48:42'),
(168, 3, '2026-03-02', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:42', '2026-03-04 07:48:42'),
(169, 3, '2026-03-03', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:42', '2026-03-04 07:48:42'),
(170, 7, '2026-03-02', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:42', '2026-03-04 07:48:42'),
(171, 7, '2026-03-03', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:42', '2026-03-04 07:48:42'),
(172, 9, '2026-03-03', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:42', '2026-03-07 17:12:43'),
(173, 12, '2026-03-02', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:42', '2026-03-05 15:14:24'),
(174, 12, '2026-03-03', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:42', '2026-03-05 15:14:24'),
(175, 1, '2026-02-02', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:52', '2026-03-04 07:48:52'),
(176, 1, '2026-02-03', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:52', '2026-03-04 07:48:52'),
(177, 1, '2026-02-04', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:52', '2026-03-04 07:48:52'),
(178, 1, '2026-02-05', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:52', '2026-03-04 07:48:52'),
(179, 1, '2026-02-06', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:52', '2026-03-04 07:48:52'),
(180, 1, '2026-02-07', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:52', '2026-03-04 07:48:52'),
(181, 1, '2026-02-09', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:52', '2026-03-04 07:48:52'),
(182, 1, '2026-02-10', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:52', '2026-03-04 07:48:52'),
(183, 1, '2026-02-11', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:52', '2026-03-04 07:48:52'),
(184, 1, '2026-02-12', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:52', '2026-03-04 07:48:52'),
(185, 1, '2026-02-13', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:52', '2026-03-04 07:48:52'),
(186, 1, '2026-02-14', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:52', '2026-03-04 07:48:52'),
(187, 1, '2026-02-16', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:52', '2026-03-04 07:48:52'),
(188, 1, '2026-02-17', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:52', '2026-03-04 07:48:52'),
(189, 1, '2026-02-18', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:52', '2026-03-04 07:48:52'),
(190, 1, '2026-02-19', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:52', '2026-03-04 07:48:52'),
(191, 1, '2026-02-20', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:52', '2026-03-04 07:48:52'),
(192, 1, '2026-02-21', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:52', '2026-03-04 07:48:52'),
(193, 1, '2026-02-23', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:52', '2026-03-04 07:48:52'),
(194, 1, '2026-02-24', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:52', '2026-03-04 07:48:52'),
(195, 1, '2026-02-25', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:52', '2026-03-04 07:48:52'),
(196, 1, '2026-02-26', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:52', '2026-03-04 07:48:52'),
(197, 1, '2026-02-27', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:52', '2026-03-04 07:48:52'),
(198, 1, '2026-02-28', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:52', '2026-03-04 07:48:52'),
(199, 2, '2026-02-02', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:52', '2026-03-04 07:48:52'),
(200, 2, '2026-02-03', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:52', '2026-03-04 07:48:52'),
(201, 2, '2026-02-04', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:52', '2026-03-04 07:48:52'),
(202, 2, '2026-02-05', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:52', '2026-03-04 07:48:52'),
(203, 2, '2026-02-06', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:52', '2026-03-04 07:48:52'),
(204, 2, '2026-02-07', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:52', '2026-03-04 07:48:52'),
(205, 2, '2026-02-09', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:52', '2026-03-04 07:48:52'),
(206, 2, '2026-02-10', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:53', '2026-03-04 07:48:53'),
(207, 2, '2026-02-11', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:53', '2026-03-04 07:48:53'),
(208, 2, '2026-02-12', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:53', '2026-03-04 07:48:53'),
(209, 2, '2026-02-13', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:53', '2026-03-04 07:48:53'),
(210, 2, '2026-02-14', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:53', '2026-03-04 07:48:53'),
(211, 2, '2026-02-16', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:53', '2026-03-04 07:48:53'),
(212, 2, '2026-02-17', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:53', '2026-03-04 07:48:53'),
(213, 2, '2026-02-18', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:53', '2026-03-04 07:48:53'),
(214, 2, '2026-02-19', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:53', '2026-03-04 07:48:53'),
(215, 2, '2026-02-20', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:53', '2026-03-04 07:48:53'),
(216, 2, '2026-02-21', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:53', '2026-03-04 07:48:53'),
(217, 2, '2026-02-23', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:53', '2026-03-04 07:48:53'),
(218, 2, '2026-02-24', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:53', '2026-03-04 07:48:53'),
(219, 2, '2026-02-25', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:53', '2026-03-04 07:48:53'),
(220, 2, '2026-02-26', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:53', '2026-03-04 07:48:53'),
(221, 2, '2026-02-27', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:53', '2026-03-04 07:48:53'),
(222, 2, '2026-02-28', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:53', '2026-03-04 07:48:53'),
(223, 7, '2026-02-02', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:53', '2026-03-04 07:48:53'),
(224, 7, '2026-02-03', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:53', '2026-03-04 07:48:53'),
(225, 7, '2026-02-04', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:53', '2026-03-04 07:48:53'),
(226, 7, '2026-02-05', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:53', '2026-03-04 07:48:53'),
(227, 7, '2026-02-06', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:53', '2026-03-04 07:48:53'),
(228, 7, '2026-02-07', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:53', '2026-03-04 07:48:53'),
(229, 7, '2026-02-09', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:53', '2026-03-04 07:48:53'),
(230, 7, '2026-02-10', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:53', '2026-03-04 07:48:53'),
(231, 7, '2026-02-11', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:53', '2026-03-04 07:48:53'),
(232, 7, '2026-02-12', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:53', '2026-03-04 07:48:53'),
(233, 7, '2026-02-13', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:53', '2026-03-04 07:48:53'),
(234, 7, '2026-02-14', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:53', '2026-03-04 07:48:53'),
(235, 7, '2026-02-16', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:53', '2026-03-04 07:48:53'),
(236, 7, '2026-02-17', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:53', '2026-03-04 07:48:53'),
(237, 7, '2026-02-18', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:53', '2026-03-04 07:48:53'),
(238, 7, '2026-02-19', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:53', '2026-03-04 07:48:53'),
(239, 7, '2026-02-20', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:53', '2026-03-04 07:48:53'),
(240, 7, '2026-02-21', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:53', '2026-03-04 07:48:53'),
(241, 7, '2026-02-23', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:53', '2026-03-04 07:48:53'),
(242, 7, '2026-02-24', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:53', '2026-03-04 07:48:53'),
(243, 7, '2026-02-25', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:53', '2026-03-04 07:48:53'),
(244, 7, '2026-02-26', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:53', '2026-03-04 07:48:53'),
(245, 7, '2026-02-27', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:53', '2026-03-04 07:48:53'),
(246, 7, '2026-02-28', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:53', '2026-03-04 07:48:53'),
(247, 9, '2026-02-28', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:53', '2026-03-07 17:12:43'),
(248, 12, '2026-02-28', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:48:53', '2026-03-05 15:14:24'),
(250, 9, '2026-04-01', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:49:42', '2026-03-07 17:12:43'),
(251, 9, '2026-04-02', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:49:42', '2026-03-07 17:12:43'),
(252, 9, '2026-04-03', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:49:42', '2026-03-07 17:12:43'),
(253, 9, '2026-04-04', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:49:42', '2026-03-07 17:12:43'),
(254, 9, '2026-04-06', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:49:42', '2026-03-07 17:12:43'),
(255, 9, '2026-04-07', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:49:42', '2026-03-07 17:12:43'),
(256, 9, '2026-04-08', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:49:42', '2026-03-07 17:12:43'),
(257, 9, '2026-04-09', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:49:42', '2026-03-07 17:12:43'),
(258, 9, '2026-04-10', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:49:42', '2026-03-07 17:12:43'),
(259, 9, '2026-04-11', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:49:42', '2026-03-07 17:12:43'),
(260, 9, '2026-04-13', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:49:42', '2026-03-07 17:12:43'),
(261, 9, '2026-04-14', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:49:42', '2026-03-07 17:12:43'),
(262, 9, '2026-04-15', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:49:42', '2026-03-07 17:12:43'),
(263, 9, '2026-04-16', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:49:42', '2026-03-07 17:12:43'),
(264, 9, '2026-04-17', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:49:42', '2026-03-07 17:12:43'),
(265, 9, '2026-04-18', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:49:42', '2026-03-07 17:12:43'),
(266, 9, '2026-04-20', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:49:42', '2026-03-07 17:12:43'),
(268, 9, '2026-04-21', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:49:42', '2026-03-07 17:12:43'),
(270, 9, '2026-04-22', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:49:42', '2026-03-07 17:12:43'),
(271, 9, '2026-04-23', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:49:42', '2026-03-07 17:12:43'),
(272, 9, '2026-04-24', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:49:42', '2026-03-07 17:12:43'),
(273, 9, '2026-04-25', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:49:42', '2026-03-07 17:12:43'),
(274, 9, '2026-04-27', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:49:42', '2026-03-07 17:12:43'),
(275, 9, '2026-04-28', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:49:42', '2026-03-07 17:12:43'),
(276, 9, '2026-04-29', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:49:42', '2026-03-07 17:12:43'),
(277, 9, '2026-04-30', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 14:49:42', '2026-03-07 17:12:43'),
(278, 13, '2026-04-01', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:31', '2026-03-04 10:04:31'),
(279, 13, '2026-04-02', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:31', '2026-03-04 10:04:31'),
(280, 13, '2026-04-03', NULL, NULL, 'libur', 0, 0, NULL, 0.00, 'Libur: Wafat Yesus Kristus', '2026-03-04 17:04:31', '2026-03-04 10:04:31'),
(281, 13, '2026-04-04', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:31', '2026-03-04 10:04:31'),
(282, 13, '2026-04-06', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:31', '2026-03-04 10:04:31'),
(283, 13, '2026-04-07', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:31', '2026-03-04 10:04:31'),
(284, 13, '2026-04-08', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:31', '2026-03-04 10:04:31'),
(285, 13, '2026-04-09', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:31', '2026-03-04 10:04:31'),
(286, 13, '2026-04-10', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:31', '2026-03-04 10:04:31'),
(287, 13, '2026-04-11', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:31', '2026-03-04 10:04:31'),
(288, 13, '2026-04-13', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:31', '2026-03-04 10:04:31'),
(289, 13, '2026-04-14', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:31', '2026-03-04 10:04:31'),
(290, 13, '2026-04-15', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:31', '2026-03-04 10:04:31'),
(291, 13, '2026-04-16', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:31', '2026-03-04 10:04:31'),
(292, 13, '2026-04-17', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:31', '2026-03-04 10:04:31'),
(293, 13, '2026-04-18', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:31', '2026-03-04 10:04:31'),
(294, 13, '2026-04-20', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:31', '2026-03-04 10:04:31'),
(295, 13, '2026-04-21', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:31', '2026-03-04 10:04:31'),
(296, 13, '2026-04-22', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:31', '2026-03-04 10:04:31'),
(297, 13, '2026-04-23', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:31', '2026-03-04 10:04:31'),
(298, 13, '2026-04-24', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:31', '2026-03-04 10:04:31'),
(299, 13, '2026-04-25', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:31', '2026-03-04 10:04:31'),
(300, 13, '2026-04-27', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:31', '2026-03-04 10:04:31'),
(301, 13, '2026-04-28', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:31', '2026-03-04 10:04:31'),
(302, 13, '2026-04-29', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:31', '2026-03-04 10:04:31'),
(303, 13, '2026-04-30', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:31', '2026-03-04 10:04:31'),
(304, 8, '2026-04-01', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:31', '2026-03-07 15:14:19'),
(305, 8, '2026-04-02', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:31', '2026-03-07 15:14:19'),
(306, 8, '2026-04-03', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, 'Libur: Wafat Yesus Kristus', '2026-03-04 17:04:32', '2026-03-07 15:14:19'),
(307, 8, '2026-04-04', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-07 15:14:19'),
(308, 8, '2026-04-06', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-07 15:14:19'),
(309, 8, '2026-04-07', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-07 15:14:19'),
(310, 8, '2026-04-08', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-07 15:14:19'),
(311, 8, '2026-04-09', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-07 15:14:19'),
(312, 8, '2026-04-10', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-07 15:14:19'),
(313, 8, '2026-04-11', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-07 15:14:19'),
(314, 8, '2026-04-13', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-07 15:14:19'),
(315, 8, '2026-04-14', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-07 15:14:19'),
(316, 8, '2026-04-15', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-07 15:14:19'),
(317, 8, '2026-04-16', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-07 15:14:19'),
(318, 8, '2026-04-17', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-07 15:14:19'),
(319, 8, '2026-04-18', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-07 15:14:19'),
(320, 8, '2026-04-20', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-07 15:14:19'),
(321, 8, '2026-04-21', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-07 15:14:19'),
(322, 8, '2026-04-22', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-07 15:14:19'),
(323, 8, '2026-04-23', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-07 15:14:19'),
(324, 8, '2026-04-24', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-07 15:14:19'),
(325, 8, '2026-04-25', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-07 15:14:19'),
(326, 8, '2026-04-27', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-07 15:14:19'),
(327, 8, '2026-04-28', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-07 15:14:19'),
(328, 8, '2026-04-29', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-07 15:14:19'),
(329, 8, '2026-04-30', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-07 15:14:19'),
(330, 5, '2026-04-01', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(331, 5, '2026-04-02', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(332, 5, '2026-04-03', NULL, NULL, 'libur', 0, 0, NULL, 0.00, 'Libur: Wafat Yesus Kristus', '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(333, 5, '2026-04-04', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(334, 5, '2026-04-06', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(335, 5, '2026-04-07', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(336, 5, '2026-04-08', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(337, 5, '2026-04-09', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(338, 5, '2026-04-10', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(339, 5, '2026-04-11', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(340, 5, '2026-04-13', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(341, 5, '2026-04-14', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(342, 5, '2026-04-15', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(343, 5, '2026-04-16', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(344, 5, '2026-04-17', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(345, 5, '2026-04-18', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(346, 5, '2026-04-20', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(347, 5, '2026-04-21', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(348, 5, '2026-04-22', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(349, 5, '2026-04-23', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(350, 5, '2026-04-24', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(351, 5, '2026-04-25', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(352, 5, '2026-04-27', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(353, 5, '2026-04-28', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(354, 5, '2026-04-29', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(355, 5, '2026-04-30', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(356, 1, '2026-04-01', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(357, 1, '2026-04-02', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(358, 1, '2026-04-03', NULL, NULL, 'libur', 0, 0, NULL, 0.00, 'Libur: Wafat Yesus Kristus', '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(359, 1, '2026-04-04', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(360, 1, '2026-04-06', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(361, 1, '2026-04-07', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(362, 1, '2026-04-08', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(363, 1, '2026-04-09', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(364, 1, '2026-04-10', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(365, 1, '2026-04-11', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(366, 1, '2026-04-13', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(367, 1, '2026-04-14', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(368, 1, '2026-04-15', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(369, 1, '2026-04-16', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(370, 1, '2026-04-17', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(371, 1, '2026-04-18', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(372, 1, '2026-04-20', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(373, 1, '2026-04-21', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(374, 1, '2026-04-22', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(375, 1, '2026-04-23', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(376, 1, '2026-04-24', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(377, 1, '2026-04-25', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(378, 1, '2026-04-27', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(379, 1, '2026-04-28', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(380, 1, '2026-04-29', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(381, 1, '2026-04-30', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(382, 2, '2026-04-01', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(383, 2, '2026-04-02', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(384, 2, '2026-04-03', NULL, NULL, 'libur', 0, 0, NULL, 0.00, 'Libur: Wafat Yesus Kristus', '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(385, 2, '2026-04-04', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(386, 2, '2026-04-06', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(387, 2, '2026-04-07', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(388, 2, '2026-04-08', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(389, 2, '2026-04-09', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(390, 2, '2026-04-10', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(391, 2, '2026-04-11', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(392, 2, '2026-04-13', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(393, 2, '2026-04-14', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(394, 2, '2026-04-15', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(395, 2, '2026-04-16', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(396, 2, '2026-04-17', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(397, 2, '2026-04-18', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(398, 2, '2026-04-20', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(399, 2, '2026-04-21', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(400, 2, '2026-04-22', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(401, 2, '2026-04-23', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(402, 2, '2026-04-24', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(403, 2, '2026-04-25', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(404, 2, '2026-04-27', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(405, 2, '2026-04-28', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(406, 2, '2026-04-29', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(407, 2, '2026-04-30', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(408, 3, '2026-04-01', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(409, 3, '2026-04-02', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(410, 3, '2026-04-03', NULL, NULL, 'libur', 0, 0, NULL, 0.00, 'Libur: Wafat Yesus Kristus', '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(411, 3, '2026-04-04', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(412, 3, '2026-04-06', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(413, 3, '2026-04-07', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(414, 3, '2026-04-08', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(415, 3, '2026-04-09', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(416, 3, '2026-04-10', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(417, 3, '2026-04-11', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(418, 3, '2026-04-13', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(419, 3, '2026-04-14', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(420, 3, '2026-04-15', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(421, 3, '2026-04-16', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(422, 3, '2026-04-17', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(423, 3, '2026-04-18', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(424, 3, '2026-04-20', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(425, 3, '2026-04-21', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(426, 3, '2026-04-22', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(427, 3, '2026-04-23', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(428, 3, '2026-04-24', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(429, 3, '2026-04-25', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(430, 3, '2026-04-27', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(431, 3, '2026-04-28', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(432, 3, '2026-04-29', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(433, 3, '2026-04-30', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(434, 7, '2026-04-01', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(435, 7, '2026-04-02', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:32', '2026-03-04 10:04:32'),
(436, 7, '2026-04-03', NULL, NULL, 'libur', 0, 0, NULL, 0.00, 'Libur: Wafat Yesus Kristus', '2026-03-04 17:04:32', '2026-03-04 10:04:32');
INSERT INTO `attendance` (`id`, `employee_id`, `date`, `check_in`, `check_out`, `status`, `is_late`, `late_minutes`, `working_hours`, `overtime_hours`, `notes`, `created_at`, `updated_at`) VALUES
(437, 7, '2026-04-04', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:33', '2026-03-04 10:04:33'),
(438, 7, '2026-04-06', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:33', '2026-03-04 10:04:33'),
(439, 7, '2026-04-07', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:33', '2026-03-04 10:04:33'),
(440, 7, '2026-04-08', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:33', '2026-03-04 10:04:33'),
(441, 7, '2026-04-09', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:33', '2026-03-04 10:04:33'),
(442, 7, '2026-04-10', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:33', '2026-03-04 10:04:33'),
(443, 7, '2026-04-11', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:33', '2026-03-04 10:04:33'),
(444, 7, '2026-04-13', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:33', '2026-03-04 10:04:33'),
(445, 7, '2026-04-14', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:33', '2026-03-04 10:04:33'),
(446, 7, '2026-04-15', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:33', '2026-03-04 10:04:33'),
(447, 7, '2026-04-16', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:33', '2026-03-04 10:04:33'),
(448, 7, '2026-04-17', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:33', '2026-03-04 10:04:33'),
(449, 7, '2026-04-18', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:33', '2026-03-04 10:04:33'),
(450, 7, '2026-04-20', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:33', '2026-03-04 10:04:33'),
(451, 7, '2026-04-21', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:33', '2026-03-04 10:04:33'),
(452, 7, '2026-04-22', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:33', '2026-03-04 10:04:33'),
(453, 7, '2026-04-23', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:33', '2026-03-04 10:04:33'),
(454, 7, '2026-04-24', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:33', '2026-03-04 10:04:33'),
(455, 7, '2026-04-25', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:33', '2026-03-04 10:04:33'),
(456, 7, '2026-04-27', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:33', '2026-03-04 10:04:33'),
(457, 7, '2026-04-28', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:33', '2026-03-04 10:04:33'),
(458, 7, '2026-04-29', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:33', '2026-03-04 10:04:33'),
(459, 7, '2026-04-30', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:33', '2026-03-04 10:04:33'),
(460, 12, '2026-04-01', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:33', '2026-03-05 15:14:24'),
(461, 12, '2026-04-02', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:33', '2026-03-05 15:14:24'),
(462, 12, '2026-04-03', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, 'Libur: Wafat Yesus Kristus', '2026-03-04 17:04:33', '2026-03-05 15:14:24'),
(463, 12, '2026-04-04', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:33', '2026-03-05 15:14:24'),
(464, 12, '2026-04-06', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:33', '2026-03-05 15:14:24'),
(465, 12, '2026-04-07', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:33', '2026-03-05 15:14:24'),
(466, 12, '2026-04-08', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:33', '2026-03-05 15:14:24'),
(467, 12, '2026-04-09', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:33', '2026-03-05 15:14:24'),
(468, 12, '2026-04-10', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:33', '2026-03-05 15:14:24'),
(469, 12, '2026-04-11', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:33', '2026-03-05 15:14:24'),
(470, 12, '2026-04-13', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:33', '2026-03-05 15:14:24'),
(471, 12, '2026-04-14', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:33', '2026-03-05 15:14:24'),
(472, 12, '2026-04-15', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:33', '2026-03-05 15:14:24'),
(473, 12, '2026-04-16', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:33', '2026-03-05 15:44:18'),
(474, 12, '2026-04-17', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:33', '2026-03-05 15:14:24'),
(475, 12, '2026-04-18', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:33', '2026-03-05 15:14:24'),
(476, 12, '2026-04-20', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:33', '2026-03-05 15:14:24'),
(477, 12, '2026-04-21', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:33', '2026-03-05 15:14:24'),
(478, 12, '2026-04-22', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:33', '2026-03-05 15:14:24'),
(479, 12, '2026-04-23', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:33', '2026-03-05 15:14:24'),
(480, 12, '2026-04-24', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:33', '2026-03-05 15:14:24'),
(481, 12, '2026-04-25', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:33', '2026-03-05 15:14:24'),
(482, 12, '2026-04-27', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:33', '2026-03-05 15:14:24'),
(483, 12, '2026-04-28', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:33', '2026-03-05 15:14:24'),
(484, 12, '2026-04-29', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:33', '2026-03-05 15:14:24'),
(485, 12, '2026-04-30', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-04 17:04:33', '2026-03-05 15:14:24'),
(486, 8, '2026-03-04', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-05 22:02:12', '2026-03-07 15:14:19'),
(487, 5, '2026-03-04', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-05 22:02:12', '2026-03-05 15:02:12'),
(488, 1, '2026-03-04', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-05 22:02:12', '2026-03-05 15:02:12'),
(489, 2, '2026-03-04', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-05 22:02:12', '2026-03-05 15:02:12'),
(490, 3, '2026-03-04', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-05 22:02:12', '2026-03-05 15:02:12'),
(491, 7, '2026-03-04', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-05 22:02:12', '2026-03-05 15:02:12'),
(492, 9, '2026-03-04', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-05 22:02:12', '2026-03-07 17:12:43'),
(493, 12, '2026-03-04', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-05 22:02:12', '2026-03-05 15:14:24'),
(494, 8, '2026-03-05', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-06 21:44:09', '2026-03-07 15:14:19'),
(496, 13, '2026-03-05', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-06 21:45:25', '2026-03-06 14:45:25'),
(497, 5, '2026-03-05', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-06 21:45:25', '2026-03-06 14:45:25'),
(498, 1, '2026-03-05', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-06 21:45:25', '2026-03-06 14:45:25'),
(499, 2, '2026-03-05', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-06 21:45:25', '2026-03-06 14:45:25'),
(500, 3, '2026-03-05', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-06 21:45:25', '2026-03-06 14:45:25'),
(501, 7, '2026-03-05', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-06 21:45:26', '2026-03-06 14:45:26'),
(502, 9, '2026-03-05', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-06 21:45:26', '2026-03-07 17:12:43'),
(503, 12, '2026-03-05', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-06 21:45:26', '2026-03-06 14:45:26'),
(505, 5, '2026-03-06', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-07 00:02:09', '2026-03-06 17:02:09'),
(506, 8, '2026-03-06', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-07 22:07:27', '2026-03-07 15:14:19'),
(508, 1, '2026-03-06', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-07 22:31:56', '2026-03-07 15:31:56'),
(509, 2, '2026-03-06', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-07 22:31:56', '2026-03-07 15:31:56'),
(510, 3, '2026-03-06', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-07 22:31:56', '2026-03-07 15:31:56'),
(511, 7, '2026-03-06', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-07 22:31:56', '2026-03-07 15:31:56'),
(512, 9, '2026-03-06', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-07 22:31:56', '2026-03-07 17:12:43'),
(513, 12, '2026-03-06', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-07 22:31:56', '2026-03-07 15:31:56'),
(514, 13, '2026-03-06', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-07 22:31:56', '2026-03-07 15:31:56'),
(515, 8, '2026-03-07', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-08 00:04:04', '2026-03-07 17:04:04'),
(516, 12, '2026-03-07', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-08 00:04:04', '2026-03-07 17:04:04'),
(517, 3, '2026-03-07', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-08 00:04:04', '2026-03-07 17:04:04'),
(518, 5, '2026-03-07', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-08 00:04:04', '2026-03-07 17:04:04'),
(519, 1, '2026-03-07', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-08 00:04:04', '2026-03-07 17:04:04'),
(520, 2, '2026-03-07', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-08 00:04:04', '2026-03-07 17:04:04'),
(521, 7, '2026-03-07', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-08 00:04:04', '2026-03-07 17:04:04'),
(522, 9, '2026-03-07', '07:45:00', '16:10:00', 'hadir', 0, 0, NULL, 0.00, NULL, '2026-03-08 00:04:04', '2026-03-07 17:12:43'),
(523, 13, '2026-03-07', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-08 00:04:04', '2026-03-07 17:04:04'),
(524, 8, '2026-03-09', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-11 00:04:13', '2026-03-10 17:04:13'),
(526, 8, '2026-03-10', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-11 00:04:13', '2026-03-10 17:04:13'),
(528, 9, '2026-03-09', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-11 00:43:02', '2026-03-10 17:43:02'),
(529, 9, '2026-03-10', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-11 00:43:02', '2026-03-10 17:43:02'),
(530, 15, '2026-03-02', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-11 00:43:02', '2026-03-10 17:43:02'),
(531, 15, '2026-03-03', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-11 00:43:02', '2026-03-10 17:43:02'),
(532, 15, '2026-03-04', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-11 00:43:02', '2026-03-10 17:43:02'),
(533, 15, '2026-03-05', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-11 00:43:02', '2026-03-10 17:43:02'),
(534, 15, '2026-03-06', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-11 00:43:02', '2026-03-10 17:43:02'),
(535, 15, '2026-03-07', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-11 00:43:02', '2026-03-10 17:43:02'),
(536, 15, '2026-03-09', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-11 00:43:02', '2026-03-10 17:43:02'),
(537, 15, '2026-03-10', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-11 00:43:02', '2026-03-10 17:43:02'),
(538, 12, '2026-03-09', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-11 00:43:02', '2026-03-10 17:43:02'),
(539, 12, '2026-03-10', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-11 00:43:02', '2026-03-10 17:43:02'),
(540, 5, '2026-03-09', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-11 00:43:02', '2026-03-10 17:43:02'),
(541, 5, '2026-03-10', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-11 00:43:02', '2026-03-10 17:43:02'),
(542, 3, '2026-03-09', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-11 00:43:02', '2026-03-10 17:43:02'),
(543, 3, '2026-03-10', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-11 00:43:02', '2026-03-10 17:43:02'),
(544, 1, '2026-03-09', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-11 00:43:02', '2026-03-10 17:43:02'),
(545, 1, '2026-03-10', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-11 00:43:02', '2026-03-10 17:43:02'),
(546, 2, '2026-03-09', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-11 00:43:02', '2026-03-10 17:43:02'),
(547, 2, '2026-03-10', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-11 00:43:02', '2026-03-10 17:43:02'),
(548, 7, '2026-03-09', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-11 00:43:02', '2026-03-10 17:43:02'),
(549, 7, '2026-03-10', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-11 00:43:02', '2026-03-10 17:43:02'),
(550, 13, '2026-03-09', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-11 00:43:02', '2026-03-10 17:43:02'),
(551, 13, '2026-03-10', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-11 00:43:02', '2026-03-10 17:43:02'),
(552, 13, '2026-03-11', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-12 22:17:15', '2026-03-12 15:17:15'),
(554, 12, '2026-03-11', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 15:25:43', '2026-03-13 08:25:43'),
(556, 12, '2026-03-12', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 15:25:43', '2026-03-13 08:25:43'),
(558, 15, '2026-03-11', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 20:01:03', '2026-03-13 13:01:03'),
(560, 15, '2026-03-12', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 20:01:03', '2026-03-13 13:01:03'),
(561, 9, '2026-03-11', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 20:03:33', '2026-03-13 13:03:33'),
(562, 9, '2026-03-12', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 20:03:33', '2026-03-13 13:03:33'),
(563, 8, '2026-03-11', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 20:03:33', '2026-03-13 13:03:33'),
(564, 8, '2026-03-12', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 20:03:33', '2026-03-13 13:03:33'),
(565, 1, '2026-03-11', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 20:03:33', '2026-03-13 13:03:33'),
(566, 1, '2026-03-12', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 20:03:33', '2026-03-13 13:03:33'),
(567, 2, '2026-03-11', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 20:03:33', '2026-03-13 13:03:33'),
(568, 2, '2026-03-12', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 20:03:33', '2026-03-13 13:03:33'),
(569, 3, '2026-03-11', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 20:03:33', '2026-03-13 13:03:33'),
(570, 3, '2026-03-12', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 20:03:33', '2026-03-13 13:03:33'),
(571, 5, '2026-03-11', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 20:03:33', '2026-03-13 13:03:33'),
(572, 5, '2026-03-12', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 20:03:33', '2026-03-13 13:03:33'),
(573, 7, '2026-03-11', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 20:03:33', '2026-03-13 13:03:33'),
(574, 7, '2026-03-12', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 20:03:33', '2026-03-13 13:03:33'),
(575, 13, '2026-03-12', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 20:03:33', '2026-03-13 13:03:33'),
(576, 15, '2026-02-02', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 20:04:59', '2026-03-13 13:04:59'),
(577, 15, '2026-02-03', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 20:04:59', '2026-03-13 13:04:59'),
(578, 15, '2026-02-04', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 20:04:59', '2026-03-13 13:04:59'),
(579, 15, '2026-02-05', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 20:04:59', '2026-03-13 13:04:59'),
(580, 15, '2026-02-06', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 20:04:59', '2026-03-13 13:04:59'),
(581, 15, '2026-02-07', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 20:04:59', '2026-03-13 13:04:59'),
(582, 15, '2026-02-09', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 20:04:59', '2026-03-13 13:04:59'),
(583, 15, '2026-02-10', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 20:04:59', '2026-03-13 13:04:59'),
(584, 15, '2026-02-11', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 20:04:59', '2026-03-13 13:04:59'),
(585, 15, '2026-02-12', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 20:04:59', '2026-03-13 13:04:59'),
(586, 15, '2026-02-13', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 20:04:59', '2026-03-13 13:04:59'),
(587, 15, '2026-02-14', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 20:04:59', '2026-03-13 13:04:59'),
(588, 15, '2026-02-16', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 20:04:59', '2026-03-13 13:04:59'),
(589, 15, '2026-02-17', NULL, NULL, 'libur', 0, 0, NULL, 0.00, 'Libur: Tahun Baru Imlek', '2026-03-13 20:04:59', '2026-03-13 13:04:59'),
(590, 15, '2026-02-18', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 20:04:59', '2026-03-13 13:04:59'),
(591, 15, '2026-02-19', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 20:04:59', '2026-03-13 13:04:59'),
(592, 15, '2026-02-20', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 20:04:59', '2026-03-13 13:04:59'),
(593, 15, '2026-02-21', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 20:04:59', '2026-03-13 13:04:59'),
(594, 15, '2026-02-23', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 20:04:59', '2026-03-13 13:04:59'),
(595, 15, '2026-02-24', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 20:04:59', '2026-03-13 13:04:59'),
(596, 15, '2026-02-25', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 20:04:59', '2026-03-13 13:04:59'),
(597, 15, '2026-02-26', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 20:04:59', '2026-03-13 13:04:59'),
(598, 15, '2026-02-27', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 20:04:59', '2026-03-13 13:04:59'),
(599, 15, '2026-02-28', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 20:04:59', '2026-03-13 13:04:59'),
(600, 9, '1902-03-01', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(601, 9, '1902-03-03', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(602, 9, '1920-03-01', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(603, 9, '1902-03-04', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(604, 9, '1920-03-02', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(605, 9, '1902-03-05', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(606, 9, '1920-03-03', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(607, 9, '1902-03-06', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(608, 9, '0202-03-01', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(609, 9, '1920-03-04', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(610, 9, '1902-03-07', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(611, 9, '0202-03-02', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(612, 9, '1920-03-05', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(613, 9, '1902-03-08', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(614, 9, '0202-03-03', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(615, 9, '1920-03-06', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(616, 9, '1902-03-10', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(617, 9, '0202-03-04', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(618, 9, '1920-03-08', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(619, 9, '1902-03-11', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(620, 9, '0202-03-05', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(621, 9, '1920-03-09', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(622, 9, '1902-03-12', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(623, 9, '0202-03-06', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(624, 9, '1920-03-10', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(625, 9, '1902-03-13', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(626, 9, '0202-03-08', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(627, 9, '1920-03-11', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(628, 9, '1902-03-14', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(629, 9, '0202-03-09', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(630, 9, '1920-03-12', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(631, 9, '1902-03-15', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(632, 9, '0202-03-10', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(633, 9, '1920-03-13', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(634, 9, '1902-03-17', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(635, 9, '0202-03-11', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(636, 9, '1920-03-15', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(637, 9, '1902-03-18', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(638, 9, '0202-03-12', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(639, 9, '1920-03-16', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(640, 9, '1902-03-19', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(641, 9, '0202-03-13', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(642, 9, '1920-03-17', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(643, 9, '1902-03-20', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(644, 9, '0202-03-15', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(645, 9, '1920-03-18', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(646, 9, '1902-03-21', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(647, 9, '0202-03-16', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(648, 9, '1920-03-19', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(649, 9, '1902-03-22', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(650, 9, '0202-03-17', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(651, 9, '1920-03-20', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(652, 9, '1902-03-24', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(653, 9, '0202-03-18', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(654, 9, '1920-03-22', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(655, 9, '1902-03-25', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(656, 9, '0202-03-19', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(657, 9, '1920-03-23', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(658, 9, '1902-03-26', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(659, 9, '0202-03-20', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(660, 9, '1920-03-24', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(661, 9, '1902-03-27', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(662, 9, '0202-03-22', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(663, 9, '1920-03-25', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(664, 9, '1902-03-28', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(665, 9, '0202-03-23', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(666, 9, '1920-03-26', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(667, 9, '1902-03-29', NULL, NULL, 'libur', 0, 0, NULL, 0.00, 'Libur: Wafat Yesus Kristus', '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(668, 9, '0202-03-24', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(669, 9, '1920-03-27', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(670, 9, '1902-03-31', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(671, 9, '0202-03-25', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(672, 9, '1920-03-29', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(673, 9, '0202-03-26', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(674, 9, '1920-03-30', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(675, 8, '1902-03-01', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(676, 9, '0202-03-27', NULL, NULL, 'libur', 0, 0, NULL, 0.00, 'Libur: Wafat Yesus Kristus', '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(677, 9, '1920-03-31', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(678, 8, '1902-03-03', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(679, 9, '0202-03-29', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(680, 8, '1902-03-04', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(681, 9, '0202-03-30', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(682, 8, '1920-03-01', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(683, 8, '1902-03-05', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(684, 9, '0202-03-31', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(685, 8, '1920-03-02', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(686, 8, '1902-03-06', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(687, 8, '1920-03-03', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(688, 8, '1902-03-07', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(689, 8, '0202-03-01', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(690, 8, '1920-03-04', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(691, 8, '1902-03-08', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(692, 8, '0202-03-02', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(693, 8, '1920-03-05', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(694, 8, '1902-03-10', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(695, 8, '0202-03-03', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(696, 8, '1920-03-06', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:15', '2026-03-13 16:29:15'),
(697, 8, '1902-03-11', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(698, 8, '0202-03-04', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(699, 8, '1920-03-08', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(700, 8, '1902-03-12', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(701, 8, '0202-03-05', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(702, 8, '1920-03-09', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(703, 8, '1902-03-13', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(704, 8, '0202-03-06', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(705, 8, '1920-03-10', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(706, 8, '1902-03-14', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(707, 8, '0202-03-08', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(708, 8, '1920-03-11', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(709, 8, '1902-03-15', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(710, 8, '0202-03-09', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(711, 8, '1920-03-12', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(712, 8, '1902-03-17', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(713, 8, '0202-03-10', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(714, 8, '1920-03-13', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(715, 8, '1902-03-18', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(716, 8, '0202-03-11', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(717, 8, '1920-03-15', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(718, 8, '1902-03-19', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(719, 8, '0202-03-12', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(720, 8, '1920-03-16', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(721, 8, '1902-03-20', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(722, 8, '0202-03-13', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(723, 8, '1920-03-17', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(724, 8, '1902-03-21', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(725, 8, '0202-03-15', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(726, 8, '1920-03-18', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(727, 8, '1902-03-22', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(728, 8, '0202-03-16', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(729, 8, '1920-03-19', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(730, 8, '1902-03-24', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(731, 8, '0202-03-17', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(732, 8, '1920-03-20', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(733, 8, '1902-03-25', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(734, 8, '0202-03-18', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(735, 8, '1920-03-22', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(736, 8, '1902-03-26', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(737, 8, '0202-03-19', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(738, 8, '1920-03-23', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(739, 8, '1902-03-27', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(740, 8, '0202-03-20', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(741, 8, '1920-03-24', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(742, 8, '1902-03-28', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(743, 8, '0202-03-22', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(744, 8, '1920-03-25', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(745, 8, '1902-03-29', NULL, NULL, 'libur', 0, 0, NULL, 0.00, 'Libur: Wafat Yesus Kristus', '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(746, 8, '0202-03-23', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(747, 8, '1920-03-26', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(748, 8, '1902-03-31', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(749, 8, '0202-03-24', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(750, 8, '1920-03-27', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(751, 8, '0202-03-25', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(752, 8, '1920-03-29', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(753, 1, '1902-03-01', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(754, 8, '0202-03-26', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(755, 8, '1920-03-30', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(756, 1, '1902-03-03', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(757, 8, '0202-03-27', NULL, NULL, 'libur', 0, 0, NULL, 0.00, 'Libur: Wafat Yesus Kristus', '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(758, 8, '1920-03-31', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(759, 1, '1902-03-04', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(760, 8, '0202-03-29', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(761, 1, '1902-03-05', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(762, 8, '0202-03-30', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(763, 1, '1920-03-01', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(764, 1, '1902-03-06', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(765, 8, '0202-03-31', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(766, 1, '1920-03-02', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(767, 1, '1902-03-07', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(768, 1, '1920-03-03', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(769, 1, '1902-03-08', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(770, 1, '0202-03-01', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(771, 1, '1920-03-04', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(772, 1, '1902-03-10', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(773, 1, '0202-03-02', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(774, 1, '1920-03-05', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(775, 1, '1902-03-11', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(776, 1, '0202-03-03', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(777, 1, '1920-03-06', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(778, 1, '1902-03-12', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(779, 1, '0202-03-04', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(780, 1, '1920-03-08', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(781, 1, '1902-03-13', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(782, 1, '0202-03-05', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(783, 1, '1920-03-09', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(784, 1, '1902-03-14', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(785, 1, '0202-03-06', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(786, 1, '1920-03-10', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(787, 1, '1902-03-15', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(788, 1, '0202-03-08', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(789, 1, '1920-03-11', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(790, 1, '1902-03-17', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(791, 1, '0202-03-09', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(792, 1, '1920-03-12', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(793, 1, '1902-03-18', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(794, 1, '0202-03-10', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(795, 1, '1920-03-13', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(796, 1, '1902-03-19', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(797, 1, '0202-03-11', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(798, 1, '1920-03-15', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(799, 1, '1902-03-20', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(800, 1, '0202-03-12', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(801, 1, '1920-03-16', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(802, 1, '1902-03-21', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(803, 1, '0202-03-13', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(804, 1, '1920-03-17', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(805, 1, '1902-03-22', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(806, 1, '0202-03-15', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(807, 1, '1920-03-18', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(808, 1, '1902-03-24', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(809, 1, '0202-03-16', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(810, 1, '1920-03-19', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(811, 1, '1902-03-25', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(812, 1, '0202-03-17', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(813, 1, '1920-03-20', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(814, 1, '1902-03-26', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(815, 1, '0202-03-18', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(816, 1, '1920-03-22', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(817, 1, '1902-03-27', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(818, 1, '0202-03-19', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(819, 1, '1920-03-23', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(820, 1, '1902-03-28', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(821, 1, '0202-03-20', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(822, 1, '1920-03-24', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(823, 1, '1902-03-29', NULL, NULL, 'libur', 0, 0, NULL, 0.00, 'Libur: Wafat Yesus Kristus', '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(824, 1, '0202-03-22', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(825, 1, '1920-03-25', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(826, 1, '1902-03-31', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(827, 1, '0202-03-23', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(828, 1, '1920-03-26', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(829, 1, '0202-03-24', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(830, 1, '1920-03-27', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(831, 1, '0202-03-25', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(832, 2, '1902-03-01', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(833, 1, '1920-03-29', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(834, 1, '0202-03-26', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(835, 2, '1902-03-03', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(836, 1, '1920-03-30', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(837, 1, '0202-03-27', NULL, NULL, 'libur', 0, 0, NULL, 0.00, 'Libur: Wafat Yesus Kristus', '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(838, 2, '1902-03-04', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(839, 1, '1920-03-31', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(840, 1, '0202-03-29', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(841, 2, '1902-03-05', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(842, 1, '0202-03-30', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(843, 2, '1902-03-06', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(844, 2, '1920-03-01', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(845, 1, '0202-03-31', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(846, 2, '1902-03-07', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(847, 2, '1920-03-02', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(848, 2, '1902-03-08', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(849, 2, '1920-03-03', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(850, 2, '0202-03-01', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(851, 2, '1902-03-10', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(852, 2, '1920-03-04', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(853, 2, '0202-03-02', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(854, 2, '1902-03-11', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(855, 2, '1920-03-05', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(856, 2, '0202-03-03', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(857, 2, '1902-03-12', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(858, 2, '1920-03-06', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(859, 2, '0202-03-04', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(860, 2, '1902-03-13', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(861, 2, '1920-03-08', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(862, 2, '0202-03-05', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(863, 2, '1902-03-14', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(864, 2, '1920-03-09', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(865, 2, '0202-03-06', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(866, 2, '1902-03-15', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(867, 2, '1920-03-10', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(868, 2, '0202-03-08', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(869, 2, '1902-03-17', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(870, 2, '1920-03-11', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(871, 2, '0202-03-09', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(872, 2, '1902-03-18', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(873, 2, '1920-03-12', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(874, 2, '1902-03-19', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(875, 2, '0202-03-10', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(876, 2, '1920-03-13', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(877, 2, '1902-03-20', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(878, 2, '0202-03-11', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(879, 2, '1920-03-15', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16');
INSERT INTO `attendance` (`id`, `employee_id`, `date`, `check_in`, `check_out`, `status`, `is_late`, `late_minutes`, `working_hours`, `overtime_hours`, `notes`, `created_at`, `updated_at`) VALUES
(880, 2, '1902-03-21', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(881, 2, '0202-03-12', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(882, 2, '1920-03-16', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(883, 2, '1902-03-22', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(884, 2, '0202-03-13', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(885, 2, '1920-03-17', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(886, 2, '1902-03-24', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(887, 2, '0202-03-15', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(888, 2, '1920-03-18', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(889, 2, '1902-03-25', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(890, 2, '0202-03-16', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(891, 2, '1920-03-19', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(892, 2, '1902-03-26', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(893, 2, '0202-03-17', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(894, 2, '1920-03-20', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(895, 2, '1902-03-27', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(896, 2, '0202-03-18', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(897, 2, '1920-03-22', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(898, 2, '1902-03-28', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(899, 2, '0202-03-19', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(900, 2, '1920-03-23', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(901, 2, '1902-03-29', NULL, NULL, 'libur', 0, 0, NULL, 0.00, 'Libur: Wafat Yesus Kristus', '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(902, 2, '0202-03-20', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(903, 2, '1920-03-24', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(904, 2, '1902-03-31', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(905, 2, '0202-03-22', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(906, 2, '1920-03-25', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(907, 2, '0202-03-23', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(908, 2, '1920-03-26', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(909, 3, '1902-03-01', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(910, 2, '0202-03-24', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(911, 2, '1920-03-27', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(912, 3, '1902-03-03', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(913, 2, '0202-03-25', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(914, 2, '1920-03-29', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(915, 3, '1902-03-04', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(916, 2, '0202-03-26', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(917, 2, '1920-03-30', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(918, 3, '1902-03-05', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(919, 2, '0202-03-27', NULL, NULL, 'libur', 0, 0, NULL, 0.00, 'Libur: Wafat Yesus Kristus', '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(920, 2, '1920-03-31', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(921, 3, '1902-03-06', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(922, 2, '0202-03-29', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(923, 3, '1902-03-07', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(924, 2, '0202-03-30', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(925, 3, '1920-03-01', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(926, 3, '1902-03-08', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(927, 2, '0202-03-31', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(928, 3, '1920-03-02', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(929, 3, '1902-03-10', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(930, 3, '1920-03-03', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(931, 3, '1902-03-11', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(932, 3, '0202-03-01', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(933, 3, '1902-03-12', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(934, 3, '1920-03-04', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(935, 3, '0202-03-02', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(936, 3, '1902-03-13', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(937, 3, '1920-03-05', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(938, 3, '0202-03-03', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(939, 3, '1902-03-14', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(940, 3, '1920-03-06', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(941, 3, '0202-03-04', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(942, 3, '1902-03-15', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(943, 3, '1920-03-08', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(944, 3, '0202-03-05', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(945, 3, '1902-03-17', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(946, 3, '1920-03-09', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(947, 3, '0202-03-06', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(948, 3, '1902-03-18', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(949, 3, '1920-03-10', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(950, 3, '0202-03-08', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(951, 3, '1902-03-19', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(952, 3, '1920-03-11', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(953, 3, '0202-03-09', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(954, 3, '1902-03-20', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(955, 3, '1920-03-12', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(956, 3, '0202-03-10', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(957, 3, '1902-03-21', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(958, 3, '1920-03-13', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(959, 3, '0202-03-11', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(960, 3, '1902-03-22', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(961, 3, '1920-03-15', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(962, 3, '0202-03-12', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(963, 3, '1902-03-24', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(964, 3, '1920-03-16', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(965, 3, '0202-03-13', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(966, 3, '1902-03-25', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(967, 3, '1920-03-17', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(968, 3, '0202-03-15', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(969, 3, '1902-03-26', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(970, 3, '1920-03-18', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(971, 3, '0202-03-16', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(972, 3, '1902-03-27', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(973, 3, '1920-03-19', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(974, 3, '0202-03-17', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(975, 3, '1902-03-28', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(976, 3, '1920-03-20', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(977, 3, '0202-03-18', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(978, 3, '1902-03-29', NULL, NULL, 'libur', 0, 0, NULL, 0.00, 'Libur: Wafat Yesus Kristus', '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(979, 3, '1920-03-22', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(980, 3, '0202-03-19', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(981, 3, '1902-03-31', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(982, 3, '1920-03-23', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(983, 3, '0202-03-20', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(984, 3, '1920-03-24', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(985, 3, '0202-03-22', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(986, 5, '1902-03-01', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(987, 3, '1920-03-25', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(988, 3, '0202-03-23', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(989, 5, '1902-03-03', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(990, 3, '1920-03-26', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(991, 3, '0202-03-24', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(992, 5, '1902-03-04', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(993, 3, '1920-03-27', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(994, 3, '0202-03-25', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(995, 5, '1902-03-05', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(996, 3, '1920-03-29', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(997, 3, '0202-03-26', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(998, 5, '1902-03-06', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(999, 3, '1920-03-30', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(1000, 3, '0202-03-27', NULL, NULL, 'libur', 0, 0, NULL, 0.00, 'Libur: Wafat Yesus Kristus', '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(1001, 5, '1902-03-07', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(1002, 3, '1920-03-31', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(1003, 3, '0202-03-29', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(1004, 5, '1902-03-08', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(1005, 3, '0202-03-30', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(1006, 5, '1902-03-10', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(1007, 5, '1920-03-01', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(1008, 5, '1902-03-11', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(1009, 3, '0202-03-31', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(1010, 5, '1920-03-02', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(1011, 5, '1902-03-12', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(1012, 5, '1920-03-03', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(1013, 5, '1902-03-13', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(1014, 5, '1920-03-04', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(1015, 5, '0202-03-01', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(1016, 5, '1902-03-14', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(1017, 5, '1920-03-05', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(1018, 5, '0202-03-02', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(1019, 5, '1902-03-15', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(1020, 5, '1920-03-06', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(1021, 5, '0202-03-03', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:16', '2026-03-13 16:29:16'),
(1022, 5, '1902-03-17', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1023, 5, '1920-03-08', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1024, 5, '0202-03-04', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1025, 5, '1902-03-18', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1026, 5, '1920-03-09', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1027, 5, '0202-03-05', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1028, 5, '1902-03-19', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1029, 5, '1920-03-10', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1030, 5, '0202-03-06', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1031, 5, '1902-03-20', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1032, 5, '1920-03-11', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1033, 5, '0202-03-08', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1034, 5, '1902-03-21', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1035, 5, '1920-03-12', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1036, 5, '0202-03-09', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1037, 5, '1902-03-22', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1038, 5, '1920-03-13', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1039, 5, '0202-03-10', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1040, 5, '1902-03-24', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1041, 5, '1920-03-15', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1042, 5, '0202-03-11', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1043, 5, '1902-03-25', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1044, 5, '1920-03-16', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1045, 5, '0202-03-12', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1046, 5, '1902-03-26', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1047, 5, '1920-03-17', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1048, 5, '0202-03-13', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1049, 5, '1902-03-27', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1050, 5, '1920-03-18', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1051, 5, '0202-03-15', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1052, 5, '1902-03-28', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1053, 5, '1920-03-19', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1054, 5, '0202-03-16', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1055, 5, '1902-03-29', NULL, NULL, 'libur', 0, 0, NULL, 0.00, 'Libur: Wafat Yesus Kristus', '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1056, 5, '1920-03-20', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1057, 5, '0202-03-17', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1058, 5, '1902-03-31', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1059, 5, '1920-03-22', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1060, 5, '0202-03-18', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1061, 5, '1920-03-23', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1062, 5, '0202-03-19', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1063, 5, '1920-03-24', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1064, 7, '1902-03-01', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1065, 5, '0202-03-20', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1066, 5, '1920-03-25', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1067, 7, '1902-03-03', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1068, 5, '1920-03-26', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1069, 5, '0202-03-22', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1070, 7, '1902-03-04', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1071, 5, '1920-03-27', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1072, 5, '0202-03-23', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1073, 7, '1902-03-05', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1074, 5, '1920-03-29', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1075, 5, '0202-03-24', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1076, 7, '1902-03-06', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1077, 5, '1920-03-30', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1078, 5, '0202-03-25', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1079, 7, '1902-03-07', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1080, 5, '1920-03-31', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1081, 5, '0202-03-26', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1082, 7, '1902-03-08', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1083, 5, '0202-03-27', NULL, NULL, 'libur', 0, 0, NULL, 0.00, 'Libur: Wafat Yesus Kristus', '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1084, 7, '1902-03-10', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1085, 7, '1920-03-01', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1086, 5, '0202-03-29', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1087, 7, '1902-03-11', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1088, 7, '1920-03-02', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1089, 5, '0202-03-30', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1090, 7, '1902-03-12', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1091, 7, '1920-03-03', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1092, 5, '0202-03-31', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1093, 7, '1902-03-13', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1094, 7, '1920-03-04', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1095, 7, '1902-03-14', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1096, 7, '1920-03-05', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1097, 7, '0202-03-01', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1098, 7, '1902-03-15', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1099, 7, '1920-03-06', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1100, 7, '0202-03-02', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1101, 7, '1902-03-17', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1102, 7, '1920-03-08', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1103, 7, '0202-03-03', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1104, 7, '1902-03-18', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1105, 7, '1920-03-09', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1106, 7, '0202-03-04', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1107, 7, '1902-03-19', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1108, 7, '1920-03-10', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1109, 7, '0202-03-05', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1110, 7, '1902-03-20', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1111, 7, '1920-03-11', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1112, 7, '0202-03-06', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1113, 7, '1902-03-21', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1114, 7, '1920-03-12', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1115, 7, '0202-03-08', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1116, 7, '1902-03-22', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1117, 7, '1920-03-13', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1118, 7, '0202-03-09', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1119, 7, '1902-03-24', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1120, 7, '1920-03-15', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1121, 7, '0202-03-10', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1122, 7, '1902-03-25', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1123, 7, '1920-03-16', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1124, 7, '0202-03-11', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1125, 7, '1902-03-26', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1126, 7, '1920-03-17', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1127, 7, '0202-03-12', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1128, 7, '1902-03-27', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1129, 7, '1920-03-18', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1130, 7, '0202-03-13', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1131, 7, '1902-03-28', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1132, 7, '1920-03-19', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1133, 7, '0202-03-15', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1134, 7, '1902-03-29', NULL, NULL, 'libur', 0, 0, NULL, 0.00, 'Libur: Wafat Yesus Kristus', '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1135, 7, '1920-03-20', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1136, 7, '0202-03-16', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1137, 7, '1902-03-31', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1138, 7, '1920-03-22', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1139, 7, '0202-03-17', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1140, 7, '1920-03-23', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1141, 7, '0202-03-18', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1142, 12, '1902-03-01', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1143, 7, '1920-03-24', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1144, 7, '0202-03-19', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1145, 12, '1902-03-03', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1146, 7, '1920-03-25', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1147, 7, '0202-03-20', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1148, 12, '1902-03-04', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1149, 7, '1920-03-26', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1150, 7, '0202-03-22', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1151, 12, '1902-03-05', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1152, 7, '1920-03-27', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1153, 7, '0202-03-23', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1154, 12, '1902-03-06', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1155, 7, '1920-03-29', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1156, 7, '0202-03-24', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1157, 12, '1902-03-07', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1158, 7, '1920-03-30', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1159, 7, '0202-03-25', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1160, 12, '1902-03-08', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1161, 7, '1920-03-31', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1162, 7, '0202-03-26', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1163, 12, '1902-03-10', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1164, 7, '0202-03-27', NULL, NULL, 'libur', 0, 0, NULL, 0.00, 'Libur: Wafat Yesus Kristus', '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1165, 12, '1902-03-11', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1166, 12, '1920-03-01', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1167, 7, '0202-03-29', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1168, 12, '1902-03-12', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1169, 12, '1920-03-02', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1170, 7, '0202-03-30', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1171, 12, '1902-03-13', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1172, 12, '1920-03-03', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1173, 7, '0202-03-31', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1174, 12, '1902-03-14', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1175, 12, '1920-03-04', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1176, 12, '1902-03-15', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1177, 12, '1920-03-05', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1178, 12, '0202-03-01', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1179, 12, '1902-03-17', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1180, 12, '1920-03-06', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1181, 12, '0202-03-02', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1182, 12, '1902-03-18', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1183, 12, '1920-03-08', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1184, 12, '0202-03-03', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1185, 12, '1902-03-19', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1186, 12, '1920-03-09', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1187, 12, '0202-03-04', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1188, 12, '1902-03-20', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1189, 12, '1920-03-10', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1190, 12, '0202-03-05', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1191, 12, '1902-03-21', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1192, 12, '1920-03-11', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1193, 12, '0202-03-06', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1194, 12, '1902-03-22', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1195, 12, '1920-03-12', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1196, 12, '0202-03-08', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1197, 12, '1902-03-24', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1198, 12, '1920-03-13', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1199, 12, '0202-03-09', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1200, 12, '1902-03-25', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1201, 12, '1920-03-15', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1202, 12, '0202-03-10', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1203, 12, '1902-03-26', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1204, 12, '1920-03-16', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1205, 12, '0202-03-11', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1206, 12, '1902-03-27', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1207, 12, '1920-03-17', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1208, 12, '0202-03-12', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1209, 12, '1902-03-28', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1210, 12, '1920-03-18', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1211, 12, '0202-03-13', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1212, 12, '1902-03-29', NULL, NULL, 'libur', 0, 0, NULL, 0.00, 'Libur: Wafat Yesus Kristus', '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1213, 12, '1920-03-19', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1214, 12, '0202-03-15', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1215, 12, '1902-03-31', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1216, 12, '1920-03-20', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1217, 12, '0202-03-16', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1218, 12, '1920-03-22', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1219, 12, '0202-03-17', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1220, 13, '1902-03-01', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1221, 12, '1920-03-23', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1222, 12, '0202-03-18', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1223, 13, '1902-03-03', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1224, 12, '1920-03-24', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1225, 12, '0202-03-19', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1226, 13, '1902-03-04', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1227, 12, '1920-03-25', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1228, 12, '0202-03-20', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1229, 13, '1902-03-05', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1230, 12, '1920-03-26', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1231, 12, '0202-03-22', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1232, 13, '1902-03-06', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1233, 12, '1920-03-27', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1234, 12, '0202-03-23', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1235, 13, '1902-03-07', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1236, 12, '1920-03-29', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1237, 12, '0202-03-24', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1238, 13, '1902-03-08', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1239, 12, '1920-03-30', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1240, 12, '0202-03-25', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1241, 13, '1902-03-10', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1242, 12, '1920-03-31', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1243, 12, '0202-03-26', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1244, 13, '1902-03-11', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1245, 12, '0202-03-27', NULL, NULL, 'libur', 0, 0, NULL, 0.00, 'Libur: Wafat Yesus Kristus', '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1246, 13, '1902-03-12', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1247, 13, '1920-03-01', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1248, 12, '0202-03-29', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1249, 13, '1902-03-13', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1250, 13, '1920-03-02', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1251, 12, '0202-03-30', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1252, 13, '1902-03-14', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1253, 13, '1920-03-03', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1254, 12, '0202-03-31', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1255, 13, '1902-03-15', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1256, 13, '1920-03-04', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1257, 13, '1902-03-17', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1258, 13, '1920-03-05', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1259, 13, '0202-03-01', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1260, 13, '1902-03-18', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1261, 13, '1920-03-06', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1262, 13, '0202-03-02', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1263, 13, '1902-03-19', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1264, 13, '1920-03-08', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1265, 13, '0202-03-03', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1266, 13, '1902-03-20', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1267, 13, '1920-03-09', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1268, 13, '0202-03-04', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1269, 13, '1902-03-21', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1270, 13, '1920-03-10', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1271, 13, '0202-03-05', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1272, 13, '1902-03-22', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1273, 13, '1920-03-11', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1274, 13, '0202-03-06', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1275, 13, '1902-03-24', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1276, 13, '1920-03-12', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1277, 13, '0202-03-08', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1278, 13, '1902-03-25', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1279, 13, '1920-03-13', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1280, 13, '0202-03-09', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1281, 13, '1902-03-26', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1282, 13, '1920-03-15', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1283, 13, '0202-03-10', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1284, 13, '1902-03-27', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1285, 13, '1920-03-16', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1286, 13, '0202-03-11', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1287, 13, '1902-03-28', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1288, 13, '1920-03-17', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1289, 13, '0202-03-12', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1290, 13, '1902-03-29', NULL, NULL, 'libur', 0, 0, NULL, 0.00, 'Libur: Wafat Yesus Kristus', '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1291, 13, '1920-03-18', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1292, 13, '0202-03-13', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1293, 13, '1920-03-19', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1294, 13, '1902-03-31', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1295, 13, '0202-03-15', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1296, 13, '1920-03-20', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1297, 13, '0202-03-16', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1298, 13, '1920-03-22', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1299, 15, '1902-03-01', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1300, 13, '0202-03-17', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1301, 13, '1920-03-23', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1302, 15, '1902-03-03', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1303, 13, '0202-03-18', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1304, 13, '1920-03-24', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1305, 15, '1902-03-04', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1306, 13, '0202-03-19', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1307, 13, '1920-03-25', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1308, 15, '1902-03-05', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1309, 13, '0202-03-20', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1310, 13, '1920-03-26', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1311, 15, '1902-03-06', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1312, 13, '0202-03-22', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1313, 13, '1920-03-27', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17');
INSERT INTO `attendance` (`id`, `employee_id`, `date`, `check_in`, `check_out`, `status`, `is_late`, `late_minutes`, `working_hours`, `overtime_hours`, `notes`, `created_at`, `updated_at`) VALUES
(1314, 15, '1902-03-07', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1315, 13, '0202-03-23', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1316, 13, '1920-03-29', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1317, 15, '1902-03-08', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1318, 13, '0202-03-24', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1319, 13, '1920-03-30', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1320, 15, '1902-03-10', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1321, 13, '0202-03-25', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1322, 13, '1920-03-31', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1323, 15, '1902-03-11', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1324, 13, '0202-03-26', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1325, 15, '1902-03-12', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1326, 13, '0202-03-27', NULL, NULL, 'libur', 0, 0, NULL, 0.00, 'Libur: Wafat Yesus Kristus', '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1327, 15, '1920-03-01', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1328, 15, '1902-03-13', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1329, 13, '0202-03-29', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1330, 15, '1920-03-02', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1331, 15, '1902-03-14', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1332, 13, '0202-03-30', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1333, 15, '1920-03-03', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1334, 15, '1902-03-15', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1335, 13, '0202-03-31', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1336, 15, '1920-03-04', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1337, 15, '1902-03-17', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1338, 15, '1920-03-05', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1339, 15, '1902-03-18', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1340, 15, '1920-03-06', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1341, 15, '0202-03-01', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1342, 15, '1902-03-19', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1343, 15, '1920-03-08', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1344, 15, '0202-03-02', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1345, 15, '1902-03-20', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1346, 15, '1920-03-09', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1347, 15, '0202-03-03', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1348, 15, '1902-03-21', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1349, 15, '1920-03-10', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1350, 15, '0202-03-04', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1351, 15, '1902-03-22', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1352, 15, '1920-03-11', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1353, 15, '0202-03-05', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1354, 15, '1902-03-24', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1355, 15, '1920-03-12', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1356, 15, '0202-03-06', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1357, 15, '1902-03-25', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1358, 15, '1920-03-13', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1359, 15, '0202-03-08', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1360, 15, '1902-03-26', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1361, 15, '1920-03-15', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1362, 15, '0202-03-09', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1363, 15, '1902-03-27', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1364, 15, '1920-03-16', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1365, 15, '0202-03-10', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1366, 15, '1902-03-28', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1367, 15, '1920-03-17', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1368, 15, '0202-03-11', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1369, 15, '1902-03-29', NULL, NULL, 'libur', 0, 0, NULL, 0.00, 'Libur: Wafat Yesus Kristus', '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1370, 15, '1920-03-18', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1371, 15, '0202-03-12', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1372, 15, '1902-03-31', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1373, 15, '1920-03-19', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1374, 15, '0202-03-13', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:17', '2026-03-13 16:29:17'),
(1375, 15, '1920-03-20', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:18', '2026-03-13 16:29:18'),
(1376, 15, '0202-03-15', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:18', '2026-03-13 16:29:18'),
(1377, 15, '1920-03-22', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:18', '2026-03-13 16:29:18'),
(1378, 15, '0202-03-16', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:18', '2026-03-13 16:29:18'),
(1379, 15, '1920-03-23', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:18', '2026-03-13 16:29:18'),
(1380, 15, '0202-03-17', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:18', '2026-03-13 16:29:18'),
(1381, 15, '1920-03-24', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:18', '2026-03-13 16:29:18'),
(1382, 15, '0202-03-18', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:18', '2026-03-13 16:29:18'),
(1383, 15, '1920-03-25', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:18', '2026-03-13 16:29:18'),
(1384, 15, '0202-03-19', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:18', '2026-03-13 16:29:18'),
(1385, 15, '1920-03-26', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:18', '2026-03-13 16:29:18'),
(1386, 15, '0202-03-20', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:18', '2026-03-13 16:29:18'),
(1387, 15, '1920-03-27', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:18', '2026-03-13 16:29:18'),
(1388, 15, '0202-03-22', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:18', '2026-03-13 16:29:18'),
(1389, 15, '1920-03-29', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:18', '2026-03-13 16:29:18'),
(1390, 15, '0202-03-23', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:18', '2026-03-13 16:29:18'),
(1391, 15, '1920-03-30', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:18', '2026-03-13 16:29:18'),
(1392, 15, '0202-03-24', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:18', '2026-03-13 16:29:18'),
(1393, 15, '1920-03-31', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:18', '2026-03-13 16:29:18'),
(1394, 15, '0202-03-25', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:18', '2026-03-13 16:29:18'),
(1395, 15, '0202-03-26', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:18', '2026-03-13 16:29:18'),
(1396, 15, '0202-03-27', NULL, NULL, 'libur', 0, 0, NULL, 0.00, 'Libur: Wafat Yesus Kristus', '2026-03-13 23:29:18', '2026-03-13 16:29:18'),
(1397, 15, '0202-03-29', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:18', '2026-03-13 16:29:18'),
(1398, 15, '0202-03-30', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:18', '2026-03-13 16:29:18'),
(1399, 15, '0202-03-31', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-13 23:29:18', '2026-03-13 16:29:18'),
(1400, 8, '2026-03-13', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-14 01:08:11', '2026-03-13 18:08:11'),
(1402, 5, '2026-03-13', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-14 20:15:53', '2026-03-14 13:15:53'),
(1404, 5, '2026-03-14', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-15 22:44:03', '2026-03-15 15:44:03'),
(1406, 9, '2026-03-13', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-16 16:28:40', '2026-03-16 09:28:40'),
(1408, 9, '2026-03-14', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-16 16:28:40', '2026-03-16 09:28:40'),
(1410, 5, '2026-03-16', NULL, NULL, 'alpha', 0, 0, NULL, 0.00, NULL, '2026-03-17 01:39:28', '2026-03-16 18:39:28');

-- --------------------------------------------------------

--
-- Table structure for table `candidates`
--

CREATE TABLE `candidates` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `gender` enum('male','female','other') DEFAULT NULL,
  `birth_place` varchar(100) DEFAULT NULL,
  `date_of_birth` date DEFAULT NULL,
  `marital_status` enum('single','married','divorced','widowed') DEFAULT NULL,
  `nationality` varchar(100) DEFAULT 'Indonesian',
  `address` text DEFAULT NULL,
  `nik` varchar(20) DEFAULT NULL,
  `npwp` varchar(20) DEFAULT NULL,
  `education_level` varchar(50) DEFAULT NULL,
  `university` varchar(150) DEFAULT NULL,
  `major` varchar(150) DEFAULT NULL,
  `graduation_year` year(4) DEFAULT NULL,
  `linkedin` varchar(255) DEFAULT NULL,
  `portfolio` varchar(255) DEFAULT NULL,
  `expected_salary` decimal(12,2) DEFAULT NULL,
  `application_count` int(11) DEFAULT 0,
  `last_login` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` timestamp NULL DEFAULT NULL,
  `deleted_by` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `candidates`
--

INSERT INTO `candidates` (`id`, `user_id`, `name`, `email`, `phone`, `gender`, `birth_place`, `date_of_birth`, `marital_status`, `nationality`, `address`, `nik`, `npwp`, `education_level`, `university`, `major`, `graduation_year`, `linkedin`, `portfolio`, `expected_salary`, `application_count`, `last_login`, `created_at`, `updated_at`, `deleted_at`, `deleted_by`) VALUES
(1, 19, 'user9', 'user9@gmail.com', '30984019841', 'female', 'jauhsini', '2026-02-05', 'single', 'Indonesian', 'jauhsana', '90213891083', '', 'SMA', 'SMAN 1 Taman', 'ipa', '2022', 'https://otakkanan.co.id/', '', 200000000.00, 0, NULL, '2026-03-16 17:08:54', '2026-03-19 07:45:54', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `departments`
--

CREATE TABLE `departments` (
  `id` int(11) NOT NULL,
  `code` varchar(20) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `status` enum('active','inactive') DEFAULT 'active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `departments`
--

INSERT INTO `departments` (`id`, `code`, `name`, `description`, `status`, `created_at`, `updated_at`) VALUES
(1, '01', 'Operations', NULL, 'active', '2026-01-11 13:35:36', '2026-01-12 04:01:41'),
(2, '02', 'Marketing and Sales', NULL, 'active', '2026-01-11 13:36:15', '2026-01-12 04:02:36'),
(3, '03', 'Finance, Accounting and Tax', NULL, 'active', '2026-01-11 13:36:50', '2026-01-12 04:02:45'),
(4, '04', 'Human Resources and General Affair', NULL, 'active', '2026-01-11 13:37:33', '2026-01-12 04:02:54'),
(5, '05', 'Management', NULL, 'active', '2026-01-12 04:04:24', '2026-01-12 04:04:24');

-- --------------------------------------------------------

--
-- Table structure for table `employees`
--

CREATE TABLE `employees` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `employee_code` varchar(30) DEFAULT NULL,
  `full_name` varchar(150) NOT NULL,
  `gender` enum('male','female','other') DEFAULT NULL,
  `birth_place` varchar(100) DEFAULT NULL,
  `date_of_birth` date DEFAULT NULL,
  `marital_status` enum('single','married','divorced','widowed') DEFAULT NULL,
  `nationality` varchar(100) DEFAULT 'Indonesian',
  `address` text DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `nik` varchar(20) DEFAULT NULL,
  `npwp` varchar(20) DEFAULT NULL,
  `bank_account` varchar(30) DEFAULT NULL,
  `bpjs_number` varchar(20) DEFAULT NULL,
  `account_holder_name` varchar(150) DEFAULT NULL,
  `bank_name` varchar(100) DEFAULT NULL,
  `ktp_document` varchar(255) DEFAULT NULL,
  `diploma_document` varchar(255) DEFAULT NULL,
  `employment_contract_document` varchar(255) DEFAULT NULL,
  `position_id` int(11) NOT NULL,
  `join_date` date DEFAULT NULL,
  `basic_salary` decimal(12,2) DEFAULT NULL,
  `employment_status` enum('permanent','contract','intern') DEFAULT 'permanent',
  `working_hours_id` int(11) DEFAULT 1,
  `annual_leave_quota` int(11) DEFAULT 12,
  `remaining_leave_quota` int(11) DEFAULT 12,
  `alpha_consecutive_days` int(11) NOT NULL DEFAULT 0,
  `alpha_accumulated_days` int(11) NOT NULL DEFAULT 0,
  `alpha_sanction_level` enum('none','sp1','sp2','sp3','evaluasi_hr','nonaktif') NOT NULL DEFAULT 'none',
  `alpha_last_evaluated_at` datetime DEFAULT NULL,
  `quota_reset_date` date DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `employees`
--

INSERT INTO `employees` (`id`, `user_id`, `employee_code`, `full_name`, `gender`, `birth_place`, `date_of_birth`, `marital_status`, `nationality`, `address`, `phone`, `email`, `nik`, `npwp`, `bank_account`, `bpjs_number`, `account_holder_name`, `bank_name`, `ktp_document`, `diploma_document`, `employment_contract_document`, `position_id`, `join_date`, `basic_salary`, `employment_status`, `working_hours_id`, `annual_leave_quota`, `remaining_leave_quota`, `alpha_consecutive_days`, `alpha_accumulated_days`, `alpha_sanction_level`, `alpha_last_evaluated_at`, `quota_reset_date`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 2, 'EMP001', 'Yuliana Putri ', NULL, NULL, NULL, NULL, 'Indonesian', NULL, '08123456789', 'yulianaputri@otakkanan.co.id', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4, '2026-01-09', 8000000.00, 'permanent', 1, 12, 12, 112, 112, 'evaluasi_hr', '2026-03-13 23:29:16', NULL, '2026-01-12 14:43:08', '2026-03-13 23:29:16', NULL),
(2, 1, 'EMP002', 'Dimas Setia Budi', NULL, NULL, NULL, NULL, 'Indonesian', NULL, '08111111111', 'dimassetiabudi@otakkanan.co.id', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 9, NULL, 7000000.00, 'permanent', 1, 12, 12, 112, 112, 'evaluasi_hr', '2026-03-13 23:29:16', NULL, '2026-01-12 14:44:10', '2026-03-13 23:29:16', NULL),
(3, 3, 'EMP003', 'Gita Safitri', NULL, NULL, NULL, NULL, 'Indonesian', NULL, '22222222', 'gitasafitri@otakkanan.co.id', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 4, '2026-01-10', 8000000.00, 'permanent', 1, 12, 12, 10, 88, 'evaluasi_hr', '2026-03-13 23:29:16', NULL, '2026-01-13 14:50:44', '2026-03-13 23:29:16', NULL),
(5, 5, 'EMP004', 'shafira', 'female', 'Jember', '2003-04-23', 'single', 'Indonesian', 'GWA 1', '0911097213921', 'shafira@gmail.com', '9012840194819041', '092438', '0291840219', '9082018421', 'Reihan Rachma Shafira', 'BNI', 'uploads/employee_documents/ktp_document-1772111243307-844121372.pdf', 'uploads/employee_documents/diploma_document-1772469288003-392959580.pdf', NULL, 5, '2026-02-16', 7000000.00, 'permanent', 1, 12, 9, 12, 90, 'evaluasi_hr', '2026-03-17 17:58:07', NULL, '2026-02-20 16:21:34', '2026-03-17 17:58:07', NULL),
(7, 7, 'EMP005', 'aku', NULL, NULL, NULL, NULL, 'Indonesian', NULL, '0824019248', 'user2@gmail.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 7, '2026-02-20', 9000000.00, 'permanent', 1, 12, 12, 112, 112, 'evaluasi_hr', '2026-03-13 23:29:17', NULL, '2026-02-22 21:17:07', '2026-03-13 23:29:17', NULL),
(8, 8, 'EMP006', 'user3', 'male', NULL, NULL, NULL, 'Indonesian', NULL, '08324209432', 'user3@gmail.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3, '2026-02-19', 10000000.00, 'permanent', 1, 12, 11, 6, 84, 'evaluasi_hr', '2026-03-14 22:00:01', NULL, '2026-02-22 21:20:01', '2026-03-14 22:00:01', NULL),
(9, 9, 'EMP007', 'user4', NULL, NULL, NULL, NULL, 'Indonesian', NULL, '-', 'user4@gmail.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10, '2026-02-24', 9000000.00, 'permanent', 1, 12, 12, 6, 84, 'evaluasi_hr', '2026-03-16 16:30:51', NULL, '2026-02-25 16:11:00', '2026-03-16 16:30:51', NULL),
(12, 12, 'EMP008', 'HR', NULL, NULL, NULL, NULL, 'Indonesian', NULL, NULL, 'user5@gmail.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 12, '2026-02-27', 8500000.00, 'permanent', 1, 12, 12, 7, 85, 'evaluasi_hr', '2026-03-13 23:29:17', NULL, '2026-02-27 15:18:28', '2026-03-13 23:29:17', NULL),
(13, 13, 'EMP009', 'DIREKTUR', NULL, NULL, NULL, NULL, 'Indonesian', NULL, NULL, 'user6@gmail.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2, '2026-02-27', 15000000.00, 'permanent', 1, 12, 10, 7, 109, 'evaluasi_hr', '2026-03-13 23:29:17', NULL, '2026-02-27 15:28:56', '2026-03-13 23:29:17', NULL),
(15, 16, 'EMP010', 'user7', NULL, NULL, NULL, NULL, 'Indonesian', NULL, NULL, 'user7@gmail.com', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 13, '2026-03-10', 5500000.00, 'permanent', 1, 12, 12, 111, 111, 'evaluasi_hr', '2026-03-13 23:29:18', NULL, '2026-03-10 23:20:42', '2026-03-13 23:29:18', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `interviews`
--

CREATE TABLE `interviews` (
  `id` int(11) NOT NULL,
  `application_id` int(11) NOT NULL,
  `interview_stage` enum('hr','technical','user','final') DEFAULT NULL,
  `scheduled_date` datetime NOT NULL,
  `duration_minutes` int(11) DEFAULT 60,
  `interview_type` enum('online','offline') DEFAULT NULL,
  `meeting_link` varchar(500) DEFAULT NULL,
  `location` varchar(255) DEFAULT NULL,
  `interviewer_id` int(11) DEFAULT NULL,
  `rating` tinyint(4) DEFAULT NULL,
  `recommendation` enum('hire','consider','reject') DEFAULT NULL,
  `interviewer_notes` text DEFAULT NULL,
  `result` enum('pending','passed','failed','no_show') DEFAULT NULL,
  `status` enum('scheduled','completed','cancelled','rescheduled') DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_openings`
--

CREATE TABLE `job_openings` (
  `id` int(11) NOT NULL,
  `position_id` int(11) NOT NULL,
  `title` varchar(200) NOT NULL,
  `description` text DEFAULT NULL,
  `requirements` text DEFAULT NULL,
  `responsibilities` text DEFAULT NULL,
  `quota` int(11) DEFAULT 1,
  `employment_type` enum('permanent','contract','intern') DEFAULT 'permanent',
  `salary_range_min` decimal(15,2) DEFAULT NULL,
  `salary_range_max` decimal(15,2) DEFAULT NULL,
  `location` varchar(255) DEFAULT NULL,
  `deadline` date DEFAULT NULL,
  `status` enum('open','closed','draft') DEFAULT 'open',
  `created_by` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `job_openings`
--

INSERT INTO `job_openings` (`id`, `position_id`, `title`, `description`, `requirements`, `responsibilities`, `quota`, `employment_type`, `salary_range_min`, `salary_range_max`, `location`, `deadline`, `status`, `created_by`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 4, 'Operations Supervisor - OPEN RECRUITMENT', 'Kami membuka lowongan untuk posisi Operations Supervisor yang akan bertanggung jawab atas pengawasan operasional harian.\n\nBergabunglah dengan tim kami dan kembangkan karir Anda!', '• Minimal S1 di bidang terkait\n• Pengalaman minimal 3 tahun di bidang operasional\n• Kepemimpinan yang baik\n• Komunikasi efektif\n• Mampu bekerja dalam tim\n• Berorientasi pada hasil', '• Mengawasi tim operasional harian\n• Membuat laporan operasional\n• Koordinasi dengan departemen lain\n• Mengelola inventory dan logistik\n• Memastikan SOP dijalankan dengan baik\n• Evaluasi kinerja tim', 2, 'permanent', 7000000.00, 9000000.00, 'Jakarta', '2026-02-14', 'open', 2, '2026-01-15 08:54:12', '2026-01-15 08:54:12', NULL),
(2, 6, 'Mentor Web Development', 'Kami membuka kesempatan bagi profesional yang berpengalaman di bidang Web Development untuk bergabung sebagai Mentor. \n\nMentor bertugas membimbing peserta pelatihan dalam memahami konsep pemrograman, memberikan arahan pada proyek, serta membantu peserta meningkatkan keterampilan teknis mereka.\n\nPosisi ini cocok bagi individu yang memiliki passion dalam mengajar dan berbagi ilmu.', '- Minimal pengalaman 2 tahun di bidang Web Development\n- Menguasai HTML, CSS, JavaScript\n- Familiar dengan React.js atau Node.js\n- Memiliki kemampuan komunikasi yang baik\n- Mampu menjelaskan konsep teknis dengan jelas\n- Memiliki pengalaman mengajar atau mentoring menjadi nilai tambah', '- Membimbing peserta selama proses pembelajaran\n- Menjelaskan materi terkait Web Development\n- Membantu peserta dalam menyelesaikan proyek\n- Memberikan feedback terhadap hasil pekerjaan peserta\n- Melakukan evaluasi perkembangan peserta', 1, 'permanent', 4000000.00, 7000000.00, 'Surabaya', '2026-04-30', 'open', 12, '2026-03-14 17:42:32', '2026-03-14 17:42:32', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `leave_requests`
--

CREATE TABLE `leave_requests` (
  `id` int(11) NOT NULL,
  `employee_id` int(11) NOT NULL,
  `leave_type` enum('cuti_tahunan','cuti_sakit','cuti_melahirkan','izin') NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `total_days` int(11) NOT NULL,
  `reason` text NOT NULL,
  `bukti` varchar(255) DEFAULT NULL,
  `status` enum('pending','approved','rejected') DEFAULT 'pending',
  `approved_by` int(11) DEFAULT NULL,
  `approved_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `leave_requests`
--

INSERT INTO `leave_requests` (`id`, `employee_id`, `leave_type`, `start_date`, `end_date`, `total_days`, `reason`, `bukti`, `status`, `approved_by`, `approved_at`, `created_at`, `updated_at`) VALUES
(1, 5, 'izin', '2026-02-26', '2026-02-28', 3, 'acara nikah keluarga', 'uploads/izin/leave-1772041863978-811261494.jpeg', 'approved', 8, '2026-02-27 14:58:22', '2026-02-26 00:51:04', '2026-02-27 14:58:22'),
(2, 8, 'cuti_sakit', '2026-02-27', '2026-02-27', 1, 'sakit demam', 'uploads/cuti/leave-1772195080793-368195184.jpg', 'approved', 13, '2026-02-27 19:29:59', '2026-02-27 19:24:40', '2026-02-27 19:29:59'),
(7, 3, 'cuti_sakit', '2026-02-28', '2026-02-28', 1, 'masuk rs', 'uploads/cuti/leave-1772264330003-231383455.png', 'approved', 8, '2026-02-28 14:39:30', '2026-02-28 14:38:50', '2026-02-28 14:39:30'),
(8, 8, 'cuti_sakit', '2026-02-28', '2026-02-28', 1, 'masuk rs', 'uploads/cuti/leave-1772264950152-129594709.png', 'approved', 13, '2026-02-28 14:50:36', '2026-02-28 14:49:10', '2026-02-28 14:50:36'),
(11, 13, 'izin', '2026-02-28', '2026-02-28', 1, 'izin', 'uploads/izin/leave-1772265774265-673220065.png', 'approved', NULL, '2026-02-28 15:02:54', '2026-02-28 15:02:54', '2026-02-28 15:02:54'),
(12, 5, 'cuti_sakit', '2026-03-02', '2026-03-02', 1, 'izin', 'uploads/cuti/leave-1772266304044-272035896.jpg', 'approved', 8, '2026-02-28 15:12:27', '2026-02-28 15:11:44', '2026-02-28 15:12:27'),
(13, 8, 'izin', '2026-03-02', '2026-03-02', 1, 'nonton konser', 'uploads/izin/leave-1772266405808-339535921.jpeg', 'approved', 13, '2026-02-28 15:24:16', '2026-02-28 15:13:25', '2026-02-28 15:24:16'),
(14, 13, 'izin', '2026-03-04', '2026-03-04', 1, 'nonton konser', 'uploads/izin/leave-1772268266209-6783398.jpeg', 'approved', NULL, '2026-02-28 15:44:26', '2026-02-28 15:44:26', '2026-02-28 15:44:26'),
(15, 12, 'izin', '2026-03-04', '2026-03-04', 1, 'nonton konser', 'uploads/izin/leave-1772268302761-76318021.jpeg', 'rejected', 13, '2026-02-28 15:46:42', '2026-02-28 15:45:02', '2026-02-28 15:46:42'),
(16, 9, 'izin', '2026-03-04', '2026-03-04', 1, 'nonton konser', 'uploads/izin/leave-1772268349340-634837590.jpeg', 'rejected', 13, '2026-02-28 15:46:30', '2026-02-28 15:45:49', '2026-02-28 15:46:30');

-- --------------------------------------------------------

--
-- Table structure for table `payrolls`
--

CREATE TABLE `payrolls` (
  `id` int(11) NOT NULL,
  `employee_id` int(11) NOT NULL,
  `period_month` tinyint(4) NOT NULL,
  `period_year` year(4) NOT NULL,
  `basic_salary` decimal(12,2) NOT NULL,
  `allowance` decimal(12,2) DEFAULT 0.00,
  `transport_allowance` decimal(12,2) DEFAULT 0.00,
  `meal_allowance` decimal(12,2) DEFAULT 0.00,
  `health_allowance` decimal(12,2) DEFAULT 0.00,
  `bonus` decimal(12,2) DEFAULT 0.00,
  `other_allowance` decimal(12,2) DEFAULT 0.00,
  `gross_salary` decimal(12,2) DEFAULT 0.00,
  `total_income` decimal(12,2) DEFAULT 0.00,
  `reimbursement_total` decimal(12,2) DEFAULT 0.00,
  `deduction` decimal(12,2) DEFAULT 0.00,
  `late_deduction` decimal(12,2) DEFAULT 0.00,
  `absent_deduction` decimal(12,2) DEFAULT 0.00,
  `bpjs_deduction` decimal(12,2) DEFAULT 0.00,
  `tax_deduction` decimal(12,2) DEFAULT 0.00,
  `other_deduction` decimal(12,2) DEFAULT 0.00,
  `total_late_days` int(11) DEFAULT 0,
  `total_absent_days` int(11) DEFAULT 0,
  `total_sakit_days` int(11) DEFAULT 0,
  `total_izin_days` int(11) DEFAULT 0,
  `present_days` int(11) DEFAULT 0,
  `net_salary` decimal(12,2) NOT NULL,
  `status` enum('draft','published','claimed') DEFAULT 'draft',
  `published_at` datetime DEFAULT NULL,
  `claimed_at` datetime DEFAULT NULL,
  `transferred_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` datetime DEFAULT NULL,
  `appeal_status` enum('none','pending','approved','rejected') NOT NULL DEFAULT 'none',
  `final_amount` decimal(12,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `payrolls`
--

INSERT INTO `payrolls` (`id`, `employee_id`, `period_month`, `period_year`, `basic_salary`, `allowance`, `transport_allowance`, `meal_allowance`, `health_allowance`, `bonus`, `other_allowance`, `gross_salary`, `total_income`, `reimbursement_total`, `deduction`, `late_deduction`, `absent_deduction`, `bpjs_deduction`, `tax_deduction`, `other_deduction`, `total_late_days`, `total_absent_days`, `total_sakit_days`, `total_izin_days`, `present_days`, `net_salary`, `status`, `published_at`, `claimed_at`, `transferred_at`, `created_at`, `updated_at`, `deleted_at`, `appeal_status`, `final_amount`) VALUES
(14, 5, 2, '2026', 7000000.00, 2795000.00, 950000.00, 475000.00, 70000.00, 100000.00, 1200000.00, 9795000.00, 10805000.00, 1010000.00, 283247.00, 3247.00, 0.00, 70000.00, 210000.00, 0.00, 0, 0, 0, 3, 19, 10521753.00, 'claimed', '2026-03-04 23:29:50', '2026-03-04 23:30:26', '2026-03-04 23:30:40', '2026-03-04 23:21:19', '2026-03-14 00:43:21', NULL, '', 10721753.00),
(16, 12, 2, '2026', 8500000.00, 2235000.00, 1100000.00, 550000.00, 85000.00, 0.00, 500000.00, 10735000.00, 11835000.00, 1100000.00, 340000.00, 0.00, 0.00, 85000.00, 255000.00, 0.00, 0, 0, 0, 0, 22, 11495000.00, 'claimed', '2026-03-05 22:57:29', '2026-03-05 22:58:03', '2026-03-05 22:58:23', '2026-03-05 22:46:58', '2026-03-05 22:58:23', NULL, '', 11495000.00),
(17, 13, 2, '2026', 0.00, 10000000.00, 0.00, 0.00, 0.00, 5000000.00, 5000000.00, 10000000.00, 10000000.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0.00, 0, 22, 0, 2, 0, 10000000.00, 'published', '2026-03-06 23:08:41', NULL, NULL, '2026-03-06 23:08:35', '2026-03-06 23:11:40', NULL, 'rejected', NULL),
(18, 9, 2, '2026', 9000000.00, 4540000.00, 1500000.00, 750000.00, 90000.00, 0.00, 2200000.00, 13540000.00, 14590000.00, 1050000.00, 366150.00, 6150.00, 0.00, 90000.00, 270000.00, 0.00, 0, 0, 0, 0, 30, 14223850.00, 'claimed', '2026-03-08 00:46:21', '2026-03-08 00:46:40', '2026-03-08 00:46:52', '2026-03-08 00:13:39', '2026-03-08 00:46:52', NULL, '', 14223850.00),
(19, 15, 2, '2026', 5500000.00, 855000.00, 0.00, 0.00, 55000.00, 0.00, 800000.00, 6355000.00, 6355000.00, 0.00, 4436667.00, 0.00, 4216667.00, 55000.00, 165000.00, 0.00, 0, 23, 0, 0, 0, 1918333.00, 'draft', NULL, NULL, NULL, '2026-03-14 00:44:16', '2026-03-14 00:44:22', '2026-03-14 00:44:22', 'none', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `payroll_manager_adjustments`
--

CREATE TABLE `payroll_manager_adjustments` (
  `id` int(11) NOT NULL,
  `payroll_id` int(11) DEFAULT NULL,
  `employee_id` int(11) NOT NULL,
  `period_month` int(11) NOT NULL,
  `period_year` int(11) NOT NULL,
  `bonus` decimal(12,2) NOT NULL DEFAULT 0.00,
  `other_allowance` decimal(12,2) NOT NULL DEFAULT 0.00,
  `other_deduction` decimal(12,2) NOT NULL DEFAULT 0.00,
  `notes` text DEFAULT NULL,
  `status` enum('draft','submitted','approved','rejected') NOT NULL DEFAULT 'draft',
  `submitted_by` int(11) NOT NULL,
  `submitted_at` datetime DEFAULT NULL,
  `reviewed_by` int(11) DEFAULT NULL,
  `reviewed_at` datetime DEFAULT NULL,
  `review_notes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `payroll_manager_adjustments`
--

INSERT INTO `payroll_manager_adjustments` (`id`, `payroll_id`, `employee_id`, `period_month`, `period_year`, `bonus`, `other_allowance`, `other_deduction`, `notes`, `status`, `submitted_by`, `submitted_at`, `reviewed_by`, `reviewed_at`, `review_notes`, `created_at`, `updated_at`) VALUES
(1, NULL, 5, 2, 2026, 100000.00, 1000000.00, 0.00, 'mengikuti business trip', 'approved', 8, '2026-03-06 21:44:58', 9, '2026-03-06 21:45:21', NULL, '2026-03-06 14:44:51', '2026-03-06 14:45:21'),
(2, NULL, 8, 2, 2026, 1000000.00, 3000000.00, 0.00, 'bagus', 'submitted', 13, NULL, NULL, NULL, NULL, '2026-03-06 15:48:22', '2026-03-06 15:48:22'),
(3, NULL, 12, 2, 2026, 200000.00, 0.00, 0.00, NULL, 'submitted', 13, NULL, NULL, NULL, NULL, '2026-03-06 15:51:00', '2026-03-06 15:51:00'),
(4, NULL, 13, 2, 2026, 5000000.00, 5000000.00, 0.00, 'iseng aja', 'submitted', 12, NULL, NULL, NULL, NULL, '2026-03-06 16:06:40', '2026-03-06 16:06:40'),
(6, NULL, 13, 3, 2026, 3500000.00, 4000000.00, 0.00, NULL, 'submitted', 12, NULL, NULL, NULL, NULL, '2026-03-07 16:08:12', '2026-03-07 16:08:12'),
(7, NULL, 1, 2, 2026, 200000.00, 1500000.00, 0.00, NULL, 'submitted', 12, NULL, NULL, NULL, NULL, '2026-03-08 14:19:13', '2026-03-08 14:19:13'),
(8, NULL, 5, 3, 2026, 2000000.00, 1200000.00, 0.00, NULL, 'submitted', 12, NULL, NULL, NULL, NULL, '2026-03-10 16:44:20', '2026-03-10 16:44:20');

-- --------------------------------------------------------

--
-- Table structure for table `payroll_settings`
--

CREATE TABLE `payroll_settings` (
  `id` int(11) NOT NULL,
  `transport_per_day` decimal(12,2) NOT NULL DEFAULT 50000.00,
  `meal_per_day` decimal(12,2) NOT NULL DEFAULT 25000.00,
  `health_percentage` decimal(5,4) NOT NULL DEFAULT 0.0100,
  `bpjs_percentage` decimal(5,4) NOT NULL DEFAULT 0.0100,
  `updated_by` int(11) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `payroll_settings`
--

INSERT INTO `payroll_settings` (`id`, `transport_per_day`, `meal_per_day`, `health_percentage`, `bpjs_percentage`, `updated_by`, `updated_at`, `created_at`) VALUES
(1, 50000.00, 25000.00, 0.0100, 0.0100, NULL, '2026-01-15 07:12:10', '2026-01-15 07:12:10');

-- --------------------------------------------------------

--
-- Table structure for table `positions`
--

CREATE TABLE `positions` (
  `id` int(11) NOT NULL,
  `department_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `level` enum('staff','manager','commissioner','director','supervisor') DEFAULT 'staff',
  `base_salary` decimal(15,2) NOT NULL DEFAULT 0.00,
  `description` text DEFAULT NULL,
  `status` enum('active','inactive') DEFAULT 'active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `positions`
--

INSERT INTO `positions` (`id`, `department_id`, `name`, `level`, `base_salary`, `description`, `status`, `created_at`, `updated_at`) VALUES
(1, 5, 'Commissioner', 'commissioner', 18000000.00, NULL, 'active', '2026-01-12 04:17:03', '2026-03-07 14:48:25'),
(2, 5, 'Director', 'director', 15000000.00, NULL, 'active', '2026-01-12 04:17:03', '2026-03-07 14:48:46'),
(3, 1, 'Operations Manager', 'manager', 10000000.00, NULL, 'active', '2026-01-12 04:17:03', '2026-01-12 04:17:03'),
(4, 1, 'Operations Supervisor', 'supervisor', 8000000.00, NULL, 'active', '2026-01-12 04:17:03', '2026-01-12 04:18:15'),
(5, 1, 'Project Manager', 'staff', 7000000.00, NULL, 'active', '2026-01-12 04:17:03', '2026-01-12 04:17:03'),
(6, 1, 'Mentor', 'staff', 5000000.00, NULL, 'active', '2026-01-12 04:17:03', '2026-01-12 04:17:03'),
(7, 2, 'Marketing & Sales Manager', 'manager', 9000000.00, NULL, 'active', '2026-01-12 04:17:03', '2026-01-12 04:17:03'),
(8, 2, 'Business Development', 'staff', 6000000.00, NULL, 'active', '2026-01-12 04:17:03', '2026-01-12 04:17:03'),
(9, 2, 'Marketing Leader', 'supervisor', 7000000.00, NULL, 'active', '2026-01-12 04:17:03', '2026-01-12 04:18:58'),
(10, 3, 'Finance, Accounting & Tax Manager', 'manager', 9000000.00, NULL, 'active', '2026-01-12 04:17:03', '2026-01-12 04:17:03'),
(11, 3, 'Finance Team', 'staff', 6000000.00, NULL, 'active', '2026-01-12 04:17:03', '2026-01-12 04:17:03'),
(12, 4, 'HR & GA Manager', 'manager', 8500000.00, NULL, 'active', '2026-01-12 04:17:03', '2026-01-12 04:17:03'),
(13, 4, 'General Affair', 'staff', 5500000.00, NULL, 'active', '2026-01-12 04:17:03', '2026-01-12 04:17:03');

-- --------------------------------------------------------

--
-- Table structure for table `reimbursements`
--

CREATE TABLE `reimbursements` (
  `id` int(11) NOT NULL,
  `employee_id` int(11) NOT NULL,
  `reimbursement_type` enum('transport','makan','kesehatan','operasional','lainnya') NOT NULL,
  `amount` decimal(12,2) NOT NULL,
  `description` text NOT NULL,
  `attachment` varchar(255) NOT NULL,
  `status` enum('pending','approved','included_in_payroll','rejected') DEFAULT 'pending',
  `payroll_id` int(11) DEFAULT NULL,
  `approved_by` int(11) DEFAULT NULL,
  `approved_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `reimbursements`
--

INSERT INTO `reimbursements` (`id`, `employee_id`, `reimbursement_type`, `amount`, `description`, `attachment`, `status`, `payroll_id`, `approved_by`, `approved_at`, `created_at`, `updated_at`) VALUES
(1, 5, 'transport', 10000.00, 'apaya', 'uploads/reimbursements/reimbursement-1772206405614-982285861.jpeg', 'included_in_payroll', 14, 8, '2026-02-27 22:40:14', '2026-02-27 22:33:25', '2026-03-04 23:21:19'),
(2, 8, 'makan', 100000.00, 'bertemu klien', 'uploads/reimbursements/reimbursement-1772269551290-354350138.png', 'rejected', NULL, 13, '2026-02-28 17:09:28', '2026-02-28 16:05:51', '2026-02-28 17:34:37'),
(3, 9, 'transport', 50000.00, 'mengantar klien', 'uploads/reimbursements/reimbursement-1772273272857-789180804.png', 'included_in_payroll', 18, 13, '2026-02-28 17:09:25', '2026-02-28 17:07:52', '2026-03-08 00:13:39'),
(4, 12, 'kesehatan', 100000.00, 'beli skincare', 'uploads/reimbursements/reimbursement-1772274324306-459582937.jpg', 'included_in_payroll', 16, 13, '2026-02-28 17:26:28', '2026-02-28 17:25:24', '2026-03-05 22:46:58'),
(5, 8, 'transport', 1000000.00, 'ke korea', 'uploads/reimbursements/reimbursement-1772274803233-984200644.jpg', 'included_in_payroll', NULL, 13, '2026-02-28 17:34:14', '2026-02-28 17:33:23', '2026-03-10 23:43:38'),
(6, 5, 'transport', 1000000.00, 'ke korea', 'uploads/reimbursements/reimbursement-1772275109018-707244042.pdf', 'included_in_payroll', 14, 8, '2026-03-04 14:37:01', '2026-02-28 17:38:29', '2026-03-04 23:29:26'),
(7, 12, 'operasional', 1000000.00, 'beli lcd baru', 'uploads/reimbursements/reimbursement-1772724435724-828628871.pdf', 'approved', NULL, 13, '2026-03-08 16:52:05', '2026-02-05 22:27:15', '2026-03-08 16:52:05'),
(8, 9, 'makan', 1000000.00, 'makan bareng', 'uploads/reimbursements/reimbursement-1772904765540-521445336.jpg', 'rejected', NULL, 13, '2026-02-08 00:33:00', '2026-02-08 00:32:45', '2026-03-08 21:16:35'),
(9, 12, 'transport', 200000.00, 'bensin', 'uploads/reimbursements/reimbursement-1773383185293-714186664.png', 'approved', NULL, 13, '2026-03-13 13:27:00', '2026-03-13 13:26:25', '2026-03-13 13:27:00');

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`) VALUES
(1, 'admin'),
(2, 'hr'),
(3, 'finance'),
(4, 'pegawai'),
(5, 'atasan'),
(6, 'kandidat');

-- --------------------------------------------------------

--
-- Table structure for table `salary_appeals`
--

CREATE TABLE `salary_appeals` (
  `id` int(11) NOT NULL,
  `employee_id` int(11) NOT NULL,
  `payroll_id` int(11) NOT NULL,
  `reason` text NOT NULL,
  `expected_amount` decimal(12,2) DEFAULT NULL,
  `supporting_documents` varchar(255) DEFAULT NULL,
  `status` enum('pending','approved','rejected') DEFAULT 'pending',
  `reviewed_by` int(11) DEFAULT NULL,
  `review_notes` text DEFAULT NULL,
  `reviewed_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `salary_appeals`
--

INSERT INTO `salary_appeals` (`id`, `employee_id`, `payroll_id`, `reason`, `expected_amount`, `supporting_documents`, `status`, `reviewed_by`, `review_notes`, `reviewed_at`, `created_at`, `updated_at`, `deleted_at`) VALUES
(6, 5, 14, '[appeal_option:other_allowance] mengikuti business trip\n[appeal_option:reimbursement_total] ada yang belum di acc HR\n[appeal_option:late_deduction] sudah konfirmasi atasan', 2500000.00, 'uploads/banding_gaji/appeal-1772641679078-746338100.pdf', 'approved', 12, '[Pendapatan - Tunjangan Lainnya] disetujui, nominal perbaikan: 1500000\n[Pendapatan - Reimbursement] disetujui, nominal perbaikan: 1000000\n[Potongan - Keterlambatan] ditolak, alasan: alasan terlambat tidak valid', '2026-03-04 23:28:56', '2026-03-04 23:27:59', '2026-03-04 23:28:56', NULL),
(8, 12, 16, '[appeal_option:reimbursement_total] masih ada yang belum di acc\n[appeal_option:other_allowance] kurang', 1000000.00, 'uploads/banding_gaji/appeal-1772725803484-438654978.jpg', 'approved', 13, '[Pendapatan - Reimbursement] disetujui, nominal perbaikan: 1000000\n[Pendapatan - Tunjangan Lainnya] ditolak, alasan: cukup', '2026-03-05 22:52:15', '2026-03-05 22:50:03', '2026-03-05 22:52:15', NULL),
(9, 13, 17, '[appeal_option:basic_salary] kok 0', NULL, 'uploads/banding_gaji/appeal-1772813365283-685707177.png', 'rejected', 12, '[Pendapatan - Gaji Pokok] ditolak, alasan: belum di input', '2026-03-06 23:11:40', '2026-03-06 23:09:25', '2026-03-06 23:11:40', NULL),
(10, 9, 18, '[appeal_option:reimbursement_total] ada deh', 1000000.00, 'uploads/banding_gaji/appeal-1772903690854-561416821.pdf', 'approved', 12, '[Pendapatan - Reimbursement] disetujui, nominal perbaikan: 1000000', '2026-03-08 00:16:23', '2026-03-08 00:14:50', '2026-03-08 00:16:23', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `photo` varchar(100) NOT NULL,
  `status` enum('active','inactive','pending') NOT NULL DEFAULT 'active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `username`, `password`, `phone`, `photo`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Dimas Setia Budi', 'dimassetiabudi@otakkanan.co.id', 'dimas', '$2b$10$cp9Aj/9pN7d1NsTlKTMrHe6ZoxteOoEMUCPpnpTNNiB3pr1Zfz0qO', '08111111111', '', 'active', '2026-01-12 07:38:14', '2026-03-08 14:03:09'),
(2, 'Yuliana Putri ', 'yulianaputri@otakkanan.co.id', 'yuliana putri', '$2b$10$Yw7CYlef2TwFqTeoQucBT.VuWPDxUQqo86TEInzuwrJG4UVQaqaqi', '08123456789', 'photo.jpg', 'inactive', '2026-01-12 07:43:08', '2026-03-08 14:01:20'),
(3, 'Gita Safitri', 'gitasafitri@otakkanan.co.id', 'gita safitri', '$2a$12$pDuKH8JCUhENA1Q2HlELheXKIdIJXizST52cSYdreNqvLLo7rrCYm', '22222222', '', 'active', '2026-01-13 07:50:44', '2026-03-08 14:03:31'),
(4, 'Admin1', 'admin1@gmail.com', 'admin1', '$2b$10$E49QbGWIBf33rrrQrdf1e.2DfuMNwTIsnMN6rKWg4NPDVMOL0NTyK', '08123456789', ' ', 'active', '2026-02-18 14:54:41', '2026-02-26 16:24:24'),
(5, 'shafira', 'shafira@gmail.com', 'shafira', '$2b$10$l0AVnQe.Qhp6DCv4Ezvve.ewFdDCNkdZC13yFNdYM4LfssXdID5Y.', '0911097213921', 'uploads/profile_photos/photo-1772039749954-432195677.jpeg', 'active', '2026-02-20 09:21:34', '2026-03-02 16:34:48'),
(7, 'aku', 'user2@gmail.com', 'aku', '$2b$10$ah.A.bKlu9XoPgQGPd4mxemfbft0WH9GVUPgCvvj.ZwVNyWlhNfwC', '0824019248', '', 'active', '2026-02-22 14:17:07', '2026-02-27 07:14:54'),
(8, 'user3', 'user3@gmail.com', 'user3', '$2b$10$X2aF0LPWTsPuZt/p/ovEmuqY.gGRMU.Wy.P36mJa1lOF01lRfcszG', '08324209432', 'uploads/profile_photos/photo-1772126385424-868760039.jpg', 'active', '2026-02-22 14:20:00', '2026-03-07 15:23:59'),
(9, 'user4', 'user4@gmail.com', 'user4', '$2b$10$EXWmt4OG0M1UVG0IoBTIO.Voi9iK.IpA6wPS7X8XoVRSt4i0/lgUu', '-', 'uploads/profile_photos/photo-1772012935521-238705581.jpg', 'active', '2026-02-25 09:11:00', '2026-02-27 07:12:03'),
(12, 'HR', 'user5@gmail.com', 'user5', '$2b$10$f4K0uI4JAcBcex9PqeSfy.HdlYkhXdC8I7bo1zTv15zO490utEMTa', '-', '', 'active', '2026-02-27 08:18:28', '2026-02-27 08:18:28'),
(13, 'DIREKTUR', 'user6@gmail.com', 'user6', '$2b$10$zBMuFpAMdag5dsEQQ0fR.uUZhlZv90OOEjgwY.Eg6uBUs6DF2r8s2', '-', '', 'active', '2026-02-27 08:28:56', '2026-02-27 08:29:34'),
(15, 'Shafira', 'user1@gmail.com', 'user1', '$2b$10$c4OQ9Hg.CGdFbwAbA9e.sOANx78pRLrW/yqn883gXzmY.J2xwN6mu', '019284190412', '', 'pending', '2026-03-10 15:28:52', '2026-03-10 15:28:52'),
(16, 'user7', 'user7@gmail.com', 'user7', '$2b$10$mogFwFEccv9JDicrE5NEzeMJYF/3bSRaZFzl3O77E3ZWKb4cBlV0e', '-', '', 'active', '2026-03-10 16:20:42', '2026-03-10 16:21:08'),
(19, 'user9', 'user9@gmail.com', 'user9', '$2b$10$ljtsVOGtKRO2ECIXmdvpzOUmekvNFjytuk1ciV87omTG/fGmwAdwy', '-', '-', 'active', '2026-03-16 17:08:54', '2026-03-16 17:08:54');

-- --------------------------------------------------------

--
-- Table structure for table `user_roles`
--

CREATE TABLE `user_roles` (
  `user_id` int(11) NOT NULL,
  `role_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_roles`
--

INSERT INTO `user_roles` (`user_id`, `role_id`) VALUES
(1, 4),
(2, 4),
(3, 4),
(4, 1),
(5, 4),
(7, 4),
(7, 5),
(8, 4),
(8, 5),
(9, 3),
(9, 4),
(9, 5),
(12, 2),
(12, 4),
(12, 5),
(13, 1),
(13, 4),
(15, 4),
(16, 4),
(19, 6);

-- --------------------------------------------------------

--
-- Table structure for table `warning_letters`
--

CREATE TABLE `warning_letters` (
  `id` int(11) NOT NULL,
  `letter_number` varchar(100) NOT NULL,
  `sp_level` enum('sp1','sp2','sp3','evaluasi_hr') NOT NULL,
  `employee_id` int(11) NOT NULL,
  `issued_by_user_id` int(11) NOT NULL,
  `issued_by_role` enum('hr','admin') NOT NULL,
  `company_name` varchar(150) NOT NULL DEFAULT 'PT OTAK KANAN',
  `company_address` varchar(255) NOT NULL DEFAULT 'Graha Pena, Ruang 1503, Jl. Ahmad Yani No.88, Ketintang, Kec. Gayungan, Surabaya, Jawa Timur 60234',
  `violation_date` date NOT NULL,
  `issued_date` date NOT NULL,
  `valid_until` date NOT NULL,
  `status` enum('active','expired','revoked') NOT NULL DEFAULT 'active',
  `reason` text DEFAULT NULL,
  `signed_title` varchar(150) DEFAULT NULL,
  `signed_name` varchar(150) DEFAULT NULL,
  `letter_content` longtext NOT NULL,
  `file_path` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `warning_letters`
--

INSERT INTO `warning_letters` (`id`, `letter_number`, `sp_level`, `employee_id`, `issued_by_user_id`, `issued_by_role`, `company_name`, `company_address`, `violation_date`, `issued_date`, `valid_until`, `status`, `reason`, `signed_title`, `signed_name`, `letter_content`, `file_path`, `created_at`, `updated_at`) VALUES
(3, '001/SP-HRD/III/2026', 'sp3', 5, 12, 'hr', 'PT OTAK KANAN', 'Graha Pena, Ruang 1503, Jl. Ahmad Yani No.88, Ketintang, Kec. Gayungan, Surabaya, Jawa Timur 60234', '2026-03-03', '2026-03-07', '2026-09-07', 'active', NULL, 'HR & GA Manager', 'HR', 'PT OTAK KANAN\nGraha Pena, Ruang 1503, Jl. Ahmad Yani No.88, Ketintang, Kec. Gayungan, Surabaya, Jawa Timur 60234\n\nSURAT PERINGATAN KETIGA (SP3)\nNo: 001/SP-HRD/III/2026\n\nDiberikan kepada:\nNama       : shafira\nDepartemen : Operations\nPosisi     : Project Manager\nNPWP       : 092438\n\nBerdasarkan catatan kehadiran, Saudara tidak masuk kerja tanpa\nketerangan (alpha) secara berturut-turut pada tanggal\n03 Maret 2026 s.d. 30 April 2026.\n\nSehubungan dengan hal tersebut, perusahaan memberikan SURAT PERINGATAN KETIGA (SP3).\nDiharapkan Saudara tidak mengulangi pelanggaran tersebut dan meningkatkan\nkedisiplinan kerja.\n\nSurat peringatan ini berlaku selama 6 bulan sejak tanggal diterbitkan.\n\nSurabaya, 07 Maret 2026\n\nHR & GA Manager\n(HR)', 'uploads/warning_letters/sp-001-SP-HRD-III-2026-5-2026-03-07.pdf', '2026-03-06 17:51:40', '2026-03-06 17:51:40'),
(4, '002/SP-HRD/III/2026', 'sp1', 2, 12, 'hr', 'PT OTAK KANAN', 'Graha Pena, Ruang 1503, Jl. Ahmad Yani No.88, Ketintang, Kec. Gayungan, Surabaya, Jawa Timur 60234', '2026-02-02', '2026-03-10', '2026-09-10', 'active', NULL, 'HR & GA Manager', 'HR', 'PT OTAK KANAN\nGraha Pena, Ruang 1503, Jl. Ahmad Yani No.88, Ketintang, Kec. Gayungan, Surabaya, Jawa Timur 60234\n\nSURAT PERINGATAN PERTAMA (SP1)\nNo: 002/SP-HRD/III/2026\n\nDiberikan kepada:\nNama       : Dimas Setia Budi\nDepartemen : Marketing and Sales\nPosisi     : Marketing Leader\nNPWP       : -\n\nBerdasarkan catatan kehadiran, Saudara tidak masuk kerja tanpa\nketerangan (alpha) secara berturut-turut pada tanggal\n02 Februari 2026 s.d. 30 April 2026.\n\nSehubungan dengan hal tersebut, perusahaan memberikan SURAT PERINGATAN PERTAMA (SP1).\nDiharapkan Saudara tidak mengulangi pelanggaran tersebut dan meningkatkan\nkedisiplinan kerja.\n\nSurat peringatan ini berlaku selama 6 bulan sejak tanggal diterbitkan.\n\nSurabaya, 10 Maret 2026\n\nHR & GA Manager\n(HR)', 'uploads/warning_letters/sp-002-SP-HRD-III-2026-2-2026-03-10.pdf', '2026-03-10 16:37:34', '2026-03-10 16:37:34'),
(5, '003/SP-HRD/III/2026', 'sp1', 1, 12, 'hr', 'PT OTAK KANAN', 'Graha Pena, Ruang 1503, Jl. Ahmad Yani No.88, Ketintang, Kec. Gayungan, Surabaya, Jawa Timur 60234', '2026-02-02', '2026-03-10', '2026-09-10', 'active', NULL, 'HR & GA Manager', 'HR', 'PT OTAK KANAN\nGraha Pena, Ruang 1503, Jl. Ahmad Yani No.88, Ketintang, Kec. Gayungan, Surabaya, Jawa Timur 60234\n\nSURAT PERINGATAN PERTAMA (SP1)\nNo: 003/SP-HRD/III/2026\n\nDiberikan kepada:\nNama       : Yuliana Putri \nDepartemen : Operations\nPosisi     : Operations Supervisor\nNPWP       : -\n\nBerdasarkan catatan kehadiran, Saudara tidak masuk kerja tanpa\nketerangan (alpha) secara berturut-turut pada tanggal\n02 Februari 2026 s.d. 30 April 2026.\n\nSehubungan dengan hal tersebut, perusahaan memberikan SURAT PERINGATAN PERTAMA (SP1).\nDiharapkan Saudara tidak mengulangi pelanggaran tersebut dan meningkatkan\nkedisiplinan kerja.\n\nSurat peringatan ini berlaku selama 6 bulan sejak tanggal diterbitkan.\n\nSurabaya, 10 Maret 2026\n\nHR & GA Manager\n(HR)', 'uploads/warning_letters/sp-003-SP-HRD-III-2026-1-2026-03-10.pdf', '2026-03-10 16:38:07', '2026-03-10 16:38:07'),
(6, '004/SP-HRD/III/2026', 'sp1', 7, 12, 'hr', 'PT OTAK KANAN', 'Graha Pena, Ruang 1503, Jl. Ahmad Yani No.88, Ketintang, Kec. Gayungan, Surabaya, Jawa Timur 60234', '2026-02-02', '2026-03-10', '2026-09-10', 'active', NULL, 'HR & GA Manager', 'HR', 'PT OTAK KANAN\nGraha Pena, Ruang 1503, Jl. Ahmad Yani No.88, Ketintang, Kec. Gayungan, Surabaya, Jawa Timur 60234\n\nSURAT PERINGATAN PERTAMA (SP1)\nNo: 004/SP-HRD/III/2026\n\nDiberikan kepada:\nNama       : aku\nDepartemen : Marketing and Sales\nPosisi     : Marketing & Sales Manager\nNPWP       : -\n\nBerdasarkan catatan kehadiran, Saudara tidak masuk kerja tanpa\nketerangan (alpha) secara berturut-turut pada tanggal\n02 Februari 2026 s.d. 30 April 2026.\n\nSehubungan dengan hal tersebut, perusahaan memberikan SURAT PERINGATAN PERTAMA (SP1).\nDiharapkan Saudara tidak mengulangi pelanggaran tersebut dan meningkatkan\nkedisiplinan kerja.\n\nSurat peringatan ini berlaku selama 6 bulan sejak tanggal diterbitkan.\n\nSurabaya, 10 Maret 2026\n\nHR & GA Manager\n(HR)', 'uploads/warning_letters/sp-004-SP-HRD-III-2026-7-2026-03-10.pdf', '2026-03-10 16:41:04', '2026-03-10 16:41:04'),
(7, '005/SP-HRD/III/2026', 'sp1', 13, 12, 'hr', 'PT OTAK KANAN', 'Graha Pena, Ruang 1503, Jl. Ahmad Yani No.88, Ketintang, Kec. Gayungan, Surabaya, Jawa Timur 60234', '2026-03-05', '2026-03-13', '2026-09-13', 'active', NULL, 'HR & GA Manager', 'HR', 'PT OTAK KANAN\nGraha Pena, Ruang 1503, Jl. Ahmad Yani No.88, Ketintang, Kec. Gayungan, Surabaya, Jawa Timur 60234\n\nSURAT PERINGATAN PERTAMA (SP1)\nNo: 005/SP-HRD/III/2026\n\nDiberikan kepada:\nNama       : DIREKTUR\nDepartemen : Management\nPosisi     : Director\nNPWP       : -\n\nBerdasarkan catatan kehadiran, Saudara tidak masuk kerja tanpa\nketerangan (alpha) secara berturut-turut pada tanggal\n05 Maret 2026 s.d. 30 April 2026.\n\nSehubungan dengan hal tersebut, perusahaan memberikan SURAT PERINGATAN PERTAMA (SP1).\nDiharapkan Saudara tidak mengulangi pelanggaran tersebut dan meningkatkan\nkedisiplinan kerja.\n\nSurat peringatan ini berlaku selama 6 bulan sejak tanggal diterbitkan.\n\nSurabaya, 13 Maret 2026\n\nHR & GA Manager\n(HR)', 'uploads/warning_letters/sp-005-SP-HRD-III-2026-13-2026-03-13.pdf', '2026-03-13 08:44:19', '2026-03-13 08:44:19'),
(8, '001/EVAL-HRD/III/2026', 'evaluasi_hr', 15, 12, 'hr', 'PT OTAK KANAN', 'Graha Pena, Ruang 1503, Jl. Ahmad Yani No.88, Ketintang, Kec. Gayungan, Surabaya, Jawa Timur 60234', '2026-03-10', '2026-03-13', '2026-03-13', 'active', NULL, 'HR & GA Manager', 'HR', 'PT OTAK KANAN\nGraha Pena, Ruang 1503, Jl. Ahmad Yani No.88, Ketintang, Kec. Gayungan, Surabaya, Jawa Timur 60234\n\nUNDANGAN EVALUASI HR\nNo: 001/EVAL-HRD/III/2026\n\nDiberikan kepada:\nNama       : user7\nDepartemen : Human Resources and General Affair\nPosisi     : General Affair\n\nDengan hormat,\n\nSehubungan dengan catatan pelanggaran kedisiplinan kehadiran yang telah\nmencapai tahap Surat Peringatan III (SP3), dengan ini Saudara diminta\nuntuk menghadiri sesi Evaluasi HR.\n\nEvaluasi ini bertujuan untuk melakukan peninjauan terhadap riwayat\nkehadiran serta memberikan kesempatan kepada Saudara untuk menyampaikan\nklarifikasi terkait pelanggaran yang terjadi.\n\nAdapun pelaksanaan evaluasi akan dilakukan pada:\n\nHari/Tanggal : Sabtu, 14 Maret 2026\nWaktu        : 11:20\nTempat       : Ruang HR / Kantor HRD\n\nDiharapkan Saudara dapat hadir sesuai jadwal yang telah ditentukan.\n\nSurabaya, 13 Maret 2026\n\nHR & GA Manager\n(HR)', 'uploads/warning_letters/sp-001-EVAL-HRD-III-2026-15-2026-03-13.pdf', '2026-03-13 09:53:42', '2026-03-13 09:53:42');

-- --------------------------------------------------------

--
-- Table structure for table `working_hours`
--

CREATE TABLE `working_hours` (
  `id` int(11) NOT NULL,
  `shift_name` varchar(100) NOT NULL,
  `check_in_time` time NOT NULL,
  `check_out_time` time NOT NULL,
  `grace_period_minutes` int(11) DEFAULT 0,
  `is_default` tinyint(1) DEFAULT 0,
  `description` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `working_hours`
--

INSERT INTO `working_hours` (`id`, `shift_name`, `check_in_time`, `check_out_time`, `grace_period_minutes`, `is_default`, `description`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Standard Working Hours', '08:00:00', '16:00:00', 0, 1, 'Shift kerja standar 08:00 - 16:00', '2026-01-12 05:44:48', '2026-01-12 05:44:48', NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user_id` (`user_id`),
  ADD KEY `idx_role` (`role`),
  ADD KEY `idx_action` (`action`),
  ADD KEY `idx_module` (`module`),
  ADD KEY `idx_created_at` (`created_at`),
  ADD KEY `idx_status` (`status`);

--
-- Indexes for table `applications`
--
ALTER TABLE `applications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `candidate_id` (`candidate_id`),
  ADD KEY `job_opening_id` (`job_opening_id`),
  ADD KEY `idx_status` (`status`),
  ADD KEY `idx_candidate` (`candidate_id`),
  ADD KEY `idx_job_opening` (`job_opening_id`);

--
-- Indexes for table `attendance`
--
ALTER TABLE `attendance`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uniq_attendance_employee_date` (`employee_id`,`date`),
  ADD KEY `employee_id` (`employee_id`),
  ADD KEY `date` (`date`);

--
-- Indexes for table `candidates`
--
ALTER TABLE `candidates`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nik` (`nik`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `departments`
--
ALTER TABLE `departments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`);

--
-- Indexes for table `employees`
--
ALTER TABLE `employees`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nik` (`nik`),
  ADD UNIQUE KEY `npwp` (`npwp`),
  ADD UNIQUE KEY `bpjs_number` (`bpjs_number`),
  ADD KEY `idx_position_id` (`position_id`),
  ADD KEY `fk_employees_user` (`user_id`),
  ADD KEY `fk_employees_working_hours` (`working_hours_id`),
  ADD KEY `idx_nik` (`nik`),
  ADD KEY `idx_npwp` (`npwp`),
  ADD KEY `idx_bpjs_number` (`bpjs_number`),
  ADD KEY `idx_date_of_birth` (`date_of_birth`),
  ADD KEY `idx_employees_alpha_sanction` (`alpha_sanction_level`),
  ADD KEY `idx_employees_alpha_consecutive` (`alpha_consecutive_days`),
  ADD KEY `idx_employees_alpha_accumulated` (`alpha_accumulated_days`),
  ADD KEY `idx_employees_deleted_at` (`deleted_at`);

--
-- Indexes for table `interviews`
--
ALTER TABLE `interviews`
  ADD PRIMARY KEY (`id`),
  ADD KEY `application_id` (`application_id`),
  ADD KEY `interviewer_id` (`interviewer_id`);

--
-- Indexes for table `job_openings`
--
ALTER TABLE `job_openings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_position` (`position_id`),
  ADD KEY `idx_status` (`status`),
  ADD KEY `idx_deadline` (`deadline`),
  ADD KEY `fk_job_creator` (`created_by`),
  ADD KEY `idx_job_openings_deleted_at` (`deleted_at`);

--
-- Indexes for table `leave_requests`
--
ALTER TABLE `leave_requests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `employee_id` (`employee_id`),
  ADD KEY `approved_by` (`approved_by`);

--
-- Indexes for table `payrolls`
--
ALTER TABLE `payrolls`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `employee_id` (`employee_id`,`period_month`,`period_year`),
  ADD KEY `idx_payrolls_deleted_at` (`deleted_at`);

--
-- Indexes for table `payroll_manager_adjustments`
--
ALTER TABLE `payroll_manager_adjustments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uniq_employee_period` (`employee_id`,`period_month`,`period_year`),
  ADD KEY `idx_status` (`status`),
  ADD KEY `idx_payroll_id` (`payroll_id`),
  ADD KEY `idx_submitted_by` (`submitted_by`),
  ADD KEY `idx_reviewed_by` (`reviewed_by`);

--
-- Indexes for table `payroll_settings`
--
ALTER TABLE `payroll_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `positions`
--
ALTER TABLE `positions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_position_department` (`department_id`);

--
-- Indexes for table `reimbursements`
--
ALTER TABLE `reimbursements`
  ADD PRIMARY KEY (`id`),
  ADD KEY `employee_id` (`employee_id`),
  ADD KEY `approved_by` (`approved_by`),
  ADD KEY `payroll_id` (`payroll_id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `salary_appeals`
--
ALTER TABLE `salary_appeals`
  ADD PRIMARY KEY (`id`),
  ADD KEY `employee_id` (`employee_id`),
  ADD KEY `payroll_id` (`payroll_id`),
  ADD KEY `reviewed_by` (`reviewed_by`),
  ADD KEY `idx_salary_appeals_deleted_at` (`deleted_at`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `user_roles`
--
ALTER TABLE `user_roles`
  ADD PRIMARY KEY (`user_id`,`role_id`),
  ADD KEY `role_id` (`role_id`);

--
-- Indexes for table `warning_letters`
--
ALTER TABLE `warning_letters`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uniq_warning_letter_number` (`letter_number`),
  ADD KEY `idx_warning_letters_employee_id` (`employee_id`),
  ADD KEY `idx_warning_letters_sp_level` (`sp_level`),
  ADD KEY `idx_warning_letters_issued_date` (`issued_date`),
  ADD KEY `fk_warning_letters_issued_by_user` (`issued_by_user_id`);

--
-- Indexes for table `working_hours`
--
ALTER TABLE `working_hours`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_working_hours_deleted_at` (`deleted_at`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `activity_logs`
--
ALTER TABLE `activity_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=714;

--
-- AUTO_INCREMENT for table `applications`
--
ALTER TABLE `applications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `attendance`
--
ALTER TABLE `attendance`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1412;

--
-- AUTO_INCREMENT for table `candidates`
--
ALTER TABLE `candidates`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `departments`
--
ALTER TABLE `departments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `employees`
--
ALTER TABLE `employees`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `interviews`
--
ALTER TABLE `interviews`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `job_openings`
--
ALTER TABLE `job_openings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `leave_requests`
--
ALTER TABLE `leave_requests`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `payrolls`
--
ALTER TABLE `payrolls`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `payroll_manager_adjustments`
--
ALTER TABLE `payroll_manager_adjustments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `payroll_settings`
--
ALTER TABLE `payroll_settings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `positions`
--
ALTER TABLE `positions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `salary_appeals`
--
ALTER TABLE `salary_appeals`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `warning_letters`
--
ALTER TABLE `warning_letters`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD CONSTRAINT `activity_logs_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `applications`
--
ALTER TABLE `applications`
  ADD CONSTRAINT `applications_ibfk_1` FOREIGN KEY (`candidate_id`) REFERENCES `candidates` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `applications_ibfk_2` FOREIGN KEY (`job_opening_id`) REFERENCES `job_openings` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `attendance`
--
ALTER TABLE `attendance`
  ADD CONSTRAINT `fk_attendance_employee` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `candidates`
--
ALTER TABLE `candidates`
  ADD CONSTRAINT `candidates_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `employees`
--
ALTER TABLE `employees`
  ADD CONSTRAINT `fk_employees_position` FOREIGN KEY (`position_id`) REFERENCES `positions` (`id`),
  ADD CONSTRAINT `fk_employees_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_employees_working_hours` FOREIGN KEY (`working_hours_id`) REFERENCES `working_hours` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `interviews`
--
ALTER TABLE `interviews`
  ADD CONSTRAINT `interviews_ibfk_1` FOREIGN KEY (`application_id`) REFERENCES `applications` (`id`),
  ADD CONSTRAINT `interviews_ibfk_2` FOREIGN KEY (`interviewer_id`) REFERENCES `employees` (`id`);

--
-- Constraints for table `job_openings`
--
ALTER TABLE `job_openings`
  ADD CONSTRAINT `fk_job_creator` FOREIGN KEY (`created_by`) REFERENCES `employees` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_job_position` FOREIGN KEY (`position_id`) REFERENCES `positions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `leave_requests`
--
ALTER TABLE `leave_requests`
  ADD CONSTRAINT `fk_leave_approver` FOREIGN KEY (`approved_by`) REFERENCES `employees` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_leave_employee` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `payrolls`
--
ALTER TABLE `payrolls`
  ADD CONSTRAINT `fk_payroll_employee` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `payroll_manager_adjustments`
--
ALTER TABLE `payroll_manager_adjustments`
  ADD CONSTRAINT `fk_pma_employee` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_pma_payroll` FOREIGN KEY (`payroll_id`) REFERENCES `payrolls` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_pma_reviewed_by` FOREIGN KEY (`reviewed_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_pma_submitted_by` FOREIGN KEY (`submitted_by`) REFERENCES `users` (`id`);

--
-- Constraints for table `positions`
--
ALTER TABLE `positions`
  ADD CONSTRAINT `fk_position_department` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`);

--
-- Constraints for table `reimbursements`
--
ALTER TABLE `reimbursements`
  ADD CONSTRAINT `fk_reimb_approver` FOREIGN KEY (`approved_by`) REFERENCES `employees` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_reimb_employee` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_reimb_payroll` FOREIGN KEY (`payroll_id`) REFERENCES `payrolls` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `salary_appeals`
--
ALTER TABLE `salary_appeals`
  ADD CONSTRAINT `fk_appeal_employee` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_appeal_payroll` FOREIGN KEY (`payroll_id`) REFERENCES `payrolls` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_appeal_reviewer` FOREIGN KEY (`reviewed_by`) REFERENCES `employees` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `user_roles`
--
ALTER TABLE `user_roles`
  ADD CONSTRAINT `fk_user_roles_role` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_user_roles_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `warning_letters`
--
ALTER TABLE `warning_letters`
  ADD CONSTRAINT `fk_warning_letters_employee` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_warning_letters_issued_by_user` FOREIGN KEY (`issued_by_user_id`) REFERENCES `users` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
