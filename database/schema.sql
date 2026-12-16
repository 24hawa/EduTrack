-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 15, 2026 at 02:40 AM
-- Server version: 8.0.30
-- PHP Version: 8.3.26

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `edutrack`
--

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` smallint UNSIGNED NOT NULL,
  `reserved_at` int UNSIGNED DEFAULT NULL,
  `available_at` int UNSIGNED NOT NULL,
  `created_at` int UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_12_11_100415_create_students_table', 1),
(5, '2026_12_11_100433_create_results_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `results`
--

CREATE TABLE `results` (
  `id` bigint UNSIGNED NOT NULL,
  `student_id` bigint UNSIGNED NOT NULL,
  `subject` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `score` tinyint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `results`
--

INSERT INTO `results` (`id`, `student_id`, `subject`, `score`, `created_at`, `updated_at`) VALUES
(1, 1, 'SCM', 72, '2026-12-14 18:09:53', '2026-12-14 18:09:53'),
(2, 1, 'Database', 96, '2026-12-14 18:09:53', '2026-12-14 18:09:53'),
(3, 1, 'Networking', 48, '2026-12-14 18:09:53', '2026-12-14 18:09:53'),
(4, 2, 'SCM', 49, '2026-12-14 18:09:53', '2026-12-14 18:09:53'),
(5, 2, 'Database', 71, '2026-12-14 18:09:53', '2026-12-14 18:09:53'),
(6, 2, 'Networking', 62, '2026-12-14 18:09:53', '2026-12-14 18:09:53'),
(7, 3, 'SCM', 56, '2026-12-14 18:09:53', '2026-12-14 18:09:53'),
(8, 3, 'Database', 88, '2026-12-14 18:09:53', '2026-12-14 18:09:53'),
(9, 3, 'Networking', 46, '2026-12-14 18:09:53', '2026-12-14 18:09:53'),
(10, 4, 'SCM', 68, '2026-12-14 18:09:53', '2026-12-14 18:09:53'),
(11, 4, 'Database', 69, '2026-12-14 18:09:53', '2026-12-14 18:09:53'),
(12, 4, 'Networking', 88, '2026-12-14 18:09:53', '2026-12-14 18:09:53'),
(13, 5, 'SCM', 78, '2026-12-14 18:09:53', '2026-12-14 18:09:53'),
(14, 5, 'Database', 68, '2026-12-14 18:09:53', '2026-12-14 18:09:53'),
(15, 5, 'Networking', 95, '2026-12-14 18:09:53', '2026-12-14 18:09:53'),
(16, 6, 'SCM', 46, '2026-12-14 18:09:53', '2026-12-14 18:09:53'),
(17, 6, 'Database', 54, '2026-12-14 18:09:53', '2026-12-14 18:09:53'),
(18, 6, 'Networking', 82, '2026-12-14 18:09:53', '2026-12-14 18:09:53'),
(19, 7, 'SCM', 44, '2026-12-14 18:09:53', '2026-12-14 18:09:53'),
(20, 7, 'Database', 58, '2026-12-14 18:09:53', '2026-12-14 18:09:53'),
(21, 7, 'Networking', 75, '2026-12-14 18:09:53', '2026-12-14 18:09:53'),
(22, 8, 'SCM', 96, '2026-12-14 18:09:53', '2026-12-14 18:09:53'),
(23, 8, 'Database', 97, '2026-12-14 18:09:53', '2026-12-14 18:09:53'),
(24, 8, 'Networking', 40, '2026-12-14 18:09:53', '2026-12-14 18:09:53'),
(25, 9, 'SCM', 49, '2026-12-14 18:09:53', '2026-12-14 18:09:53'),
(26, 9, 'Database', 76, '2026-12-14 18:09:53', '2026-12-14 18:09:53'),
(27, 9, 'Networking', 46, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(28, 10, 'SCM', 54, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(29, 10, 'Database', 87, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(30, 10, 'Networking', 97, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(31, 11, 'SCM', 77, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(32, 11, 'Database', 88, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(33, 11, 'Networking', 70, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(34, 12, 'SCM', 56, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(35, 12, 'Database', 53, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(36, 12, 'Networking', 68, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(37, 13, 'SCM', 64, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(38, 13, 'Database', 94, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(39, 13, 'Networking', 80, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(40, 14, 'SCM', 45, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(41, 14, 'Database', 65, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(42, 14, 'Networking', 82, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(43, 15, 'SCM', 54, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(44, 15, 'Database', 66, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(45, 15, 'Networking', 100, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(46, 16, 'SCM', 94, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(47, 16, 'Database', 99, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(48, 16, 'Networking', 47, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(49, 17, 'SCM', 40, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(50, 17, 'Database', 97, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(51, 17, 'Networking', 92, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(52, 18, 'SCM', 82, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(53, 18, 'Database', 77, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(54, 18, 'Networking', 98, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(55, 19, 'SCM', 51, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(56, 19, 'Database', 84, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(57, 19, 'Networking', 43, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(58, 20, 'SCM', 81, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(59, 20, 'Database', 42, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(60, 20, 'Networking', 74, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(61, 21, 'SCM', 68, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(62, 21, 'Database', 53, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(63, 21, 'Networking', 47, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(64, 22, 'SCM', 78, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(65, 22, 'Database', 55, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(66, 22, 'Networking', 49, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(67, 23, 'SCM', 93, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(68, 23, 'Database', 74, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(69, 23, 'Networking', 61, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(70, 24, 'SCM', 80, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(71, 24, 'Database', 77, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(72, 24, 'Networking', 63, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(73, 25, 'SCM', 86, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(74, 25, 'Database', 55, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(75, 25, 'Networking', 96, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(76, 26, 'SCM', 62, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(77, 26, 'Database', 75, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(78, 26, 'Networking', 82, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(79, 27, 'SCM', 53, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(80, 27, 'Database', 85, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(81, 27, 'Networking', 75, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(82, 28, 'SCM', 96, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(83, 28, 'Database', 69, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(84, 28, 'Networking', 61, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(85, 29, 'SCM', 67, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(86, 29, 'Database', 60, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(87, 29, 'Networking', 66, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(88, 30, 'SCM', 61, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(89, 30, 'Database', 94, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(90, 30, 'Networking', 59, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(91, 31, 'SCM', 83, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(92, 31, 'Database', 87, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(93, 31, 'Networking', 48, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(94, 32, 'SCM', 93, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(95, 32, 'Database', 61, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(96, 32, 'Networking', 77, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(97, 33, 'SCM', 47, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(98, 33, 'Database', 62, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(99, 33, 'Networking', 77, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(100, 34, 'SCM', 87, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(101, 34, 'Database', 81, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(102, 34, 'Networking', 48, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(103, 35, 'SCM', 42, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(104, 35, 'Database', 42, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(105, 35, 'Networking', 46, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(106, 36, 'SCM', 54, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(107, 36, 'Database', 53, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(108, 36, 'Networking', 45, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(109, 37, 'SCM', 43, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(110, 37, 'Database', 88, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(111, 37, 'Networking', 57, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(112, 38, 'SCM', 55, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(113, 38, 'Database', 50, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(114, 38, 'Networking', 83, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(115, 39, 'SCM', 43, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(116, 39, 'Database', 62, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(117, 39, 'Networking', 47, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(118, 40, 'SCM', 44, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(119, 40, 'Database', 71, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(120, 40, 'Networking', 71, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(121, 41, 'SCM', 54, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(122, 41, 'Database', 59, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(123, 41, 'Networking', 82, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(124, 42, 'SCM', 93, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(125, 42, 'Database', 55, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(126, 42, 'Networking', 84, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(127, 43, 'SCM', 93, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(128, 43, 'Database', 72, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(129, 43, 'Networking', 40, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(130, 44, 'SCM', 62, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(131, 44, 'Database', 41, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(132, 44, 'Networking', 68, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(133, 45, 'SCM', 72, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(134, 45, 'Database', 43, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(135, 45, 'Networking', 60, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(136, 46, 'SCM', 48, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(137, 46, 'Database', 65, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(138, 46, 'Networking', 56, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(139, 47, 'SCM', 41, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(140, 47, 'Database', 42, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(141, 47, 'Networking', 51, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(142, 48, 'SCM', 83, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(143, 48, 'Database', 63, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(144, 48, 'Networking', 52, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(145, 49, 'SCM', 54, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(146, 49, 'Database', 93, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(147, 49, 'Networking', 62, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(148, 50, 'SCM', 56, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(149, 50, 'Database', 95, '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(150, 50, 'Networking', 62, '2026-12-14 18:09:54', '2026-12-14 18:09:54');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('83AX41W2bLT6xRqq16804tuUxp3ghbRRXsAYulBI', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36 Edg/159.0.0.0', 'eyJfdG9rZW4iOiJXMnBySVQyOHdpZlpSamhmb2U3U1c2Sjd5WTU2Y3djbVBWWnNCemhnIiwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119LCJfcHJldmlvdXMiOnsidXJsIjoiaHR0cDpcL1wvMTI3LjAuMC4xOjgwMDBcL2xvZ2luIiwicm91dGUiOiJsb2dpbiJ9LCJwYXNzd29yZF9oYXNoX3dlYiI6IjFhOTBhZmE1ZGY0ZTRhZmEwYmFhYzliMjQ4NmU3YWQyZWUyZDVmMTBmYzAwOWNkOTQyZjFiMDEzN2ViZWU3MjUifQ==', 1797302368);

-- --------------------------------------------------------

--
-- Table structure for table `students`
--

CREATE TABLE `students` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `matric` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `programme` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `students`
--

INSERT INTO `students` (`id`, `name`, `matric`, `programme`, `created_at`, `updated_at`) VALUES
(1, 'Student 1', 'D2026001', 'Software Engineering', '2026-12-14 18:09:53', '2026-12-14 18:09:53'),
(2, 'Student 2', 'D2026002', 'Software Engineering', '2026-12-14 18:09:53', '2026-12-14 18:09:53'),
(3, 'Student 3', 'D2026003', 'Software Engineering', '2026-12-14 18:09:53', '2026-12-14 18:09:53'),
(4, 'Student 4', 'D2026004', 'Software Engineering', '2026-12-14 18:09:53', '2026-12-14 18:09:53'),
(5, 'Student 5', 'D2026005', 'Software Engineering', '2026-12-14 18:09:53', '2026-12-14 18:09:53'),
(6, 'Student 6', 'D2026006', 'Software Engineering', '2026-12-14 18:09:53', '2026-12-14 18:09:53'),
(7, 'Student 7', 'D2026007', 'Software Engineering', '2026-12-14 18:09:53', '2026-12-14 18:09:53'),
(8, 'Student 8', 'D2026008', 'Software Engineering', '2026-12-14 18:09:53', '2026-12-14 18:09:53'),
(9, 'Student 9', 'D2026009', 'Software Engineering', '2026-12-14 18:09:53', '2026-12-14 18:09:53'),
(10, 'Student 10', 'D2026010', 'Software Engineering', '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(11, 'Student 11', 'D2026011', 'Software Engineering', '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(12, 'Student 12', 'D2026012', 'Software Engineering', '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(13, 'Student 13', 'D2026013', 'Software Engineering', '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(14, 'Student 14', 'D2026014', 'Software Engineering', '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(15, 'Student 15', 'D2026015', 'Software Engineering', '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(16, 'Student 16', 'D2026016', 'Software Engineering', '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(17, 'Student 17', 'D2026017', 'Software Engineering', '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(18, 'Student 18', 'D2026018', 'Software Engineering', '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(19, 'Student 19', 'D2026019', 'Software Engineering', '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(20, 'Student 20', 'D2026020', 'Software Engineering', '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(21, 'Student 21', 'D2026021', 'Software Engineering', '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(22, 'Student 22', 'D2026022', 'Software Engineering', '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(23, 'Student 23', 'D2026023', 'Software Engineering', '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(24, 'Student 24', 'D2026024', 'Software Engineering', '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(25, 'Student 25', 'D2026025', 'Software Engineering', '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(26, 'Student 26', 'D2026026', 'Software Engineering', '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(27, 'Student 27', 'D2026027', 'Software Engineering', '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(28, 'Student 28', 'D2026028', 'Software Engineering', '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(29, 'Student 29', 'D2026029', 'Software Engineering', '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(30, 'Student 30', 'D2026030', 'Software Engineering', '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(31, 'Student 31', 'D2026031', 'Software Engineering', '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(32, 'Student 32', 'D2026032', 'Software Engineering', '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(33, 'Student 33', 'D2026033', 'Software Engineering', '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(34, 'Student 34', 'D2026034', 'Software Engineering', '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(35, 'Student 35', 'D2026035', 'Software Engineering', '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(36, 'Student 36', 'D2026036', 'Software Engineering', '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(37, 'Student 37', 'D2026037', 'Software Engineering', '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(38, 'Student 38', 'D2026038', 'Software Engineering', '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(39, 'Student 39', 'D2026039', 'Software Engineering', '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(40, 'Student 40', 'D2026040', 'Software Engineering', '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(41, 'Student 41', 'D2026041', 'Software Engineering', '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(42, 'Student 42', 'D2026042', 'Software Engineering', '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(43, 'Student 43', 'D2026043', 'Software Engineering', '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(44, 'Student 44', 'D2026044', 'Software Engineering', '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(45, 'Student 45', 'D2026045', 'Software Engineering', '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(46, 'Student 46', 'D2026046', 'Software Engineering', '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(47, 'Student 47', 'D2026047', 'Software Engineering', '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(48, 'Student 48', 'D2026048', 'Software Engineering', '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(49, 'Student 49', 'D2026049', 'Software Engineering', '2026-12-14 18:09:54', '2026-12-14 18:09:54'),
(50, 'Student 50', 'D2026050', 'Software Engineering', '2026-12-14 18:09:54', '2026-12-14 18:09:54');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Test User', 'test@example.com', '2026-12-14 18:09:52', '$2y$12$hKALW3olFwsbsbqwbm.40OBya8NrEKxvVhmzaUMs5YvhtvYAwgk2C', 'jxpDctZmYA', '2026-12-14 18:09:53', '2026-12-14 18:09:53'),
(2, 'Admin', 'admin@edutrack.test', NULL, '$2y$12$EB/HMEE3G/LDnfrdoXqbUe3475n9ZdIMIG0QCDaqGEXNKBSggZdB.', NULL, '2026-12-14 18:09:53', '2026-12-14 18:09:53');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`),
  ADD KEY `failed_jobs_connection_queue_failed_at_index` (`connection`,`queue`,`failed_at`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `results`
--
ALTER TABLE `results`
  ADD PRIMARY KEY (`id`),
  ADD KEY `results_student_id_foreign` (`student_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `students`
--
ALTER TABLE `students`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `students_matric_unique` (`matric`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `results`
--
ALTER TABLE `results`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=151;

--
-- AUTO_INCREMENT for table `students`
--
ALTER TABLE `students`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=51;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `results`
--
ALTER TABLE `results`
  ADD CONSTRAINT `results_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
