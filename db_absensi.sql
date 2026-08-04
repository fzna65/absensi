-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 12, 2026 at 04:28 PM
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
-- Database: `db_absensi`
--

-- --------------------------------------------------------

--
-- Table structure for table `auth_activation_attempts`
--

CREATE TABLE `auth_activation_attempts` (
  `id` int(11) UNSIGNED NOT NULL,
  `ip_address` varchar(255) NOT NULL,
  `user_agent` varchar(255) NOT NULL,
  `token` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_groups`
--

CREATE TABLE `auth_groups` (
  `id` int(11) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_groups_permissions`
--

CREATE TABLE `auth_groups_permissions` (
  `group_id` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `permission_id` int(11) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_groups_users`
--

CREATE TABLE `auth_groups_users` (
  `group_id` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `user_id` int(11) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_logins`
--

CREATE TABLE `auth_logins` (
  `id` int(11) UNSIGNED NOT NULL,
  `ip_address` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `user_id` int(11) UNSIGNED DEFAULT NULL,
  `date` datetime NOT NULL,
  `success` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `auth_logins`
--

INSERT INTO `auth_logins` (`id`, `ip_address`, `email`, `user_id`, `date`, `success`) VALUES
(1, '::1', 'superadmin', NULL, '2025-05-11 13:21:47', 0),
(2, '::1', 'superadmin', NULL, '2025-05-11 13:22:03', 0),
(3, '::1', 'adminsuper@gmail.com', 1, '2025-05-11 13:22:16', 1),
(4, '::1', 'adminsuper@gmail.com', 1, '2025-05-12 19:38:28', 1),
(5, '::1', 'adminsuper@gmail.com', 1, '2025-05-13 15:41:43', 1),
(6, '::1', 'admin', NULL, '2025-05-19 18:27:49', 0),
(7, '::1', 'adminsuper@gmail.com', 1, '2025-05-21 10:42:41', 1),
(8, '::1', 'adminsuper@gmail.com', 1, '2025-05-21 13:01:48', 1),
(9, '::1', 'adminsuper@gmail.com', 1, '2025-05-21 19:28:07', 1),
(10, '::1', 'adminsuper@gmail.com', 1, '2025-05-21 22:22:26', 1),
(11, '::1', 'adminsuper@gmail.com', 1, '2025-05-22 07:38:10', 1),
(12, '::1', 'adminsuper@gmail.com', 1, '2025-05-22 11:15:39', 1),
(13, '::1', 'adminsuper@gmail.com', 1, '2025-05-23 04:43:06', 1),
(14, '::1', 'adminsuper@gmail.com', 1, '2025-05-23 07:39:38', 1),
(15, '::1', 'adminsuper@gmail.com', 1, '2025-05-23 07:51:31', 1),
(16, '::1', 'Guru@gmail.com', 2, '2025-05-23 08:36:12', 1),
(17, '::1', ' superadmin', NULL, '2025-05-23 09:02:37', 0),
(18, '::1', 'adminsuper@gmail.com', 1, '2025-05-23 09:02:49', 1),
(19, '::1', 'adminsuper@gmail.com', 1, '2025-05-28 08:18:27', 1),
(20, '::1', 'adminsuper@gmail.com', 1, '2025-05-28 15:45:02', 1),
(21, '::1', 'adminsuper@gmail.com', 1, '2025-06-01 07:14:42', 1),
(22, '::1', 'adminsuper@gmail.com', 1, '2025-06-06 22:24:55', 1),
(23, '::1', 'adminsuper@gmail.com', 1, '2025-06-09 12:46:23', 1),
(24, '::1', 'adminsuper@gmail.com', 1, '2025-06-09 19:56:46', 1),
(25, '::1', 'adminsuper@gmail.com', 1, '2025-06-10 06:41:26', 1),
(26, '::1', 'adminsuper@gmail.com', 1, '2025-06-10 09:36:27', 1),
(27, '::1', 'adminsuper@gmail.com', 1, '2025-06-10 11:41:18', 1),
(28, '::1', 'adminsuper@gmail.com', 1, '2025-06-10 12:54:38', 1),
(29, '::1', 'adminsuper@gmail.com', 1, '2025-06-10 13:30:27', 1),
(30, '::1', 'adminsuper@gmail.com', 1, '2025-06-10 14:21:07', 1),
(31, '::1', 'kaliabang05@gmail.com', 4, '2025-06-10 14:33:47', 1),
(32, '::1', 'adminsuper@gmail.com', 1, '2025-06-17 10:55:52', 1),
(33, '::1', 'adminsuper@gmail.com', 1, '2025-06-17 11:06:31', 1),
(34, '::1', 'guru@gmail.com', NULL, '2025-06-17 11:10:59', 0),
(35, '::1', 'kaliabang05@gmail.com', 4, '2025-06-17 11:11:16', 1),
(36, '::1', 'adminsuper@gmail.com', 1, '2025-06-17 11:16:17', 1),
(37, '::1', 'adminsuper@gmail.com', 1, '2025-06-17 13:18:26', 1),
(38, '::1', 'adminsuper@gmail.com', 1, '2025-06-17 13:45:02', 1),
(39, '::1', 'kaliabang05@gmail.com', 4, '2025-06-18 11:17:18', 1),
(40, '::1', 'adminsuper@gmail.com', 1, '2025-06-19 21:29:33', 1),
(41, '::1', 'oscar@guru.com', 5, '2025-06-19 22:00:34', 1),
(42, '::1', 'adminsuper@gmail.com', 1, '2025-06-19 22:13:05', 1),
(43, '::1', 'adminsuper@gmail.com', 1, '2025-06-20 08:39:25', 1),
(44, '::1', '15230205', NULL, '2025-06-20 17:55:08', 0),
(45, '::1', '15230205', NULL, '2025-06-20 17:55:31', 0),
(46, '::1', '15230205', NULL, '2025-06-20 17:56:04', 0),
(47, '::1', '15230205', NULL, '2025-06-20 17:56:39', 0),
(48, '::1', 'adminsuper@gmail.com', 1, '2025-06-20 17:58:16', 1),
(49, '::1', 'oscar@guru.com', 5, '2025-06-20 18:10:01', 1),
(50, '::1', 'adminsuper@gmail.com', 1, '2025-06-20 21:22:46', 1),
(51, '::1', '15230205', NULL, '2025-06-21 12:18:28', 0),
(52, '::1', 'oscar@guru.com', 5, '2025-06-21 12:18:51', 1),
(53, '::1', 'adminsuper@gmail.com', 1, '2025-06-21 20:29:59', 1),
(54, '::1', '15230205', NULL, '2025-06-21 20:41:46', 0),
(55, '::1', '15230205', NULL, '2025-06-21 20:42:05', 0),
(56, '::1', 'oscar@guru.com', 5, '2025-06-21 20:42:19', 1),
(57, '::1', 'adminsuper@gmail.com', 1, '2025-06-21 20:45:02', 1),
(58, '::1', 'adminsuper@gmail.com', 1, '2025-06-21 21:01:15', 1),
(59, '::1', 'adminsuper@gmail.com', 1, '2025-06-24 14:27:48', 1),
(60, '::1', '15230348', 6, '2025-06-24 14:34:16', 0),
(61, '::1', 'adminsuper@gmail.com', 1, '2025-06-24 14:35:19', 1),
(62, '::1', 'adminsuper@gmail.com', 1, '2026-01-04 15:03:07', 1),
(63, '::1', 'petugas', NULL, '2026-01-04 15:11:57', 0),
(64, '::1', 'adminsuper@gmail.com', 1, '2026-01-04 15:13:32', 1),
(65, '::1', 'azzam@gmail.com', NULL, '2026-01-04 15:16:06', 0),
(66, '::1', 'azzam@gmail.com', NULL, '2026-01-04 15:16:21', 0),
(67, '::1', 'adminsuper@gmail.com', 1, '2026-01-04 15:16:34', 1),
(68, '::1', 'kaliabang05@gmail.com', 4, '2026-01-04 15:19:08', 1),
(69, '::1', 'kaliabang05@gmail.com', 4, '2026-01-05 09:04:11', 1),
(70, '::1', 'kaliabang05@gmail.com', 4, '2026-01-05 09:54:17', 1),
(71, '::1', 'kaliabang05@gmail.com', 4, '2026-01-05 10:06:15', 1),
(72, '::1', 'kaliabang05@gmail.com', 4, '2026-01-05 12:38:40', 1),
(73, '::1', 'kaliabang05@gmail.com', 4, '2026-01-05 13:20:59', 1),
(74, '::1', 'adminsuper@gmail.com', 1, '2026-05-10 02:43:52', 1),
(75, '::1', 'adminsuper@gmail.com', 1, '2026-05-10 03:02:39', 1);

-- --------------------------------------------------------

--
-- Table structure for table `auth_permissions`
--

CREATE TABLE `auth_permissions` (
  `id` int(11) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_reset_attempts`
--

CREATE TABLE `auth_reset_attempts` (
  `id` int(11) UNSIGNED NOT NULL,
  `email` varchar(255) NOT NULL,
  `ip_address` varchar(255) NOT NULL,
  `user_agent` varchar(255) NOT NULL,
  `token` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_tokens`
--

CREATE TABLE `auth_tokens` (
  `id` int(11) UNSIGNED NOT NULL,
  `selector` varchar(255) NOT NULL,
  `hashedValidator` varchar(255) NOT NULL,
  `user_id` int(11) UNSIGNED NOT NULL,
  `expires` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `auth_users_permissions`
--

CREATE TABLE `auth_users_permissions` (
  `user_id` int(11) UNSIGNED NOT NULL DEFAULT 0,
  `permission_id` int(11) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `general_settings`
--

CREATE TABLE `general_settings` (
  `id` int(11) UNSIGNED NOT NULL,
  `logo` varchar(225) DEFAULT NULL,
  `school_name` varchar(225) DEFAULT 'SMK 1 Indonesia',
  `school_year` varchar(225) DEFAULT '2024/2025',
  `copyright` varchar(225) DEFAULT '© 2025 All rights reserved.'
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `general_settings`
--

INSERT INTO `general_settings` (`id`, `logo`, `school_name`, `school_year`, `copyright`) VALUES
(1, NULL, 'SMK global prima islamic school', '2024/2025', '© 2025 All rights reserved.');

-- --------------------------------------------------------

--
-- Table structure for table `tb_jurusan`
--

CREATE TABLE `tb_jurusan` (
  `id` int(11) UNSIGNED NOT NULL,
  `jurusan` varchar(32) NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp(),
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `tb_jurusan`
--

INSERT INTO `tb_jurusan` (`id`, `jurusan`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'AKL', '2025-05-11 06:17:52', '2025-05-11 06:17:52', NULL),
(2, 'TSM', '2025-05-22 04:55:54', '2025-05-22 04:55:54', NULL),
(5, 'TKJ', '2025-05-22 05:42:18', '2025-05-22 05:42:18', NULL),
(6, 'IPA', '2025-06-10 07:27:47', '2025-06-10 07:27:47', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tb_kehadiran`
--

CREATE TABLE `tb_kehadiran` (
  `id_kehadiran` int(11) NOT NULL,
  `kehadiran` enum('Hadir','Sakit','Izin','Tanpa keterangan') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tb_kehadiran`
--

INSERT INTO `tb_kehadiran` (`id_kehadiran`, `kehadiran`) VALUES
(1, 'Hadir'),
(2, 'Sakit'),
(3, 'Izin'),
(4, 'Tanpa keterangan');

-- --------------------------------------------------------

--
-- Table structure for table `tb_kelas`
--

CREATE TABLE `tb_kelas` (
  `id_kelas` int(11) UNSIGNED NOT NULL,
  `kelas` varchar(32) NOT NULL,
  `id_jurusan` int(11) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT current_timestamp(),
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `tb_kelas`
--

INSERT INTO `tb_kelas` (`id_kelas`, `kelas`, `id_jurusan`, `created_at`, `updated_at`, `deleted_at`) VALUES
(4, 'X', 4, '2025-05-11 06:17:52', '2025-05-11 06:17:52', NULL),
(7, 'X', 5, '2025-05-11 06:17:52', '2025-05-11 06:17:52', NULL),
(8, 'XI', 4, '2025-05-11 06:17:52', '2025-05-11 06:17:52', NULL),
(11, 'X', 2, '2025-05-11 06:17:52', '2025-05-11 06:17:52', NULL),
(12, 'XII', 4, '2025-05-11 06:17:52', '2025-05-11 06:17:52', NULL),
(16, 'X', 1, '2025-05-22 05:47:38', '2025-05-22 05:47:38', NULL),
(17, 'XI', 2, '2025-05-22 05:48:23', '2025-05-22 05:48:23', NULL),
(18, 'XI', 5, '2025-05-22 05:48:46', '2025-05-22 05:48:46', NULL),
(19, 'XI', 1, '2025-05-22 05:49:02', '2025-05-22 05:49:02', NULL),
(20, 'XII', 1, '2025-05-22 05:52:09', '2025-05-22 05:52:09', NULL),
(21, 'XII', 2, '2025-05-22 05:52:30', '2025-05-22 05:52:30', NULL),
(22, 'XII', 5, '2025-05-22 05:52:47', '2025-05-22 05:52:47', NULL),
(23, 'XI', 1, '2025-06-10 07:27:25', '2025-06-10 07:27:25', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tb_presensi_siswa`
--

CREATE TABLE `tb_presensi_siswa` (
  `id_presensi` int(11) NOT NULL,
  `id_siswa` int(11) NOT NULL,
  `id_kelas` int(11) UNSIGNED DEFAULT NULL,
  `tanggal` date NOT NULL,
  `jam_masuk` time DEFAULT NULL,
  `jam_keluar` time DEFAULT NULL,
  `id_kehadiran` int(11) NOT NULL,
  `keterangan` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tb_presensi_siswa`
--

INSERT INTO `tb_presensi_siswa` (`id_presensi`, `id_siswa`, `id_kelas`, `tanggal`, `jam_masuk`, `jam_keluar`, `id_kehadiran`, `keterangan`) VALUES
(8, 11, 22, '2025-05-23', '07:55:17', NULL, 1, ''),
(9, 10, 22, '2025-05-23', '09:03:29', '09:05:49', 1, ''),
(10, 11, 22, '2025-05-28', '15:46:37', '15:47:04', 1, ''),
(19, 10, 22, '2025-06-10', '14:21:42', NULL, 2, ''),
(20, 36, 11, '2025-06-17', '11:18:47', '11:19:21', 1, ''),
(22, 39, 16, '2025-06-20', '08:49:57', '21:30:09', 1, ''),
(23, 37, 16, '2025-06-20', '08:50:09', '21:30:14', 1, ''),
(24, 36, 11, '2025-06-20', '08:50:17', '21:30:20', 1, ''),
(25, 38, 11, '2025-06-20', '08:50:24', '21:30:24', 1, ''),
(26, 10, 22, '2025-06-20', '08:50:33', '21:30:29', 1, ''),
(27, 11, 22, '2025-06-20', '08:50:42', '21:30:32', 1, ''),
(28, 73, 18, '2025-06-20', '08:50:49', '21:30:36', 1, ''),
(29, 74, 18, '2025-06-20', '08:50:54', NULL, 1, ''),
(30, 75, 18, '2025-06-20', '08:50:59', NULL, 1, ''),
(31, 76, 18, '2025-06-20', '08:51:03', NULL, 1, ''),
(32, 77, 18, '2025-06-20', '08:51:06', NULL, 1, ''),
(33, 79, 18, '2025-06-20', '08:51:12', NULL, 1, ''),
(34, 80, 18, '2025-06-20', '08:51:16', NULL, 1, ''),
(35, 81, 18, '2025-06-20', '08:51:24', NULL, 1, ''),
(36, 82, 18, '2025-06-20', '08:51:29', NULL, 1, ''),
(37, 83, 18, '2025-06-20', '08:51:37', NULL, 1, ''),
(38, 84, 18, '2025-06-20', '08:51:45', NULL, 1, ''),
(39, 85, 18, '2025-06-20', '08:51:49', NULL, 1, ''),
(40, 86, 18, '2025-06-20', '08:51:53', NULL, 1, ''),
(41, 87, 18, '2025-06-20', '08:51:56', NULL, 1, ''),
(42, 88, 18, '2025-06-20', '08:51:59', NULL, 1, ''),
(43, 89, 18, '2025-06-20', '08:52:02', NULL, 1, ''),
(44, 90, 18, '2025-06-20', '08:52:07', NULL, 1, ''),
(45, 91, 18, '2025-06-20', '08:52:11', NULL, 1, ''),
(46, 92, 18, '2025-06-20', '08:52:15', NULL, 1, ''),
(47, 93, 18, '2025-06-20', '08:52:19', NULL, 1, ''),
(48, 94, 18, '2025-06-20', '08:52:23', NULL, 1, ''),
(49, 95, 18, '2025-06-20', '08:52:26', NULL, 1, ''),
(50, 96, 18, '2025-06-20', '08:52:29', NULL, 1, ''),
(51, 97, 18, '2025-06-20', '08:52:35', NULL, 1, ''),
(52, 98, 18, '2025-06-20', '08:52:37', NULL, 1, ''),
(53, 99, 18, '2025-06-20', '08:52:40', NULL, 1, ''),
(54, 100, 18, '2025-06-20', '08:52:44', NULL, 1, ''),
(55, 101, 18, '2025-06-20', '08:52:47', NULL, 1, ''),
(56, 102, 18, '2025-06-20', '08:52:51', NULL, 1, ''),
(57, 103, 18, '2025-06-20', '08:52:54', NULL, 1, ''),
(58, 104, 22, '2025-06-20', '08:52:58', NULL, 1, ''),
(59, 105, 22, '2025-06-20', '08:53:02', NULL, 1, ''),
(60, 106, 22, '2025-06-20', '08:53:06', NULL, 1, ''),
(61, 107, 22, '2025-06-20', '08:53:10', NULL, 1, ''),
(62, 108, 22, '2025-06-20', '08:53:13', NULL, 1, ''),
(63, 109, 22, '2025-06-20', '08:53:16', NULL, 1, ''),
(64, 110, 22, '2025-06-20', '08:53:20', NULL, 1, ''),
(65, 111, 22, '2025-06-20', '08:53:28', NULL, 1, ''),
(66, 114, 22, '2025-06-20', '08:53:36', NULL, 1, ''),
(67, 115, 22, '2025-06-20', '08:53:40', NULL, 1, ''),
(68, 116, 22, '2025-06-20', '08:53:44', NULL, 1, ''),
(69, 118, 22, '2025-06-20', '08:53:47', NULL, 1, ''),
(70, 119, 22, '2025-06-20', '08:53:50', NULL, 1, ''),
(71, 120, 22, '2025-06-20', '08:53:54', NULL, 1, ''),
(72, 124, 22, '2025-06-20', '08:53:58', NULL, 1, ''),
(73, 125, 22, '2025-06-20', '08:54:01', NULL, 1, ''),
(74, 129, 22, '2025-06-20', '08:54:05', NULL, 1, ''),
(75, 113, 22, '2025-06-20', '08:54:08', NULL, 1, ''),
(76, 117, 22, '2025-06-20', '08:54:11', NULL, 1, ''),
(77, 121, 22, '2025-06-20', '08:54:14', NULL, 1, ''),
(78, 122, 22, '2025-06-20', '08:54:17', NULL, 1, ''),
(79, 123, 22, '2025-06-20', '08:54:21', NULL, 1, ''),
(80, 126, 22, '2025-06-20', '08:54:24', NULL, 1, ''),
(81, 127, 22, '2025-06-20', '08:54:28', NULL, 1, ''),
(82, 128, 22, '2025-06-20', '08:54:32', NULL, 1, ''),
(83, 130, 22, '2025-06-20', '08:54:35', NULL, 1, ''),
(84, 131, 22, '2025-06-20', '08:54:38', NULL, 1, ''),
(85, 132, 22, '2025-06-20', '08:54:42', NULL, 1, ''),
(86, 133, 22, '2025-06-20', '08:54:45', NULL, 1, ''),
(87, 137, 7, '2025-06-20', '08:54:48', NULL, 1, ''),
(88, 138, 7, '2025-06-20', '08:54:51', NULL, 1, ''),
(89, 139, 7, '2025-06-20', '08:54:54', NULL, 1, ''),
(90, 140, 7, '2025-06-20', '08:54:58', NULL, 1, ''),
(91, 141, 7, '2025-06-20', '08:55:01', NULL, 1, ''),
(92, 142, 7, '2025-06-20', '08:55:04', NULL, 1, ''),
(93, 143, 7, '2025-06-20', '08:55:07', NULL, 1, ''),
(94, 144, 7, '2025-06-20', '08:55:10', NULL, 1, ''),
(95, 145, 7, '2025-06-20', '08:55:13', NULL, 1, ''),
(96, 146, 7, '2025-06-20', '08:55:17', NULL, 1, ''),
(97, 147, 7, '2025-06-20', '08:55:20', NULL, 1, ''),
(98, 148, 7, '2025-06-20', '08:55:24', NULL, 1, ''),
(99, 149, 7, '2025-06-20', '08:55:27', NULL, 1, ''),
(100, 150, 7, '2025-06-20', '08:55:32', NULL, 1, ''),
(101, 153, 7, '2025-06-20', '21:26:11', NULL, 1, ''),
(102, 154, 7, '2025-06-20', '21:26:22', NULL, 1, ''),
(103, 156, 7, '2025-06-20', '21:26:28', NULL, 1, ''),
(104, 157, 7, '2025-06-20', '21:26:32', NULL, 1, ''),
(105, 158, 7, '2025-06-20', '21:26:36', NULL, 1, ''),
(106, 159, 7, '2025-06-20', '21:26:44', NULL, 1, ''),
(107, 134, 22, '2025-06-20', '21:26:51', NULL, 1, ''),
(108, 135, 22, '2025-06-20', '21:26:54', NULL, 1, ''),
(109, 136, 22, '2025-06-20', '21:26:58', NULL, 1, ''),
(110, 160, 7, '2025-06-20', '21:27:07', NULL, 1, ''),
(111, 161, 7, '2025-06-20', '21:27:13', NULL, 1, ''),
(112, 163, 7, '2025-06-20', '21:27:22', NULL, 1, ''),
(113, 164, 7, '2025-06-20', '21:27:24', NULL, 1, ''),
(114, 78, 18, '2025-06-20', '21:31:48', '21:32:07', 1, ''),
(115, 164, 7, '2025-06-21', '13:39:57', '14:06:19', 1, ''),
(116, 163, 7, '2025-06-21', '13:40:12', '14:06:25', 1, ''),
(117, 162, 7, '2025-06-21', '13:40:37', '14:13:26', 1, ''),
(118, 161, 7, '2025-06-21', '13:40:41', '14:06:29', 1, ''),
(119, 160, 7, '2025-06-21', '13:40:49', '14:06:32', 1, ''),
(120, 136, 22, '2025-06-21', '13:40:53', '14:06:35', 1, ''),
(121, 135, 22, '2025-06-21', '13:41:16', '14:06:39', 1, ''),
(122, 134, 22, '2025-06-21', '13:41:19', '14:06:42', 1, ''),
(123, 159, 7, '2025-06-21', '13:41:22', '14:06:46', 1, ''),
(124, 158, 7, '2025-06-21', '13:41:25', '14:06:49', 1, ''),
(125, 157, 7, '2025-06-21', '13:41:29', '14:06:52', 1, ''),
(126, 156, 7, '2025-06-21', '13:41:32', '14:06:56', 1, ''),
(127, 155, 7, '2025-06-21', '13:41:35', '14:06:59', 1, ''),
(128, 154, 7, '2025-06-21', '13:41:38', '14:07:02', 1, ''),
(129, 153, 7, '2025-06-21', '13:41:41', '14:07:06', 1, ''),
(130, 152, 7, '2025-06-21', '13:41:45', '14:07:09', 1, ''),
(131, 151, 7, '2025-06-21', '13:41:49', '14:07:12', 1, ''),
(132, 150, 7, '2025-06-21', '13:41:52', '14:07:16', 1, ''),
(133, 149, 7, '2025-06-21', '13:41:56', '14:07:19', 1, ''),
(134, 148, 7, '2025-06-21', '13:42:00', '14:07:22', 1, ''),
(135, 147, 7, '2025-06-21', '13:42:09', '14:07:25', 1, ''),
(136, 146, 7, '2025-06-21', '13:42:13', '14:07:29', 1, ''),
(137, 145, 7, '2025-06-21', '13:42:21', '14:07:33', 1, ''),
(138, 144, 7, '2025-06-21', '13:42:24', '14:07:37', 1, ''),
(139, 143, 7, '2025-06-21', '13:42:27', '14:07:42', 1, ''),
(140, 142, 7, '2025-06-21', '13:42:30', '14:07:46', 1, ''),
(141, 141, 7, '2025-06-21', '13:42:34', '14:07:50', 1, ''),
(142, 140, 7, '2025-06-21', '13:42:37', '14:07:53', 1, ''),
(143, 139, 7, '2025-06-21', '13:42:40', '14:07:56', 1, ''),
(144, 138, 7, '2025-06-21', '13:42:45', '14:07:59', 1, ''),
(145, 137, 7, '2025-06-21', '13:42:49', '14:08:02', 1, ''),
(146, 133, 22, '2025-06-21', '13:42:52', '14:08:06', 1, ''),
(147, 132, 22, '2025-06-21', '13:42:55', '14:08:09', 1, ''),
(148, 131, 22, '2025-06-21', '13:42:58', '14:08:12', 1, ''),
(149, 130, 22, '2025-06-21', '13:43:02', '14:08:15', 1, ''),
(150, 128, 22, '2025-06-21', '13:43:05', '14:08:18', 1, ''),
(151, 126, 22, '2025-06-21', '13:43:12', '14:08:24', 1, ''),
(152, 123, 22, '2025-06-21', '13:43:15', '14:08:28', 1, ''),
(153, 122, 22, '2025-06-21', '13:43:18', '14:08:31', 1, ''),
(154, 121, 22, '2025-06-21', '13:43:22', '14:08:35', 1, ''),
(155, 117, 22, '2025-06-21', '13:43:27', '14:08:38', 1, ''),
(156, 113, 22, '2025-06-21', '13:43:30', '14:08:41', 1, ''),
(157, 129, 22, '2025-06-21', '13:43:33', '14:08:47', 1, ''),
(158, 125, 22, '2025-06-21', '13:43:37', '14:08:51', 1, ''),
(159, 124, 22, '2025-06-21', '13:43:40', '14:08:56', 1, ''),
(160, 120, 22, '2025-06-21', '13:43:44', '14:08:59', 1, ''),
(161, 119, 22, '2025-06-21', '13:43:48', '14:09:03', 1, ''),
(162, 118, 22, '2025-06-21', '13:43:56', '14:09:06', 1, ''),
(163, 116, 22, '2025-06-21', '13:44:18', '14:09:09', 1, ''),
(164, 111, 22, '2025-06-21', '13:45:06', '14:09:28', 1, ''),
(165, 110, 22, '2025-06-21', '13:45:11', '14:09:31', 1, ''),
(166, 109, 22, '2025-06-21', '13:50:41', '14:09:34', 1, ''),
(167, 108, 22, '2025-06-21', '13:50:47', '14:09:37', 1, ''),
(168, 107, 22, '2025-06-21', '13:50:52', '14:09:40', 1, ''),
(169, 106, 22, '2025-06-21', '13:50:55', '14:09:43', 1, ''),
(170, 105, 22, '2025-06-21', '13:50:58', '14:16:15', 1, ''),
(171, 104, 22, '2025-06-21', '13:51:02', '14:09:49', 1, ''),
(172, 103, 18, '2025-06-21', '13:51:05', '14:09:52', 1, ''),
(173, 102, 18, '2025-06-21', '13:51:09', '14:09:55', 1, ''),
(174, 101, 18, '2025-06-21', '13:51:12', '14:09:59', 1, ''),
(175, 100, 18, '2025-06-21', '13:51:15', '14:10:02', 1, ''),
(176, 99, 18, '2025-06-21', '13:51:19', '14:10:05', 1, ''),
(177, 98, 18, '2025-06-21', '13:51:23', '14:10:08', 1, ''),
(178, 97, 18, '2025-06-21', '13:51:27', '14:10:11', 1, ''),
(179, 96, 18, '2025-06-21', '13:51:30', '14:10:15', 1, ''),
(180, 95, 18, '2025-06-21', '13:51:34', '14:10:18', 1, ''),
(181, 94, 18, '2025-06-21', '13:51:37', '14:10:21', 1, ''),
(182, 93, 18, '2025-06-21', '13:51:40', '14:10:24', 1, ''),
(183, 92, 18, '2025-06-21', '13:51:50', '14:10:27', 1, ''),
(184, 91, 18, '2025-06-21', '13:51:55', '14:10:30', 1, ''),
(185, 90, 18, '2025-06-21', '13:51:59', '14:10:33', 1, ''),
(186, 89, 18, '2025-06-21', '13:52:03', '14:10:36', 1, ''),
(187, 88, 18, '2025-06-21', '13:52:07', '14:10:42', 1, ''),
(188, 87, 18, '2025-06-21', '13:52:10', '14:10:46', 1, ''),
(189, 86, 18, '2025-06-21', '13:52:14', '14:10:49', 1, ''),
(190, 85, 18, '2025-06-21', '13:52:21', '14:10:54', 1, ''),
(191, 84, 18, '2025-06-21', '13:52:25', '14:10:58', 1, ''),
(192, 83, 18, '2025-06-21', '13:52:29', '14:11:01', 1, ''),
(193, 82, 18, '2025-06-21', '13:52:33', '14:11:08', 1, ''),
(194, 81, 18, '2025-06-21', '13:52:39', '14:11:12', 1, ''),
(195, 80, 18, '2025-06-21', '13:52:45', '14:11:15', 1, ''),
(196, 79, 18, '2025-06-21', '13:52:50', '14:11:18', 1, ''),
(197, 78, 18, '2025-06-21', '13:53:00', '14:11:23', 1, ''),
(198, 75, 18, '2025-06-21', '13:54:29', '14:11:34', 1, ''),
(199, 74, 18, '2025-06-21', '13:54:33', '14:11:37', 1, ''),
(200, 73, 18, '2025-06-21', '13:54:36', '14:11:40', 1, ''),
(201, 11, 22, '2025-06-21', '13:54:39', '14:11:43', 1, ''),
(202, 10, 22, '2025-06-21', '13:54:51', '14:11:47', 1, ''),
(203, 38, 11, '2025-06-21', '13:54:58', '14:11:49', 1, ''),
(204, 36, 11, '2025-06-21', '13:55:01', '14:11:53', 1, ''),
(205, 37, 16, '2025-06-21', '13:55:23', '14:11:56', 1, 'pulang lebih awa karena sakit\r\n'),
(206, 39, 16, '2025-06-21', '13:55:26', '14:12:06', 1, ''),
(207, 115, 22, '2025-06-21', '13:57:38', '14:09:12', 1, ''),
(208, 114, 22, '2025-06-21', '13:57:43', '14:09:16', 1, ''),
(209, 112, 22, '2025-06-21', '13:57:49', '14:09:24', 1, ''),
(210, 127, 22, '2025-06-21', '14:03:03', '14:08:21', 1, ''),
(211, 76, 18, '2025-06-21', '14:03:15', '14:11:30', 1, ''),
(212, 77, 18, '2025-06-21', '14:05:05', '14:11:26', 1, ''),
(213, 156, 7, '2025-06-24', '14:37:50', '14:37:58', 1, 'pulang cepat karena sakit\r\n'),
(214, 104, 22, '2026-01-04', '15:37:23', NULL, 1, ''),
(215, 109, 22, '2026-01-04', '15:37:43', '15:37:57', 1, ''),
(216, 39, 16, '2026-01-05', '09:43:57', '09:44:12', 1, ''),
(217, 77, 18, '2026-01-05', NULL, NULL, 2, ''),
(218, 37, 16, '2026-01-05', '09:59:37', '09:59:48', 1, ''),
(219, 73, 18, '2026-01-05', '13:21:48', '13:22:18', 1, ''),
(220, 78, 18, '2026-01-05', '13:22:56', NULL, 1, '');

-- --------------------------------------------------------

--
-- Table structure for table `tb_siswa`
--

CREATE TABLE `tb_siswa` (
  `id_siswa` int(11) NOT NULL,
  `nis` varchar(16) NOT NULL,
  `nama_siswa` varchar(255) NOT NULL,
  `id_kelas` int(11) UNSIGNED NOT NULL,
  `jenis_kelamin` enum('Laki-laki','Perempuan') NOT NULL,
  `no_hp` varchar(32) NOT NULL,
  `unique_code` varchar(64) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tb_siswa`
--

INSERT INTO `tb_siswa` (`id_siswa`, `nis`, `nama_siswa`, `id_kelas`, `jenis_kelamin`, `no_hp`, `unique_code`) VALUES
(10, '15251235', 'Oscar', 22, 'Laki-laki', '0182198298', '682f288f399c44-57258271-68723619'),
(11, '172172', 'Ridho', 22, 'Laki-laki', '0182182982', '682f28a9bf2610-82283673-63161706'),
(36, '5679011', 'Doni', 11, 'Laki-laki', '85075092933', '6847de1a7d25e7-73353179-36437549'),
(37, '6790122', 'Juma', 16, 'Perempuan', '85055092933', '6847de1b353b33-04823679-91072212'),
(38, '7901233', 'Toggo', 11, 'Perempuan', '85035092933', '6847de1bd04448-54272031-99085063'),
(39, '9012344', 'Ani', 16, 'Laki-laki', '85015092933', '6847de1c73c6e1-38327214-50415754'),
(73, '202500034', 'ADILA SASKIA ANGGRAINI', 18, 'Perempuan', '812875426635', '685247259b1742-97314285-88392664'),
(74, '202500035', 'AERILYN BELLZANIAZAHRAN', 18, 'Perempuan', '812275514381', '6852472a2dff82-36975614-17326947'),
(75, '202500036', 'ALTARA ZHAFRAN RAFANDRA', 18, 'Laki-laki', '812153886448', '6852472b39e614-76823547-61696178'),
(76, '202500037', 'ALVENO ADEEVA HERFANDA', 18, 'Laki-laki', '812279978367', '6852472c043f39-98582680-54297662'),
(77, '202500038', 'ALVIAN MIKHAEL TAGA', 18, 'Laki-laki', '812949579046', '6852472c9baa11-22621906-82906460'),
(78, '202500039', 'ANNISA AURELIA DZAKIYAH', 18, 'Perempuan', '812454451409', '6852472d490da8-80706535-93322659'),
(79, '202500040', 'AQLAN FAEYZA RAFIQI', 18, 'Laki-laki', '812768751395', '6852472de831e7-95409664-55970363'),
(80, '202500041', 'ARYAN RAZQA SOLIHIN', 18, 'Laki-laki', '812776879648', '6852472e9d7fe3-80701040-36015009'),
(81, '202500042', 'ATTALIATI DZIKRO', 18, 'Laki-laki', '812372605847', '6852472f48bad3-90378652-64647403'),
(82, '202500043', 'AUDREY CALLYSTA', 18, 'Perempuan', '812324615919', '6852472fcefbb1-84831222-21937465'),
(83, '202500044', 'AYRA ZAHRAN KEINARRA', 18, 'Perempuan', '812953520792', '6852473075fc19-95532009-16218725'),
(84, '202500045', 'DZAKY AZKA RAMADHAN AL HILAL', 18, 'Laki-laki', '812687296847', '685247312956f2-83353992-12071280'),
(85, '202500046', 'DZAKY RAZKAFIAN RAHARJO', 18, 'Laki-laki', '812524952936', '68524731b3d040-21268727-86402756'),
(86, '202500047', 'FIRGASKARA ATHAYA KARNAFIYAN', 18, 'Laki-laki', '812417255072', '6852473250f879-19279534-34862481'),
(87, '202500048', 'GEMINTANG MAGENTA BRAHMANTYO', 18, 'Laki-laki', '812992850508', '68524732db5566-44783223-56994147'),
(88, '202500049', 'HAFIZAH SHAKILA AZZAHRA', 18, 'Perempuan', '812722273596', '6852473376f7b6-40566216-77771265'),
(89, '202500050', 'I DEWA AYU AISHA WIJAYA MUDESTRI', 18, 'Perempuan', '812758683159', '68524734179ac4-84618784-72705573'),
(90, '202500051', 'KALILA SHAQUEENA JASMINE', 18, 'Perempuan', '812106464506', '68524734ab4e29-96124609-91943867'),
(91, '202500052', 'KEANU ANKARIZKY WIBOWO', 18, 'Laki-laki', '812689590922', '6852473555ead1-84456798-47022121'),
(92, '202500053', 'KHAYRA ALESHA RAMADHANI', 18, 'Perempuan', '812120800243', '68524735f01681-40586944-21485636'),
(93, '202500054', 'M. SAFARAZ ADIB PUTRA', 18, 'Laki-laki', '812857271679', '6852473685fdf5-79095958-85303903'),
(94, '202500055', 'MARIO RHAZKA TAFIANO', 18, 'Laki-laki', '812566536392', '68524737219639-01534262-34503651'),
(95, '202500056', 'MUHAMMAD FATHAN ALFARIZQI', 18, 'Laki-laki', '812179966024', '68524738614717-75842485-66327126'),
(96, '202500057', 'MUHAMMAD NADHIEF ADI NUGROHO', 18, 'Laki-laki', '812465399917', '68524739044727-56663138-91749825'),
(97, '202500058', 'MUHAMMAD ZAIN AL FATIH', 18, 'Laki-laki', '812804013420', '685247398cdd61-41731115-71156685'),
(98, '202500059', 'NOLLDY FAWWAZ SUDIAR', 18, 'Laki-laki', '812448883227', '6852473a204b95-18261497-81543571'),
(99, '202500060', 'PANGERAN FADILLAH ZALFA', 18, 'Laki-laki', '812322410498', '6852473aabcd47-46597522-82623712'),
(100, '202500061', 'QYARA AQILLA PUTRI', 18, 'Perempuan', '812471521812', '6852473b41e421-21621183-88742341'),
(101, '202500062', 'QYRAN PUTRI PRAMESHWARI ZAKARIA', 18, 'Perempuan', '812853585747', '6852473bcca050-46834624-83037707'),
(102, '202500063', 'RAYNAND KEIZIKIM LIM', 18, 'Laki-laki', '812135984717', '6852473c8fdcd2-56447552-26714613'),
(103, '202500064', 'SAKHA RIDWAN ALKHALIFI', 18, 'Laki-laki', '812454560908', '6852473d7b9249-38030982-51730423'),
(104, '202500065', 'AFFAN ARSALAN BAQIR KUNCORO', 22, 'Laki-laki', '812361886492', '6852473e712922-52899425-16984723'),
(105, '202500066', 'AHMAD NOFEL MAHFOOD', 22, 'Laki-laki', '812523834144', '685247407149a4-89139555-51575729'),
(106, '202500067', 'ALBIFARDZAN KHOLILURROHMAN FAISAL', 22, 'Laki-laki', '812477046268', '6852474165e154-05579773-30194035'),
(107, '202500068', 'ALESHA KIRANA PUTRI WICAKSONO', 22, 'Perempuan', '812310298550', '68524741e7a640-89968574-34652644'),
(108, '202500069', 'ARKHA RAFFASYA ALGHIFARI', 22, 'Laki-laki', '812879539970', '6852474291a2f3-64243206-58600879'),
(109, '202500070', 'ARSHAKA RANSI GOZALI', 22, 'Laki-laki', '812135764274', '6852474315b1e9-45139026-95135309'),
(110, '202500071', 'ARSYAKA IRZANI FADHLAN', 22, 'Laki-laki', '812269743845', '685247437267f2-90126433-97619241'),
(111, '202500072', 'ATHAZAKY FARHAN ABIYAKSO', 22, 'Laki-laki', '812922307812', '68524743d0c749-35299807-65003934'),
(112, '202500073', 'BAHIRA AZKIA VINDRA  SUNG', 22, 'Perempuan', '812933346854', '6852474437aec2-75924583-24333237'),
(113, '202500074', 'BRIGITA JUSTISIA PUTRI HARIYONO', 22, 'Perempuan', '812323986372', '68524744987be0-65137086-69937787'),
(114, '202500075', 'DEO ABQORI SETYAWAN', 22, 'Laki-laki', '812367054600', '68524744f31fb1-35367785-12722310'),
(115, '202500076', 'DEVAN ARSENIO FILARDHA', 22, 'Laki-laki', '812266234822', '6852474567b770-30494964-60020679'),
(116, '202500077', 'ELVIRA ALIKA KANAYA PUTRI', 22, 'Perempuan', '812802891133', '68524745d7d4f2-70147768-68026645'),
(117, '202500078', 'FIQAYLA SANGIA TAUFIQ', 22, 'Perempuan', '812826525567', '68524747047fc2-44702528-42685724'),
(118, '202500079', 'FREISSY ANGGIA MARELLYNA', 22, 'Perempuan', '812850384086', '68524747a27cc9-31198077-83290451'),
(119, '202500080', 'HAZEL KEANU GIBRAN', 22, 'Laki-laki', '812949828777', '68524748a5bd19-04836633-57854420'),
(120, '202500081', 'JOE GIBRAN SETIAWAN', 22, 'Laki-laki', '812222631664', '6852474987c031-89499970-96603940'),
(121, '202500082', 'KAREN STARLA ALESHA', 22, 'Perempuan', '812521296667', '6852474a262023-17063993-68423216'),
(122, '202500083', 'KHANZA ADZKIYA IZZATUNNISA', 22, 'Perempuan', '812964381728', '6852474acb8339-42967230-82071981'),
(123, '202500084', 'KIARRA ADIVA SHAKALYA', 22, 'Perempuan', '812454104684', '6852474b7d3a23-36781075-14730593'),
(124, '202500085', 'MIKHAYLA AISHA', 22, 'Perempuan', '812207137726', '6852474c0b7905-42342043-50494175'),
(125, '202500086', 'MOCHAMAD SULTHAN RAFFAZA', 22, 'Laki-laki', '812121578653', '6852474cbb3ec3-49947322-18391724'),
(126, '202500087', 'NABILA SYAKQILLA PUTRI', 22, 'Perempuan', '812908827221', '6852474d542fa2-49023138-35150423'),
(127, '202500088', 'RABIYAZEN PRAMITHA KANIYAMECCA', 22, 'Perempuan', '812854980148', '6852474dd31ea3-05635198-73808052'),
(128, '202500089', 'RHEVA AUGUSTA RINALDO', 22, 'Perempuan', '812891122523', '6852474e75f491-55233817-20714265'),
(129, '202500090', 'RINJANI SHEZANEENA SOBYA', 22, 'Perempuan', '812296492374', '6852474f0f0310-31831080-16804636'),
(130, '202500091', 'SABAI KRASIVA', 22, 'Perempuan', '812438792553', '6852474fbcb6a9-72588005-26933010'),
(131, '202500092', 'SAFFANA AISHABBY NAZRA', 22, 'Perempuan', '812886285383', '68524750529cd0-07086898-45736790'),
(132, '202500093', 'SIENNA ADIVA ZALFA RADITIYA', 22, 'Perempuan', '812243335018', '68524750d2d786-47370347-62755485'),
(133, '202500094', 'SYAQILA RANIA GARINI', 22, 'Perempuan', '812612529424', '68524751644322-36845938-22286168'),
(134, '202500095', 'SYIFA ALMIRA ZAHWA', 22, 'Perempuan', '812410259971', '68524751dd3b40-25769891-92175720'),
(135, '202500096', 'YASMIN KHAIRUNNISA', 22, 'Perempuan', '812654638751', '685247526d9128-82832621-74652161'),
(136, '202500097', 'ZLATAN SUGANDHI', 22, 'Laki-laki', '812739469292', '6852475359c8a9-41968385-56153782'),
(137, '202500098', 'ADEEVA AZZAHRA PUTRI', 7, 'Perempuan', '812254081632', '68542c4e0ab873-17872384-16290723'),
(138, '202500099', 'ADERA ARSENIO AL GHIFARI RAKHMAN', 7, 'Laki-laki', '812829441351', '68542c4eba4c83-74902534-50916301'),
(139, '202500100', 'ADIBA ORLIN AZZAHRA', 7, 'Perempuan', '812413483290', '68542c4f47b5b6-56644716-68802067'),
(140, '202500101', 'ALMEERA SENJA ZAHIRA', 7, 'Perempuan', '812368015024', '68542c4fd267d8-94959984-90377023'),
(141, '202500102', 'ANANDYA RIZKI ALMAHYRA', 7, 'Perempuan', '812361969545', '68542c503a8088-60186061-41504672'),
(142, '202500103', 'ARSAKHA AHMAD NUGRAHA', 7, 'Laki-laki', '812994929658', '68542c509f2bd6-29200437-50929591'),
(143, '202500104', 'ARSYA MAUZA GUNAWAN', 7, 'Laki-laki', '812684702027', '68542c511c5ae9-90681894-74687767'),
(144, '202500105', 'ARSYLA PUTRI ALFADIL', 7, 'Perempuan', '812739381137', '68542c518d9022-78921690-60911977'),
(145, '202500106', 'ARUMI AZMY TIARA NASUTION', 7, 'Perempuan', '812217273013', '68542c5205afa9-07811744-16262491'),
(146, '202500107', 'AYANA WIJAYA SENNA', 7, 'Perempuan', '812660618071', '68542c527cc219-28512372-15854491'),
(147, '202500108', 'AYUNINDYA GENDHIS KAMESWARA', 7, 'Perempuan', '812310685833', '68542c52ef9d23-26656224-74622408'),
(148, '202500109', 'DD RAFLI NURROHMAN', 7, 'Laki-laki', '812858870840', '68542c535ee121-80990579-21318495'),
(149, '202500110', 'GIBRIK ARKANU GUNDALA', 7, 'Laki-laki', '812433124555', '68542c53c28ae7-04779619-15555397'),
(150, '202500111', 'KAHLIL MUHAMMAD KEENAN MALAKIAN', 7, 'Laki-laki', '812363754890', '68542c543bfce8-52185826-41772761'),
(151, '202500112', 'KANE APRILLIO BRAMASTA', 7, 'Laki-laki', '812992380978', '68542c54ac1dd1-55853513-51905129'),
(152, '202500113', 'KENZOU ALIF SHARKAN', 7, 'Laki-laki', '812772666529', '68542c552c6844-19911671-98479107'),
(153, '202500114', 'LA ODE MUHAMMAD FATIH ATANDOWUNA', 7, 'Laki-laki', '812470676493', '68542c55a63209-65181034-35468965'),
(154, '202500115', 'MIKHAYLA AZZAHRA KUSMAWADI', 7, 'Perempuan', '812731846934', '68542c561e07c2-31931600-15901944'),
(155, '202500116', 'MUAMMAR HAMIZAN ALANSYA', 7, 'Laki-laki', '812134537998', '68542c569bd658-15681187-45948313'),
(156, '202500117', 'MUHAMMAD AL FATIH HERINSYAH', 7, 'Laki-laki', '812924027384', '68542c570f7511-63783715-53028355'),
(157, '202500118', 'MUHAMMAD ARSAKHA RANSI SUGIARTO', 7, 'Laki-laki', '812135484238', '68542c57752132-24014876-81021509'),
(158, '202500119', 'MUHAMMAD HABIL RAYYAN', 7, 'Laki-laki', '812898216620', '68542c57ddc6c6-63878337-65854795'),
(159, '202500120', 'NAIFA HASNA FADHEELA', 7, 'Perempuan', '812354674546', '68542c584fa039-96548064-72480660'),
(160, '202500121', 'ORLIN MUKHBITA YUSFI', 7, 'Perempuan', '812117866051', '68542c58c2ed49-03705471-44557399'),
(161, '202500122', 'RAJENDRA FAEYZA RAKHMAN', 7, 'Laki-laki', '812356492881', '68542c593c0980-26524460-61119593'),
(162, '202500123', 'RASENDRIA PRASYAH LABHRAINN', 7, 'Laki-laki', '812594265925', '68542c59a9fe58-64959707-40199040'),
(163, '202500124', 'REYNAN FAJAR AL-FIKR', 7, 'Laki-laki', '812554874809', '68542c5a21d367-22358883-50209702'),
(164, '202500125', 'ZAFRAN AL AZKA HANDOKO', 7, 'Laki-laki', '812712169481', '68542c5a8bef93-75020665-86275263'),
(165, '15234111', 'Ahmad Nanda', 17, 'Laki-laki', '0877234561', '695a22ba72a552-97988098-32360564');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) UNSIGNED NOT NULL,
  `email` varchar(255) NOT NULL,
  `username` varchar(30) DEFAULT NULL,
  `is_superadmin` tinyint(1) NOT NULL DEFAULT 0,
  `password_hash` varchar(255) NOT NULL,
  `reset_hash` varchar(255) DEFAULT NULL,
  `reset_at` datetime DEFAULT NULL,
  `reset_expires` datetime DEFAULT NULL,
  `activate_hash` varchar(255) DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  `status_message` varchar(255) DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 0,
  `force_pass_reset` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `nip` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `email`, `username`, `is_superadmin`, `password_hash`, `reset_hash`, `reset_at`, `reset_expires`, `activate_hash`, `status`, `status_message`, `active`, `force_pass_reset`, `created_at`, `updated_at`, `deleted_at`, `nip`) VALUES
(1, 'adminsuper@gmail.com', 'superadmin', 1, '$2y$10$4CCDhi1XnZwkcIAktRvoQO37pRt/g5zuV7.ZHwilTmIChfinAPtTq', NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, NULL, NULL, NULL, NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `auth_activation_attempts`
--
ALTER TABLE `auth_activation_attempts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `auth_groups`
--
ALTER TABLE `auth_groups`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `auth_groups_permissions`
--
ALTER TABLE `auth_groups_permissions`
  ADD KEY `auth_groups_permissions_permission_id_foreign` (`permission_id`),
  ADD KEY `group_id_permission_id` (`group_id`,`permission_id`);

--
-- Indexes for table `auth_groups_users`
--
ALTER TABLE `auth_groups_users`
  ADD KEY `auth_groups_users_user_id_foreign` (`user_id`),
  ADD KEY `group_id_user_id` (`group_id`,`user_id`);

--
-- Indexes for table `auth_logins`
--
ALTER TABLE `auth_logins`
  ADD PRIMARY KEY (`id`),
  ADD KEY `email` (`email`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `auth_permissions`
--
ALTER TABLE `auth_permissions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `auth_reset_attempts`
--
ALTER TABLE `auth_reset_attempts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `auth_tokens`
--
ALTER TABLE `auth_tokens`
  ADD PRIMARY KEY (`id`),
  ADD KEY `auth_tokens_user_id_foreign` (`user_id`),
  ADD KEY `selector` (`selector`);

--
-- Indexes for table `auth_users_permissions`
--
ALTER TABLE `auth_users_permissions`
  ADD KEY `auth_users_permissions_permission_id_foreign` (`permission_id`),
  ADD KEY `user_id_permission_id` (`user_id`,`permission_id`);

--
-- Indexes for table `general_settings`
--
ALTER TABLE `general_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tb_jurusan`
--
ALTER TABLE `tb_jurusan`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `jurusan` (`jurusan`);

--
-- Indexes for table `tb_kehadiran`
--
ALTER TABLE `tb_kehadiran`
  ADD PRIMARY KEY (`id_kehadiran`);

--
-- Indexes for table `tb_kelas`
--
ALTER TABLE `tb_kelas`
  ADD PRIMARY KEY (`id_kelas`),
  ADD KEY `tb_kelas_id_jurusan_foreign` (`id_jurusan`);

--
-- Indexes for table `tb_presensi_siswa`
--
ALTER TABLE `tb_presensi_siswa`
  ADD PRIMARY KEY (`id_presensi`),
  ADD KEY `id_siswa` (`id_siswa`),
  ADD KEY `id_kehadiran` (`id_kehadiran`),
  ADD KEY `id_kelas` (`id_kelas`);

--
-- Indexes for table `tb_siswa`
--
ALTER TABLE `tb_siswa`
  ADD PRIMARY KEY (`id_siswa`),
  ADD UNIQUE KEY `unique_code` (`unique_code`),
  ADD KEY `id_kelas` (`id_kelas`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `auth_activation_attempts`
--
ALTER TABLE `auth_activation_attempts`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_groups`
--
ALTER TABLE `auth_groups`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_logins`
--
ALTER TABLE `auth_logins`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=76;

--
-- AUTO_INCREMENT for table `auth_permissions`
--
ALTER TABLE `auth_permissions`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_reset_attempts`
--
ALTER TABLE `auth_reset_attempts`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_tokens`
--
ALTER TABLE `auth_tokens`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `general_settings`
--
ALTER TABLE `general_settings`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tb_jurusan`
--
ALTER TABLE `tb_jurusan`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `tb_kehadiran`
--
ALTER TABLE `tb_kehadiran`
  MODIFY `id_kehadiran` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `tb_kelas`
--
ALTER TABLE `tb_kelas`
  MODIFY `id_kelas` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `tb_presensi_siswa`
--
ALTER TABLE `tb_presensi_siswa`
  MODIFY `id_presensi` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=221;

--
-- AUTO_INCREMENT for table `tb_siswa`
--
ALTER TABLE `tb_siswa`
  MODIFY `id_siswa` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=166;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `auth_groups_permissions`
--
ALTER TABLE `auth_groups_permissions`
  ADD CONSTRAINT `auth_groups_permissions_group_id_foreign` FOREIGN KEY (`group_id`) REFERENCES `auth_groups` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `auth_groups_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `auth_permissions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `auth_groups_users`
--
ALTER TABLE `auth_groups_users`
  ADD CONSTRAINT `auth_groups_users_group_id_foreign` FOREIGN KEY (`group_id`) REFERENCES `auth_groups` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `auth_groups_users_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `auth_tokens`
--
ALTER TABLE `auth_tokens`
  ADD CONSTRAINT `auth_tokens_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `auth_users_permissions`
--
ALTER TABLE `auth_users_permissions`
  ADD CONSTRAINT `auth_users_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `auth_permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `auth_users_permissions_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `tb_presensi_siswa`
--
ALTER TABLE `tb_presensi_siswa`
  ADD CONSTRAINT `tb_presensi_siswa_ibfk_2` FOREIGN KEY (`id_kehadiran`) REFERENCES `tb_kehadiran` (`id_kehadiran`),
  ADD CONSTRAINT `tb_presensi_siswa_ibfk_3` FOREIGN KEY (`id_siswa`) REFERENCES `tb_siswa` (`id_siswa`) ON DELETE CASCADE,
  ADD CONSTRAINT `tb_presensi_siswa_ibfk_4` FOREIGN KEY (`id_kelas`) REFERENCES `tb_kelas` (`id_kelas`) ON DELETE SET NULL ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
