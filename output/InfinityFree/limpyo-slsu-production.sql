-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 14, 2026 at 12:59 AM
-- Server version: 8.0.46
-- PHP Version: 8.4.16

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `limpyo_slsu`
--

-- --------------------------------------------------------

--
-- Table structure for table `activities`
--

CREATE TABLE `activities` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `campus` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `activity_date` date NOT NULL,
  `participants` int DEFAULT NULL,
  `women_count` int UNSIGNED DEFAULT NULL,
  `men_count` int UNSIGNED DEFAULT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Completed',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `activities`
--

INSERT INTO `activities` (`id`, `name`, `campus`, `activity_date`, `participants`, `women_count`, `men_count`, `status`, `created_at`, `updated_at`) VALUES
(12, 'Coastal Clean-up Drive', 'Main Campus', '2026-04-30', NULL, 117, 103, 'Completed', '2026-04-29 16:00:00', '2026-04-29 16:00:00'),
(13, 'Zero-Waste Orientation', 'Main Campus', '2026-05-25', NULL, 109, 67, 'Completed', '2026-05-24 16:00:00', '2026-05-24 16:00:00'),
(14, 'Eco-Bag Distribution', 'Main Campus', '2026-06-27', NULL, 115, 57, 'Completed', '2026-06-26 16:00:00', '2026-06-26 16:00:00'),
(15, 'Tree Planting Day', 'Main Campus', '2026-07-22', NULL, 97, 50, 'Completed', '2026-07-21 16:00:00', '2026-07-21 16:00:00'),
(16, 'Foundation Week Bazaar', 'Main Campus', '2026-08-16', NULL, 164, 124, 'Completed', '2026-08-15 16:00:00', '2026-08-15 16:00:00'),
(17, 'Intramurals Opening Program', 'Main Campus', '2026-09-19', 196, NULL, NULL, 'Completed', '2026-09-18 16:00:00', '2026-09-18 16:00:00'),
(18, 'Nutrition Month Fair', 'Main Campus', '2026-10-14', NULL, 136, 91, 'Completed', '2026-10-13 16:00:00', '2026-10-13 16:00:00'),
(19, 'Research Congress', 'Main Campus', '2026-11-07', NULL, 143, 132, 'Completed', '2026-11-06 16:00:00', '2026-11-06 16:00:00'),
(21, 'Recycling Workshop', 'Main Campus', '2027-01-03', NULL, 165, 106, 'Scheduled', '2026-12-13 02:48:11', '2026-12-13 02:48:11'),
(22, 'Eco-Bag Distribution', 'Tomas Oppus', '2026-05-06', NULL, 100, 89, 'Completed', '2026-05-05 16:00:00', '2026-05-05 16:00:00'),
(23, 'Tree Planting Day', 'Tomas Oppus', '2026-05-30', NULL, 115, 74, 'Completed', '2026-05-29 16:00:00', '2026-05-29 16:00:00'),
(24, 'Foundation Week Bazaar', 'Tomas Oppus', '2026-06-24', NULL, 88, 59, 'Completed', '2026-06-23 16:00:00', '2026-06-23 16:00:00'),
(25, 'Intramurals Opening Program', 'Tomas Oppus', '2026-07-19', NULL, 61, 55, 'Completed', '2026-07-18 16:00:00', '2026-07-18 16:00:00'),
(26, 'Nutrition Month Fair', 'Tomas Oppus', '2026-08-22', 192, NULL, NULL, 'Completed', '2026-08-21 16:00:00', '2026-08-21 16:00:00'),
(27, 'Research Congress', 'Tomas Oppus', '2026-09-18', NULL, 103, 55, 'Completed', '2026-09-17 16:00:00', '2026-09-17 16:00:00'),
(28, 'Environment Month Forum', 'Tomas Oppus', '2026-10-21', NULL, 81, 69, 'Completed', '2026-10-20 16:00:00', '2026-10-20 16:00:00'),
(29, 'Recycling Workshop', 'Tomas Oppus', '2026-11-18', NULL, 72, 57, 'Completed', '2026-11-17 16:00:00', '2026-11-17 16:00:00'),
(30, 'Buwan ng Wika Celebration', 'Tomas Oppus', '2026-12-07', NULL, 61, 45, 'In review', '2026-12-06 16:00:00', '2026-12-06 16:00:00'),
(31, 'Student Leadership Summit', 'Tomas Oppus', '2027-01-06', NULL, 72, 40, 'Scheduled', '2026-12-13 02:48:11', '2026-12-13 02:48:11'),
(32, 'Foundation Week Bazaar', 'Bontoc', '2026-05-04', NULL, 90, 58, 'Completed', '2026-05-03 16:00:00', '2026-05-03 16:00:00'),
(33, 'Intramurals Opening Program', 'Bontoc', '2026-06-03', NULL, 61, 41, 'Completed', '2026-06-02 16:00:00', '2026-06-02 16:00:00'),
(34, 'Nutrition Month Fair', 'Bontoc', '2026-06-25', NULL, 72, 54, 'Completed', '2026-06-24 16:00:00', '2026-06-24 16:00:00'),
(35, 'Research Congress', 'Bontoc', '2026-07-23', 96, NULL, NULL, 'Completed', '2026-07-22 16:00:00', '2026-07-22 16:00:00'),
(36, 'Environment Month Forum', 'Bontoc', '2026-08-22', NULL, 41, 38, 'Completed', '2026-08-21 16:00:00', '2026-08-21 16:00:00'),
(37, 'Recycling Workshop', 'Bontoc', '2026-09-25', NULL, 55, 41, 'Completed', '2026-09-24 16:00:00', '2026-09-24 16:00:00'),
(38, 'Buwan ng Wika Celebration', 'Bontoc', '2026-10-21', NULL, 69, 56, 'Completed', '2026-10-20 16:00:00', '2026-10-20 16:00:00'),
(39, 'Student Leadership Summit', 'Bontoc', '2026-11-20', NULL, 74, 53, 'Completed', '2026-11-19 16:00:00', '2026-11-19 16:00:00'),
(40, 'Alumni Homecoming', 'Bontoc', '2026-12-13', NULL, 62, 29, 'In review', '2026-12-12 16:00:00', '2026-12-12 16:00:00'),
(41, 'Campus Sports Fest', 'Bontoc', '2027-01-12', NULL, 73, 46, 'Scheduled', '2026-12-13 02:48:11', '2026-12-13 02:48:11'),
(42, 'Nutrition Month Fair', 'San Juan', '2026-05-09', NULL, 42, 25, 'Completed', '2026-05-08 16:00:00', '2026-05-08 16:00:00'),
(43, 'Research Congress', 'San Juan', '2026-06-06', NULL, 36, 28, 'Completed', '2026-06-05 16:00:00', '2026-06-05 16:00:00'),
(44, 'Environment Month Forum', 'San Juan', '2026-06-28', 83, NULL, NULL, 'Completed', '2026-06-27 16:00:00', '2026-06-27 16:00:00'),
(45, 'Recycling Workshop', 'San Juan', '2026-08-04', NULL, 57, 30, 'Completed', '2026-08-03 16:00:00', '2026-08-03 16:00:00'),
(46, 'Buwan ng Wika Celebration', 'San Juan', '2026-08-27', NULL, 41, 27, 'Completed', '2026-08-26 16:00:00', '2026-08-26 16:00:00'),
(47, 'Student Leadership Summit', 'San Juan', '2026-09-29', NULL, 37, 26, 'Completed', '2026-09-28 16:00:00', '2026-09-28 16:00:00'),
(48, 'Alumni Homecoming', 'San Juan', '2026-10-20', NULL, 78, 40, 'Completed', '2026-10-19 16:00:00', '2026-10-19 16:00:00'),
(49, 'Campus Sports Fest', 'San Juan', '2026-11-18', NULL, 72, 43, 'Completed', '2026-11-17 16:00:00', '2026-11-17 16:00:00'),
(50, 'Coastal Clean-up Drive', 'San Juan', '2026-12-16', NULL, 68, 57, 'Scheduled', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(51, 'Zero-Waste Orientation', 'San Juan', '2027-01-11', NULL, 48, 34, 'Scheduled', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(52, 'Environment Month Forum', 'Hinunangan', '2026-05-06', NULL, 65, 31, 'Completed', '2026-05-05 16:00:00', '2026-05-05 16:00:00'),
(53, 'Recycling Workshop', 'Hinunangan', '2026-06-10', 80, NULL, NULL, 'Completed', '2026-06-09 16:00:00', '2026-06-09 16:00:00'),
(54, 'Buwan ng Wika Celebration', 'Hinunangan', '2026-07-05', NULL, 40, 35, 'Completed', '2026-07-04 16:00:00', '2026-07-04 16:00:00'),
(55, 'Student Leadership Summit', 'Hinunangan', '2026-08-07', NULL, 65, 43, 'Completed', '2026-08-06 16:00:00', '2026-08-06 16:00:00'),
(56, 'Alumni Homecoming', 'Hinunangan', '2026-09-01', NULL, 38, 25, 'Completed', '2026-08-31 16:00:00', '2026-08-31 16:00:00'),
(57, 'Campus Sports Fest', 'Hinunangan', '2026-10-02', NULL, 45, 28, 'Completed', '2026-10-01 16:00:00', '2026-10-01 16:00:00'),
(58, 'Coastal Clean-up Drive', 'Hinunangan', '2026-10-22', NULL, 31, 28, 'Completed', '2026-10-21 16:00:00', '2026-10-21 16:00:00'),
(59, 'Zero-Waste Orientation', 'Hinunangan', '2026-11-20', NULL, 45, 25, 'Completed', '2026-11-19 16:00:00', '2026-11-19 16:00:00'),
(60, 'Eco-Bag Distribution', 'Hinunangan', '2026-12-20', NULL, 56, 51, 'Scheduled', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(61, 'Tree Planting Day', 'Hinunangan', '2027-01-16', NULL, 52, 34, 'Scheduled', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(62, 'Buwan ng Wika Celebration', 'Maasin City', '2026-05-11', 194, NULL, NULL, 'Completed', '2026-05-10 16:00:00', '2026-05-10 16:00:00'),
(63, 'Student Leadership Summit', 'Maasin City', '2026-06-05', NULL, 146, 68, 'Completed', '2026-06-04 16:00:00', '2026-06-04 16:00:00'),
(64, 'Alumni Homecoming', 'Maasin City', '2026-07-03', NULL, 88, 52, 'Completed', '2026-07-02 16:00:00', '2026-07-02 16:00:00'),
(65, 'Campus Sports Fest', 'Maasin City', '2026-08-05', NULL, 126, 88, 'Completed', '2026-08-04 16:00:00', '2026-08-04 16:00:00'),
(66, 'Coastal Clean-up Drive', 'Maasin City', '2026-09-06', NULL, 105, 70, 'Completed', '2026-09-05 16:00:00', '2026-09-05 16:00:00'),
(67, 'Zero-Waste Orientation', 'Maasin City', '2026-09-26', NULL, 118, 73, 'Completed', '2026-09-25 16:00:00', '2026-09-25 16:00:00'),
(68, 'Eco-Bag Distribution', 'Maasin City', '2026-10-25', NULL, 80, 71, 'Completed', '2026-10-24 16:00:00', '2026-10-24 16:00:00'),
(69, 'Tree Planting Day', 'Maasin City', '2026-11-22', NULL, 96, 86, 'Completed', '2026-11-21 16:00:00', '2026-11-21 16:00:00'),
(70, 'Foundation Week Bazaar', 'Maasin City', '2026-12-23', NULL, 140, 69, 'Scheduled', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(71, 'Intramurals Opening Program', 'Maasin City', '2027-01-19', NULL, 132, 71, 'Scheduled', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(72, 'Coastal Clean-up Drive', 'Main Campus', '2027-01-20', NULL, 120, 85, 'Scheduled', '2026-12-13 04:19:13', '2026-12-13 04:57:04');

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `compliance_assessments`
--

INSERT INTO `compliance_assessments` (`id`, `campus`, `compliance_rate`, `status_note`, `created_at`, `updated_at`) VALUES
(1, 'Main Campus', 98, 'Assessment is up to date', '2026-12-08 22:20:48', '2026-12-08 22:20:48'),
(2, 'Tomas Oppus', 96, 'Assessment is up to date', '2026-12-08 22:20:48', '2026-12-08 22:20:48'),
(3, 'Bontoc', 95, 'Assessment is up to date', '2026-12-08 22:20:48', '2026-12-08 22:20:48'),
(4, 'San Juan', 94, '2 findings require action', '2026-12-08 22:20:48', '2026-12-08 22:20:48'),
(5, 'Hinunangan', 97, 'Assessment is up to date', '2026-12-08 22:20:48', '2026-12-08 22:20:48'),
(6, 'Maasin City', 96, 'Assessment is up to date', '2026-12-08 22:20:48', '2026-12-08 22:20:48'),
(7, 'Bontoc', 75, 'Assessment is up to date', '2026-12-08 23:34:25', '2026-12-08 23:34:25'),
(8, 'Main Campus', 55, 'Assessment is up to date', '2026-12-08 23:34:35', '2026-12-08 23:34:35'),
(9, 'Main Campus', 91, 'Mostly compliant: minor lapses among canteen vendors', '2026-08-16 01:00:00', '2026-08-16 01:00:00'),
(10, 'Main Campus', 94, 'Mostly compliant: minor lapses among canteen vendors', '2026-09-15 01:00:00', '2026-09-15 01:00:00'),
(11, 'Main Campus', 95, 'Fully compliant: reusable containers and waste segregation in place', '2026-10-15 01:00:00', '2026-10-15 01:00:00'),
(12, 'Main Campus', 97, 'Fully compliant: reusable containers and waste segregation in place', '2026-11-14 01:00:00', '2026-11-14 01:00:00'),
(13, 'Main Campus', 99, 'Fully compliant: reusable containers and waste segregation in place', '2026-12-11 01:00:00', '2026-12-11 01:00:00'),
(14, 'Tomas Oppus', 87, 'Needs improvement: single-use items still sold in the canteen', '2026-08-16 01:00:00', '2026-08-16 01:00:00'),
(15, 'Tomas Oppus', 90, 'Mostly compliant: minor lapses among canteen vendors', '2026-09-15 01:00:00', '2026-09-15 01:00:00'),
(16, 'Tomas Oppus', 93, 'Mostly compliant: minor lapses among canteen vendors', '2026-10-15 01:00:00', '2026-10-15 01:00:00'),
(17, 'Tomas Oppus', 96, 'Fully compliant: reusable containers and waste segregation in place', '2026-11-14 01:00:00', '2026-11-14 01:00:00'),
(18, 'Tomas Oppus', 98, 'Fully compliant: reusable containers and waste segregation in place', '2026-12-11 01:00:00', '2026-12-11 01:00:00'),
(19, 'Bontoc', 83, 'Needs improvement: single-use items still sold in the canteen', '2026-08-16 01:00:00', '2026-08-16 01:00:00'),
(20, 'Bontoc', 84, 'Needs improvement: single-use items still sold in the canteen', '2026-09-15 01:00:00', '2026-09-15 01:00:00'),
(21, 'Bontoc', 87, 'Needs improvement: single-use items still sold in the canteen', '2026-10-15 01:00:00', '2026-10-15 01:00:00'),
(22, 'Bontoc', 88, 'Mostly compliant: minor lapses among canteen vendors', '2026-11-14 01:00:00', '2026-11-14 01:00:00'),
(23, 'Bontoc', 91, 'Mostly compliant: minor lapses among canteen vendors', '2026-12-11 01:00:00', '2026-12-11 01:00:00'),
(24, 'San Juan', 89, 'Mostly compliant: minor lapses among canteen vendors', '2026-08-16 01:00:00', '2026-08-16 01:00:00'),
(25, 'San Juan', 92, 'Mostly compliant: minor lapses among canteen vendors', '2026-09-15 01:00:00', '2026-09-15 01:00:00'),
(26, 'San Juan', 95, 'Fully compliant: reusable containers and waste segregation in place', '2026-10-15 01:00:00', '2026-10-15 01:00:00'),
(27, 'San Juan', 99, 'Fully compliant: reusable containers and waste segregation in place', '2026-11-14 01:00:00', '2026-11-14 01:00:00'),
(28, 'San Juan', 99, 'Fully compliant: reusable containers and waste segregation in place', '2026-12-11 01:00:00', '2026-12-11 01:00:00'),
(29, 'Hinunangan', 82, 'Needs improvement: single-use items still sold in the canteen', '2026-08-16 01:00:00', '2026-08-16 01:00:00'),
(30, 'Hinunangan', 84, 'Needs improvement: single-use items still sold in the canteen', '2026-09-15 01:00:00', '2026-09-15 01:00:00'),
(31, 'Hinunangan', 85, 'Needs improvement: single-use items still sold in the canteen', '2026-10-15 01:00:00', '2026-10-15 01:00:00'),
(32, 'Hinunangan', 89, 'Mostly compliant: minor lapses among canteen vendors', '2026-11-14 01:00:00', '2026-11-14 01:00:00'),
(33, 'Hinunangan', 92, 'Mostly compliant: minor lapses among canteen vendors', '2026-12-11 01:00:00', '2026-12-11 01:00:00'),
(34, 'Maasin City', 87, 'Needs improvement: single-use items still sold in the canteen', '2026-08-16 01:00:00', '2026-08-16 01:00:00'),
(35, 'Maasin City', 91, 'Mostly compliant: minor lapses among canteen vendors', '2026-09-15 01:00:00', '2026-09-15 01:00:00'),
(36, 'Maasin City', 94, 'Mostly compliant: minor lapses among canteen vendors', '2026-10-15 01:00:00', '2026-10-15 01:00:00'),
(37, 'Maasin City', 97, 'Fully compliant: reusable containers and waste segregation in place', '2026-11-14 01:00:00', '2026-11-14 01:00:00'),
(38, 'Maasin City', 99, 'Fully compliant: reusable containers and waste segregation in place', '2026-12-11 01:00:00', '2026-12-11 01:00:00');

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
-- Table structure for table `gad_participation_records`
--

CREATE TABLE `gad_participation_records` (
  `id` bigint UNSIGNED NOT NULL,
  `campus` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `activity_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `activity_date` date NOT NULL,
  `women_count` int UNSIGNED NOT NULL DEFAULT '0',
  `men_count` int UNSIGNED NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `gad_participation_records`
--

INSERT INTO `gad_participation_records` (`id`, `campus`, `activity_name`, `activity_date`, `women_count`, `men_count`, `created_at`, `updated_at`) VALUES
(1, 'Main Campus', 'Gender Sensitivity Training', '2026-03-01', 74, 32, '2026-02-28 16:00:00', '2026-02-28 16:00:00'),
(2, 'Main Campus', 'Women\'s Month Celebration', '2026-04-07', 83, 52, '2026-04-06 16:00:00', '2026-04-06 16:00:00'),
(3, 'Main Campus', 'GAD Orientation for Freshmen', '2026-05-14', 72, 43, '2026-05-13 16:00:00', '2026-05-13 16:00:00'),
(4, 'Main Campus', 'Anti-VAWC Seminar', '2026-06-28', 48, 65, '2026-06-27 16:00:00', '2026-06-27 16:00:00'),
(5, 'Main Campus', 'Gender and Development Forum', '2026-08-06', 45, 63, '2026-08-05 16:00:00', '2026-08-05 16:00:00'),
(6, 'Main Campus', 'Safe Spaces Act Orientation', '2026-09-19', 77, 67, '2026-09-18 16:00:00', '2026-09-18 16:00:00'),
(7, 'Main Campus', 'Men as Partners Forum', '2026-10-21', 48, 27, '2026-10-20 16:00:00', '2026-10-20 16:00:00'),
(8, 'Tomas Oppus', 'Gender Sensitivity Training', '2026-02-28', 29, 59, '2026-02-27 16:00:00', '2026-02-27 16:00:00'),
(9, 'Tomas Oppus', 'Women\'s Month Celebration', '2026-04-10', 35, 46, '2026-04-09 16:00:00', '2026-04-09 16:00:00'),
(10, 'Tomas Oppus', 'GAD Orientation for Freshmen', '2026-05-23', 69, 48, '2026-05-22 16:00:00', '2026-05-22 16:00:00'),
(11, 'Tomas Oppus', 'Anti-VAWC Seminar', '2026-06-27', 88, 23, '2026-06-26 16:00:00', '2026-06-26 16:00:00'),
(12, 'Tomas Oppus', 'Gender and Development Forum', '2026-08-13', 38, 27, '2026-08-12 16:00:00', '2026-08-12 16:00:00'),
(13, 'Tomas Oppus', 'Safe Spaces Act Orientation', '2026-09-23', 48, 67, '2026-09-22 16:00:00', '2026-09-22 16:00:00'),
(14, 'Tomas Oppus', 'Men as Partners Forum', '2026-10-25', 27, 40, '2026-10-24 16:00:00', '2026-10-24 16:00:00'),
(15, 'Bontoc', 'Gender Sensitivity Training', '2026-03-07', 81, 66, '2026-03-06 16:00:00', '2026-03-06 16:00:00'),
(16, 'Bontoc', 'Women\'s Month Celebration', '2026-04-17', 88, 33, '2026-04-16 16:00:00', '2026-04-16 16:00:00'),
(17, 'Bontoc', 'GAD Orientation for Freshmen', '2026-05-23', 54, 32, '2026-05-22 16:00:00', '2026-05-22 16:00:00'),
(18, 'Bontoc', 'Anti-VAWC Seminar', '2026-07-08', 39, 38, '2026-07-07 16:00:00', '2026-07-07 16:00:00'),
(19, 'Bontoc', 'Gender and Development Forum', '2026-08-15', 81, 59, '2026-08-14 16:00:00', '2026-08-14 16:00:00'),
(20, 'Bontoc', 'Safe Spaces Act Orientation', '2026-09-21', 54, 54, '2026-09-20 16:00:00', '2026-09-20 16:00:00'),
(21, 'Bontoc', 'Men as Partners Forum', '2026-10-30', 43, 35, '2026-10-29 16:00:00', '2026-10-29 16:00:00'),
(22, 'San Juan', 'Gender Sensitivity Training', '2026-03-13', 79, 23, '2026-03-12 16:00:00', '2026-03-12 16:00:00'),
(23, 'San Juan', 'Women\'s Month Celebration', '2026-04-17', 88, 19, '2026-04-16 16:00:00', '2026-04-16 16:00:00'),
(24, 'San Juan', 'GAD Orientation for Freshmen', '2026-06-02', 26, 22, '2026-06-01 16:00:00', '2026-06-01 16:00:00'),
(25, 'San Juan', 'Anti-VAWC Seminar', '2026-07-05', 45, 28, '2026-07-04 16:00:00', '2026-07-04 16:00:00'),
(26, 'San Juan', 'Gender and Development Forum', '2026-08-20', 34, 69, '2026-08-19 16:00:00', '2026-08-19 16:00:00'),
(27, 'San Juan', 'Safe Spaces Act Orientation', '2026-09-27', 68, 66, '2026-09-26 16:00:00', '2026-09-26 16:00:00'),
(28, 'San Juan', 'Men as Partners Forum', '2026-11-02', 85, 32, '2026-11-01 16:00:00', '2026-11-01 16:00:00'),
(29, 'Hinunangan', 'Gender Sensitivity Training', '2026-03-15', 93, 15, '2026-03-14 16:00:00', '2026-03-14 16:00:00'),
(30, 'Hinunangan', 'Women\'s Month Celebration', '2026-04-27', 76, 24, '2026-04-26 16:00:00', '2026-04-26 16:00:00'),
(31, 'Hinunangan', 'GAD Orientation for Freshmen', '2026-05-31', 69, 54, '2026-05-30 16:00:00', '2026-05-30 16:00:00'),
(32, 'Hinunangan', 'Anti-VAWC Seminar', '2026-07-11', 53, 27, '2026-07-10 16:00:00', '2026-07-10 16:00:00'),
(33, 'Hinunangan', 'Gender and Development Forum', '2026-08-20', 42, 43, '2026-08-19 16:00:00', '2026-08-19 16:00:00'),
(34, 'Hinunangan', 'Safe Spaces Act Orientation', '2026-10-01', 67, 57, '2026-09-30 16:00:00', '2026-09-30 16:00:00'),
(35, 'Hinunangan', 'Men as Partners Forum', '2026-11-12', 94, 16, '2026-11-11 16:00:00', '2026-11-11 16:00:00'),
(36, 'Maasin City', 'Gender Sensitivity Training', '2026-03-20', 61, 31, '2026-03-19 16:00:00', '2026-03-19 16:00:00'),
(37, 'Maasin City', 'Women\'s Month Celebration', '2026-04-26', 87, 46, '2026-04-25 16:00:00', '2026-04-25 16:00:00'),
(38, 'Maasin City', 'GAD Orientation for Freshmen', '2026-06-09', 75, 45, '2026-06-08 16:00:00', '2026-06-08 16:00:00'),
(39, 'Maasin City', 'Anti-VAWC Seminar', '2026-07-19', 56, 52, '2026-07-18 16:00:00', '2026-07-18 16:00:00'),
(40, 'Maasin City', 'Gender and Development Forum', '2026-08-22', 66, 66, '2026-08-21 16:00:00', '2026-08-21 16:00:00'),
(41, 'Maasin City', 'Safe Spaces Act Orientation', '2026-10-05', 45, 43, '2026-10-04 16:00:00', '2026-10-04 16:00:00'),
(42, 'Maasin City', 'Men as Partners Forum', '2026-11-14', 48, 36, '2026-11-13 16:00:00', '2026-11-13 16:00:00');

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
(4, '2026_12_03_000001_create_activities_table', 1),
(5, '2026_12_03_005929_create_compliance_assessments_table', 1),
(6, '2026_12_09_000001_create_plastic_item_measurements_table', 2),
(7, '2026_12_09_000002_create_gad_participation_records_table', 3),
(8, '2026_12_09_070241_add_is_admin_to_users_table', 4),
(9, '2026_12_09_071500_create_plastic_weight_records_table', 5),
(10, '2026_12_09_080000_add_sex_counts_to_activities_table', 6),
(11, '2026_12_09_110000_add_estimate_source_to_plastic_item_measurements', 7),
(12, '2026_12_09_110001_create_plastic_item_rates_table', 7),
(13, '2026_12_09_110002_seed_default_plastic_item_rates', 8),
(14, '2026_12_09_120000_add_activity_item_settings_to_plastic_measurements', 9),
(15, '2026_12_09_120001_add_auto_quantity_flag_to_plastic_measurements', 10);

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
-- Table structure for table `plastic_item_measurements`
--

CREATE TABLE `plastic_item_measurements` (
  `id` bigint UNSIGNED NOT NULL,
  `item_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `campus` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `item_count` int UNSIGNED NOT NULL,
  `included` tinyint(1) NOT NULL DEFAULT '1',
  `auto_calculated` tinyint(1) NOT NULL DEFAULT '1',
  `grams_per_item` decimal(12,3) DEFAULT NULL,
  `weight_grams` decimal(14,3) NOT NULL,
  `source` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Measured',
  `activity_id` bigint UNSIGNED DEFAULT NULL,
  `measured_on` date NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `plastic_item_measurements`
--

INSERT INTO `plastic_item_measurements` (`id`, `item_name`, `campus`, `item_count`, `included`, `auto_calculated`, `grams_per_item`, `weight_grams`, `source`, `activity_id`, `measured_on`, `created_at`, `updated_at`) VALUES
(121, 'Plastic water bottles', 'Main Campus', 130, 1, 1, '19.800', '2574.000', 'Estimated', 12, '2026-04-30', '2026-04-29 16:00:00', '2026-04-29 16:00:00'),
(122, 'Plastic cups', 'Main Campus', 198, 1, 1, '8.400', '1663.200', 'Estimated', 12, '2026-04-30', '2026-04-29 16:00:00', '2026-04-29 16:00:00'),
(123, 'Plastic straws', 'Main Campus', 141, 1, 1, '0.600', '84.600', 'Estimated', 12, '2026-04-30', '2026-04-29 16:00:00', '2026-04-29 16:00:00'),
(124, 'Plastic stirrers', 'Main Campus', 34, 1, 1, '1.900', '64.600', 'Estimated', 12, '2026-04-30', '2026-04-29 16:00:00', '2026-04-29 16:00:00'),
(125, 'Bread wrappers', 'Main Campus', 22, 1, 1, '2.800', '61.600', 'Estimated', 12, '2026-04-30', '2026-04-29 16:00:00', '2026-04-29 16:00:00'),
(126, 'Snack wrappers', 'Main Campus', 209, 1, 1, '12.300', '2570.700', 'Estimated', 12, '2026-04-30', '2026-04-29 16:00:00', '2026-04-29 16:00:00'),
(127, 'Coffee sachets', 'Main Campus', 0, 0, 1, '4.400', '0.000', 'Estimated', 12, '2026-04-30', '2026-04-29 16:00:00', '2026-04-29 16:00:00'),
(128, 'Plastic lids', 'Main Campus', 147, 1, 1, '4.200', '617.400', 'Estimated', 12, '2026-04-30', '2026-04-29 16:00:00', '2026-04-29 16:00:00'),
(129, 'Styrofoam boxes', 'Main Campus', 18, 1, 1, '9.500', '171.000', 'Estimated', 12, '2026-04-30', '2026-04-29 16:00:00', '2026-04-29 16:00:00'),
(130, 'Plastic food containers', 'Main Campus', 5, 1, 1, '27.900', '139.500', 'Estimated', 12, '2026-04-30', '2026-04-29 16:00:00', '2026-04-29 16:00:00'),
(131, 'Plastic plates', 'Main Campus', 187, 1, 1, '8.400', '1570.800', 'Estimated', 12, '2026-04-30', '2026-04-29 16:00:00', '2026-04-29 16:00:00'),
(132, 'Plastic utensils', 'Main Campus', 84, 1, 1, '3.800', '319.200', 'Estimated', 12, '2026-04-30', '2026-04-29 16:00:00', '2026-04-29 16:00:00'),
(133, 'Sando bags', 'Main Campus', 0, 0, 1, '8.170', '0.000', 'Estimated', 12, '2026-04-30', '2026-04-29 16:00:00', '2026-04-29 16:00:00'),
(134, 'Plastic food bags', 'Main Campus', 19, 1, 1, '2.280', '43.320', 'Estimated', 12, '2026-04-30', '2026-04-29 16:00:00', '2026-04-29 16:00:00'),
(135, 'Condiment sachets', 'Main Campus', 8, 1, 1, '0.800', '6.400', 'Estimated', 12, '2026-04-30', '2026-04-29 16:00:00', '2026-04-29 16:00:00'),
(136, 'Plastic cling wraps', 'Main Campus', 23, 1, 1, '0.800', '18.400', 'Estimated', 12, '2026-04-30', '2026-04-29 16:00:00', '2026-04-29 16:00:00'),
(137, 'Plastic water bottles', 'Main Campus', 128, 1, 1, '19.800', '2534.400', 'Estimated', 13, '2026-05-25', '2026-05-24 16:00:00', '2026-05-24 16:00:00'),
(138, 'Plastic cups', 'Main Campus', 158, 1, 1, '8.400', '1327.200', 'Estimated', 13, '2026-05-25', '2026-05-24 16:00:00', '2026-05-24 16:00:00'),
(139, 'Plastic straws', 'Main Campus', 137, 1, 1, '0.600', '82.200', 'Estimated', 13, '2026-05-25', '2026-05-24 16:00:00', '2026-05-24 16:00:00'),
(140, 'Plastic stirrers', 'Main Campus', 5, 1, 1, '1.900', '9.500', 'Estimated', 13, '2026-05-25', '2026-05-24 16:00:00', '2026-05-24 16:00:00'),
(141, 'Bread wrappers', 'Main Campus', 16, 1, 1, '2.800', '44.800', 'Estimated', 13, '2026-05-25', '2026-05-24 16:00:00', '2026-05-24 16:00:00'),
(142, 'Snack wrappers', 'Main Campus', 158, 1, 1, '12.300', '1943.400', 'Estimated', 13, '2026-05-25', '2026-05-24 16:00:00', '2026-05-24 16:00:00'),
(143, 'Coffee sachets', 'Main Campus', 0, 0, 1, '4.400', '0.000', 'Estimated', 13, '2026-05-25', '2026-05-24 16:00:00', '2026-05-24 16:00:00'),
(144, 'Plastic lids', 'Main Campus', 76, 1, 1, '4.200', '319.200', 'Estimated', 13, '2026-05-25', '2026-05-24 16:00:00', '2026-05-24 16:00:00'),
(145, 'Styrofoam boxes', 'Main Campus', 17, 1, 1, '9.500', '161.500', 'Estimated', 13, '2026-05-25', '2026-05-24 16:00:00', '2026-05-24 16:00:00'),
(146, 'Plastic food containers', 'Main Campus', 20, 1, 1, '27.900', '558.000', 'Estimated', 13, '2026-05-25', '2026-05-24 16:00:00', '2026-05-24 16:00:00'),
(147, 'Plastic plates', 'Main Campus', 86, 1, 1, '8.400', '722.400', 'Estimated', 13, '2026-05-25', '2026-05-24 16:00:00', '2026-05-24 16:00:00'),
(148, 'Plastic utensils', 'Main Campus', 136, 1, 1, '3.800', '516.800', 'Estimated', 13, '2026-05-25', '2026-05-24 16:00:00', '2026-05-24 16:00:00'),
(149, 'Sando bags', 'Main Campus', 0, 0, 1, '8.170', '0.000', 'Estimated', 13, '2026-05-25', '2026-05-24 16:00:00', '2026-05-24 16:00:00'),
(150, 'Plastic food bags', 'Main Campus', 2, 1, 1, '2.280', '4.560', 'Estimated', 13, '2026-05-25', '2026-05-24 16:00:00', '2026-05-24 16:00:00'),
(151, 'Condiment sachets', 'Main Campus', 18, 1, 1, '0.800', '14.400', 'Estimated', 13, '2026-05-25', '2026-05-24 16:00:00', '2026-05-24 16:00:00'),
(152, 'Plastic cling wraps', 'Main Campus', 0, 0, 1, '0.800', '0.000', 'Estimated', 13, '2026-05-25', '2026-05-24 16:00:00', '2026-05-24 16:00:00'),
(153, 'Plastic water bottles', 'Main Campus', 162, 1, 1, '19.800', '3207.600', 'Estimated', 14, '2026-06-27', '2026-06-26 16:00:00', '2026-06-26 16:00:00'),
(154, 'Plastic cups', 'Main Campus', 181, 1, 1, '8.400', '1520.400', 'Estimated', 14, '2026-06-27', '2026-06-26 16:00:00', '2026-06-26 16:00:00'),
(155, 'Plastic straws', 'Main Campus', 162, 1, 1, '0.600', '97.200', 'Estimated', 14, '2026-06-27', '2026-06-26 16:00:00', '2026-06-26 16:00:00'),
(156, 'Plastic stirrers', 'Main Campus', 0, 0, 1, '1.900', '0.000', 'Estimated', 14, '2026-06-27', '2026-06-26 16:00:00', '2026-06-26 16:00:00'),
(157, 'Bread wrappers', 'Main Campus', 0, 0, 1, '2.800', '0.000', 'Estimated', 14, '2026-06-27', '2026-06-26 16:00:00', '2026-06-26 16:00:00'),
(158, 'Snack wrappers', 'Main Campus', 120, 1, 1, '12.300', '1476.000', 'Estimated', 14, '2026-06-27', '2026-06-26 16:00:00', '2026-06-26 16:00:00'),
(159, 'Coffee sachets', 'Main Campus', 0, 0, 1, '4.400', '0.000', 'Estimated', 14, '2026-06-27', '2026-06-26 16:00:00', '2026-06-26 16:00:00'),
(160, 'Plastic lids', 'Main Campus', 158, 1, 1, '4.200', '663.600', 'Estimated', 14, '2026-06-27', '2026-06-26 16:00:00', '2026-06-26 16:00:00'),
(161, 'Styrofoam boxes', 'Main Campus', 23, 1, 1, '9.500', '218.500', 'Estimated', 14, '2026-06-27', '2026-06-26 16:00:00', '2026-06-26 16:00:00'),
(162, 'Plastic food containers', 'Main Campus', 25, 1, 1, '27.900', '697.500', 'Estimated', 14, '2026-06-27', '2026-06-26 16:00:00', '2026-06-26 16:00:00'),
(163, 'Plastic plates', 'Main Campus', 127, 1, 1, '8.400', '1066.800', 'Estimated', 14, '2026-06-27', '2026-06-26 16:00:00', '2026-06-26 16:00:00'),
(164, 'Plastic utensils', 'Main Campus', 169, 1, 1, '3.800', '642.200', 'Estimated', 14, '2026-06-27', '2026-06-26 16:00:00', '2026-06-26 16:00:00'),
(165, 'Sando bags', 'Main Campus', 9, 1, 1, '8.170', '73.530', 'Estimated', 14, '2026-06-27', '2026-06-26 16:00:00', '2026-06-26 16:00:00'),
(166, 'Plastic food bags', 'Main Campus', 3, 1, 1, '2.280', '6.840', 'Estimated', 14, '2026-06-27', '2026-06-26 16:00:00', '2026-06-26 16:00:00'),
(167, 'Condiment sachets', 'Main Campus', 0, 0, 1, '0.800', '0.000', 'Estimated', 14, '2026-06-27', '2026-06-26 16:00:00', '2026-06-26 16:00:00'),
(168, 'Plastic cling wraps', 'Main Campus', 16, 1, 1, '0.800', '12.800', 'Estimated', 14, '2026-06-27', '2026-06-26 16:00:00', '2026-06-26 16:00:00'),
(169, 'Plastic water bottles', 'Main Campus', 74, 1, 1, '19.800', '1465.200', 'Estimated', 15, '2026-07-22', '2026-07-21 16:00:00', '2026-07-21 16:00:00'),
(170, 'Plastic cups', 'Main Campus', 103, 1, 1, '8.400', '865.200', 'Estimated', 15, '2026-07-22', '2026-07-21 16:00:00', '2026-07-21 16:00:00'),
(171, 'Plastic straws', 'Main Campus', 116, 1, 1, '0.600', '69.600', 'Estimated', 15, '2026-07-22', '2026-07-21 16:00:00', '2026-07-21 16:00:00'),
(172, 'Plastic stirrers', 'Main Campus', 0, 0, 1, '1.900', '0.000', 'Estimated', 15, '2026-07-22', '2026-07-21 16:00:00', '2026-07-21 16:00:00'),
(173, 'Bread wrappers', 'Main Campus', 8, 1, 1, '2.800', '22.400', 'Estimated', 15, '2026-07-22', '2026-07-21 16:00:00', '2026-07-21 16:00:00'),
(174, 'Snack wrappers', 'Main Campus', 115, 1, 1, '12.300', '1414.500', 'Estimated', 15, '2026-07-22', '2026-07-21 16:00:00', '2026-07-21 16:00:00'),
(175, 'Coffee sachets', 'Main Campus', 0, 0, 1, '4.400', '0.000', 'Estimated', 15, '2026-07-22', '2026-07-21 16:00:00', '2026-07-21 16:00:00'),
(176, 'Plastic lids', 'Main Campus', 75, 1, 1, '4.200', '315.000', 'Estimated', 15, '2026-07-22', '2026-07-21 16:00:00', '2026-07-21 16:00:00'),
(177, 'Styrofoam boxes', 'Main Campus', 22, 1, 1, '9.500', '209.000', 'Estimated', 15, '2026-07-22', '2026-07-21 16:00:00', '2026-07-21 16:00:00'),
(178, 'Plastic food containers', 'Main Campus', 11, 1, 1, '27.900', '306.900', 'Estimated', 15, '2026-07-22', '2026-07-21 16:00:00', '2026-07-21 16:00:00'),
(179, 'Plastic plates', 'Main Campus', 104, 1, 1, '8.400', '873.600', 'Estimated', 15, '2026-07-22', '2026-07-21 16:00:00', '2026-07-21 16:00:00'),
(180, 'Plastic utensils', 'Main Campus', 100, 1, 1, '3.800', '380.000', 'Estimated', 15, '2026-07-22', '2026-07-21 16:00:00', '2026-07-21 16:00:00'),
(181, 'Sando bags', 'Main Campus', 0, 0, 1, '8.170', '0.000', 'Estimated', 15, '2026-07-22', '2026-07-21 16:00:00', '2026-07-21 16:00:00'),
(182, 'Plastic food bags', 'Main Campus', 21, 1, 1, '2.280', '47.880', 'Estimated', 15, '2026-07-22', '2026-07-21 16:00:00', '2026-07-21 16:00:00'),
(183, 'Condiment sachets', 'Main Campus', 0, 0, 1, '0.800', '0.000', 'Estimated', 15, '2026-07-22', '2026-07-21 16:00:00', '2026-07-21 16:00:00'),
(184, 'Plastic cling wraps', 'Main Campus', 9, 1, 1, '0.800', '7.200', 'Estimated', 15, '2026-07-22', '2026-07-21 16:00:00', '2026-07-21 16:00:00'),
(185, 'Plastic water bottles', 'Main Campus', 176, 1, 1, '19.800', '3484.800', 'Estimated', 16, '2026-08-16', '2026-08-15 16:00:00', '2026-08-15 16:00:00'),
(186, 'Plastic cups', 'Main Campus', 253, 1, 1, '8.400', '2125.200', 'Estimated', 16, '2026-08-16', '2026-08-15 16:00:00', '2026-08-15 16:00:00'),
(187, 'Plastic straws', 'Main Campus', 242, 1, 1, '0.600', '145.200', 'Estimated', 16, '2026-08-16', '2026-08-15 16:00:00', '2026-08-15 16:00:00'),
(188, 'Plastic stirrers', 'Main Campus', 29, 1, 1, '1.900', '55.100', 'Estimated', 16, '2026-08-16', '2026-08-15 16:00:00', '2026-08-15 16:00:00'),
(189, 'Bread wrappers', 'Main Campus', 19, 1, 1, '2.800', '53.200', 'Estimated', 16, '2026-08-16', '2026-08-15 16:00:00', '2026-08-15 16:00:00'),
(190, 'Snack wrappers', 'Main Campus', 294, 1, 1, '12.300', '3616.200', 'Estimated', 16, '2026-08-16', '2026-08-15 16:00:00', '2026-08-15 16:00:00'),
(191, 'Coffee sachets', 'Main Campus', 14, 1, 1, '4.400', '61.600', 'Estimated', 16, '2026-08-16', '2026-08-15 16:00:00', '2026-08-15 16:00:00'),
(192, 'Plastic lids', 'Main Campus', 302, 1, 1, '4.200', '1268.400', 'Estimated', 16, '2026-08-16', '2026-08-15 16:00:00', '2026-08-15 16:00:00'),
(193, 'Styrofoam boxes', 'Main Campus', 0, 0, 1, '9.500', '0.000', 'Estimated', 16, '2026-08-16', '2026-08-15 16:00:00', '2026-08-15 16:00:00'),
(194, 'Plastic food containers', 'Main Campus', 35, 1, 1, '27.900', '976.500', 'Estimated', 16, '2026-08-16', '2026-08-15 16:00:00', '2026-08-15 16:00:00'),
(195, 'Plastic plates', 'Main Campus', 216, 1, 1, '8.400', '1814.400', 'Estimated', 16, '2026-08-16', '2026-08-15 16:00:00', '2026-08-15 16:00:00'),
(196, 'Plastic utensils', 'Main Campus', 173, 1, 1, '3.800', '657.400', 'Estimated', 16, '2026-08-16', '2026-08-15 16:00:00', '2026-08-15 16:00:00'),
(197, 'Sando bags', 'Main Campus', 27, 1, 1, '8.170', '220.590', 'Estimated', 16, '2026-08-16', '2026-08-15 16:00:00', '2026-08-15 16:00:00'),
(198, 'Plastic food bags', 'Main Campus', 0, 0, 1, '2.280', '0.000', 'Estimated', 16, '2026-08-16', '2026-08-15 16:00:00', '2026-08-15 16:00:00'),
(199, 'Condiment sachets', 'Main Campus', 40, 1, 1, '0.800', '32.000', 'Estimated', 16, '2026-08-16', '2026-08-15 16:00:00', '2026-08-15 16:00:00'),
(200, 'Plastic cling wraps', 'Main Campus', 0, 0, 1, '0.800', '0.000', 'Estimated', 16, '2026-08-16', '2026-08-15 16:00:00', '2026-08-15 16:00:00'),
(201, 'Plastic water bottles', 'Main Campus', 157, 1, 1, '19.800', '3108.600', 'Estimated', 17, '2026-09-19', '2026-09-18 16:00:00', '2026-09-18 16:00:00'),
(202, 'Plastic cups', 'Main Campus', 172, 1, 1, '8.400', '1444.800', 'Estimated', 17, '2026-09-19', '2026-09-18 16:00:00', '2026-09-18 16:00:00'),
(203, 'Plastic straws', 'Main Campus', 204, 1, 1, '0.600', '122.400', 'Estimated', 17, '2026-09-19', '2026-09-18 16:00:00', '2026-09-18 16:00:00'),
(204, 'Plastic stirrers', 'Main Campus', 0, 0, 1, '1.900', '0.000', 'Estimated', 17, '2026-09-19', '2026-09-18 16:00:00', '2026-09-18 16:00:00'),
(205, 'Bread wrappers', 'Main Campus', 18, 1, 1, '2.800', '50.400', 'Estimated', 17, '2026-09-19', '2026-09-18 16:00:00', '2026-09-18 16:00:00'),
(206, 'Snack wrappers', 'Main Campus', 161, 1, 1, '12.300', '1980.300', 'Estimated', 17, '2026-09-19', '2026-09-18 16:00:00', '2026-09-18 16:00:00'),
(207, 'Coffee sachets', 'Main Campus', 3, 1, 1, '4.400', '13.200', 'Estimated', 17, '2026-09-19', '2026-09-18 16:00:00', '2026-09-18 16:00:00'),
(208, 'Plastic lids', 'Main Campus', 204, 1, 1, '4.200', '856.800', 'Estimated', 17, '2026-09-19', '2026-09-18 16:00:00', '2026-09-18 16:00:00'),
(209, 'Styrofoam boxes', 'Main Campus', 7, 1, 1, '9.500', '66.500', 'Estimated', 17, '2026-09-19', '2026-09-18 16:00:00', '2026-09-18 16:00:00'),
(210, 'Plastic food containers', 'Main Campus', 0, 0, 1, '27.900', '0.000', 'Estimated', 17, '2026-09-19', '2026-09-18 16:00:00', '2026-09-18 16:00:00'),
(211, 'Plastic plates', 'Main Campus', 73, 1, 1, '8.400', '613.200', 'Estimated', 17, '2026-09-19', '2026-09-18 16:00:00', '2026-09-18 16:00:00'),
(212, 'Plastic utensils', 'Main Campus', 182, 1, 1, '3.800', '691.600', 'Estimated', 17, '2026-09-19', '2026-09-18 16:00:00', '2026-09-18 16:00:00'),
(213, 'Sando bags', 'Main Campus', 3, 1, 1, '8.170', '24.510', 'Estimated', 17, '2026-09-19', '2026-09-18 16:00:00', '2026-09-18 16:00:00'),
(214, 'Plastic food bags', 'Main Campus', 26, 1, 1, '2.280', '59.280', 'Estimated', 17, '2026-09-19', '2026-09-18 16:00:00', '2026-09-18 16:00:00'),
(215, 'Condiment sachets', 'Main Campus', 0, 0, 1, '0.800', '0.000', 'Estimated', 17, '2026-09-19', '2026-09-18 16:00:00', '2026-09-18 16:00:00'),
(216, 'Plastic cling wraps', 'Main Campus', 0, 0, 1, '0.800', '0.000', 'Estimated', 17, '2026-09-19', '2026-09-18 16:00:00', '2026-09-18 16:00:00'),
(217, 'Plastic water bottles', 'Main Campus', 95, 1, 1, '19.800', '1881.000', 'Estimated', 18, '2026-10-14', '2026-10-13 16:00:00', '2026-10-13 16:00:00'),
(218, 'Plastic cups', 'Main Campus', 159, 1, 1, '8.400', '1335.600', 'Estimated', 18, '2026-10-14', '2026-10-13 16:00:00', '2026-10-13 16:00:00'),
(219, 'Plastic straws', 'Main Campus', 204, 1, 1, '0.600', '122.400', 'Estimated', 18, '2026-10-14', '2026-10-13 16:00:00', '2026-10-13 16:00:00'),
(220, 'Plastic stirrers', 'Main Campus', 0, 0, 1, '1.900', '0.000', 'Estimated', 18, '2026-10-14', '2026-10-13 16:00:00', '2026-10-13 16:00:00'),
(221, 'Bread wrappers', 'Main Campus', 0, 0, 1, '2.800', '0.000', 'Estimated', 18, '2026-10-14', '2026-10-13 16:00:00', '2026-10-13 16:00:00'),
(222, 'Snack wrappers', 'Main Campus', 161, 1, 1, '12.300', '1980.300', 'Estimated', 18, '2026-10-14', '2026-10-13 16:00:00', '2026-10-13 16:00:00'),
(223, 'Coffee sachets', 'Main Campus', 30, 1, 1, '4.400', '132.000', 'Estimated', 18, '2026-10-14', '2026-10-13 16:00:00', '2026-10-13 16:00:00'),
(224, 'Plastic lids', 'Main Campus', 218, 1, 1, '4.200', '915.600', 'Estimated', 18, '2026-10-14', '2026-10-13 16:00:00', '2026-10-13 16:00:00'),
(225, 'Styrofoam boxes', 'Main Campus', 26, 1, 1, '9.500', '247.000', 'Estimated', 18, '2026-10-14', '2026-10-13 16:00:00', '2026-10-13 16:00:00'),
(226, 'Plastic food containers', 'Main Campus', 5, 1, 1, '27.900', '139.500', 'Estimated', 18, '2026-10-14', '2026-10-13 16:00:00', '2026-10-13 16:00:00'),
(227, 'Plastic plates', 'Main Campus', 100, 1, 1, '8.400', '840.000', 'Estimated', 18, '2026-10-14', '2026-10-13 16:00:00', '2026-10-13 16:00:00'),
(228, 'Plastic utensils', 'Main Campus', 141, 1, 1, '3.800', '535.800', 'Estimated', 18, '2026-10-14', '2026-10-13 16:00:00', '2026-10-13 16:00:00'),
(229, 'Sando bags', 'Main Campus', 0, 0, 1, '8.170', '0.000', 'Estimated', 18, '2026-10-14', '2026-10-13 16:00:00', '2026-10-13 16:00:00'),
(230, 'Plastic food bags', 'Main Campus', 0, 0, 1, '2.280', '0.000', 'Estimated', 18, '2026-10-14', '2026-10-13 16:00:00', '2026-10-13 16:00:00'),
(231, 'Condiment sachets', 'Main Campus', 0, 0, 1, '0.800', '0.000', 'Estimated', 18, '2026-10-14', '2026-10-13 16:00:00', '2026-10-13 16:00:00'),
(232, 'Plastic cling wraps', 'Main Campus', 10, 1, 1, '0.800', '8.000', 'Estimated', 18, '2026-10-14', '2026-10-13 16:00:00', '2026-10-13 16:00:00'),
(233, 'Plastic water bottles', 'Main Campus', 289, 1, 1, '19.800', '5722.200', 'Estimated', 19, '2026-11-07', '2026-11-06 16:00:00', '2026-11-06 16:00:00'),
(234, 'Plastic cups', 'Main Campus', 171, 1, 1, '8.400', '1436.400', 'Estimated', 19, '2026-11-07', '2026-11-06 16:00:00', '2026-11-06 16:00:00'),
(235, 'Plastic straws', 'Main Campus', 187, 1, 1, '0.600', '112.200', 'Estimated', 19, '2026-11-07', '2026-11-06 16:00:00', '2026-11-06 16:00:00'),
(236, 'Plastic stirrers', 'Main Campus', 0, 0, 1, '1.900', '0.000', 'Estimated', 19, '2026-11-07', '2026-11-06 16:00:00', '2026-11-06 16:00:00'),
(237, 'Bread wrappers', 'Main Campus', 0, 0, 1, '2.800', '0.000', 'Estimated', 19, '2026-11-07', '2026-11-06 16:00:00', '2026-11-06 16:00:00'),
(238, 'Snack wrappers', 'Main Campus', 209, 1, 1, '12.300', '2570.700', 'Estimated', 19, '2026-11-07', '2026-11-06 16:00:00', '2026-11-06 16:00:00'),
(239, 'Coffee sachets', 'Main Campus', 0, 0, 1, '4.400', '0.000', 'Estimated', 19, '2026-11-07', '2026-11-06 16:00:00', '2026-11-06 16:00:00'),
(240, 'Plastic lids', 'Main Campus', 248, 1, 1, '4.200', '1041.600', 'Estimated', 19, '2026-11-07', '2026-11-06 16:00:00', '2026-11-06 16:00:00'),
(241, 'Styrofoam boxes', 'Main Campus', 9, 1, 1, '9.500', '85.500', 'Estimated', 19, '2026-11-07', '2026-11-06 16:00:00', '2026-11-06 16:00:00'),
(242, 'Plastic food containers', 'Main Campus', 39, 1, 1, '27.900', '1088.100', 'Estimated', 19, '2026-11-07', '2026-11-06 16:00:00', '2026-11-06 16:00:00'),
(243, 'Plastic plates', 'Main Campus', 228, 1, 1, '8.400', '1915.200', 'Estimated', 19, '2026-11-07', '2026-11-06 16:00:00', '2026-11-06 16:00:00'),
(244, 'Plastic utensils', 'Main Campus', 179, 1, 1, '3.800', '680.200', 'Estimated', 19, '2026-11-07', '2026-11-06 16:00:00', '2026-11-06 16:00:00'),
(245, 'Sando bags', 'Main Campus', 3, 1, 1, '8.170', '24.510', 'Estimated', 19, '2026-11-07', '2026-11-06 16:00:00', '2026-11-06 16:00:00'),
(246, 'Plastic food bags', 'Main Campus', 29, 1, 1, '2.280', '66.120', 'Estimated', 19, '2026-11-07', '2026-11-06 16:00:00', '2026-11-06 16:00:00'),
(247, 'Condiment sachets', 'Main Campus', 0, 0, 1, '0.800', '0.000', 'Estimated', 19, '2026-11-07', '2026-11-06 16:00:00', '2026-11-06 16:00:00'),
(248, 'Plastic cling wraps', 'Main Campus', 34, 1, 1, '0.800', '27.200', 'Estimated', 19, '2026-11-07', '2026-11-06 16:00:00', '2026-11-06 16:00:00'),
(265, 'Plastic water bottles', 'Main Campus', 279, 1, 1, NULL, '5524.200', 'Estimated', 21, '2027-01-03', '2026-12-13 02:48:11', '2026-12-13 02:48:11'),
(266, 'Plastic cups', 'Main Campus', 100, 1, 1, NULL, '840.000', 'Estimated', 21, '2027-01-03', '2026-12-13 02:48:11', '2026-12-13 02:48:11'),
(267, 'Plastic straws', 'Main Campus', 241, 1, 1, NULL, '144.600', 'Estimated', 21, '2027-01-03', '2026-12-13 02:48:11', '2026-12-13 02:48:11'),
(268, 'Plastic stirrers', 'Main Campus', 8, 1, 1, NULL, '15.200', 'Estimated', 21, '2027-01-03', '2026-12-13 02:48:11', '2026-12-13 02:48:11'),
(269, 'Bread wrappers', 'Main Campus', 0, 0, 1, NULL, '0.000', 'Estimated', 21, '2027-01-03', '2026-12-13 02:48:11', '2026-12-13 02:48:11'),
(270, 'Snack wrappers', 'Main Campus', 168, 1, 1, NULL, '2066.400', 'Estimated', 21, '2027-01-03', '2026-12-13 02:48:11', '2026-12-13 02:48:11'),
(271, 'Coffee sachets', 'Main Campus', 21, 1, 1, NULL, '92.400', 'Estimated', 21, '2027-01-03', '2026-12-13 02:48:11', '2026-12-13 02:48:11'),
(272, 'Plastic lids', 'Main Campus', 154, 1, 1, NULL, '646.800', 'Estimated', 21, '2027-01-03', '2026-12-13 02:48:11', '2026-12-13 02:48:11'),
(273, 'Styrofoam boxes', 'Main Campus', 2, 1, 1, NULL, '19.000', 'Estimated', 21, '2027-01-03', '2026-12-13 02:48:11', '2026-12-13 02:48:11'),
(274, 'Plastic food containers', 'Main Campus', 35, 1, 1, NULL, '976.500', 'Estimated', 21, '2027-01-03', '2026-12-13 02:48:11', '2026-12-13 02:48:11'),
(275, 'Plastic plates', 'Main Campus', 125, 1, 1, NULL, '1050.000', 'Estimated', 21, '2027-01-03', '2026-12-13 02:48:11', '2026-12-13 02:48:11'),
(276, 'Plastic utensils', 'Main Campus', 217, 1, 1, NULL, '824.600', 'Estimated', 21, '2027-01-03', '2026-12-13 02:48:11', '2026-12-13 02:48:11'),
(277, 'Sando bags', 'Main Campus', 28, 1, 1, NULL, '228.760', 'Estimated', 21, '2027-01-03', '2026-12-13 02:48:11', '2026-12-13 02:48:11'),
(278, 'Plastic food bags', 'Main Campus', 3, 1, 1, NULL, '6.840', 'Estimated', 21, '2027-01-03', '2026-12-13 02:48:11', '2026-12-13 02:48:11'),
(279, 'Condiment sachets', 'Main Campus', 36, 1, 1, NULL, '28.800', 'Estimated', 21, '2027-01-03', '2026-12-13 02:48:11', '2026-12-13 02:48:11'),
(280, 'Plastic cling wraps', 'Main Campus', 0, 0, 1, NULL, '0.000', 'Estimated', 21, '2027-01-03', '2026-12-13 02:48:11', '2026-12-13 02:48:11'),
(281, 'Plastic water bottles', 'Tomas Oppus', 127, 1, 1, '19.800', '2514.600', 'Estimated', 22, '2026-05-06', '2026-05-05 16:00:00', '2026-05-05 16:00:00'),
(282, 'Plastic cups', 'Tomas Oppus', 181, 1, 1, '8.400', '1520.400', 'Estimated', 22, '2026-05-06', '2026-05-05 16:00:00', '2026-05-05 16:00:00'),
(283, 'Plastic straws', 'Tomas Oppus', 197, 1, 1, '0.600', '118.200', 'Estimated', 22, '2026-05-06', '2026-05-05 16:00:00', '2026-05-05 16:00:00'),
(284, 'Plastic stirrers', 'Tomas Oppus', 24, 1, 1, '1.900', '45.600', 'Estimated', 22, '2026-05-06', '2026-05-05 16:00:00', '2026-05-05 16:00:00'),
(285, 'Bread wrappers', 'Tomas Oppus', 0, 0, 1, '2.800', '0.000', 'Estimated', 22, '2026-05-06', '2026-05-05 16:00:00', '2026-05-05 16:00:00'),
(286, 'Snack wrappers', 'Tomas Oppus', 176, 1, 1, '12.300', '2164.800', 'Estimated', 22, '2026-05-06', '2026-05-05 16:00:00', '2026-05-05 16:00:00'),
(287, 'Coffee sachets', 'Tomas Oppus', 0, 0, 1, '4.400', '0.000', 'Estimated', 22, '2026-05-06', '2026-05-05 16:00:00', '2026-05-05 16:00:00'),
(288, 'Plastic lids', 'Tomas Oppus', 89, 1, 1, '4.200', '373.800', 'Estimated', 22, '2026-05-06', '2026-05-05 16:00:00', '2026-05-05 16:00:00'),
(289, 'Styrofoam boxes', 'Tomas Oppus', 20, 1, 1, '9.500', '190.000', 'Estimated', 22, '2026-05-06', '2026-05-05 16:00:00', '2026-05-05 16:00:00'),
(290, 'Plastic food containers', 'Tomas Oppus', 14, 1, 1, '27.900', '390.600', 'Estimated', 22, '2026-05-06', '2026-05-05 16:00:00', '2026-05-05 16:00:00'),
(291, 'Plastic plates', 'Tomas Oppus', 178, 1, 1, '8.400', '1495.200', 'Estimated', 22, '2026-05-06', '2026-05-05 16:00:00', '2026-05-05 16:00:00'),
(292, 'Plastic utensils', 'Tomas Oppus', 96, 1, 1, '3.800', '364.800', 'Estimated', 22, '2026-05-06', '2026-05-05 16:00:00', '2026-05-05 16:00:00'),
(293, 'Sando bags', 'Tomas Oppus', 0, 0, 1, '8.170', '0.000', 'Estimated', 22, '2026-05-06', '2026-05-05 16:00:00', '2026-05-05 16:00:00'),
(294, 'Plastic food bags', 'Tomas Oppus', 12, 1, 1, '2.280', '27.360', 'Estimated', 22, '2026-05-06', '2026-05-05 16:00:00', '2026-05-05 16:00:00'),
(295, 'Condiment sachets', 'Tomas Oppus', 16, 1, 1, '0.800', '12.800', 'Estimated', 22, '2026-05-06', '2026-05-05 16:00:00', '2026-05-05 16:00:00'),
(296, 'Plastic cling wraps', 'Tomas Oppus', 0, 0, 1, '0.800', '0.000', 'Estimated', 22, '2026-05-06', '2026-05-05 16:00:00', '2026-05-05 16:00:00'),
(297, 'Plastic water bottles', 'Tomas Oppus', 147, 1, 1, '19.800', '2910.600', 'Estimated', 23, '2026-05-30', '2026-05-29 16:00:00', '2026-05-29 16:00:00'),
(298, 'Plastic cups', 'Tomas Oppus', 119, 1, 1, '8.400', '999.600', 'Estimated', 23, '2026-05-30', '2026-05-29 16:00:00', '2026-05-29 16:00:00'),
(299, 'Plastic straws', 'Tomas Oppus', 142, 1, 1, '0.600', '85.200', 'Estimated', 23, '2026-05-30', '2026-05-29 16:00:00', '2026-05-29 16:00:00'),
(300, 'Plastic stirrers', 'Tomas Oppus', 16, 1, 1, '1.900', '30.400', 'Estimated', 23, '2026-05-30', '2026-05-29 16:00:00', '2026-05-29 16:00:00'),
(301, 'Bread wrappers', 'Tomas Oppus', 8, 1, 1, '2.800', '22.400', 'Estimated', 23, '2026-05-30', '2026-05-29 16:00:00', '2026-05-29 16:00:00'),
(302, 'Snack wrappers', 'Tomas Oppus', 155, 1, 1, '12.300', '1906.500', 'Estimated', 23, '2026-05-30', '2026-05-29 16:00:00', '2026-05-29 16:00:00'),
(303, 'Coffee sachets', 'Tomas Oppus', 20, 1, 1, '4.400', '88.000', 'Estimated', 23, '2026-05-30', '2026-05-29 16:00:00', '2026-05-29 16:00:00'),
(304, 'Plastic lids', 'Tomas Oppus', 159, 1, 1, '4.200', '667.800', 'Estimated', 23, '2026-05-30', '2026-05-29 16:00:00', '2026-05-29 16:00:00'),
(305, 'Styrofoam boxes', 'Tomas Oppus', 0, 0, 1, '9.500', '0.000', 'Estimated', 23, '2026-05-30', '2026-05-29 16:00:00', '2026-05-29 16:00:00'),
(306, 'Plastic food containers', 'Tomas Oppus', 0, 0, 1, '27.900', '0.000', 'Estimated', 23, '2026-05-30', '2026-05-29 16:00:00', '2026-05-29 16:00:00'),
(307, 'Plastic plates', 'Tomas Oppus', 125, 1, 1, '8.400', '1050.000', 'Estimated', 23, '2026-05-30', '2026-05-29 16:00:00', '2026-05-29 16:00:00'),
(308, 'Plastic utensils', 'Tomas Oppus', 85, 1, 1, '3.800', '323.000', 'Estimated', 23, '2026-05-30', '2026-05-29 16:00:00', '2026-05-29 16:00:00'),
(309, 'Sando bags', 'Tomas Oppus', 0, 0, 1, '8.170', '0.000', 'Estimated', 23, '2026-05-30', '2026-05-29 16:00:00', '2026-05-29 16:00:00'),
(310, 'Plastic food bags', 'Tomas Oppus', 21, 1, 1, '2.280', '47.880', 'Estimated', 23, '2026-05-30', '2026-05-29 16:00:00', '2026-05-29 16:00:00'),
(311, 'Condiment sachets', 'Tomas Oppus', 23, 1, 1, '0.800', '18.400', 'Estimated', 23, '2026-05-30', '2026-05-29 16:00:00', '2026-05-29 16:00:00'),
(312, 'Plastic cling wraps', 'Tomas Oppus', 0, 0, 1, '0.800', '0.000', 'Estimated', 23, '2026-05-30', '2026-05-29 16:00:00', '2026-05-29 16:00:00'),
(313, 'Plastic water bottles', 'Tomas Oppus', 84, 1, 1, '19.800', '1663.200', 'Estimated', 24, '2026-06-24', '2026-06-23 16:00:00', '2026-06-23 16:00:00'),
(314, 'Plastic cups', 'Tomas Oppus', 144, 1, 1, '8.400', '1209.600', 'Estimated', 24, '2026-06-24', '2026-06-23 16:00:00', '2026-06-23 16:00:00'),
(315, 'Plastic straws', 'Tomas Oppus', 96, 1, 1, '0.600', '57.600', 'Estimated', 24, '2026-06-24', '2026-06-23 16:00:00', '2026-06-23 16:00:00'),
(316, 'Plastic stirrers', 'Tomas Oppus', 0, 0, 1, '1.900', '0.000', 'Estimated', 24, '2026-06-24', '2026-06-23 16:00:00', '2026-06-23 16:00:00'),
(317, 'Bread wrappers', 'Tomas Oppus', 6, 1, 1, '2.800', '16.800', 'Estimated', 24, '2026-06-24', '2026-06-23 16:00:00', '2026-06-23 16:00:00'),
(318, 'Snack wrappers', 'Tomas Oppus', 53, 1, 1, '12.300', '651.900', 'Estimated', 24, '2026-06-24', '2026-06-23 16:00:00', '2026-06-23 16:00:00'),
(319, 'Coffee sachets', 'Tomas Oppus', 9, 1, 1, '4.400', '39.600', 'Estimated', 24, '2026-06-24', '2026-06-23 16:00:00', '2026-06-23 16:00:00'),
(320, 'Plastic lids', 'Tomas Oppus', 65, 1, 1, '4.200', '273.000', 'Estimated', 24, '2026-06-24', '2026-06-23 16:00:00', '2026-06-23 16:00:00'),
(321, 'Styrofoam boxes', 'Tomas Oppus', 0, 0, 1, '9.500', '0.000', 'Estimated', 24, '2026-06-24', '2026-06-23 16:00:00', '2026-06-23 16:00:00'),
(322, 'Plastic food containers', 'Tomas Oppus', 0, 0, 1, '27.900', '0.000', 'Estimated', 24, '2026-06-24', '2026-06-23 16:00:00', '2026-06-23 16:00:00'),
(323, 'Plastic plates', 'Tomas Oppus', 72, 1, 1, '8.400', '604.800', 'Estimated', 24, '2026-06-24', '2026-06-23 16:00:00', '2026-06-23 16:00:00'),
(324, 'Plastic utensils', 'Tomas Oppus', 51, 1, 1, '3.800', '193.800', 'Estimated', 24, '2026-06-24', '2026-06-23 16:00:00', '2026-06-23 16:00:00'),
(325, 'Sando bags', 'Tomas Oppus', 23, 1, 1, '8.170', '187.910', 'Estimated', 24, '2026-06-24', '2026-06-23 16:00:00', '2026-06-23 16:00:00'),
(326, 'Plastic food bags', 'Tomas Oppus', 0, 0, 1, '2.280', '0.000', 'Estimated', 24, '2026-06-24', '2026-06-23 16:00:00', '2026-06-23 16:00:00'),
(327, 'Condiment sachets', 'Tomas Oppus', 0, 0, 1, '0.800', '0.000', 'Estimated', 24, '2026-06-24', '2026-06-23 16:00:00', '2026-06-23 16:00:00'),
(328, 'Plastic cling wraps', 'Tomas Oppus', 0, 0, 1, '0.800', '0.000', 'Estimated', 24, '2026-06-24', '2026-06-23 16:00:00', '2026-06-23 16:00:00'),
(329, 'Plastic water bottles', 'Tomas Oppus', 59, 1, 1, '19.800', '1168.200', 'Estimated', 25, '2026-07-19', '2026-07-18 16:00:00', '2026-07-18 16:00:00'),
(330, 'Plastic cups', 'Tomas Oppus', 72, 1, 1, '8.400', '604.800', 'Estimated', 25, '2026-07-19', '2026-07-18 16:00:00', '2026-07-18 16:00:00'),
(331, 'Plastic straws', 'Tomas Oppus', 103, 1, 1, '0.600', '61.800', 'Estimated', 25, '2026-07-19', '2026-07-18 16:00:00', '2026-07-18 16:00:00'),
(332, 'Plastic stirrers', 'Tomas Oppus', 18, 1, 1, '1.900', '34.200', 'Estimated', 25, '2026-07-19', '2026-07-18 16:00:00', '2026-07-18 16:00:00'),
(333, 'Bread wrappers', 'Tomas Oppus', 0, 0, 1, '2.800', '0.000', 'Estimated', 25, '2026-07-19', '2026-07-18 16:00:00', '2026-07-18 16:00:00'),
(334, 'Snack wrappers', 'Tomas Oppus', 86, 1, 1, '12.300', '1057.800', 'Estimated', 25, '2026-07-19', '2026-07-18 16:00:00', '2026-07-18 16:00:00'),
(335, 'Coffee sachets', 'Tomas Oppus', 0, 0, 1, '4.400', '0.000', 'Estimated', 25, '2026-07-19', '2026-07-18 16:00:00', '2026-07-18 16:00:00'),
(336, 'Plastic lids', 'Tomas Oppus', 89, 1, 1, '4.200', '373.800', 'Estimated', 25, '2026-07-19', '2026-07-18 16:00:00', '2026-07-18 16:00:00'),
(337, 'Styrofoam boxes', 'Tomas Oppus', 16, 1, 1, '9.500', '152.000', 'Estimated', 25, '2026-07-19', '2026-07-18 16:00:00', '2026-07-18 16:00:00'),
(338, 'Plastic food containers', 'Tomas Oppus', 7, 1, 1, '27.900', '195.300', 'Estimated', 25, '2026-07-19', '2026-07-18 16:00:00', '2026-07-18 16:00:00'),
(339, 'Plastic plates', 'Tomas Oppus', 71, 1, 1, '8.400', '596.400', 'Estimated', 25, '2026-07-19', '2026-07-18 16:00:00', '2026-07-18 16:00:00'),
(340, 'Plastic utensils', 'Tomas Oppus', 44, 1, 1, '3.800', '167.200', 'Estimated', 25, '2026-07-19', '2026-07-18 16:00:00', '2026-07-18 16:00:00'),
(341, 'Sando bags', 'Tomas Oppus', 9, 1, 1, '8.170', '73.530', 'Estimated', 25, '2026-07-19', '2026-07-18 16:00:00', '2026-07-18 16:00:00'),
(342, 'Plastic food bags', 'Tomas Oppus', 19, 1, 1, '2.280', '43.320', 'Estimated', 25, '2026-07-19', '2026-07-18 16:00:00', '2026-07-18 16:00:00'),
(343, 'Condiment sachets', 'Tomas Oppus', 18, 1, 1, '0.800', '14.400', 'Estimated', 25, '2026-07-19', '2026-07-18 16:00:00', '2026-07-18 16:00:00'),
(344, 'Plastic cling wraps', 'Tomas Oppus', 17, 1, 1, '0.800', '13.600', 'Estimated', 25, '2026-07-19', '2026-07-18 16:00:00', '2026-07-18 16:00:00'),
(345, 'Plastic water bottles', 'Tomas Oppus', 113, 1, 1, '19.800', '2237.400', 'Estimated', 26, '2026-08-22', '2026-08-21 16:00:00', '2026-08-21 16:00:00'),
(346, 'Plastic cups', 'Tomas Oppus', 77, 1, 1, '8.400', '646.800', 'Estimated', 26, '2026-08-22', '2026-08-21 16:00:00', '2026-08-21 16:00:00'),
(347, 'Plastic straws', 'Tomas Oppus', 163, 1, 1, '0.600', '97.800', 'Estimated', 26, '2026-08-22', '2026-08-21 16:00:00', '2026-08-21 16:00:00'),
(348, 'Plastic stirrers', 'Tomas Oppus', 0, 0, 1, '1.900', '0.000', 'Estimated', 26, '2026-08-22', '2026-08-21 16:00:00', '2026-08-21 16:00:00'),
(349, 'Bread wrappers', 'Tomas Oppus', 0, 0, 1, '2.800', '0.000', 'Estimated', 26, '2026-08-22', '2026-08-21 16:00:00', '2026-08-21 16:00:00'),
(350, 'Snack wrappers', 'Tomas Oppus', 157, 1, 1, '12.300', '1931.100', 'Estimated', 26, '2026-08-22', '2026-08-21 16:00:00', '2026-08-21 16:00:00'),
(351, 'Coffee sachets', 'Tomas Oppus', 27, 1, 1, '4.400', '118.800', 'Estimated', 26, '2026-08-22', '2026-08-21 16:00:00', '2026-08-21 16:00:00'),
(352, 'Plastic lids', 'Tomas Oppus', 75, 1, 1, '4.200', '315.000', 'Estimated', 26, '2026-08-22', '2026-08-21 16:00:00', '2026-08-21 16:00:00'),
(353, 'Styrofoam boxes', 'Tomas Oppus', 0, 0, 1, '9.500', '0.000', 'Estimated', 26, '2026-08-22', '2026-08-21 16:00:00', '2026-08-21 16:00:00'),
(354, 'Plastic food containers', 'Tomas Oppus', 0, 0, 1, '27.900', '0.000', 'Estimated', 26, '2026-08-22', '2026-08-21 16:00:00', '2026-08-21 16:00:00'),
(355, 'Plastic plates', 'Tomas Oppus', 177, 1, 1, '8.400', '1486.800', 'Estimated', 26, '2026-08-22', '2026-08-21 16:00:00', '2026-08-21 16:00:00'),
(356, 'Plastic utensils', 'Tomas Oppus', 198, 1, 1, '3.800', '752.400', 'Estimated', 26, '2026-08-22', '2026-08-21 16:00:00', '2026-08-21 16:00:00'),
(357, 'Sando bags', 'Tomas Oppus', 0, 0, 1, '8.170', '0.000', 'Estimated', 26, '2026-08-22', '2026-08-21 16:00:00', '2026-08-21 16:00:00'),
(358, 'Plastic food bags', 'Tomas Oppus', 0, 0, 1, '2.280', '0.000', 'Estimated', 26, '2026-08-22', '2026-08-21 16:00:00', '2026-08-21 16:00:00'),
(359, 'Condiment sachets', 'Tomas Oppus', 12, 1, 1, '0.800', '9.600', 'Estimated', 26, '2026-08-22', '2026-08-21 16:00:00', '2026-08-21 16:00:00'),
(360, 'Plastic cling wraps', 'Tomas Oppus', 23, 1, 1, '0.800', '18.400', 'Estimated', 26, '2026-08-22', '2026-08-21 16:00:00', '2026-08-21 16:00:00'),
(361, 'Plastic water bottles', 'Tomas Oppus', 115, 1, 1, '19.800', '2277.000', 'Estimated', 27, '2026-09-18', '2026-09-17 16:00:00', '2026-09-17 16:00:00'),
(362, 'Plastic cups', 'Tomas Oppus', 107, 1, 1, '8.400', '898.800', 'Estimated', 27, '2026-09-18', '2026-09-17 16:00:00', '2026-09-17 16:00:00'),
(363, 'Plastic straws', 'Tomas Oppus', 120, 1, 1, '0.600', '72.000', 'Estimated', 27, '2026-09-18', '2026-09-17 16:00:00', '2026-09-17 16:00:00'),
(364, 'Plastic stirrers', 'Tomas Oppus', 0, 0, 1, '1.900', '0.000', 'Estimated', 27, '2026-09-18', '2026-09-17 16:00:00', '2026-09-17 16:00:00'),
(365, 'Bread wrappers', 'Tomas Oppus', 3, 1, 1, '2.800', '8.400', 'Estimated', 27, '2026-09-18', '2026-09-17 16:00:00', '2026-09-17 16:00:00'),
(366, 'Snack wrappers', 'Tomas Oppus', 100, 1, 1, '12.300', '1230.000', 'Estimated', 27, '2026-09-18', '2026-09-17 16:00:00', '2026-09-17 16:00:00'),
(367, 'Coffee sachets', 'Tomas Oppus', 18, 1, 1, '4.400', '79.200', 'Estimated', 27, '2026-09-18', '2026-09-17 16:00:00', '2026-09-17 16:00:00'),
(368, 'Plastic lids', 'Tomas Oppus', 71, 1, 1, '4.200', '298.200', 'Estimated', 27, '2026-09-18', '2026-09-17 16:00:00', '2026-09-17 16:00:00'),
(369, 'Styrofoam boxes', 'Tomas Oppus', 0, 0, 1, '9.500', '0.000', 'Estimated', 27, '2026-09-18', '2026-09-17 16:00:00', '2026-09-17 16:00:00'),
(370, 'Plastic food containers', 'Tomas Oppus', 26, 1, 1, '27.900', '725.400', 'Estimated', 27, '2026-09-18', '2026-09-17 16:00:00', '2026-09-17 16:00:00'),
(371, 'Plastic plates', 'Tomas Oppus', 82, 1, 1, '8.400', '688.800', 'Estimated', 27, '2026-09-18', '2026-09-17 16:00:00', '2026-09-17 16:00:00'),
(372, 'Plastic utensils', 'Tomas Oppus', 126, 1, 1, '3.800', '478.800', 'Estimated', 27, '2026-09-18', '2026-09-17 16:00:00', '2026-09-17 16:00:00'),
(373, 'Sando bags', 'Tomas Oppus', 0, 0, 1, '8.170', '0.000', 'Estimated', 27, '2026-09-18', '2026-09-17 16:00:00', '2026-09-17 16:00:00'),
(374, 'Plastic food bags', 'Tomas Oppus', 25, 1, 1, '2.280', '57.000', 'Estimated', 27, '2026-09-18', '2026-09-17 16:00:00', '2026-09-17 16:00:00'),
(375, 'Condiment sachets', 'Tomas Oppus', 25, 1, 1, '0.800', '20.000', 'Estimated', 27, '2026-09-18', '2026-09-17 16:00:00', '2026-09-17 16:00:00'),
(376, 'Plastic cling wraps', 'Tomas Oppus', 0, 0, 1, '0.800', '0.000', 'Estimated', 27, '2026-09-18', '2026-09-17 16:00:00', '2026-09-17 16:00:00'),
(377, 'Plastic water bottles', 'Tomas Oppus', 113, 1, 1, '19.800', '2237.400', 'Estimated', 28, '2026-10-21', '2026-10-20 16:00:00', '2026-10-20 16:00:00'),
(378, 'Plastic cups', 'Tomas Oppus', 107, 1, 1, '8.400', '898.800', 'Estimated', 28, '2026-10-21', '2026-10-20 16:00:00', '2026-10-20 16:00:00'),
(379, 'Plastic straws', 'Tomas Oppus', 107, 1, 1, '0.600', '64.200', 'Estimated', 28, '2026-10-21', '2026-10-20 16:00:00', '2026-10-20 16:00:00'),
(380, 'Plastic stirrers', 'Tomas Oppus', 4, 1, 1, '1.900', '7.600', 'Estimated', 28, '2026-10-21', '2026-10-20 16:00:00', '2026-10-20 16:00:00'),
(381, 'Bread wrappers', 'Tomas Oppus', 4, 1, 1, '2.800', '11.200', 'Estimated', 28, '2026-10-21', '2026-10-20 16:00:00', '2026-10-20 16:00:00'),
(382, 'Snack wrappers', 'Tomas Oppus', 126, 1, 1, '12.300', '1549.800', 'Estimated', 28, '2026-10-21', '2026-10-20 16:00:00', '2026-10-20 16:00:00'),
(383, 'Coffee sachets', 'Tomas Oppus', 0, 0, 1, '4.400', '0.000', 'Estimated', 28, '2026-10-21', '2026-10-20 16:00:00', '2026-10-20 16:00:00'),
(384, 'Plastic lids', 'Tomas Oppus', 117, 1, 1, '4.200', '491.400', 'Estimated', 28, '2026-10-21', '2026-10-20 16:00:00', '2026-10-20 16:00:00'),
(385, 'Styrofoam boxes', 'Tomas Oppus', 18, 1, 1, '9.500', '171.000', 'Estimated', 28, '2026-10-21', '2026-10-20 16:00:00', '2026-10-20 16:00:00'),
(386, 'Plastic food containers', 'Tomas Oppus', 0, 0, 1, '27.900', '0.000', 'Estimated', 28, '2026-10-21', '2026-10-20 16:00:00', '2026-10-20 16:00:00'),
(387, 'Plastic plates', 'Tomas Oppus', 62, 1, 1, '8.400', '520.800', 'Estimated', 28, '2026-10-21', '2026-10-20 16:00:00', '2026-10-20 16:00:00'),
(388, 'Plastic utensils', 'Tomas Oppus', 62, 1, 1, '3.800', '235.600', 'Estimated', 28, '2026-10-21', '2026-10-20 16:00:00', '2026-10-20 16:00:00'),
(389, 'Sando bags', 'Tomas Oppus', 0, 0, 1, '8.170', '0.000', 'Estimated', 28, '2026-10-21', '2026-10-20 16:00:00', '2026-10-20 16:00:00'),
(390, 'Plastic food bags', 'Tomas Oppus', 0, 0, 1, '2.280', '0.000', 'Estimated', 28, '2026-10-21', '2026-10-20 16:00:00', '2026-10-20 16:00:00'),
(391, 'Condiment sachets', 'Tomas Oppus', 0, 0, 1, '0.800', '0.000', 'Estimated', 28, '2026-10-21', '2026-10-20 16:00:00', '2026-10-20 16:00:00'),
(392, 'Plastic cling wraps', 'Tomas Oppus', 16, 1, 1, '0.800', '12.800', 'Estimated', 28, '2026-10-21', '2026-10-20 16:00:00', '2026-10-20 16:00:00'),
(393, 'Plastic water bottles', 'Tomas Oppus', 83, 1, 1, '19.800', '1643.400', 'Estimated', 29, '2026-11-18', '2026-11-17 16:00:00', '2026-11-17 16:00:00'),
(394, 'Plastic cups', 'Tomas Oppus', 125, 1, 1, '8.400', '1050.000', 'Estimated', 29, '2026-11-18', '2026-11-17 16:00:00', '2026-11-17 16:00:00'),
(395, 'Plastic straws', 'Tomas Oppus', 92, 1, 1, '0.600', '55.200', 'Estimated', 29, '2026-11-18', '2026-11-17 16:00:00', '2026-11-17 16:00:00'),
(396, 'Plastic stirrers', 'Tomas Oppus', 0, 0, 1, '1.900', '0.000', 'Estimated', 29, '2026-11-18', '2026-11-17 16:00:00', '2026-11-17 16:00:00'),
(397, 'Bread wrappers', 'Tomas Oppus', 0, 0, 1, '2.800', '0.000', 'Estimated', 29, '2026-11-18', '2026-11-17 16:00:00', '2026-11-17 16:00:00'),
(398, 'Snack wrappers', 'Tomas Oppus', 128, 1, 1, '12.300', '1574.400', 'Estimated', 29, '2026-11-18', '2026-11-17 16:00:00', '2026-11-17 16:00:00'),
(399, 'Coffee sachets', 'Tomas Oppus', 15, 1, 1, '4.400', '66.000', 'Estimated', 29, '2026-11-18', '2026-11-17 16:00:00', '2026-11-17 16:00:00'),
(400, 'Plastic lids', 'Tomas Oppus', 50, 1, 1, '4.200', '210.000', 'Estimated', 29, '2026-11-18', '2026-11-17 16:00:00', '2026-11-17 16:00:00'),
(401, 'Styrofoam boxes', 'Tomas Oppus', 0, 0, 1, '9.500', '0.000', 'Estimated', 29, '2026-11-18', '2026-11-17 16:00:00', '2026-11-17 16:00:00'),
(402, 'Plastic food containers', 'Tomas Oppus', 0, 0, 1, '27.900', '0.000', 'Estimated', 29, '2026-11-18', '2026-11-17 16:00:00', '2026-11-17 16:00:00'),
(403, 'Plastic plates', 'Tomas Oppus', 126, 1, 1, '8.400', '1058.400', 'Estimated', 29, '2026-11-18', '2026-11-17 16:00:00', '2026-11-17 16:00:00'),
(404, 'Plastic utensils', 'Tomas Oppus', 81, 1, 1, '3.800', '307.800', 'Estimated', 29, '2026-11-18', '2026-11-17 16:00:00', '2026-11-17 16:00:00'),
(405, 'Sando bags', 'Tomas Oppus', 0, 0, 1, '8.170', '0.000', 'Estimated', 29, '2026-11-18', '2026-11-17 16:00:00', '2026-11-17 16:00:00'),
(406, 'Plastic food bags', 'Tomas Oppus', 0, 0, 1, '2.280', '0.000', 'Estimated', 29, '2026-11-18', '2026-11-17 16:00:00', '2026-11-17 16:00:00'),
(407, 'Condiment sachets', 'Tomas Oppus', 17, 1, 1, '0.800', '13.600', 'Estimated', 29, '2026-11-18', '2026-11-17 16:00:00', '2026-11-17 16:00:00'),
(408, 'Plastic cling wraps', 'Tomas Oppus', 8, 1, 1, '0.800', '6.400', 'Estimated', 29, '2026-11-18', '2026-11-17 16:00:00', '2026-11-17 16:00:00'),
(409, 'Plastic water bottles', 'Tomas Oppus', 55, 1, 1, NULL, '1089.000', 'Estimated', 30, '2026-12-07', '2026-12-06 16:00:00', '2026-12-06 16:00:00'),
(410, 'Plastic cups', 'Tomas Oppus', 93, 1, 1, NULL, '781.200', 'Estimated', 30, '2026-12-07', '2026-12-06 16:00:00', '2026-12-06 16:00:00'),
(411, 'Plastic straws', 'Tomas Oppus', 40, 1, 1, NULL, '24.000', 'Estimated', 30, '2026-12-07', '2026-12-06 16:00:00', '2026-12-06 16:00:00'),
(412, 'Plastic stirrers', 'Tomas Oppus', 0, 0, 1, NULL, '0.000', 'Estimated', 30, '2026-12-07', '2026-12-06 16:00:00', '2026-12-06 16:00:00'),
(413, 'Bread wrappers', 'Tomas Oppus', 0, 0, 1, NULL, '0.000', 'Estimated', 30, '2026-12-07', '2026-12-06 16:00:00', '2026-12-06 16:00:00'),
(414, 'Snack wrappers', 'Tomas Oppus', 82, 1, 1, NULL, '1008.600', 'Estimated', 30, '2026-12-07', '2026-12-06 16:00:00', '2026-12-06 16:00:00'),
(415, 'Coffee sachets', 'Tomas Oppus', 0, 0, 1, NULL, '0.000', 'Estimated', 30, '2026-12-07', '2026-12-06 16:00:00', '2026-12-06 16:00:00'),
(416, 'Plastic lids', 'Tomas Oppus', 50, 1, 1, NULL, '210.000', 'Estimated', 30, '2026-12-07', '2026-12-06 16:00:00', '2026-12-06 16:00:00'),
(417, 'Styrofoam boxes', 'Tomas Oppus', 0, 0, 1, NULL, '0.000', 'Estimated', 30, '2026-12-07', '2026-12-06 16:00:00', '2026-12-06 16:00:00'),
(418, 'Plastic food containers', 'Tomas Oppus', 2, 1, 1, NULL, '55.800', 'Estimated', 30, '2026-12-07', '2026-12-06 16:00:00', '2026-12-06 16:00:00'),
(419, 'Plastic plates', 'Tomas Oppus', 72, 1, 1, NULL, '604.800', 'Estimated', 30, '2026-12-07', '2026-12-06 16:00:00', '2026-12-06 16:00:00'),
(420, 'Plastic utensils', 'Tomas Oppus', 60, 1, 1, NULL, '228.000', 'Estimated', 30, '2026-12-07', '2026-12-06 16:00:00', '2026-12-06 16:00:00'),
(421, 'Sando bags', 'Tomas Oppus', 2, 1, 1, NULL, '16.340', 'Estimated', 30, '2026-12-07', '2026-12-06 16:00:00', '2026-12-06 16:00:00'),
(422, 'Plastic food bags', 'Tomas Oppus', 0, 0, 1, NULL, '0.000', 'Estimated', 30, '2026-12-07', '2026-12-06 16:00:00', '2026-12-06 16:00:00'),
(423, 'Condiment sachets', 'Tomas Oppus', 0, 0, 1, NULL, '0.000', 'Estimated', 30, '2026-12-07', '2026-12-06 16:00:00', '2026-12-06 16:00:00'),
(424, 'Plastic cling wraps', 'Tomas Oppus', 10, 1, 1, NULL, '8.000', 'Estimated', 30, '2026-12-07', '2026-12-06 16:00:00', '2026-12-06 16:00:00'),
(425, 'Plastic water bottles', 'Tomas Oppus', 44, 1, 1, NULL, '871.200', 'Estimated', 31, '2027-01-06', '2026-12-13 02:48:11', '2026-12-13 02:48:11'),
(426, 'Plastic cups', 'Tomas Oppus', 102, 1, 1, NULL, '856.800', 'Estimated', 31, '2027-01-06', '2026-12-13 02:48:11', '2026-12-13 02:48:11'),
(427, 'Plastic straws', 'Tomas Oppus', 67, 1, 1, NULL, '40.200', 'Estimated', 31, '2027-01-06', '2026-12-13 02:48:11', '2026-12-13 02:48:11'),
(428, 'Plastic stirrers', 'Tomas Oppus', 14, 1, 1, NULL, '26.600', 'Estimated', 31, '2027-01-06', '2026-12-13 02:48:11', '2026-12-13 02:48:11'),
(429, 'Bread wrappers', 'Tomas Oppus', 7, 1, 1, NULL, '19.600', 'Estimated', 31, '2027-01-06', '2026-12-13 02:48:11', '2026-12-13 02:48:11'),
(430, 'Snack wrappers', 'Tomas Oppus', 111, 1, 1, NULL, '1365.300', 'Estimated', 31, '2027-01-06', '2026-12-13 02:48:11', '2026-12-13 02:48:11'),
(431, 'Coffee sachets', 'Tomas Oppus', 10, 1, 1, NULL, '44.000', 'Estimated', 31, '2027-01-06', '2026-12-13 02:48:11', '2026-12-13 02:48:11'),
(432, 'Plastic lids', 'Tomas Oppus', 74, 1, 1, NULL, '310.800', 'Estimated', 31, '2027-01-06', '2026-12-13 02:48:11', '2026-12-13 02:48:11'),
(433, 'Styrofoam boxes', 'Tomas Oppus', 5, 1, 1, NULL, '47.500', 'Estimated', 31, '2027-01-06', '2026-12-13 02:48:11', '2026-12-13 02:48:11'),
(434, 'Plastic food containers', 'Tomas Oppus', 2, 1, 1, NULL, '55.800', 'Estimated', 31, '2027-01-06', '2026-12-13 02:48:11', '2026-12-13 02:48:11'),
(435, 'Plastic plates', 'Tomas Oppus', 76, 1, 1, NULL, '638.400', 'Estimated', 31, '2027-01-06', '2026-12-13 02:48:11', '2026-12-13 02:48:11'),
(436, 'Plastic utensils', 'Tomas Oppus', 102, 1, 1, NULL, '387.600', 'Estimated', 31, '2027-01-06', '2026-12-13 02:48:11', '2026-12-13 02:48:11'),
(437, 'Sando bags', 'Tomas Oppus', 9, 1, 1, NULL, '73.530', 'Estimated', 31, '2027-01-06', '2026-12-13 02:48:11', '2026-12-13 02:48:11'),
(438, 'Plastic food bags', 'Tomas Oppus', 0, 0, 1, NULL, '0.000', 'Estimated', 31, '2027-01-06', '2026-12-13 02:48:11', '2026-12-13 02:48:11'),
(439, 'Condiment sachets', 'Tomas Oppus', 0, 0, 1, NULL, '0.000', 'Estimated', 31, '2027-01-06', '2026-12-13 02:48:11', '2026-12-13 02:48:11'),
(440, 'Plastic cling wraps', 'Tomas Oppus', 15, 1, 1, NULL, '12.000', 'Estimated', 31, '2027-01-06', '2026-12-13 02:48:11', '2026-12-13 02:48:11'),
(441, 'Plastic water bottles', 'Bontoc', 58, 1, 1, '19.800', '1148.400', 'Estimated', 32, '2026-05-04', '2026-05-03 16:00:00', '2026-05-03 16:00:00'),
(442, 'Plastic cups', 'Bontoc', 84, 1, 1, '8.400', '705.600', 'Estimated', 32, '2026-05-04', '2026-05-03 16:00:00', '2026-05-03 16:00:00'),
(443, 'Plastic straws', 'Bontoc', 102, 1, 1, '0.600', '61.200', 'Estimated', 32, '2026-05-04', '2026-05-03 16:00:00', '2026-05-03 16:00:00'),
(444, 'Plastic stirrers', 'Bontoc', 18, 1, 1, '1.900', '34.200', 'Estimated', 32, '2026-05-04', '2026-05-03 16:00:00', '2026-05-03 16:00:00'),
(445, 'Bread wrappers', 'Bontoc', 6, 1, 1, '2.800', '16.800', 'Estimated', 32, '2026-05-04', '2026-05-03 16:00:00', '2026-05-03 16:00:00'),
(446, 'Snack wrappers', 'Bontoc', 67, 1, 1, '12.300', '824.100', 'Estimated', 32, '2026-05-04', '2026-05-03 16:00:00', '2026-05-03 16:00:00'),
(447, 'Coffee sachets', 'Bontoc', 0, 0, 1, '4.400', '0.000', 'Estimated', 32, '2026-05-04', '2026-05-03 16:00:00', '2026-05-03 16:00:00'),
(448, 'Plastic lids', 'Bontoc', 65, 1, 1, '4.200', '273.000', 'Estimated', 32, '2026-05-04', '2026-05-03 16:00:00', '2026-05-03 16:00:00'),
(449, 'Styrofoam boxes', 'Bontoc', 22, 1, 1, '9.500', '209.000', 'Estimated', 32, '2026-05-04', '2026-05-03 16:00:00', '2026-05-03 16:00:00'),
(450, 'Plastic food containers', 'Bontoc', 9, 1, 1, '27.900', '251.100', 'Estimated', 32, '2026-05-04', '2026-05-03 16:00:00', '2026-05-03 16:00:00'),
(451, 'Plastic plates', 'Bontoc', 115, 1, 1, '8.400', '966.000', 'Estimated', 32, '2026-05-04', '2026-05-03 16:00:00', '2026-05-03 16:00:00'),
(452, 'Plastic utensils', 'Bontoc', 126, 1, 1, '3.800', '478.800', 'Estimated', 32, '2026-05-04', '2026-05-03 16:00:00', '2026-05-03 16:00:00'),
(453, 'Sando bags', 'Bontoc', 2, 1, 1, '8.170', '16.340', 'Estimated', 32, '2026-05-04', '2026-05-03 16:00:00', '2026-05-03 16:00:00'),
(454, 'Plastic food bags', 'Bontoc', 14, 1, 1, '2.280', '31.920', 'Estimated', 32, '2026-05-04', '2026-05-03 16:00:00', '2026-05-03 16:00:00'),
(455, 'Condiment sachets', 'Bontoc', 0, 0, 1, '0.800', '0.000', 'Estimated', 32, '2026-05-04', '2026-05-03 16:00:00', '2026-05-03 16:00:00'),
(456, 'Plastic cling wraps', 'Bontoc', 16, 1, 1, '0.800', '12.800', 'Estimated', 32, '2026-05-04', '2026-05-03 16:00:00', '2026-05-03 16:00:00'),
(457, 'Plastic water bottles', 'Bontoc', 70, 1, 1, '19.800', '1386.000', 'Estimated', 33, '2026-06-03', '2026-06-02 16:00:00', '2026-06-02 16:00:00'),
(458, 'Plastic cups', 'Bontoc', 64, 1, 1, '8.400', '537.600', 'Estimated', 33, '2026-06-03', '2026-06-02 16:00:00', '2026-06-02 16:00:00'),
(459, 'Plastic straws', 'Bontoc', 57, 1, 1, '0.600', '34.200', 'Estimated', 33, '2026-06-03', '2026-06-02 16:00:00', '2026-06-02 16:00:00'),
(460, 'Plastic stirrers', 'Bontoc', 7, 1, 1, '1.900', '13.300', 'Estimated', 33, '2026-06-03', '2026-06-02 16:00:00', '2026-06-02 16:00:00'),
(461, 'Bread wrappers', 'Bontoc', 15, 1, 1, '2.800', '42.000', 'Estimated', 33, '2026-06-03', '2026-06-02 16:00:00', '2026-06-02 16:00:00'),
(462, 'Snack wrappers', 'Bontoc', 45, 1, 1, '12.300', '553.500', 'Estimated', 33, '2026-06-03', '2026-06-02 16:00:00', '2026-06-02 16:00:00'),
(463, 'Coffee sachets', 'Bontoc', 0, 0, 1, '4.400', '0.000', 'Estimated', 33, '2026-06-03', '2026-06-02 16:00:00', '2026-06-02 16:00:00'),
(464, 'Plastic lids', 'Bontoc', 93, 1, 1, '4.200', '390.600', 'Estimated', 33, '2026-06-03', '2026-06-02 16:00:00', '2026-06-02 16:00:00'),
(465, 'Styrofoam boxes', 'Bontoc', 7, 1, 1, '9.500', '66.500', 'Estimated', 33, '2026-06-03', '2026-06-02 16:00:00', '2026-06-02 16:00:00'),
(466, 'Plastic food containers', 'Bontoc', 0, 0, 1, '27.900', '0.000', 'Estimated', 33, '2026-06-03', '2026-06-02 16:00:00', '2026-06-02 16:00:00'),
(467, 'Plastic plates', 'Bontoc', 60, 1, 1, '8.400', '504.000', 'Estimated', 33, '2026-06-03', '2026-06-02 16:00:00', '2026-06-02 16:00:00'),
(468, 'Plastic utensils', 'Bontoc', 106, 1, 1, '3.800', '402.800', 'Estimated', 33, '2026-06-03', '2026-06-02 16:00:00', '2026-06-02 16:00:00'),
(469, 'Sando bags', 'Bontoc', 0, 0, 1, '8.170', '0.000', 'Estimated', 33, '2026-06-03', '2026-06-02 16:00:00', '2026-06-02 16:00:00'),
(470, 'Plastic food bags', 'Bontoc', 0, 0, 1, '2.280', '0.000', 'Estimated', 33, '2026-06-03', '2026-06-02 16:00:00', '2026-06-02 16:00:00'),
(471, 'Condiment sachets', 'Bontoc', 5, 1, 1, '0.800', '4.000', 'Estimated', 33, '2026-06-03', '2026-06-02 16:00:00', '2026-06-02 16:00:00'),
(472, 'Plastic cling wraps', 'Bontoc', 17, 1, 1, '0.800', '13.600', 'Estimated', 33, '2026-06-03', '2026-06-02 16:00:00', '2026-06-02 16:00:00'),
(473, 'Plastic water bottles', 'Bontoc', 60, 1, 1, '19.800', '1188.000', 'Estimated', 34, '2026-06-25', '2026-06-24 16:00:00', '2026-06-24 16:00:00'),
(474, 'Plastic cups', 'Bontoc', 66, 1, 1, '8.400', '554.400', 'Estimated', 34, '2026-06-25', '2026-06-24 16:00:00', '2026-06-24 16:00:00'),
(475, 'Plastic straws', 'Bontoc', 120, 1, 1, '0.600', '72.000', 'Estimated', 34, '2026-06-25', '2026-06-24 16:00:00', '2026-06-24 16:00:00'),
(476, 'Plastic stirrers', 'Bontoc', 12, 1, 1, '1.900', '22.800', 'Estimated', 34, '2026-06-25', '2026-06-24 16:00:00', '2026-06-24 16:00:00'),
(477, 'Bread wrappers', 'Bontoc', 0, 0, 1, '2.800', '0.000', 'Estimated', 34, '2026-06-25', '2026-06-24 16:00:00', '2026-06-24 16:00:00'),
(478, 'Snack wrappers', 'Bontoc', 59, 1, 1, '12.300', '725.700', 'Estimated', 34, '2026-06-25', '2026-06-24 16:00:00', '2026-06-24 16:00:00'),
(479, 'Coffee sachets', 'Bontoc', 0, 0, 1, '4.400', '0.000', 'Estimated', 34, '2026-06-25', '2026-06-24 16:00:00', '2026-06-24 16:00:00');
INSERT INTO `plastic_item_measurements` (`id`, `item_name`, `campus`, `item_count`, `included`, `auto_calculated`, `grams_per_item`, `weight_grams`, `source`, `activity_id`, `measured_on`, `created_at`, `updated_at`) VALUES
(480, 'Plastic lids', 'Bontoc', 84, 1, 1, '4.200', '352.800', 'Estimated', 34, '2026-06-25', '2026-06-24 16:00:00', '2026-06-24 16:00:00'),
(481, 'Styrofoam boxes', 'Bontoc', 15, 1, 1, '9.500', '142.500', 'Estimated', 34, '2026-06-25', '2026-06-24 16:00:00', '2026-06-24 16:00:00'),
(482, 'Plastic food containers', 'Bontoc', 0, 0, 1, '27.900', '0.000', 'Estimated', 34, '2026-06-25', '2026-06-24 16:00:00', '2026-06-24 16:00:00'),
(483, 'Plastic plates', 'Bontoc', 98, 1, 1, '8.400', '823.200', 'Estimated', 34, '2026-06-25', '2026-06-24 16:00:00', '2026-06-24 16:00:00'),
(484, 'Plastic utensils', 'Bontoc', 66, 1, 1, '3.800', '250.800', 'Estimated', 34, '2026-06-25', '2026-06-24 16:00:00', '2026-06-24 16:00:00'),
(485, 'Sando bags', 'Bontoc', 0, 0, 1, '8.170', '0.000', 'Estimated', 34, '2026-06-25', '2026-06-24 16:00:00', '2026-06-24 16:00:00'),
(486, 'Plastic food bags', 'Bontoc', 0, 0, 1, '2.280', '0.000', 'Estimated', 34, '2026-06-25', '2026-06-24 16:00:00', '2026-06-24 16:00:00'),
(487, 'Condiment sachets', 'Bontoc', 5, 1, 1, '0.800', '4.000', 'Estimated', 34, '2026-06-25', '2026-06-24 16:00:00', '2026-06-24 16:00:00'),
(488, 'Plastic cling wraps', 'Bontoc', 21, 1, 1, '0.800', '16.800', 'Estimated', 34, '2026-06-25', '2026-06-24 16:00:00', '2026-06-24 16:00:00'),
(489, 'Plastic water bottles', 'Bontoc', 64, 1, 1, '19.800', '1267.200', 'Estimated', 35, '2026-07-23', '2026-07-22 16:00:00', '2026-07-22 16:00:00'),
(490, 'Plastic cups', 'Bontoc', 66, 1, 1, '8.400', '554.400', 'Estimated', 35, '2026-07-23', '2026-07-22 16:00:00', '2026-07-22 16:00:00'),
(491, 'Plastic straws', 'Bontoc', 73, 1, 1, '0.600', '43.800', 'Estimated', 35, '2026-07-23', '2026-07-22 16:00:00', '2026-07-22 16:00:00'),
(492, 'Plastic stirrers', 'Bontoc', 14, 1, 1, '1.900', '26.600', 'Estimated', 35, '2026-07-23', '2026-07-22 16:00:00', '2026-07-22 16:00:00'),
(493, 'Bread wrappers', 'Bontoc', 8, 1, 1, '2.800', '22.400', 'Estimated', 35, '2026-07-23', '2026-07-22 16:00:00', '2026-07-22 16:00:00'),
(494, 'Snack wrappers', 'Bontoc', 45, 1, 1, '12.300', '553.500', 'Estimated', 35, '2026-07-23', '2026-07-22 16:00:00', '2026-07-22 16:00:00'),
(495, 'Coffee sachets', 'Bontoc', 0, 0, 1, '4.400', '0.000', 'Estimated', 35, '2026-07-23', '2026-07-22 16:00:00', '2026-07-22 16:00:00'),
(496, 'Plastic lids', 'Bontoc', 84, 1, 1, '4.200', '352.800', 'Estimated', 35, '2026-07-23', '2026-07-22 16:00:00', '2026-07-22 16:00:00'),
(497, 'Styrofoam boxes', 'Bontoc', 0, 0, 1, '9.500', '0.000', 'Estimated', 35, '2026-07-23', '2026-07-22 16:00:00', '2026-07-22 16:00:00'),
(498, 'Plastic food containers', 'Bontoc', 16, 1, 1, '27.900', '446.400', 'Estimated', 35, '2026-07-23', '2026-07-22 16:00:00', '2026-07-22 16:00:00'),
(499, 'Plastic plates', 'Bontoc', 49, 1, 1, '8.400', '411.600', 'Estimated', 35, '2026-07-23', '2026-07-22 16:00:00', '2026-07-22 16:00:00'),
(500, 'Plastic utensils', 'Bontoc', 70, 1, 1, '3.800', '266.000', 'Estimated', 35, '2026-07-23', '2026-07-22 16:00:00', '2026-07-22 16:00:00'),
(501, 'Sando bags', 'Bontoc', 0, 0, 1, '8.170', '0.000', 'Estimated', 35, '2026-07-23', '2026-07-22 16:00:00', '2026-07-22 16:00:00'),
(502, 'Plastic food bags', 'Bontoc', 13, 1, 1, '2.280', '29.640', 'Estimated', 35, '2026-07-23', '2026-07-22 16:00:00', '2026-07-22 16:00:00'),
(503, 'Condiment sachets', 'Bontoc', 7, 1, 1, '0.800', '5.600', 'Estimated', 35, '2026-07-23', '2026-07-22 16:00:00', '2026-07-22 16:00:00'),
(504, 'Plastic cling wraps', 'Bontoc', 13, 1, 1, '0.800', '10.400', 'Estimated', 35, '2026-07-23', '2026-07-22 16:00:00', '2026-07-22 16:00:00'),
(505, 'Plastic water bottles', 'Bontoc', 70, 1, 1, '19.800', '1386.000', 'Estimated', 36, '2026-08-22', '2026-08-21 16:00:00', '2026-08-21 16:00:00'),
(506, 'Plastic cups', 'Bontoc', 67, 1, 1, '8.400', '562.800', 'Estimated', 36, '2026-08-22', '2026-08-21 16:00:00', '2026-08-21 16:00:00'),
(507, 'Plastic straws', 'Bontoc', 29, 1, 1, '0.600', '17.400', 'Estimated', 36, '2026-08-22', '2026-08-21 16:00:00', '2026-08-21 16:00:00'),
(508, 'Plastic stirrers', 'Bontoc', 0, 0, 1, '1.900', '0.000', 'Estimated', 36, '2026-08-22', '2026-08-21 16:00:00', '2026-08-21 16:00:00'),
(509, 'Bread wrappers', 'Bontoc', 0, 0, 1, '2.800', '0.000', 'Estimated', 36, '2026-08-22', '2026-08-21 16:00:00', '2026-08-21 16:00:00'),
(510, 'Snack wrappers', 'Bontoc', 29, 1, 1, '12.300', '356.700', 'Estimated', 36, '2026-08-22', '2026-08-21 16:00:00', '2026-08-21 16:00:00'),
(511, 'Coffee sachets', 'Bontoc', 9, 1, 1, '4.400', '39.600', 'Estimated', 36, '2026-08-22', '2026-08-21 16:00:00', '2026-08-21 16:00:00'),
(512, 'Plastic lids', 'Bontoc', 42, 1, 1, '4.200', '176.400', 'Estimated', 36, '2026-08-22', '2026-08-21 16:00:00', '2026-08-21 16:00:00'),
(513, 'Styrofoam boxes', 'Bontoc', 0, 0, 1, '9.500', '0.000', 'Estimated', 36, '2026-08-22', '2026-08-21 16:00:00', '2026-08-21 16:00:00'),
(514, 'Plastic food containers', 'Bontoc', 8, 1, 1, '27.900', '223.200', 'Estimated', 36, '2026-08-22', '2026-08-21 16:00:00', '2026-08-21 16:00:00'),
(515, 'Plastic plates', 'Bontoc', 70, 1, 1, '8.400', '588.000', 'Estimated', 36, '2026-08-22', '2026-08-21 16:00:00', '2026-08-21 16:00:00'),
(516, 'Plastic utensils', 'Bontoc', 45, 1, 1, '3.800', '171.000', 'Estimated', 36, '2026-08-22', '2026-08-21 16:00:00', '2026-08-21 16:00:00'),
(517, 'Sando bags', 'Bontoc', 8, 1, 1, '8.170', '65.360', 'Estimated', 36, '2026-08-22', '2026-08-21 16:00:00', '2026-08-21 16:00:00'),
(518, 'Plastic food bags', 'Bontoc', 0, 0, 1, '2.280', '0.000', 'Estimated', 36, '2026-08-22', '2026-08-21 16:00:00', '2026-08-21 16:00:00'),
(519, 'Condiment sachets', 'Bontoc', 3, 1, 1, '0.800', '2.400', 'Estimated', 36, '2026-08-22', '2026-08-21 16:00:00', '2026-08-21 16:00:00'),
(520, 'Plastic cling wraps', 'Bontoc', 5, 1, 1, '0.800', '4.000', 'Estimated', 36, '2026-08-22', '2026-08-21 16:00:00', '2026-08-21 16:00:00'),
(521, 'Plastic water bottles', 'Bontoc', 60, 1, 1, '19.800', '1188.000', 'Estimated', 37, '2026-09-25', '2026-09-24 16:00:00', '2026-09-24 16:00:00'),
(522, 'Plastic cups', 'Bontoc', 67, 1, 1, '8.400', '562.800', 'Estimated', 37, '2026-09-25', '2026-09-24 16:00:00', '2026-09-24 16:00:00'),
(523, 'Plastic straws', 'Bontoc', 51, 1, 1, '0.600', '30.600', 'Estimated', 37, '2026-09-25', '2026-09-24 16:00:00', '2026-09-24 16:00:00'),
(524, 'Plastic stirrers', 'Bontoc', 0, 0, 1, '1.900', '0.000', 'Estimated', 37, '2026-09-25', '2026-09-24 16:00:00', '2026-09-24 16:00:00'),
(525, 'Bread wrappers', 'Bontoc', 2, 1, 1, '2.800', '5.600', 'Estimated', 37, '2026-09-25', '2026-09-24 16:00:00', '2026-09-24 16:00:00'),
(526, 'Snack wrappers', 'Bontoc', 83, 1, 1, '12.300', '1020.900', 'Estimated', 37, '2026-09-25', '2026-09-24 16:00:00', '2026-09-24 16:00:00'),
(527, 'Coffee sachets', 'Bontoc', 0, 0, 1, '4.400', '0.000', 'Estimated', 37, '2026-09-25', '2026-09-24 16:00:00', '2026-09-24 16:00:00'),
(528, 'Plastic lids', 'Bontoc', 38, 1, 1, '4.200', '159.600', 'Estimated', 37, '2026-09-25', '2026-09-24 16:00:00', '2026-09-24 16:00:00'),
(529, 'Styrofoam boxes', 'Bontoc', 14, 1, 1, '9.500', '133.000', 'Estimated', 37, '2026-09-25', '2026-09-24 16:00:00', '2026-09-24 16:00:00'),
(530, 'Plastic food containers', 'Bontoc', 10, 1, 1, '27.900', '279.000', 'Estimated', 37, '2026-09-25', '2026-09-24 16:00:00', '2026-09-24 16:00:00'),
(531, 'Plastic plates', 'Bontoc', 86, 1, 1, '8.400', '722.400', 'Estimated', 37, '2026-09-25', '2026-09-24 16:00:00', '2026-09-24 16:00:00'),
(532, 'Plastic utensils', 'Bontoc', 78, 1, 1, '3.800', '296.400', 'Estimated', 37, '2026-09-25', '2026-09-24 16:00:00', '2026-09-24 16:00:00'),
(533, 'Sando bags', 'Bontoc', 0, 0, 1, '8.170', '0.000', 'Estimated', 37, '2026-09-25', '2026-09-24 16:00:00', '2026-09-24 16:00:00'),
(534, 'Plastic food bags', 'Bontoc', 0, 0, 1, '2.280', '0.000', 'Estimated', 37, '2026-09-25', '2026-09-24 16:00:00', '2026-09-24 16:00:00'),
(535, 'Condiment sachets', 'Bontoc', 0, 0, 1, '0.800', '0.000', 'Estimated', 37, '2026-09-25', '2026-09-24 16:00:00', '2026-09-24 16:00:00'),
(536, 'Plastic cling wraps', 'Bontoc', 0, 0, 1, '0.800', '0.000', 'Estimated', 37, '2026-09-25', '2026-09-24 16:00:00', '2026-09-24 16:00:00'),
(537, 'Plastic water bottles', 'Bontoc', 129, 1, 1, '19.800', '2554.200', 'Estimated', 38, '2026-10-21', '2026-10-20 16:00:00', '2026-10-20 16:00:00'),
(538, 'Plastic cups', 'Bontoc', 44, 1, 1, '8.400', '369.600', 'Estimated', 38, '2026-10-21', '2026-10-20 16:00:00', '2026-10-20 16:00:00'),
(539, 'Plastic straws', 'Bontoc', 80, 1, 1, '0.600', '48.000', 'Estimated', 38, '2026-10-21', '2026-10-20 16:00:00', '2026-10-20 16:00:00'),
(540, 'Plastic stirrers', 'Bontoc', 9, 1, 1, '1.900', '17.100', 'Estimated', 38, '2026-10-21', '2026-10-20 16:00:00', '2026-10-20 16:00:00'),
(541, 'Bread wrappers', 'Bontoc', 4, 1, 1, '2.800', '11.200', 'Estimated', 38, '2026-10-21', '2026-10-20 16:00:00', '2026-10-20 16:00:00'),
(542, 'Snack wrappers', 'Bontoc', 46, 1, 1, '12.300', '565.800', 'Estimated', 38, '2026-10-21', '2026-10-20 16:00:00', '2026-10-20 16:00:00'),
(543, 'Coffee sachets', 'Bontoc', 17, 1, 1, '4.400', '74.800', 'Estimated', 38, '2026-10-21', '2026-10-20 16:00:00', '2026-10-20 16:00:00'),
(544, 'Plastic lids', 'Bontoc', 48, 1, 1, '4.200', '201.600', 'Estimated', 38, '2026-10-21', '2026-10-20 16:00:00', '2026-10-20 16:00:00'),
(545, 'Styrofoam boxes', 'Bontoc', 18, 1, 1, '9.500', '171.000', 'Estimated', 38, '2026-10-21', '2026-10-20 16:00:00', '2026-10-20 16:00:00'),
(546, 'Plastic food containers', 'Bontoc', 16, 1, 1, '27.900', '446.400', 'Estimated', 38, '2026-10-21', '2026-10-20 16:00:00', '2026-10-20 16:00:00'),
(547, 'Plastic plates', 'Bontoc', 83, 1, 1, '8.400', '697.200', 'Estimated', 38, '2026-10-21', '2026-10-20 16:00:00', '2026-10-20 16:00:00'),
(548, 'Plastic utensils', 'Bontoc', 128, 1, 1, '3.800', '486.400', 'Estimated', 38, '2026-10-21', '2026-10-20 16:00:00', '2026-10-20 16:00:00'),
(549, 'Sando bags', 'Bontoc', 0, 0, 1, '8.170', '0.000', 'Estimated', 38, '2026-10-21', '2026-10-20 16:00:00', '2026-10-20 16:00:00'),
(550, 'Plastic food bags', 'Bontoc', 0, 0, 1, '2.280', '0.000', 'Estimated', 38, '2026-10-21', '2026-10-20 16:00:00', '2026-10-20 16:00:00'),
(551, 'Condiment sachets', 'Bontoc', 10, 1, 1, '0.800', '8.000', 'Estimated', 38, '2026-10-21', '2026-10-20 16:00:00', '2026-10-20 16:00:00'),
(552, 'Plastic cling wraps', 'Bontoc', 2, 1, 1, '0.800', '1.600', 'Estimated', 38, '2026-10-21', '2026-10-20 16:00:00', '2026-10-20 16:00:00'),
(553, 'Plastic water bottles', 'Bontoc', 72, 1, 1, '19.800', '1425.600', 'Estimated', 39, '2026-11-20', '2026-11-19 16:00:00', '2026-11-19 16:00:00'),
(554, 'Plastic cups', 'Bontoc', 50, 1, 1, '8.400', '420.000', 'Estimated', 39, '2026-11-20', '2026-11-19 16:00:00', '2026-11-19 16:00:00'),
(555, 'Plastic straws', 'Bontoc', 110, 1, 1, '0.600', '66.000', 'Estimated', 39, '2026-11-20', '2026-11-19 16:00:00', '2026-11-19 16:00:00'),
(556, 'Plastic stirrers', 'Bontoc', 21, 1, 1, '1.900', '39.900', 'Estimated', 39, '2026-11-20', '2026-11-19 16:00:00', '2026-11-19 16:00:00'),
(557, 'Bread wrappers', 'Bontoc', 15, 1, 1, '2.800', '42.000', 'Estimated', 39, '2026-11-20', '2026-11-19 16:00:00', '2026-11-19 16:00:00'),
(558, 'Snack wrappers', 'Bontoc', 104, 1, 1, '12.300', '1279.200', 'Estimated', 39, '2026-11-20', '2026-11-19 16:00:00', '2026-11-19 16:00:00'),
(559, 'Coffee sachets', 'Bontoc', 12, 1, 1, '4.400', '52.800', 'Estimated', 39, '2026-11-20', '2026-11-19 16:00:00', '2026-11-19 16:00:00'),
(560, 'Plastic lids', 'Bontoc', 93, 1, 1, '4.200', '390.600', 'Estimated', 39, '2026-11-20', '2026-11-19 16:00:00', '2026-11-19 16:00:00'),
(561, 'Styrofoam boxes', 'Bontoc', 15, 1, 1, '9.500', '142.500', 'Estimated', 39, '2026-11-20', '2026-11-19 16:00:00', '2026-11-19 16:00:00'),
(562, 'Plastic food containers', 'Bontoc', 4, 1, 1, '27.900', '111.600', 'Estimated', 39, '2026-11-20', '2026-11-19 16:00:00', '2026-11-19 16:00:00'),
(563, 'Plastic plates', 'Bontoc', 99, 1, 1, '8.400', '831.600', 'Estimated', 39, '2026-11-20', '2026-11-19 16:00:00', '2026-11-19 16:00:00'),
(564, 'Plastic utensils', 'Bontoc', 64, 1, 1, '3.800', '243.200', 'Estimated', 39, '2026-11-20', '2026-11-19 16:00:00', '2026-11-19 16:00:00'),
(565, 'Sando bags', 'Bontoc', 4, 1, 1, '8.170', '32.680', 'Estimated', 39, '2026-11-20', '2026-11-19 16:00:00', '2026-11-19 16:00:00'),
(566, 'Plastic food bags', 'Bontoc', 9, 1, 1, '2.280', '20.520', 'Estimated', 39, '2026-11-20', '2026-11-19 16:00:00', '2026-11-19 16:00:00'),
(567, 'Condiment sachets', 'Bontoc', 0, 0, 1, '0.800', '0.000', 'Estimated', 39, '2026-11-20', '2026-11-19 16:00:00', '2026-11-19 16:00:00'),
(568, 'Plastic cling wraps', 'Bontoc', 0, 0, 1, '0.800', '0.000', 'Estimated', 39, '2026-11-20', '2026-11-19 16:00:00', '2026-11-19 16:00:00'),
(569, 'Plastic water bottles', 'Bontoc', 40, 1, 1, NULL, '792.000', 'Estimated', 40, '2026-12-13', '2026-12-12 16:00:00', '2026-12-12 16:00:00'),
(570, 'Plastic cups', 'Bontoc', 48, 1, 1, NULL, '403.200', 'Estimated', 40, '2026-12-13', '2026-12-12 16:00:00', '2026-12-12 16:00:00'),
(571, 'Plastic straws', 'Bontoc', 33, 1, 1, NULL, '19.800', 'Estimated', 40, '2026-12-13', '2026-12-12 16:00:00', '2026-12-12 16:00:00'),
(572, 'Plastic stirrers', 'Bontoc', 0, 0, 1, NULL, '0.000', 'Estimated', 40, '2026-12-13', '2026-12-12 16:00:00', '2026-12-12 16:00:00'),
(573, 'Bread wrappers', 'Bontoc', 0, 0, 1, NULL, '0.000', 'Estimated', 40, '2026-12-13', '2026-12-12 16:00:00', '2026-12-12 16:00:00'),
(574, 'Snack wrappers', 'Bontoc', 40, 1, 1, NULL, '492.000', 'Estimated', 40, '2026-12-13', '2026-12-12 16:00:00', '2026-12-12 16:00:00'),
(575, 'Coffee sachets', 'Bontoc', 0, 0, 1, NULL, '0.000', 'Estimated', 40, '2026-12-13', '2026-12-12 16:00:00', '2026-12-12 16:00:00'),
(576, 'Plastic lids', 'Bontoc', 39, 1, 1, NULL, '163.800', 'Estimated', 40, '2026-12-13', '2026-12-12 16:00:00', '2026-12-12 16:00:00'),
(577, 'Styrofoam boxes', 'Bontoc', 14, 1, 1, NULL, '133.000', 'Estimated', 40, '2026-12-13', '2026-12-12 16:00:00', '2026-12-12 16:00:00'),
(578, 'Plastic food containers', 'Bontoc', 10, 1, 1, NULL, '279.000', 'Estimated', 40, '2026-12-13', '2026-12-12 16:00:00', '2026-12-12 16:00:00'),
(579, 'Plastic plates', 'Bontoc', 89, 1, 1, NULL, '747.600', 'Estimated', 40, '2026-12-13', '2026-12-12 16:00:00', '2026-12-12 16:00:00'),
(580, 'Plastic utensils', 'Bontoc', 77, 1, 1, NULL, '292.600', 'Estimated', 40, '2026-12-13', '2026-12-12 16:00:00', '2026-12-12 16:00:00'),
(581, 'Sando bags', 'Bontoc', 9, 1, 1, NULL, '73.530', 'Estimated', 40, '2026-12-13', '2026-12-12 16:00:00', '2026-12-12 16:00:00'),
(582, 'Plastic food bags', 'Bontoc', 7, 1, 1, NULL, '15.960', 'Estimated', 40, '2026-12-13', '2026-12-12 16:00:00', '2026-12-12 16:00:00'),
(583, 'Condiment sachets', 'Bontoc', 7, 1, 1, NULL, '5.600', 'Estimated', 40, '2026-12-13', '2026-12-12 16:00:00', '2026-12-12 16:00:00'),
(584, 'Plastic cling wraps', 'Bontoc', 2, 1, 1, NULL, '1.600', 'Estimated', 40, '2026-12-13', '2026-12-12 16:00:00', '2026-12-12 16:00:00'),
(585, 'Plastic water bottles', 'Bontoc', 56, 1, 1, NULL, '1108.800', 'Estimated', 41, '2027-01-12', '2026-12-13 02:48:11', '2026-12-13 02:48:11'),
(586, 'Plastic cups', 'Bontoc', 80, 1, 1, NULL, '672.000', 'Estimated', 41, '2027-01-12', '2026-12-13 02:48:11', '2026-12-13 02:48:11'),
(587, 'Plastic straws', 'Bontoc', 101, 1, 1, NULL, '60.600', 'Estimated', 41, '2027-01-12', '2026-12-13 02:48:11', '2026-12-13 02:48:11'),
(588, 'Plastic stirrers', 'Bontoc', 9, 1, 1, NULL, '17.100', 'Estimated', 41, '2027-01-12', '2026-12-13 02:48:11', '2026-12-13 02:48:11'),
(589, 'Bread wrappers', 'Bontoc', 19, 1, 1, NULL, '53.200', 'Estimated', 41, '2027-01-12', '2026-12-13 02:48:11', '2026-12-13 02:48:11'),
(590, 'Snack wrappers', 'Bontoc', 74, 1, 1, NULL, '910.200', 'Estimated', 41, '2027-01-12', '2026-12-13 02:48:11', '2026-12-13 02:48:11'),
(591, 'Coffee sachets', 'Bontoc', 8, 1, 1, NULL, '35.200', 'Estimated', 41, '2027-01-12', '2026-12-13 02:48:11', '2026-12-13 02:48:11'),
(592, 'Plastic lids', 'Bontoc', 75, 1, 1, NULL, '315.000', 'Estimated', 41, '2027-01-12', '2026-12-13 02:48:11', '2026-12-13 02:48:11'),
(593, 'Styrofoam boxes', 'Bontoc', 18, 1, 1, NULL, '171.000', 'Estimated', 41, '2027-01-12', '2026-12-13 02:48:11', '2026-12-13 02:48:11'),
(594, 'Plastic food containers', 'Bontoc', 4, 1, 1, NULL, '111.600', 'Estimated', 41, '2027-01-12', '2026-12-13 02:48:11', '2026-12-13 02:48:11'),
(595, 'Plastic plates', 'Bontoc', 65, 1, 1, NULL, '546.000', 'Estimated', 41, '2027-01-12', '2026-12-13 02:48:11', '2026-12-13 02:48:11'),
(596, 'Plastic utensils', 'Bontoc', 111, 1, 1, NULL, '421.800', 'Estimated', 41, '2027-01-12', '2026-12-13 02:48:11', '2026-12-13 02:48:11'),
(597, 'Sando bags', 'Bontoc', 7, 1, 1, NULL, '57.190', 'Estimated', 41, '2027-01-12', '2026-12-13 02:48:11', '2026-12-13 02:48:11'),
(598, 'Plastic food bags', 'Bontoc', 8, 1, 1, NULL, '18.240', 'Estimated', 41, '2027-01-12', '2026-12-13 02:48:11', '2026-12-13 02:48:11'),
(599, 'Condiment sachets', 'Bontoc', 4, 1, 1, NULL, '3.200', 'Estimated', 41, '2027-01-12', '2026-12-13 02:48:11', '2026-12-13 02:48:11'),
(600, 'Plastic cling wraps', 'Bontoc', 0, 0, 1, NULL, '0.000', 'Estimated', 41, '2027-01-12', '2026-12-13 02:48:11', '2026-12-13 02:48:11'),
(601, 'Plastic water bottles', 'San Juan', 55, 1, 1, '19.800', '1089.000', 'Estimated', 42, '2026-05-09', '2026-05-08 16:00:00', '2026-05-08 16:00:00'),
(602, 'Plastic cups', 'San Juan', 45, 1, 1, '8.400', '378.000', 'Estimated', 42, '2026-05-09', '2026-05-08 16:00:00', '2026-05-08 16:00:00'),
(603, 'Plastic straws', 'San Juan', 55, 1, 1, '0.600', '33.000', 'Estimated', 42, '2026-05-09', '2026-05-08 16:00:00', '2026-05-08 16:00:00'),
(604, 'Plastic stirrers', 'San Juan', 2, 1, 1, '1.900', '3.800', 'Estimated', 42, '2026-05-09', '2026-05-08 16:00:00', '2026-05-08 16:00:00'),
(605, 'Bread wrappers', 'San Juan', 0, 0, 1, '2.800', '0.000', 'Estimated', 42, '2026-05-09', '2026-05-08 16:00:00', '2026-05-08 16:00:00'),
(606, 'Snack wrappers', 'San Juan', 40, 1, 1, '12.300', '492.000', 'Estimated', 42, '2026-05-09', '2026-05-08 16:00:00', '2026-05-08 16:00:00'),
(607, 'Coffee sachets', 'San Juan', 4, 1, 1, '4.400', '17.600', 'Estimated', 42, '2026-05-09', '2026-05-08 16:00:00', '2026-05-08 16:00:00'),
(608, 'Plastic lids', 'San Juan', 60, 1, 1, '4.200', '252.000', 'Estimated', 42, '2026-05-09', '2026-05-08 16:00:00', '2026-05-08 16:00:00'),
(609, 'Styrofoam boxes', 'San Juan', 0, 0, 1, '9.500', '0.000', 'Estimated', 42, '2026-05-09', '2026-05-08 16:00:00', '2026-05-08 16:00:00'),
(610, 'Plastic food containers', 'San Juan', 0, 0, 1, '27.900', '0.000', 'Estimated', 42, '2026-05-09', '2026-05-08 16:00:00', '2026-05-08 16:00:00'),
(611, 'Plastic plates', 'San Juan', 61, 1, 1, '8.400', '512.400', 'Estimated', 42, '2026-05-09', '2026-05-08 16:00:00', '2026-05-08 16:00:00'),
(612, 'Plastic utensils', 'San Juan', 32, 1, 1, '3.800', '121.600', 'Estimated', 42, '2026-05-09', '2026-05-08 16:00:00', '2026-05-08 16:00:00'),
(613, 'Sando bags', 'San Juan', 2, 1, 1, '8.170', '16.340', 'Estimated', 42, '2026-05-09', '2026-05-08 16:00:00', '2026-05-08 16:00:00'),
(614, 'Plastic food bags', 'San Juan', 4, 1, 1, '2.280', '9.120', 'Estimated', 42, '2026-05-09', '2026-05-08 16:00:00', '2026-05-08 16:00:00'),
(615, 'Condiment sachets', 'San Juan', 0, 0, 1, '0.800', '0.000', 'Estimated', 42, '2026-05-09', '2026-05-08 16:00:00', '2026-05-08 16:00:00'),
(616, 'Plastic cling wraps', 'San Juan', 11, 1, 1, '0.800', '8.800', 'Estimated', 42, '2026-05-09', '2026-05-08 16:00:00', '2026-05-08 16:00:00'),
(617, 'Plastic water bottles', 'San Juan', 32, 1, 1, '19.800', '633.600', 'Estimated', 43, '2026-06-06', '2026-06-05 16:00:00', '2026-06-05 16:00:00'),
(618, 'Plastic cups', 'San Juan', 43, 1, 1, '8.400', '361.200', 'Estimated', 43, '2026-06-06', '2026-06-05 16:00:00', '2026-06-05 16:00:00'),
(619, 'Plastic straws', 'San Juan', 41, 1, 1, '0.600', '24.600', 'Estimated', 43, '2026-06-06', '2026-06-05 16:00:00', '2026-06-05 16:00:00'),
(620, 'Plastic stirrers', 'San Juan', 0, 0, 1, '1.900', '0.000', 'Estimated', 43, '2026-06-06', '2026-06-05 16:00:00', '2026-06-05 16:00:00'),
(621, 'Bread wrappers', 'San Juan', 0, 0, 1, '2.800', '0.000', 'Estimated', 43, '2026-06-06', '2026-06-05 16:00:00', '2026-06-05 16:00:00'),
(622, 'Snack wrappers', 'San Juan', 29, 1, 1, '12.300', '356.700', 'Estimated', 43, '2026-06-06', '2026-06-05 16:00:00', '2026-06-05 16:00:00'),
(623, 'Coffee sachets', 'San Juan', 0, 0, 1, '4.400', '0.000', 'Estimated', 43, '2026-06-06', '2026-06-05 16:00:00', '2026-06-05 16:00:00'),
(624, 'Plastic lids', 'San Juan', 49, 1, 1, '4.200', '205.800', 'Estimated', 43, '2026-06-06', '2026-06-05 16:00:00', '2026-06-05 16:00:00'),
(625, 'Styrofoam boxes', 'San Juan', 8, 1, 1, '9.500', '76.000', 'Estimated', 43, '2026-06-06', '2026-06-05 16:00:00', '2026-06-05 16:00:00'),
(626, 'Plastic food containers', 'San Juan', 0, 0, 1, '27.900', '0.000', 'Estimated', 43, '2026-06-06', '2026-06-05 16:00:00', '2026-06-05 16:00:00'),
(627, 'Plastic plates', 'San Juan', 34, 1, 1, '8.400', '285.600', 'Estimated', 43, '2026-06-06', '2026-06-05 16:00:00', '2026-06-05 16:00:00'),
(628, 'Plastic utensils', 'San Juan', 42, 1, 1, '3.800', '159.600', 'Estimated', 43, '2026-06-06', '2026-06-05 16:00:00', '2026-06-05 16:00:00'),
(629, 'Sando bags', 'San Juan', 0, 0, 1, '8.170', '0.000', 'Estimated', 43, '2026-06-06', '2026-06-05 16:00:00', '2026-06-05 16:00:00'),
(630, 'Plastic food bags', 'San Juan', 10, 1, 1, '2.280', '22.800', 'Estimated', 43, '2026-06-06', '2026-06-05 16:00:00', '2026-06-05 16:00:00'),
(631, 'Condiment sachets', 'San Juan', 7, 1, 1, '0.800', '5.600', 'Estimated', 43, '2026-06-06', '2026-06-05 16:00:00', '2026-06-05 16:00:00'),
(632, 'Plastic cling wraps', 'San Juan', 9, 1, 1, '0.800', '7.200', 'Estimated', 43, '2026-06-06', '2026-06-05 16:00:00', '2026-06-05 16:00:00'),
(633, 'Plastic water bottles', 'San Juan', 72, 1, 1, '19.800', '1425.600', 'Estimated', 44, '2026-06-28', '2026-06-27 16:00:00', '2026-06-27 16:00:00'),
(634, 'Plastic cups', 'San Juan', 74, 1, 1, '8.400', '621.600', 'Estimated', 44, '2026-06-28', '2026-06-27 16:00:00', '2026-06-27 16:00:00'),
(635, 'Plastic straws', 'San Juan', 49, 1, 1, '0.600', '29.400', 'Estimated', 44, '2026-06-28', '2026-06-27 16:00:00', '2026-06-27 16:00:00'),
(636, 'Plastic stirrers', 'San Juan', 0, 0, 1, '1.900', '0.000', 'Estimated', 44, '2026-06-28', '2026-06-27 16:00:00', '2026-06-27 16:00:00'),
(637, 'Bread wrappers', 'San Juan', 0, 0, 1, '2.800', '0.000', 'Estimated', 44, '2026-06-28', '2026-06-27 16:00:00', '2026-06-27 16:00:00'),
(638, 'Snack wrappers', 'San Juan', 47, 1, 1, '12.300', '578.100', 'Estimated', 44, '2026-06-28', '2026-06-27 16:00:00', '2026-06-27 16:00:00'),
(639, 'Coffee sachets', 'San Juan', 11, 1, 1, '4.400', '48.400', 'Estimated', 44, '2026-06-28', '2026-06-27 16:00:00', '2026-06-27 16:00:00'),
(640, 'Plastic lids', 'San Juan', 76, 1, 1, '4.200', '319.200', 'Estimated', 44, '2026-06-28', '2026-06-27 16:00:00', '2026-06-27 16:00:00'),
(641, 'Styrofoam boxes', 'San Juan', 8, 1, 1, '9.500', '76.000', 'Estimated', 44, '2026-06-28', '2026-06-27 16:00:00', '2026-06-27 16:00:00'),
(642, 'Plastic food containers', 'San Juan', 0, 0, 1, '27.900', '0.000', 'Estimated', 44, '2026-06-28', '2026-06-27 16:00:00', '2026-06-27 16:00:00'),
(643, 'Plastic plates', 'San Juan', 83, 1, 1, '8.400', '697.200', 'Estimated', 44, '2026-06-28', '2026-06-27 16:00:00', '2026-06-27 16:00:00'),
(644, 'Plastic utensils', 'San Juan', 66, 1, 1, '3.800', '250.800', 'Estimated', 44, '2026-06-28', '2026-06-27 16:00:00', '2026-06-27 16:00:00'),
(645, 'Sando bags', 'San Juan', 0, 0, 1, '8.170', '0.000', 'Estimated', 44, '2026-06-28', '2026-06-27 16:00:00', '2026-06-27 16:00:00'),
(646, 'Plastic food bags', 'San Juan', 6, 1, 1, '2.280', '13.680', 'Estimated', 44, '2026-06-28', '2026-06-27 16:00:00', '2026-06-27 16:00:00'),
(647, 'Condiment sachets', 'San Juan', 0, 0, 1, '0.800', '0.000', 'Estimated', 44, '2026-06-28', '2026-06-27 16:00:00', '2026-06-27 16:00:00'),
(648, 'Plastic cling wraps', 'San Juan', 10, 1, 1, '0.800', '8.000', 'Estimated', 44, '2026-06-28', '2026-06-27 16:00:00', '2026-06-27 16:00:00'),
(649, 'Plastic water bottles', 'San Juan', 35, 1, 1, '19.800', '693.000', 'Estimated', 45, '2026-08-04', '2026-08-03 16:00:00', '2026-08-03 16:00:00'),
(650, 'Plastic cups', 'San Juan', 68, 1, 1, '8.400', '571.200', 'Estimated', 45, '2026-08-04', '2026-08-03 16:00:00', '2026-08-03 16:00:00'),
(651, 'Plastic straws', 'San Juan', 71, 1, 1, '0.600', '42.600', 'Estimated', 45, '2026-08-04', '2026-08-03 16:00:00', '2026-08-03 16:00:00'),
(652, 'Plastic stirrers', 'San Juan', 0, 0, 1, '1.900', '0.000', 'Estimated', 45, '2026-08-04', '2026-08-03 16:00:00', '2026-08-03 16:00:00'),
(653, 'Bread wrappers', 'San Juan', 0, 0, 1, '2.800', '0.000', 'Estimated', 45, '2026-08-04', '2026-08-03 16:00:00', '2026-08-03 16:00:00'),
(654, 'Snack wrappers', 'San Juan', 54, 1, 1, '12.300', '664.200', 'Estimated', 45, '2026-08-04', '2026-08-03 16:00:00', '2026-08-03 16:00:00'),
(655, 'Coffee sachets', 'San Juan', 7, 1, 1, '4.400', '30.800', 'Estimated', 45, '2026-08-04', '2026-08-03 16:00:00', '2026-08-03 16:00:00'),
(656, 'Plastic lids', 'San Juan', 61, 1, 1, '4.200', '256.200', 'Estimated', 45, '2026-08-04', '2026-08-03 16:00:00', '2026-08-03 16:00:00'),
(657, 'Styrofoam boxes', 'San Juan', 0, 0, 1, '9.500', '0.000', 'Estimated', 45, '2026-08-04', '2026-08-03 16:00:00', '2026-08-03 16:00:00'),
(658, 'Plastic food containers', 'San Juan', 9, 1, 1, '27.900', '251.100', 'Estimated', 45, '2026-08-04', '2026-08-03 16:00:00', '2026-08-03 16:00:00'),
(659, 'Plastic plates', 'San Juan', 46, 1, 1, '8.400', '386.400', 'Estimated', 45, '2026-08-04', '2026-08-03 16:00:00', '2026-08-03 16:00:00'),
(660, 'Plastic utensils', 'San Juan', 37, 1, 1, '3.800', '140.600', 'Estimated', 45, '2026-08-04', '2026-08-03 16:00:00', '2026-08-03 16:00:00'),
(661, 'Sando bags', 'San Juan', 0, 0, 1, '8.170', '0.000', 'Estimated', 45, '2026-08-04', '2026-08-03 16:00:00', '2026-08-03 16:00:00'),
(662, 'Plastic food bags', 'San Juan', 3, 1, 1, '2.280', '6.840', 'Estimated', 45, '2026-08-04', '2026-08-03 16:00:00', '2026-08-03 16:00:00'),
(663, 'Condiment sachets', 'San Juan', 0, 0, 1, '0.800', '0.000', 'Estimated', 45, '2026-08-04', '2026-08-03 16:00:00', '2026-08-03 16:00:00'),
(664, 'Plastic cling wraps', 'San Juan', 0, 0, 1, '0.800', '0.000', 'Estimated', 45, '2026-08-04', '2026-08-03 16:00:00', '2026-08-03 16:00:00'),
(665, 'Plastic water bottles', 'San Juan', 52, 1, 1, '19.800', '1029.600', 'Estimated', 46, '2026-08-27', '2026-08-26 16:00:00', '2026-08-26 16:00:00'),
(666, 'Plastic cups', 'San Juan', 65, 1, 1, '8.400', '546.000', 'Estimated', 46, '2026-08-27', '2026-08-26 16:00:00', '2026-08-26 16:00:00'),
(667, 'Plastic straws', 'San Juan', 29, 1, 1, '0.600', '17.400', 'Estimated', 46, '2026-08-27', '2026-08-26 16:00:00', '2026-08-26 16:00:00'),
(668, 'Plastic stirrers', 'San Juan', 5, 1, 1, '1.900', '9.500', 'Estimated', 46, '2026-08-27', '2026-08-26 16:00:00', '2026-08-26 16:00:00'),
(669, 'Bread wrappers', 'San Juan', 5, 1, 1, '2.800', '14.000', 'Estimated', 46, '2026-08-27', '2026-08-26 16:00:00', '2026-08-26 16:00:00'),
(670, 'Snack wrappers', 'San Juan', 41, 1, 1, '12.300', '504.300', 'Estimated', 46, '2026-08-27', '2026-08-26 16:00:00', '2026-08-26 16:00:00'),
(671, 'Coffee sachets', 'San Juan', 0, 0, 1, '4.400', '0.000', 'Estimated', 46, '2026-08-27', '2026-08-26 16:00:00', '2026-08-26 16:00:00'),
(672, 'Plastic lids', 'San Juan', 39, 1, 1, '4.200', '163.800', 'Estimated', 46, '2026-08-27', '2026-08-26 16:00:00', '2026-08-26 16:00:00'),
(673, 'Styrofoam boxes', 'San Juan', 6, 1, 1, '9.500', '57.000', 'Estimated', 46, '2026-08-27', '2026-08-26 16:00:00', '2026-08-26 16:00:00'),
(674, 'Plastic food containers', 'San Juan', 10, 1, 1, '27.900', '279.000', 'Estimated', 46, '2026-08-27', '2026-08-26 16:00:00', '2026-08-26 16:00:00'),
(675, 'Plastic plates', 'San Juan', 69, 1, 1, '8.400', '579.600', 'Estimated', 46, '2026-08-27', '2026-08-26 16:00:00', '2026-08-26 16:00:00'),
(676, 'Plastic utensils', 'San Juan', 25, 1, 1, '3.800', '95.000', 'Estimated', 46, '2026-08-27', '2026-08-26 16:00:00', '2026-08-26 16:00:00'),
(677, 'Sando bags', 'San Juan', 0, 0, 1, '8.170', '0.000', 'Estimated', 46, '2026-08-27', '2026-08-26 16:00:00', '2026-08-26 16:00:00'),
(678, 'Plastic food bags', 'San Juan', 0, 0, 1, '2.280', '0.000', 'Estimated', 46, '2026-08-27', '2026-08-26 16:00:00', '2026-08-26 16:00:00'),
(679, 'Condiment sachets', 'San Juan', 0, 0, 1, '0.800', '0.000', 'Estimated', 46, '2026-08-27', '2026-08-26 16:00:00', '2026-08-26 16:00:00'),
(680, 'Plastic cling wraps', 'San Juan', 8, 1, 1, '0.800', '6.400', 'Estimated', 46, '2026-08-27', '2026-08-26 16:00:00', '2026-08-26 16:00:00'),
(681, 'Plastic water bottles', 'San Juan', 62, 1, 1, '19.800', '1227.600', 'Estimated', 47, '2026-09-29', '2026-09-28 16:00:00', '2026-09-28 16:00:00'),
(682, 'Plastic cups', 'San Juan', 60, 1, 1, '8.400', '504.000', 'Estimated', 47, '2026-09-29', '2026-09-28 16:00:00', '2026-09-28 16:00:00'),
(683, 'Plastic straws', 'San Juan', 27, 1, 1, '0.600', '16.200', 'Estimated', 47, '2026-09-29', '2026-09-28 16:00:00', '2026-09-28 16:00:00'),
(684, 'Plastic stirrers', 'San Juan', 4, 1, 1, '1.900', '7.600', 'Estimated', 47, '2026-09-29', '2026-09-28 16:00:00', '2026-09-28 16:00:00'),
(685, 'Bread wrappers', 'San Juan', 0, 0, 1, '2.800', '0.000', 'Estimated', 47, '2026-09-29', '2026-09-28 16:00:00', '2026-09-28 16:00:00'),
(686, 'Snack wrappers', 'San Juan', 44, 1, 1, '12.300', '541.200', 'Estimated', 47, '2026-09-29', '2026-09-28 16:00:00', '2026-09-28 16:00:00'),
(687, 'Coffee sachets', 'San Juan', 0, 0, 1, '4.400', '0.000', 'Estimated', 47, '2026-09-29', '2026-09-28 16:00:00', '2026-09-28 16:00:00'),
(688, 'Plastic lids', 'San Juan', 54, 1, 1, '4.200', '226.800', 'Estimated', 47, '2026-09-29', '2026-09-28 16:00:00', '2026-09-28 16:00:00'),
(689, 'Styrofoam boxes', 'San Juan', 0, 0, 1, '9.500', '0.000', 'Estimated', 47, '2026-09-29', '2026-09-28 16:00:00', '2026-09-28 16:00:00'),
(690, 'Plastic food containers', 'San Juan', 2, 1, 1, '27.900', '55.800', 'Estimated', 47, '2026-09-29', '2026-09-28 16:00:00', '2026-09-28 16:00:00'),
(691, 'Plastic plates', 'San Juan', 55, 1, 1, '8.400', '462.000', 'Estimated', 47, '2026-09-29', '2026-09-28 16:00:00', '2026-09-28 16:00:00'),
(692, 'Plastic utensils', 'San Juan', 45, 1, 1, '3.800', '171.000', 'Estimated', 47, '2026-09-29', '2026-09-28 16:00:00', '2026-09-28 16:00:00'),
(693, 'Sando bags', 'San Juan', 0, 0, 1, '8.170', '0.000', 'Estimated', 47, '2026-09-29', '2026-09-28 16:00:00', '2026-09-28 16:00:00'),
(694, 'Plastic food bags', 'San Juan', 6, 1, 1, '2.280', '13.680', 'Estimated', 47, '2026-09-29', '2026-09-28 16:00:00', '2026-09-28 16:00:00'),
(695, 'Condiment sachets', 'San Juan', 7, 1, 1, '0.800', '5.600', 'Estimated', 47, '2026-09-29', '2026-09-28 16:00:00', '2026-09-28 16:00:00'),
(696, 'Plastic cling wraps', 'San Juan', 0, 0, 1, '0.800', '0.000', 'Estimated', 47, '2026-09-29', '2026-09-28 16:00:00', '2026-09-28 16:00:00'),
(697, 'Plastic water bottles', 'San Juan', 45, 1, 1, '19.800', '891.000', 'Estimated', 48, '2026-10-20', '2026-10-19 16:00:00', '2026-10-19 16:00:00'),
(698, 'Plastic cups', 'San Juan', 124, 1, 1, '8.400', '1041.600', 'Estimated', 48, '2026-10-20', '2026-10-19 16:00:00', '2026-10-19 16:00:00'),
(699, 'Plastic straws', 'San Juan', 123, 1, 1, '0.600', '73.800', 'Estimated', 48, '2026-10-20', '2026-10-19 16:00:00', '2026-10-19 16:00:00'),
(700, 'Plastic stirrers', 'San Juan', 15, 1, 1, '1.900', '28.500', 'Estimated', 48, '2026-10-20', '2026-10-19 16:00:00', '2026-10-19 16:00:00'),
(701, 'Bread wrappers', 'San Juan', 8, 1, 1, '2.800', '22.400', 'Estimated', 48, '2026-10-20', '2026-10-19 16:00:00', '2026-10-19 16:00:00'),
(702, 'Snack wrappers', 'San Juan', 80, 1, 1, '12.300', '984.000', 'Estimated', 48, '2026-10-20', '2026-10-19 16:00:00', '2026-10-19 16:00:00'),
(703, 'Coffee sachets', 'San Juan', 2, 1, 1, '4.400', '8.800', 'Estimated', 48, '2026-10-20', '2026-10-19 16:00:00', '2026-10-19 16:00:00'),
(704, 'Plastic lids', 'San Juan', 94, 1, 1, '4.200', '394.800', 'Estimated', 48, '2026-10-20', '2026-10-19 16:00:00', '2026-10-19 16:00:00'),
(705, 'Styrofoam boxes', 'San Juan', 0, 0, 1, '9.500', '0.000', 'Estimated', 48, '2026-10-20', '2026-10-19 16:00:00', '2026-10-19 16:00:00'),
(706, 'Plastic food containers', 'San Juan', 5, 1, 1, '27.900', '139.500', 'Estimated', 48, '2026-10-20', '2026-10-19 16:00:00', '2026-10-19 16:00:00'),
(707, 'Plastic plates', 'San Juan', 91, 1, 1, '8.400', '764.400', 'Estimated', 48, '2026-10-20', '2026-10-19 16:00:00', '2026-10-19 16:00:00'),
(708, 'Plastic utensils', 'San Juan', 99, 1, 1, '3.800', '376.200', 'Estimated', 48, '2026-10-20', '2026-10-19 16:00:00', '2026-10-19 16:00:00'),
(709, 'Sando bags', 'San Juan', 0, 0, 1, '8.170', '0.000', 'Estimated', 48, '2026-10-20', '2026-10-19 16:00:00', '2026-10-19 16:00:00'),
(710, 'Plastic food bags', 'San Juan', 14, 1, 1, '2.280', '31.920', 'Estimated', 48, '2026-10-20', '2026-10-19 16:00:00', '2026-10-19 16:00:00'),
(711, 'Condiment sachets', 'San Juan', 15, 1, 1, '0.800', '12.000', 'Estimated', 48, '2026-10-20', '2026-10-19 16:00:00', '2026-10-19 16:00:00'),
(712, 'Plastic cling wraps', 'San Juan', 0, 0, 1, '0.800', '0.000', 'Estimated', 48, '2026-10-20', '2026-10-19 16:00:00', '2026-10-19 16:00:00'),
(713, 'Plastic water bottles', 'San Juan', 110, 1, 1, '19.800', '2178.000', 'Estimated', 49, '2026-11-18', '2026-11-17 16:00:00', '2026-11-17 16:00:00'),
(714, 'Plastic cups', 'San Juan', 92, 1, 1, '8.400', '772.800', 'Estimated', 49, '2026-11-18', '2026-11-17 16:00:00', '2026-11-17 16:00:00'),
(715, 'Plastic straws', 'San Juan', 67, 1, 1, '0.600', '40.200', 'Estimated', 49, '2026-11-18', '2026-11-17 16:00:00', '2026-11-17 16:00:00'),
(716, 'Plastic stirrers', 'San Juan', 0, 0, 1, '1.900', '0.000', 'Estimated', 49, '2026-11-18', '2026-11-17 16:00:00', '2026-11-17 16:00:00'),
(717, 'Bread wrappers', 'San Juan', 10, 1, 1, '2.800', '28.000', 'Estimated', 49, '2026-11-18', '2026-11-17 16:00:00', '2026-11-17 16:00:00'),
(718, 'Snack wrappers', 'San Juan', 112, 1, 1, '12.300', '1377.600', 'Estimated', 49, '2026-11-18', '2026-11-17 16:00:00', '2026-11-17 16:00:00'),
(719, 'Coffee sachets', 'San Juan', 16, 1, 1, '4.400', '70.400', 'Estimated', 49, '2026-11-18', '2026-11-17 16:00:00', '2026-11-17 16:00:00'),
(720, 'Plastic lids', 'San Juan', 92, 1, 1, '4.200', '386.400', 'Estimated', 49, '2026-11-18', '2026-11-17 16:00:00', '2026-11-17 16:00:00'),
(721, 'Styrofoam boxes', 'San Juan', 4, 1, 1, '9.500', '38.000', 'Estimated', 49, '2026-11-18', '2026-11-17 16:00:00', '2026-11-17 16:00:00'),
(722, 'Plastic food containers', 'San Juan', 4, 1, 1, '27.900', '111.600', 'Estimated', 49, '2026-11-18', '2026-11-17 16:00:00', '2026-11-17 16:00:00'),
(723, 'Plastic plates', 'San Juan', 87, 1, 1, '8.400', '730.800', 'Estimated', 49, '2026-11-18', '2026-11-17 16:00:00', '2026-11-17 16:00:00'),
(724, 'Plastic utensils', 'San Juan', 107, 1, 1, '3.800', '406.600', 'Estimated', 49, '2026-11-18', '2026-11-17 16:00:00', '2026-11-17 16:00:00'),
(725, 'Sando bags', 'San Juan', 0, 0, 1, '8.170', '0.000', 'Estimated', 49, '2026-11-18', '2026-11-17 16:00:00', '2026-11-17 16:00:00'),
(726, 'Plastic food bags', 'San Juan', 12, 1, 1, '2.280', '27.360', 'Estimated', 49, '2026-11-18', '2026-11-17 16:00:00', '2026-11-17 16:00:00'),
(727, 'Condiment sachets', 'San Juan', 5, 1, 1, '0.800', '4.000', 'Estimated', 49, '2026-11-18', '2026-11-17 16:00:00', '2026-11-17 16:00:00'),
(728, 'Plastic cling wraps', 'San Juan', 2, 1, 1, '0.800', '1.600', 'Estimated', 49, '2026-11-18', '2026-11-17 16:00:00', '2026-11-17 16:00:00'),
(729, 'Plastic water bottles', 'San Juan', 88, 1, 1, NULL, '1742.400', 'Estimated', 50, '2026-12-16', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(730, 'Plastic cups', 'San Juan', 68, 1, 1, NULL, '571.200', 'Estimated', 50, '2026-12-16', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(731, 'Plastic straws', 'San Juan', 79, 1, 1, NULL, '47.400', 'Estimated', 50, '2026-12-16', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(732, 'Plastic stirrers', 'San Juan', 3, 1, 1, NULL, '5.700', 'Estimated', 50, '2026-12-16', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(733, 'Bread wrappers', 'San Juan', 12, 1, 1, NULL, '33.600', 'Estimated', 50, '2026-12-16', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(734, 'Snack wrappers', 'San Juan', 123, 1, 1, NULL, '1512.900', 'Estimated', 50, '2026-12-16', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(735, 'Coffee sachets', 'San Juan', 10, 1, 1, NULL, '44.000', 'Estimated', 50, '2026-12-16', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(736, 'Plastic lids', 'San Juan', 110, 1, 1, NULL, '462.000', 'Estimated', 50, '2026-12-16', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(737, 'Styrofoam boxes', 'San Juan', 0, 0, 1, NULL, '0.000', 'Estimated', 50, '2026-12-16', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(738, 'Plastic food containers', 'San Juan', 0, 0, 1, NULL, '0.000', 'Estimated', 50, '2026-12-16', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(739, 'Plastic plates', 'San Juan', 131, 1, 1, NULL, '1100.400', 'Estimated', 50, '2026-12-16', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(740, 'Plastic utensils', 'San Juan', 99, 1, 1, NULL, '376.200', 'Estimated', 50, '2026-12-16', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(741, 'Sando bags', 'San Juan', 0, 0, 1, NULL, '0.000', 'Estimated', 50, '2026-12-16', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(742, 'Plastic food bags', 'San Juan', 0, 0, 1, NULL, '0.000', 'Estimated', 50, '2026-12-16', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(743, 'Condiment sachets', 'San Juan', 10, 1, 1, NULL, '8.000', 'Estimated', 50, '2026-12-16', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(744, 'Plastic cling wraps', 'San Juan', 19, 1, 1, NULL, '15.200', 'Estimated', 50, '2026-12-16', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(745, 'Plastic water bottles', 'San Juan', 63, 1, 1, NULL, '1247.400', 'Estimated', 51, '2027-01-11', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(746, 'Plastic cups', 'San Juan', 79, 1, 1, NULL, '663.600', 'Estimated', 51, '2027-01-11', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(747, 'Plastic straws', 'San Juan', 42, 1, 1, NULL, '25.200', 'Estimated', 51, '2027-01-11', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(748, 'Plastic stirrers', 'San Juan', 7, 1, 1, NULL, '13.300', 'Estimated', 51, '2027-01-11', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(749, 'Bread wrappers', 'San Juan', 3, 1, 1, NULL, '8.400', 'Estimated', 51, '2027-01-11', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(750, 'Snack wrappers', 'San Juan', 49, 1, 1, NULL, '602.700', 'Estimated', 51, '2027-01-11', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(751, 'Coffee sachets', 'San Juan', 13, 1, 1, NULL, '57.200', 'Estimated', 51, '2027-01-11', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(752, 'Plastic lids', 'San Juan', 64, 1, 1, NULL, '268.800', 'Estimated', 51, '2027-01-11', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(753, 'Styrofoam boxes', 'San Juan', 0, 0, 1, NULL, '0.000', 'Estimated', 51, '2027-01-11', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(754, 'Plastic food containers', 'San Juan', 0, 0, 1, NULL, '0.000', 'Estimated', 51, '2027-01-11', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(755, 'Plastic plates', 'San Juan', 66, 1, 1, NULL, '554.400', 'Estimated', 51, '2027-01-11', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(756, 'Plastic utensils', 'San Juan', 39, 1, 1, NULL, '148.200', 'Estimated', 51, '2027-01-11', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(757, 'Sando bags', 'San Juan', 0, 0, 1, NULL, '0.000', 'Estimated', 51, '2027-01-11', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(758, 'Plastic food bags', 'San Juan', 4, 1, 1, NULL, '9.120', 'Estimated', 51, '2027-01-11', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(759, 'Condiment sachets', 'San Juan', 8, 1, 1, NULL, '6.400', 'Estimated', 51, '2027-01-11', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(760, 'Plastic cling wraps', 'San Juan', 0, 0, 1, NULL, '0.000', 'Estimated', 51, '2027-01-11', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(761, 'Plastic water bottles', 'Hinunangan', 101, 1, 1, '19.800', '1999.800', 'Estimated', 52, '2026-05-06', '2026-05-05 16:00:00', '2026-05-05 16:00:00'),
(762, 'Plastic cups', 'Hinunangan', 93, 1, 1, '8.400', '781.200', 'Estimated', 52, '2026-05-06', '2026-05-05 16:00:00', '2026-05-05 16:00:00'),
(763, 'Plastic straws', 'Hinunangan', 95, 1, 1, '0.600', '57.000', 'Estimated', 52, '2026-05-06', '2026-05-05 16:00:00', '2026-05-05 16:00:00'),
(764, 'Plastic stirrers', 'Hinunangan', 0, 0, 1, '1.900', '0.000', 'Estimated', 52, '2026-05-06', '2026-05-05 16:00:00', '2026-05-05 16:00:00'),
(765, 'Bread wrappers', 'Hinunangan', 13, 1, 1, '2.800', '36.400', 'Estimated', 52, '2026-05-06', '2026-05-05 16:00:00', '2026-05-05 16:00:00'),
(766, 'Snack wrappers', 'Hinunangan', 74, 1, 1, '12.300', '910.200', 'Estimated', 52, '2026-05-06', '2026-05-05 16:00:00', '2026-05-05 16:00:00'),
(767, 'Coffee sachets', 'Hinunangan', 2, 1, 1, '4.400', '8.800', 'Estimated', 52, '2026-05-06', '2026-05-05 16:00:00', '2026-05-05 16:00:00'),
(768, 'Plastic lids', 'Hinunangan', 52, 1, 1, '4.200', '218.400', 'Estimated', 52, '2026-05-06', '2026-05-05 16:00:00', '2026-05-05 16:00:00'),
(769, 'Styrofoam boxes', 'Hinunangan', 10, 1, 1, '9.500', '95.000', 'Estimated', 52, '2026-05-06', '2026-05-05 16:00:00', '2026-05-05 16:00:00'),
(770, 'Plastic food containers', 'Hinunangan', 0, 0, 1, '27.900', '0.000', 'Estimated', 52, '2026-05-06', '2026-05-05 16:00:00', '2026-05-05 16:00:00'),
(771, 'Plastic plates', 'Hinunangan', 40, 1, 1, '8.400', '336.000', 'Estimated', 52, '2026-05-06', '2026-05-05 16:00:00', '2026-05-05 16:00:00'),
(772, 'Plastic utensils', 'Hinunangan', 50, 1, 1, '3.800', '190.000', 'Estimated', 52, '2026-05-06', '2026-05-05 16:00:00', '2026-05-05 16:00:00'),
(773, 'Sando bags', 'Hinunangan', 0, 0, 1, '8.170', '0.000', 'Estimated', 52, '2026-05-06', '2026-05-05 16:00:00', '2026-05-05 16:00:00'),
(774, 'Plastic food bags', 'Hinunangan', 3, 1, 1, '2.280', '6.840', 'Estimated', 52, '2026-05-06', '2026-05-05 16:00:00', '2026-05-05 16:00:00'),
(775, 'Condiment sachets', 'Hinunangan', 15, 1, 1, '0.800', '12.000', 'Estimated', 52, '2026-05-06', '2026-05-05 16:00:00', '2026-05-05 16:00:00'),
(776, 'Plastic cling wraps', 'Hinunangan', 0, 0, 1, '0.800', '0.000', 'Estimated', 52, '2026-05-06', '2026-05-05 16:00:00', '2026-05-05 16:00:00'),
(777, 'Plastic water bottles', 'Hinunangan', 52, 1, 1, '19.800', '1029.600', 'Estimated', 53, '2026-06-10', '2026-06-09 16:00:00', '2026-06-09 16:00:00'),
(778, 'Plastic cups', 'Hinunangan', 28, 1, 1, '8.400', '235.200', 'Estimated', 53, '2026-06-10', '2026-06-09 16:00:00', '2026-06-09 16:00:00'),
(779, 'Plastic straws', 'Hinunangan', 52, 1, 1, '0.600', '31.200', 'Estimated', 53, '2026-06-10', '2026-06-09 16:00:00', '2026-06-09 16:00:00'),
(780, 'Plastic stirrers', 'Hinunangan', 13, 1, 1, '1.900', '24.700', 'Estimated', 53, '2026-06-10', '2026-06-09 16:00:00', '2026-06-09 16:00:00'),
(781, 'Bread wrappers', 'Hinunangan', 0, 0, 1, '2.800', '0.000', 'Estimated', 53, '2026-06-10', '2026-06-09 16:00:00', '2026-06-09 16:00:00'),
(782, 'Snack wrappers', 'Hinunangan', 43, 1, 1, '12.300', '528.900', 'Estimated', 53, '2026-06-10', '2026-06-09 16:00:00', '2026-06-09 16:00:00'),
(783, 'Coffee sachets', 'Hinunangan', 0, 0, 1, '4.400', '0.000', 'Estimated', 53, '2026-06-10', '2026-06-09 16:00:00', '2026-06-09 16:00:00'),
(784, 'Plastic lids', 'Hinunangan', 38, 1, 1, '4.200', '159.600', 'Estimated', 53, '2026-06-10', '2026-06-09 16:00:00', '2026-06-09 16:00:00'),
(785, 'Styrofoam boxes', 'Hinunangan', 0, 0, 1, '9.500', '0.000', 'Estimated', 53, '2026-06-10', '2026-06-09 16:00:00', '2026-06-09 16:00:00'),
(786, 'Plastic food containers', 'Hinunangan', 7, 1, 1, '27.900', '195.300', 'Estimated', 53, '2026-06-10', '2026-06-09 16:00:00', '2026-06-09 16:00:00'),
(787, 'Plastic plates', 'Hinunangan', 70, 1, 1, '8.400', '588.000', 'Estimated', 53, '2026-06-10', '2026-06-09 16:00:00', '2026-06-09 16:00:00'),
(788, 'Plastic utensils', 'Hinunangan', 48, 1, 1, '3.800', '182.400', 'Estimated', 53, '2026-06-10', '2026-06-09 16:00:00', '2026-06-09 16:00:00'),
(789, 'Sando bags', 'Hinunangan', 0, 0, 1, '8.170', '0.000', 'Estimated', 53, '2026-06-10', '2026-06-09 16:00:00', '2026-06-09 16:00:00'),
(790, 'Plastic food bags', 'Hinunangan', 10, 1, 1, '2.280', '22.800', 'Estimated', 53, '2026-06-10', '2026-06-09 16:00:00', '2026-06-09 16:00:00'),
(791, 'Condiment sachets', 'Hinunangan', 7, 1, 1, '0.800', '5.600', 'Estimated', 53, '2026-06-10', '2026-06-09 16:00:00', '2026-06-09 16:00:00'),
(792, 'Plastic cling wraps', 'Hinunangan', 11, 1, 1, '0.800', '8.800', 'Estimated', 53, '2026-06-10', '2026-06-09 16:00:00', '2026-06-09 16:00:00'),
(793, 'Plastic water bottles', 'Hinunangan', 47, 1, 1, '19.800', '930.600', 'Estimated', 54, '2026-07-05', '2026-07-04 16:00:00', '2026-07-04 16:00:00'),
(794, 'Plastic cups', 'Hinunangan', 59, 1, 1, '8.400', '495.600', 'Estimated', 54, '2026-07-05', '2026-07-04 16:00:00', '2026-07-04 16:00:00'),
(795, 'Plastic straws', 'Hinunangan', 32, 1, 1, '0.600', '19.200', 'Estimated', 54, '2026-07-05', '2026-07-04 16:00:00', '2026-07-04 16:00:00'),
(796, 'Plastic stirrers', 'Hinunangan', 0, 0, 1, '1.900', '0.000', 'Estimated', 54, '2026-07-05', '2026-07-04 16:00:00', '2026-07-04 16:00:00'),
(797, 'Bread wrappers', 'Hinunangan', 0, 0, 1, '2.800', '0.000', 'Estimated', 54, '2026-07-05', '2026-07-04 16:00:00', '2026-07-04 16:00:00'),
(798, 'Snack wrappers', 'Hinunangan', 27, 1, 1, '12.300', '332.100', 'Estimated', 54, '2026-07-05', '2026-07-04 16:00:00', '2026-07-04 16:00:00'),
(799, 'Coffee sachets', 'Hinunangan', 0, 0, 1, '4.400', '0.000', 'Estimated', 54, '2026-07-05', '2026-07-04 16:00:00', '2026-07-04 16:00:00'),
(800, 'Plastic lids', 'Hinunangan', 77, 1, 1, '4.200', '323.400', 'Estimated', 54, '2026-07-05', '2026-07-04 16:00:00', '2026-07-04 16:00:00'),
(801, 'Styrofoam boxes', 'Hinunangan', 7, 1, 1, '9.500', '66.500', 'Estimated', 54, '2026-07-05', '2026-07-04 16:00:00', '2026-07-04 16:00:00'),
(802, 'Plastic food containers', 'Hinunangan', 0, 0, 1, '27.900', '0.000', 'Estimated', 54, '2026-07-05', '2026-07-04 16:00:00', '2026-07-04 16:00:00'),
(803, 'Plastic plates', 'Hinunangan', 51, 1, 1, '8.400', '428.400', 'Estimated', 54, '2026-07-05', '2026-07-04 16:00:00', '2026-07-04 16:00:00'),
(804, 'Plastic utensils', 'Hinunangan', 74, 1, 1, '3.800', '281.200', 'Estimated', 54, '2026-07-05', '2026-07-04 16:00:00', '2026-07-04 16:00:00'),
(805, 'Sando bags', 'Hinunangan', 9, 1, 1, '8.170', '73.530', 'Estimated', 54, '2026-07-05', '2026-07-04 16:00:00', '2026-07-04 16:00:00'),
(806, 'Plastic food bags', 'Hinunangan', 0, 0, 1, '2.280', '0.000', 'Estimated', 54, '2026-07-05', '2026-07-04 16:00:00', '2026-07-04 16:00:00'),
(807, 'Condiment sachets', 'Hinunangan', 0, 0, 1, '0.800', '0.000', 'Estimated', 54, '2026-07-05', '2026-07-04 16:00:00', '2026-07-04 16:00:00'),
(808, 'Plastic cling wraps', 'Hinunangan', 0, 0, 1, '0.800', '0.000', 'Estimated', 54, '2026-07-05', '2026-07-04 16:00:00', '2026-07-04 16:00:00'),
(809, 'Plastic water bottles', 'Hinunangan', 96, 1, 1, '19.800', '1900.800', 'Estimated', 55, '2026-08-07', '2026-08-06 16:00:00', '2026-08-06 16:00:00'),
(810, 'Plastic cups', 'Hinunangan', 87, 1, 1, '8.400', '730.800', 'Estimated', 55, '2026-08-07', '2026-08-06 16:00:00', '2026-08-06 16:00:00'),
(811, 'Plastic straws', 'Hinunangan', 105, 1, 1, '0.600', '63.000', 'Estimated', 55, '2026-08-07', '2026-08-06 16:00:00', '2026-08-06 16:00:00'),
(812, 'Plastic stirrers', 'Hinunangan', 0, 0, 1, '1.900', '0.000', 'Estimated', 55, '2026-08-07', '2026-08-06 16:00:00', '2026-08-06 16:00:00'),
(813, 'Bread wrappers', 'Hinunangan', 0, 0, 1, '2.800', '0.000', 'Estimated', 55, '2026-08-07', '2026-08-06 16:00:00', '2026-08-06 16:00:00'),
(814, 'Snack wrappers', 'Hinunangan', 62, 1, 1, '12.300', '762.600', 'Estimated', 55, '2026-08-07', '2026-08-06 16:00:00', '2026-08-06 16:00:00'),
(815, 'Coffee sachets', 'Hinunangan', 0, 0, 1, '4.400', '0.000', 'Estimated', 55, '2026-08-07', '2026-08-06 16:00:00', '2026-08-06 16:00:00'),
(816, 'Plastic lids', 'Hinunangan', 77, 1, 1, '4.200', '323.400', 'Estimated', 55, '2026-08-07', '2026-08-06 16:00:00', '2026-08-06 16:00:00'),
(817, 'Styrofoam boxes', 'Hinunangan', 0, 0, 1, '9.500', '0.000', 'Estimated', 55, '2026-08-07', '2026-08-06 16:00:00', '2026-08-06 16:00:00'),
(818, 'Plastic food containers', 'Hinunangan', 5, 1, 1, '27.900', '139.500', 'Estimated', 55, '2026-08-07', '2026-08-06 16:00:00', '2026-08-06 16:00:00'),
(819, 'Plastic plates', 'Hinunangan', 66, 1, 1, '8.400', '554.400', 'Estimated', 55, '2026-08-07', '2026-08-06 16:00:00', '2026-08-06 16:00:00'),
(820, 'Plastic utensils', 'Hinunangan', 49, 1, 1, '3.800', '186.200', 'Estimated', 55, '2026-08-07', '2026-08-06 16:00:00', '2026-08-06 16:00:00'),
(821, 'Sando bags', 'Hinunangan', 0, 0, 1, '8.170', '0.000', 'Estimated', 55, '2026-08-07', '2026-08-06 16:00:00', '2026-08-06 16:00:00'),
(822, 'Plastic food bags', 'Hinunangan', 15, 1, 1, '2.280', '34.200', 'Estimated', 55, '2026-08-07', '2026-08-06 16:00:00', '2026-08-06 16:00:00'),
(823, 'Condiment sachets', 'Hinunangan', 17, 1, 1, '0.800', '13.600', 'Estimated', 55, '2026-08-07', '2026-08-06 16:00:00', '2026-08-06 16:00:00'),
(824, 'Plastic cling wraps', 'Hinunangan', 9, 1, 1, '0.800', '7.200', 'Estimated', 55, '2026-08-07', '2026-08-06 16:00:00', '2026-08-06 16:00:00'),
(825, 'Plastic water bottles', 'Hinunangan', 58, 1, 1, '19.800', '1148.400', 'Estimated', 56, '2026-09-01', '2026-08-31 16:00:00', '2026-08-31 16:00:00'),
(826, 'Plastic cups', 'Hinunangan', 36, 1, 1, '8.400', '302.400', 'Estimated', 56, '2026-09-01', '2026-08-31 16:00:00', '2026-08-31 16:00:00'),
(827, 'Plastic straws', 'Hinunangan', 23, 1, 1, '0.600', '13.800', 'Estimated', 56, '2026-09-01', '2026-08-31 16:00:00', '2026-08-31 16:00:00'),
(828, 'Plastic stirrers', 'Hinunangan', 0, 0, 1, '1.900', '0.000', 'Estimated', 56, '2026-09-01', '2026-08-31 16:00:00', '2026-08-31 16:00:00'),
(829, 'Bread wrappers', 'Hinunangan', 8, 1, 1, '2.800', '22.400', 'Estimated', 56, '2026-09-01', '2026-08-31 16:00:00', '2026-08-31 16:00:00'),
(830, 'Snack wrappers', 'Hinunangan', 42, 1, 1, '12.300', '516.600', 'Estimated', 56, '2026-09-01', '2026-08-31 16:00:00', '2026-08-31 16:00:00');
INSERT INTO `plastic_item_measurements` (`id`, `item_name`, `campus`, `item_count`, `included`, `auto_calculated`, `grams_per_item`, `weight_grams`, `source`, `activity_id`, `measured_on`, `created_at`, `updated_at`) VALUES
(831, 'Coffee sachets', 'Hinunangan', 3, 1, 1, '4.400', '13.200', 'Estimated', 56, '2026-09-01', '2026-08-31 16:00:00', '2026-08-31 16:00:00'),
(832, 'Plastic lids', 'Hinunangan', 42, 1, 1, '4.200', '176.400', 'Estimated', 56, '2026-09-01', '2026-08-31 16:00:00', '2026-08-31 16:00:00'),
(833, 'Styrofoam boxes', 'Hinunangan', 0, 0, 1, '9.500', '0.000', 'Estimated', 56, '2026-09-01', '2026-08-31 16:00:00', '2026-08-31 16:00:00'),
(834, 'Plastic food containers', 'Hinunangan', 0, 0, 1, '27.900', '0.000', 'Estimated', 56, '2026-09-01', '2026-08-31 16:00:00', '2026-08-31 16:00:00'),
(835, 'Plastic plates', 'Hinunangan', 48, 1, 1, '8.400', '403.200', 'Estimated', 56, '2026-09-01', '2026-08-31 16:00:00', '2026-08-31 16:00:00'),
(836, 'Plastic utensils', 'Hinunangan', 64, 1, 1, '3.800', '243.200', 'Estimated', 56, '2026-09-01', '2026-08-31 16:00:00', '2026-08-31 16:00:00'),
(837, 'Sando bags', 'Hinunangan', 10, 1, 1, '8.170', '81.700', 'Estimated', 56, '2026-09-01', '2026-08-31 16:00:00', '2026-08-31 16:00:00'),
(838, 'Plastic food bags', 'Hinunangan', 0, 0, 1, '2.280', '0.000', 'Estimated', 56, '2026-09-01', '2026-08-31 16:00:00', '2026-08-31 16:00:00'),
(839, 'Condiment sachets', 'Hinunangan', 10, 1, 1, '0.800', '8.000', 'Estimated', 56, '2026-09-01', '2026-08-31 16:00:00', '2026-08-31 16:00:00'),
(840, 'Plastic cling wraps', 'Hinunangan', 7, 1, 1, '0.800', '5.600', 'Estimated', 56, '2026-09-01', '2026-08-31 16:00:00', '2026-08-31 16:00:00'),
(841, 'Plastic water bottles', 'Hinunangan', 69, 1, 1, '19.800', '1366.200', 'Estimated', 57, '2026-10-02', '2026-10-01 16:00:00', '2026-10-01 16:00:00'),
(842, 'Plastic cups', 'Hinunangan', 39, 1, 1, '8.400', '327.600', 'Estimated', 57, '2026-10-02', '2026-10-01 16:00:00', '2026-10-01 16:00:00'),
(843, 'Plastic straws', 'Hinunangan', 56, 1, 1, '0.600', '33.600', 'Estimated', 57, '2026-10-02', '2026-10-01 16:00:00', '2026-10-01 16:00:00'),
(844, 'Plastic stirrers', 'Hinunangan', 10, 1, 1, '1.900', '19.000', 'Estimated', 57, '2026-10-02', '2026-10-01 16:00:00', '2026-10-01 16:00:00'),
(845, 'Bread wrappers', 'Hinunangan', 0, 0, 1, '2.800', '0.000', 'Estimated', 57, '2026-10-02', '2026-10-01 16:00:00', '2026-10-01 16:00:00'),
(846, 'Snack wrappers', 'Hinunangan', 30, 1, 1, '12.300', '369.000', 'Estimated', 57, '2026-10-02', '2026-10-01 16:00:00', '2026-10-01 16:00:00'),
(847, 'Coffee sachets', 'Hinunangan', 0, 0, 1, '4.400', '0.000', 'Estimated', 57, '2026-10-02', '2026-10-01 16:00:00', '2026-10-01 16:00:00'),
(848, 'Plastic lids', 'Hinunangan', 32, 1, 1, '4.200', '134.400', 'Estimated', 57, '2026-10-02', '2026-10-01 16:00:00', '2026-10-01 16:00:00'),
(849, 'Styrofoam boxes', 'Hinunangan', 8, 1, 1, '9.500', '76.000', 'Estimated', 57, '2026-10-02', '2026-10-01 16:00:00', '2026-10-01 16:00:00'),
(850, 'Plastic food containers', 'Hinunangan', 0, 0, 1, '27.900', '0.000', 'Estimated', 57, '2026-10-02', '2026-10-01 16:00:00', '2026-10-01 16:00:00'),
(851, 'Plastic plates', 'Hinunangan', 60, 1, 1, '8.400', '504.000', 'Estimated', 57, '2026-10-02', '2026-10-01 16:00:00', '2026-10-01 16:00:00'),
(852, 'Plastic utensils', 'Hinunangan', 29, 1, 1, '3.800', '110.200', 'Estimated', 57, '2026-10-02', '2026-10-01 16:00:00', '2026-10-01 16:00:00'),
(853, 'Sando bags', 'Hinunangan', 12, 1, 1, '8.170', '98.040', 'Estimated', 57, '2026-10-02', '2026-10-01 16:00:00', '2026-10-01 16:00:00'),
(854, 'Plastic food bags', 'Hinunangan', 9, 1, 1, '2.280', '20.520', 'Estimated', 57, '2026-10-02', '2026-10-01 16:00:00', '2026-10-01 16:00:00'),
(855, 'Condiment sachets', 'Hinunangan', 0, 0, 1, '0.800', '0.000', 'Estimated', 57, '2026-10-02', '2026-10-01 16:00:00', '2026-10-01 16:00:00'),
(856, 'Plastic cling wraps', 'Hinunangan', 7, 1, 1, '0.800', '5.600', 'Estimated', 57, '2026-10-02', '2026-10-01 16:00:00', '2026-10-01 16:00:00'),
(857, 'Plastic water bottles', 'Hinunangan', 48, 1, 1, '19.800', '950.400', 'Estimated', 58, '2026-10-22', '2026-10-21 16:00:00', '2026-10-21 16:00:00'),
(858, 'Plastic cups', 'Hinunangan', 24, 1, 1, '8.400', '201.600', 'Estimated', 58, '2026-10-22', '2026-10-21 16:00:00', '2026-10-21 16:00:00'),
(859, 'Plastic straws', 'Hinunangan', 58, 1, 1, '0.600', '34.800', 'Estimated', 58, '2026-10-22', '2026-10-21 16:00:00', '2026-10-21 16:00:00'),
(860, 'Plastic stirrers', 'Hinunangan', 6, 1, 1, '1.900', '11.400', 'Estimated', 58, '2026-10-22', '2026-10-21 16:00:00', '2026-10-21 16:00:00'),
(861, 'Bread wrappers', 'Hinunangan', 0, 0, 1, '2.800', '0.000', 'Estimated', 58, '2026-10-22', '2026-10-21 16:00:00', '2026-10-21 16:00:00'),
(862, 'Snack wrappers', 'Hinunangan', 29, 1, 1, '12.300', '356.700', 'Estimated', 58, '2026-10-22', '2026-10-21 16:00:00', '2026-10-21 16:00:00'),
(863, 'Coffee sachets', 'Hinunangan', 0, 0, 1, '4.400', '0.000', 'Estimated', 58, '2026-10-22', '2026-10-21 16:00:00', '2026-10-21 16:00:00'),
(864, 'Plastic lids', 'Hinunangan', 31, 1, 1, '4.200', '130.200', 'Estimated', 58, '2026-10-22', '2026-10-21 16:00:00', '2026-10-21 16:00:00'),
(865, 'Styrofoam boxes', 'Hinunangan', 9, 1, 1, '9.500', '85.500', 'Estimated', 58, '2026-10-22', '2026-10-21 16:00:00', '2026-10-21 16:00:00'),
(866, 'Plastic food containers', 'Hinunangan', 7, 1, 1, '27.900', '195.300', 'Estimated', 58, '2026-10-22', '2026-10-21 16:00:00', '2026-10-21 16:00:00'),
(867, 'Plastic plates', 'Hinunangan', 61, 1, 1, '8.400', '512.400', 'Estimated', 58, '2026-10-22', '2026-10-21 16:00:00', '2026-10-21 16:00:00'),
(868, 'Plastic utensils', 'Hinunangan', 60, 1, 1, '3.800', '228.000', 'Estimated', 58, '2026-10-22', '2026-10-21 16:00:00', '2026-10-21 16:00:00'),
(869, 'Sando bags', 'Hinunangan', 3, 1, 1, '8.170', '24.510', 'Estimated', 58, '2026-10-22', '2026-10-21 16:00:00', '2026-10-21 16:00:00'),
(870, 'Plastic food bags', 'Hinunangan', 3, 1, 1, '2.280', '6.840', 'Estimated', 58, '2026-10-22', '2026-10-21 16:00:00', '2026-10-21 16:00:00'),
(871, 'Condiment sachets', 'Hinunangan', 9, 1, 1, '0.800', '7.200', 'Estimated', 58, '2026-10-22', '2026-10-21 16:00:00', '2026-10-21 16:00:00'),
(872, 'Plastic cling wraps', 'Hinunangan', 0, 0, 1, '0.800', '0.000', 'Estimated', 58, '2026-10-22', '2026-10-21 16:00:00', '2026-10-21 16:00:00'),
(873, 'Plastic water bottles', 'Hinunangan', 57, 1, 1, '19.800', '1128.600', 'Estimated', 59, '2026-11-20', '2026-11-19 16:00:00', '2026-11-19 16:00:00'),
(874, 'Plastic cups', 'Hinunangan', 73, 1, 1, '8.400', '613.200', 'Estimated', 59, '2026-11-20', '2026-11-19 16:00:00', '2026-11-19 16:00:00'),
(875, 'Plastic straws', 'Hinunangan', 46, 1, 1, '0.600', '27.600', 'Estimated', 59, '2026-11-20', '2026-11-19 16:00:00', '2026-11-19 16:00:00'),
(876, 'Plastic stirrers', 'Hinunangan', 0, 0, 1, '1.900', '0.000', 'Estimated', 59, '2026-11-20', '2026-11-19 16:00:00', '2026-11-19 16:00:00'),
(877, 'Bread wrappers', 'Hinunangan', 0, 0, 1, '2.800', '0.000', 'Estimated', 59, '2026-11-20', '2026-11-19 16:00:00', '2026-11-19 16:00:00'),
(878, 'Snack wrappers', 'Hinunangan', 32, 1, 1, '12.300', '393.600', 'Estimated', 59, '2026-11-20', '2026-11-19 16:00:00', '2026-11-19 16:00:00'),
(879, 'Coffee sachets', 'Hinunangan', 0, 0, 1, '4.400', '0.000', 'Estimated', 59, '2026-11-20', '2026-11-19 16:00:00', '2026-11-19 16:00:00'),
(880, 'Plastic lids', 'Hinunangan', 37, 1, 1, '4.200', '155.400', 'Estimated', 59, '2026-11-20', '2026-11-19 16:00:00', '2026-11-19 16:00:00'),
(881, 'Styrofoam boxes', 'Hinunangan', 8, 1, 1, '9.500', '76.000', 'Estimated', 59, '2026-11-20', '2026-11-19 16:00:00', '2026-11-19 16:00:00'),
(882, 'Plastic food containers', 'Hinunangan', 10, 1, 1, '27.900', '279.000', 'Estimated', 59, '2026-11-20', '2026-11-19 16:00:00', '2026-11-19 16:00:00'),
(883, 'Plastic plates', 'Hinunangan', 55, 1, 1, '8.400', '462.000', 'Estimated', 59, '2026-11-20', '2026-11-19 16:00:00', '2026-11-19 16:00:00'),
(884, 'Plastic utensils', 'Hinunangan', 41, 1, 1, '3.800', '155.800', 'Estimated', 59, '2026-11-20', '2026-11-19 16:00:00', '2026-11-19 16:00:00'),
(885, 'Sando bags', 'Hinunangan', 0, 0, 1, '8.170', '0.000', 'Estimated', 59, '2026-11-20', '2026-11-19 16:00:00', '2026-11-19 16:00:00'),
(886, 'Plastic food bags', 'Hinunangan', 7, 1, 1, '2.280', '15.960', 'Estimated', 59, '2026-11-20', '2026-11-19 16:00:00', '2026-11-19 16:00:00'),
(887, 'Condiment sachets', 'Hinunangan', 4, 1, 1, '0.800', '3.200', 'Estimated', 59, '2026-11-20', '2026-11-19 16:00:00', '2026-11-19 16:00:00'),
(888, 'Plastic cling wraps', 'Hinunangan', 4, 1, 1, '0.800', '3.200', 'Estimated', 59, '2026-11-20', '2026-11-19 16:00:00', '2026-11-19 16:00:00'),
(889, 'Plastic water bottles', 'Hinunangan', 56, 1, 1, NULL, '1108.800', 'Estimated', 60, '2026-12-20', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(890, 'Plastic cups', 'Hinunangan', 56, 1, 1, NULL, '470.400', 'Estimated', 60, '2026-12-20', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(891, 'Plastic straws', 'Hinunangan', 44, 1, 1, NULL, '26.400', 'Estimated', 60, '2026-12-20', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(892, 'Plastic stirrers', 'Hinunangan', 0, 0, 1, NULL, '0.000', 'Estimated', 60, '2026-12-20', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(893, 'Bread wrappers', 'Hinunangan', 14, 1, 1, NULL, '39.200', 'Estimated', 60, '2026-12-20', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(894, 'Snack wrappers', 'Hinunangan', 41, 1, 1, NULL, '504.300', 'Estimated', 60, '2026-12-20', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(895, 'Coffee sachets', 'Hinunangan', 15, 1, 1, NULL, '66.000', 'Estimated', 60, '2026-12-20', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(896, 'Plastic lids', 'Hinunangan', 77, 1, 1, NULL, '323.400', 'Estimated', 60, '2026-12-20', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(897, 'Styrofoam boxes', 'Hinunangan', 14, 1, 1, NULL, '133.000', 'Estimated', 60, '2026-12-20', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(898, 'Plastic food containers', 'Hinunangan', 0, 0, 1, NULL, '0.000', 'Estimated', 60, '2026-12-20', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(899, 'Plastic plates', 'Hinunangan', 52, 1, 1, NULL, '436.800', 'Estimated', 60, '2026-12-20', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(900, 'Plastic utensils', 'Hinunangan', 97, 1, 1, NULL, '368.600', 'Estimated', 60, '2026-12-20', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(901, 'Sando bags', 'Hinunangan', 11, 1, 1, NULL, '89.870', 'Estimated', 60, '2026-12-20', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(902, 'Plastic food bags', 'Hinunangan', 0, 0, 1, NULL, '0.000', 'Estimated', 60, '2026-12-20', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(903, 'Condiment sachets', 'Hinunangan', 4, 1, 1, NULL, '3.200', 'Estimated', 60, '2026-12-20', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(904, 'Plastic cling wraps', 'Hinunangan', 4, 1, 1, NULL, '3.200', 'Estimated', 60, '2026-12-20', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(905, 'Plastic water bottles', 'Hinunangan', 56, 1, 1, NULL, '1108.800', 'Estimated', 61, '2027-01-16', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(906, 'Plastic cups', 'Hinunangan', 40, 1, 1, NULL, '336.000', 'Estimated', 61, '2027-01-16', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(907, 'Plastic straws', 'Hinunangan', 52, 1, 1, NULL, '31.200', 'Estimated', 61, '2027-01-16', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(908, 'Plastic stirrers', 'Hinunangan', 5, 1, 1, NULL, '9.500', 'Estimated', 61, '2027-01-16', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(909, 'Bread wrappers', 'Hinunangan', 11, 1, 1, NULL, '30.800', 'Estimated', 61, '2027-01-16', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(910, 'Snack wrappers', 'Hinunangan', 40, 1, 1, NULL, '492.000', 'Estimated', 61, '2027-01-16', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(911, 'Coffee sachets', 'Hinunangan', 0, 0, 1, NULL, '0.000', 'Estimated', 61, '2027-01-16', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(912, 'Plastic lids', 'Hinunangan', 82, 1, 1, NULL, '344.400', 'Estimated', 61, '2027-01-16', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(913, 'Styrofoam boxes', 'Hinunangan', 3, 1, 1, NULL, '28.500', 'Estimated', 61, '2027-01-16', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(914, 'Plastic food containers', 'Hinunangan', 0, 0, 1, NULL, '0.000', 'Estimated', 61, '2027-01-16', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(915, 'Plastic plates', 'Hinunangan', 71, 1, 1, NULL, '596.400', 'Estimated', 61, '2027-01-16', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(916, 'Plastic utensils', 'Hinunangan', 63, 1, 1, NULL, '239.400', 'Estimated', 61, '2027-01-16', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(917, 'Sando bags', 'Hinunangan', 12, 1, 1, NULL, '98.040', 'Estimated', 61, '2027-01-16', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(918, 'Plastic food bags', 'Hinunangan', 0, 0, 1, NULL, '0.000', 'Estimated', 61, '2027-01-16', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(919, 'Condiment sachets', 'Hinunangan', 2, 1, 1, NULL, '1.600', 'Estimated', 61, '2027-01-16', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(920, 'Plastic cling wraps', 'Hinunangan', 9, 1, 1, NULL, '7.200', 'Estimated', 61, '2027-01-16', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(921, 'Plastic water bottles', 'Maasin City', 167, 1, 1, '19.800', '3306.600', 'Estimated', 62, '2026-05-11', '2026-05-10 16:00:00', '2026-05-10 16:00:00'),
(922, 'Plastic cups', 'Maasin City', 85, 1, 1, '8.400', '714.000', 'Estimated', 62, '2026-05-11', '2026-05-10 16:00:00', '2026-05-10 16:00:00'),
(923, 'Plastic straws', 'Maasin City', 99, 1, 1, '0.600', '59.400', 'Estimated', 62, '2026-05-11', '2026-05-10 16:00:00', '2026-05-10 16:00:00'),
(924, 'Plastic stirrers', 'Maasin City', 26, 1, 1, '1.900', '49.400', 'Estimated', 62, '2026-05-11', '2026-05-10 16:00:00', '2026-05-10 16:00:00'),
(925, 'Bread wrappers', 'Maasin City', 14, 1, 1, '2.800', '39.200', 'Estimated', 62, '2026-05-11', '2026-05-10 16:00:00', '2026-05-10 16:00:00'),
(926, 'Snack wrappers', 'Maasin City', 99, 1, 1, '12.300', '1217.700', 'Estimated', 62, '2026-05-11', '2026-05-10 16:00:00', '2026-05-10 16:00:00'),
(927, 'Coffee sachets', 'Maasin City', 20, 1, 1, '4.400', '88.000', 'Estimated', 62, '2026-05-11', '2026-05-10 16:00:00', '2026-05-10 16:00:00'),
(928, 'Plastic lids', 'Maasin City', 124, 1, 1, '4.200', '520.800', 'Estimated', 62, '2026-05-11', '2026-05-10 16:00:00', '2026-05-10 16:00:00'),
(929, 'Styrofoam boxes', 'Maasin City', 0, 0, 1, '9.500', '0.000', 'Estimated', 62, '2026-05-11', '2026-05-10 16:00:00', '2026-05-10 16:00:00'),
(930, 'Plastic food containers', 'Maasin City', 20, 1, 1, '27.900', '558.000', 'Estimated', 62, '2026-05-11', '2026-05-10 16:00:00', '2026-05-10 16:00:00'),
(931, 'Plastic plates', 'Maasin City', 107, 1, 1, '8.400', '898.800', 'Estimated', 62, '2026-05-11', '2026-05-10 16:00:00', '2026-05-10 16:00:00'),
(932, 'Plastic utensils', 'Maasin City', 111, 1, 1, '3.800', '421.800', 'Estimated', 62, '2026-05-11', '2026-05-10 16:00:00', '2026-05-10 16:00:00'),
(933, 'Sando bags', 'Maasin City', 0, 0, 1, '8.170', '0.000', 'Estimated', 62, '2026-05-11', '2026-05-10 16:00:00', '2026-05-10 16:00:00'),
(934, 'Plastic food bags', 'Maasin City', 0, 0, 1, '2.280', '0.000', 'Estimated', 62, '2026-05-11', '2026-05-10 16:00:00', '2026-05-10 16:00:00'),
(935, 'Condiment sachets', 'Maasin City', 19, 1, 1, '0.800', '15.200', 'Estimated', 62, '2026-05-11', '2026-05-10 16:00:00', '2026-05-10 16:00:00'),
(936, 'Plastic cling wraps', 'Maasin City', 8, 1, 1, '0.800', '6.400', 'Estimated', 62, '2026-05-11', '2026-05-10 16:00:00', '2026-05-10 16:00:00'),
(937, 'Plastic water bottles', 'Maasin City', 223, 1, 1, '19.800', '4415.400', 'Estimated', 63, '2026-06-05', '2026-06-04 16:00:00', '2026-06-04 16:00:00'),
(938, 'Plastic cups', 'Maasin City', 165, 1, 1, '8.400', '1386.000', 'Estimated', 63, '2026-06-05', '2026-06-04 16:00:00', '2026-06-04 16:00:00'),
(939, 'Plastic straws', 'Maasin City', 188, 1, 1, '0.600', '112.800', 'Estimated', 63, '2026-06-05', '2026-06-04 16:00:00', '2026-06-04 16:00:00'),
(940, 'Plastic stirrers', 'Maasin City', 0, 0, 1, '1.900', '0.000', 'Estimated', 63, '2026-06-05', '2026-06-04 16:00:00', '2026-06-04 16:00:00'),
(941, 'Bread wrappers', 'Maasin City', 34, 1, 1, '2.800', '95.200', 'Estimated', 63, '2026-06-05', '2026-06-04 16:00:00', '2026-06-04 16:00:00'),
(942, 'Snack wrappers', 'Maasin City', 186, 1, 1, '12.300', '2287.800', 'Estimated', 63, '2026-06-05', '2026-06-04 16:00:00', '2026-06-04 16:00:00'),
(943, 'Coffee sachets', 'Maasin City', 4, 1, 1, '4.400', '17.600', 'Estimated', 63, '2026-06-05', '2026-06-04 16:00:00', '2026-06-04 16:00:00'),
(944, 'Plastic lids', 'Maasin City', 83, 1, 1, '4.200', '348.600', 'Estimated', 63, '2026-06-05', '2026-06-04 16:00:00', '2026-06-04 16:00:00'),
(945, 'Styrofoam boxes', 'Maasin City', 4, 1, 1, '9.500', '38.000', 'Estimated', 63, '2026-06-05', '2026-06-04 16:00:00', '2026-06-04 16:00:00'),
(946, 'Plastic food containers', 'Maasin City', 15, 1, 1, '27.900', '418.500', 'Estimated', 63, '2026-06-05', '2026-06-04 16:00:00', '2026-06-04 16:00:00'),
(947, 'Plastic plates', 'Maasin City', 188, 1, 1, '8.400', '1579.200', 'Estimated', 63, '2026-06-05', '2026-06-04 16:00:00', '2026-06-04 16:00:00'),
(948, 'Plastic utensils', 'Maasin City', 92, 1, 1, '3.800', '349.600', 'Estimated', 63, '2026-06-05', '2026-06-04 16:00:00', '2026-06-04 16:00:00'),
(949, 'Sando bags', 'Maasin City', 4, 1, 1, '8.170', '32.680', 'Estimated', 63, '2026-06-05', '2026-06-04 16:00:00', '2026-06-04 16:00:00'),
(950, 'Plastic food bags', 'Maasin City', 27, 1, 1, '2.280', '61.560', 'Estimated', 63, '2026-06-05', '2026-06-04 16:00:00', '2026-06-04 16:00:00'),
(951, 'Condiment sachets', 'Maasin City', 34, 1, 1, '0.800', '27.200', 'Estimated', 63, '2026-06-05', '2026-06-04 16:00:00', '2026-06-04 16:00:00'),
(952, 'Plastic cling wraps', 'Maasin City', 19, 1, 1, '0.800', '15.200', 'Estimated', 63, '2026-06-05', '2026-06-04 16:00:00', '2026-06-04 16:00:00'),
(953, 'Plastic water bottles', 'Maasin City', 90, 1, 1, '19.800', '1782.000', 'Estimated', 64, '2026-07-03', '2026-07-02 16:00:00', '2026-07-02 16:00:00'),
(954, 'Plastic cups', 'Maasin City', 98, 1, 1, '8.400', '823.200', 'Estimated', 64, '2026-07-03', '2026-07-02 16:00:00', '2026-07-02 16:00:00'),
(955, 'Plastic straws', 'Maasin City', 70, 1, 1, '0.600', '42.000', 'Estimated', 64, '2026-07-03', '2026-07-02 16:00:00', '2026-07-02 16:00:00'),
(956, 'Plastic stirrers', 'Maasin City', 3, 1, 1, '1.900', '5.700', 'Estimated', 64, '2026-07-03', '2026-07-02 16:00:00', '2026-07-02 16:00:00'),
(957, 'Bread wrappers', 'Maasin City', 16, 1, 1, '2.800', '44.800', 'Estimated', 64, '2026-07-03', '2026-07-02 16:00:00', '2026-07-02 16:00:00'),
(958, 'Snack wrappers', 'Maasin City', 122, 1, 1, '12.300', '1500.600', 'Estimated', 64, '2026-07-03', '2026-07-02 16:00:00', '2026-07-02 16:00:00'),
(959, 'Coffee sachets', 'Maasin City', 19, 1, 1, '4.400', '83.600', 'Estimated', 64, '2026-07-03', '2026-07-02 16:00:00', '2026-07-02 16:00:00'),
(960, 'Plastic lids', 'Maasin City', 113, 1, 1, '4.200', '474.600', 'Estimated', 64, '2026-07-03', '2026-07-02 16:00:00', '2026-07-02 16:00:00'),
(961, 'Styrofoam boxes', 'Maasin City', 7, 1, 1, '9.500', '66.500', 'Estimated', 64, '2026-07-03', '2026-07-02 16:00:00', '2026-07-02 16:00:00'),
(962, 'Plastic food containers', 'Maasin City', 21, 1, 1, '27.900', '585.900', 'Estimated', 64, '2026-07-03', '2026-07-02 16:00:00', '2026-07-02 16:00:00'),
(963, 'Plastic plates', 'Maasin City', 69, 1, 1, '8.400', '579.600', 'Estimated', 64, '2026-07-03', '2026-07-02 16:00:00', '2026-07-02 16:00:00'),
(964, 'Plastic utensils', 'Maasin City', 102, 1, 1, '3.800', '387.600', 'Estimated', 64, '2026-07-03', '2026-07-02 16:00:00', '2026-07-02 16:00:00'),
(965, 'Sando bags', 'Maasin City', 0, 0, 1, '8.170', '0.000', 'Estimated', 64, '2026-07-03', '2026-07-02 16:00:00', '2026-07-02 16:00:00'),
(966, 'Plastic food bags', 'Maasin City', 21, 1, 1, '2.280', '47.880', 'Estimated', 64, '2026-07-03', '2026-07-02 16:00:00', '2026-07-02 16:00:00'),
(967, 'Condiment sachets', 'Maasin City', 2, 1, 1, '0.800', '1.600', 'Estimated', 64, '2026-07-03', '2026-07-02 16:00:00', '2026-07-02 16:00:00'),
(968, 'Plastic cling wraps', 'Maasin City', 21, 1, 1, '0.800', '16.800', 'Estimated', 64, '2026-07-03', '2026-07-02 16:00:00', '2026-07-02 16:00:00'),
(969, 'Plastic water bottles', 'Maasin City', 133, 1, 1, '19.800', '2633.400', 'Estimated', 65, '2026-08-05', '2026-08-04 16:00:00', '2026-08-04 16:00:00'),
(970, 'Plastic cups', 'Maasin City', 152, 1, 1, '8.400', '1276.800', 'Estimated', 65, '2026-08-05', '2026-08-04 16:00:00', '2026-08-04 16:00:00'),
(971, 'Plastic straws', 'Maasin City', 178, 1, 1, '0.600', '106.800', 'Estimated', 65, '2026-08-05', '2026-08-04 16:00:00', '2026-08-04 16:00:00'),
(972, 'Plastic stirrers', 'Maasin City', 35, 1, 1, '1.900', '66.500', 'Estimated', 65, '2026-08-05', '2026-08-04 16:00:00', '2026-08-04 16:00:00'),
(973, 'Bread wrappers', 'Maasin City', 9, 1, 1, '2.800', '25.200', 'Estimated', 65, '2026-08-05', '2026-08-04 16:00:00', '2026-08-04 16:00:00'),
(974, 'Snack wrappers', 'Maasin City', 83, 1, 1, '12.300', '1020.900', 'Estimated', 65, '2026-08-05', '2026-08-04 16:00:00', '2026-08-04 16:00:00'),
(975, 'Coffee sachets', 'Maasin City', 8, 1, 1, '4.400', '35.200', 'Estimated', 65, '2026-08-05', '2026-08-04 16:00:00', '2026-08-04 16:00:00'),
(976, 'Plastic lids', 'Maasin City', 143, 1, 1, '4.200', '600.600', 'Estimated', 65, '2026-08-05', '2026-08-04 16:00:00', '2026-08-04 16:00:00'),
(977, 'Styrofoam boxes', 'Maasin City', 24, 1, 1, '9.500', '228.000', 'Estimated', 65, '2026-08-05', '2026-08-04 16:00:00', '2026-08-04 16:00:00'),
(978, 'Plastic food containers', 'Maasin City', 9, 1, 1, '27.900', '251.100', 'Estimated', 65, '2026-08-05', '2026-08-04 16:00:00', '2026-08-04 16:00:00'),
(979, 'Plastic plates', 'Maasin City', 201, 1, 1, '8.400', '1688.400', 'Estimated', 65, '2026-08-05', '2026-08-04 16:00:00', '2026-08-04 16:00:00'),
(980, 'Plastic utensils', 'Maasin City', 161, 1, 1, '3.800', '611.800', 'Estimated', 65, '2026-08-05', '2026-08-04 16:00:00', '2026-08-04 16:00:00'),
(981, 'Sando bags', 'Maasin City', 8, 1, 1, '8.170', '65.360', 'Estimated', 65, '2026-08-05', '2026-08-04 16:00:00', '2026-08-04 16:00:00'),
(982, 'Plastic food bags', 'Maasin City', 0, 0, 1, '2.280', '0.000', 'Estimated', 65, '2026-08-05', '2026-08-04 16:00:00', '2026-08-04 16:00:00'),
(983, 'Condiment sachets', 'Maasin City', 17, 1, 1, '0.800', '13.600', 'Estimated', 65, '2026-08-05', '2026-08-04 16:00:00', '2026-08-04 16:00:00'),
(984, 'Plastic cling wraps', 'Maasin City', 0, 0, 1, '0.800', '0.000', 'Estimated', 65, '2026-08-05', '2026-08-04 16:00:00', '2026-08-04 16:00:00'),
(985, 'Plastic water bottles', 'Maasin City', 102, 1, 1, '19.800', '2019.600', 'Estimated', 66, '2026-09-06', '2026-09-05 16:00:00', '2026-09-05 16:00:00'),
(986, 'Plastic cups', 'Maasin City', 135, 1, 1, '8.400', '1134.000', 'Estimated', 66, '2026-09-06', '2026-09-05 16:00:00', '2026-09-05 16:00:00'),
(987, 'Plastic straws', 'Maasin City', 140, 1, 1, '0.600', '84.000', 'Estimated', 66, '2026-09-06', '2026-09-05 16:00:00', '2026-09-05 16:00:00'),
(988, 'Plastic stirrers', 'Maasin City', 17, 1, 1, '1.900', '32.300', 'Estimated', 66, '2026-09-06', '2026-09-05 16:00:00', '2026-09-05 16:00:00'),
(989, 'Bread wrappers', 'Maasin City', 0, 0, 1, '2.800', '0.000', 'Estimated', 66, '2026-09-06', '2026-09-05 16:00:00', '2026-09-05 16:00:00'),
(990, 'Snack wrappers', 'Maasin City', 159, 1, 1, '12.300', '1955.700', 'Estimated', 66, '2026-09-06', '2026-09-05 16:00:00', '2026-09-05 16:00:00'),
(991, 'Coffee sachets', 'Maasin City', 0, 0, 1, '4.400', '0.000', 'Estimated', 66, '2026-09-06', '2026-09-05 16:00:00', '2026-09-05 16:00:00'),
(992, 'Plastic lids', 'Maasin City', 126, 1, 1, '4.200', '529.200', 'Estimated', 66, '2026-09-06', '2026-09-05 16:00:00', '2026-09-05 16:00:00'),
(993, 'Styrofoam boxes', 'Maasin City', 0, 0, 1, '9.500', '0.000', 'Estimated', 66, '2026-09-06', '2026-09-05 16:00:00', '2026-09-05 16:00:00'),
(994, 'Plastic food containers', 'Maasin City', 0, 0, 1, '27.900', '0.000', 'Estimated', 66, '2026-09-06', '2026-09-05 16:00:00', '2026-09-05 16:00:00'),
(995, 'Plastic plates', 'Maasin City', 102, 1, 1, '8.400', '856.800', 'Estimated', 66, '2026-09-06', '2026-09-05 16:00:00', '2026-09-05 16:00:00'),
(996, 'Plastic utensils', 'Maasin City', 86, 1, 1, '3.800', '326.800', 'Estimated', 66, '2026-09-06', '2026-09-05 16:00:00', '2026-09-05 16:00:00'),
(997, 'Sando bags', 'Maasin City', 27, 1, 1, '8.170', '220.590', 'Estimated', 66, '2026-09-06', '2026-09-05 16:00:00', '2026-09-05 16:00:00'),
(998, 'Plastic food bags', 'Maasin City', 3, 1, 1, '2.280', '6.840', 'Estimated', 66, '2026-09-06', '2026-09-05 16:00:00', '2026-09-05 16:00:00'),
(999, 'Condiment sachets', 'Maasin City', 24, 1, 1, '0.800', '19.200', 'Estimated', 66, '2026-09-06', '2026-09-05 16:00:00', '2026-09-05 16:00:00'),
(1000, 'Plastic cling wraps', 'Maasin City', 0, 0, 1, '0.800', '0.000', 'Estimated', 66, '2026-09-06', '2026-09-05 16:00:00', '2026-09-05 16:00:00'),
(1001, 'Plastic water bottles', 'Maasin City', 122, 1, 1, '19.800', '2415.600', 'Estimated', 67, '2026-09-26', '2026-09-25 16:00:00', '2026-09-25 16:00:00'),
(1002, 'Plastic cups', 'Maasin City', 180, 1, 1, '8.400', '1512.000', 'Estimated', 67, '2026-09-26', '2026-09-25 16:00:00', '2026-09-25 16:00:00'),
(1003, 'Plastic straws', 'Maasin City', 166, 1, 1, '0.600', '99.600', 'Estimated', 67, '2026-09-26', '2026-09-25 16:00:00', '2026-09-25 16:00:00'),
(1004, 'Plastic stirrers', 'Maasin City', 7, 1, 1, '1.900', '13.300', 'Estimated', 67, '2026-09-26', '2026-09-25 16:00:00', '2026-09-25 16:00:00'),
(1005, 'Bread wrappers', 'Maasin City', 0, 0, 1, '2.800', '0.000', 'Estimated', 67, '2026-09-26', '2026-09-25 16:00:00', '2026-09-25 16:00:00'),
(1006, 'Snack wrappers', 'Maasin City', 157, 1, 1, '12.300', '1931.100', 'Estimated', 67, '2026-09-26', '2026-09-25 16:00:00', '2026-09-25 16:00:00'),
(1007, 'Coffee sachets', 'Maasin City', 16, 1, 1, '4.400', '70.400', 'Estimated', 67, '2026-09-26', '2026-09-25 16:00:00', '2026-09-25 16:00:00'),
(1008, 'Plastic lids', 'Maasin City', 162, 1, 1, '4.200', '680.400', 'Estimated', 67, '2026-09-26', '2026-09-25 16:00:00', '2026-09-25 16:00:00'),
(1009, 'Styrofoam boxes', 'Maasin City', 14, 1, 1, '9.500', '133.000', 'Estimated', 67, '2026-09-26', '2026-09-25 16:00:00', '2026-09-25 16:00:00'),
(1010, 'Plastic food containers', 'Maasin City', 20, 1, 1, '27.900', '558.000', 'Estimated', 67, '2026-09-26', '2026-09-25 16:00:00', '2026-09-25 16:00:00'),
(1011, 'Plastic plates', 'Maasin City', 138, 1, 1, '8.400', '1159.200', 'Estimated', 67, '2026-09-26', '2026-09-25 16:00:00', '2026-09-25 16:00:00'),
(1012, 'Plastic utensils', 'Maasin City', 151, 1, 1, '3.800', '573.800', 'Estimated', 67, '2026-09-26', '2026-09-25 16:00:00', '2026-09-25 16:00:00'),
(1013, 'Sando bags', 'Maasin City', 28, 1, 1, '8.170', '228.760', 'Estimated', 67, '2026-09-26', '2026-09-25 16:00:00', '2026-09-25 16:00:00'),
(1014, 'Plastic food bags', 'Maasin City', 18, 1, 1, '2.280', '41.040', 'Estimated', 67, '2026-09-26', '2026-09-25 16:00:00', '2026-09-25 16:00:00'),
(1015, 'Condiment sachets', 'Maasin City', 0, 0, 1, '0.800', '0.000', 'Estimated', 67, '2026-09-26', '2026-09-25 16:00:00', '2026-09-25 16:00:00'),
(1016, 'Plastic cling wraps', 'Maasin City', 14, 1, 1, '0.800', '11.200', 'Estimated', 67, '2026-09-26', '2026-09-25 16:00:00', '2026-09-25 16:00:00'),
(1017, 'Plastic water bottles', 'Maasin City', 109, 1, 1, '19.800', '2158.200', 'Estimated', 68, '2026-10-25', '2026-10-24 16:00:00', '2026-10-24 16:00:00'),
(1018, 'Plastic cups', 'Maasin City', 157, 1, 1, '8.400', '1318.800', 'Estimated', 68, '2026-10-25', '2026-10-24 16:00:00', '2026-10-24 16:00:00'),
(1019, 'Plastic straws', 'Maasin City', 112, 1, 1, '0.600', '67.200', 'Estimated', 68, '2026-10-25', '2026-10-24 16:00:00', '2026-10-24 16:00:00'),
(1020, 'Plastic stirrers', 'Maasin City', 0, 0, 1, '1.900', '0.000', 'Estimated', 68, '2026-10-25', '2026-10-24 16:00:00', '2026-10-24 16:00:00'),
(1021, 'Bread wrappers', 'Maasin City', 0, 0, 1, '2.800', '0.000', 'Estimated', 68, '2026-10-25', '2026-10-24 16:00:00', '2026-10-24 16:00:00'),
(1022, 'Snack wrappers', 'Maasin City', 133, 1, 1, '12.300', '1635.900', 'Estimated', 68, '2026-10-25', '2026-10-24 16:00:00', '2026-10-24 16:00:00'),
(1023, 'Coffee sachets', 'Maasin City', 0, 0, 1, '4.400', '0.000', 'Estimated', 68, '2026-10-25', '2026-10-24 16:00:00', '2026-10-24 16:00:00'),
(1024, 'Plastic lids', 'Maasin City', 63, 1, 1, '4.200', '264.600', 'Estimated', 68, '2026-10-25', '2026-10-24 16:00:00', '2026-10-24 16:00:00'),
(1025, 'Styrofoam boxes', 'Maasin City', 22, 1, 1, '9.500', '209.000', 'Estimated', 68, '2026-10-25', '2026-10-24 16:00:00', '2026-10-24 16:00:00'),
(1026, 'Plastic food containers', 'Maasin City', 3, 1, 1, '27.900', '83.700', 'Estimated', 68, '2026-10-25', '2026-10-24 16:00:00', '2026-10-24 16:00:00'),
(1027, 'Plastic plates', 'Maasin City', 140, 1, 1, '8.400', '1176.000', 'Estimated', 68, '2026-10-25', '2026-10-24 16:00:00', '2026-10-24 16:00:00'),
(1028, 'Plastic utensils', 'Maasin City', 119, 1, 1, '3.800', '452.200', 'Estimated', 68, '2026-10-25', '2026-10-24 16:00:00', '2026-10-24 16:00:00'),
(1029, 'Sando bags', 'Maasin City', 7, 1, 1, '8.170', '57.190', 'Estimated', 68, '2026-10-25', '2026-10-24 16:00:00', '2026-10-24 16:00:00'),
(1030, 'Plastic food bags', 'Maasin City', 5, 1, 1, '2.280', '11.400', 'Estimated', 68, '2026-10-25', '2026-10-24 16:00:00', '2026-10-24 16:00:00'),
(1031, 'Condiment sachets', 'Maasin City', 7, 1, 1, '0.800', '5.600', 'Estimated', 68, '2026-10-25', '2026-10-24 16:00:00', '2026-10-24 16:00:00'),
(1032, 'Plastic cling wraps', 'Maasin City', 17, 1, 1, '0.800', '13.600', 'Estimated', 68, '2026-10-25', '2026-10-24 16:00:00', '2026-10-24 16:00:00'),
(1033, 'Plastic water bottles', 'Maasin City', 140, 1, 1, '19.800', '2772.000', 'Estimated', 69, '2026-11-22', '2026-11-21 16:00:00', '2026-11-21 16:00:00'),
(1034, 'Plastic cups', 'Maasin City', 133, 1, 1, '8.400', '1117.200', 'Estimated', 69, '2026-11-22', '2026-11-21 16:00:00', '2026-11-21 16:00:00'),
(1035, 'Plastic straws', 'Maasin City', 66, 1, 1, '0.600', '39.600', 'Estimated', 69, '2026-11-22', '2026-11-21 16:00:00', '2026-11-21 16:00:00'),
(1036, 'Plastic stirrers', 'Maasin City', 26, 1, 1, '1.900', '49.400', 'Estimated', 69, '2026-11-22', '2026-11-21 16:00:00', '2026-11-21 16:00:00'),
(1037, 'Bread wrappers', 'Maasin City', 21, 1, 1, '2.800', '58.800', 'Estimated', 69, '2026-11-22', '2026-11-21 16:00:00', '2026-11-21 16:00:00'),
(1038, 'Snack wrappers', 'Maasin City', 76, 1, 1, '12.300', '934.800', 'Estimated', 69, '2026-11-22', '2026-11-21 16:00:00', '2026-11-21 16:00:00'),
(1039, 'Coffee sachets', 'Maasin City', 0, 0, 1, '4.400', '0.000', 'Estimated', 69, '2026-11-22', '2026-11-21 16:00:00', '2026-11-21 16:00:00'),
(1040, 'Plastic lids', 'Maasin City', 124, 1, 1, '4.200', '520.800', 'Estimated', 69, '2026-11-22', '2026-11-21 16:00:00', '2026-11-21 16:00:00'),
(1041, 'Styrofoam boxes', 'Maasin City', 0, 0, 1, '9.500', '0.000', 'Estimated', 69, '2026-11-22', '2026-11-21 16:00:00', '2026-11-21 16:00:00'),
(1042, 'Plastic food containers', 'Maasin City', 0, 0, 1, '27.900', '0.000', 'Estimated', 69, '2026-11-22', '2026-11-21 16:00:00', '2026-11-21 16:00:00'),
(1043, 'Plastic plates', 'Maasin City', 144, 1, 1, '8.400', '1209.600', 'Estimated', 69, '2026-11-22', '2026-11-21 16:00:00', '2026-11-21 16:00:00'),
(1044, 'Plastic utensils', 'Maasin City', 111, 1, 1, '3.800', '421.800', 'Estimated', 69, '2026-11-22', '2026-11-21 16:00:00', '2026-11-21 16:00:00'),
(1045, 'Sando bags', 'Maasin City', 24, 1, 1, '8.170', '196.080', 'Estimated', 69, '2026-11-22', '2026-11-21 16:00:00', '2026-11-21 16:00:00'),
(1046, 'Plastic food bags', 'Maasin City', 0, 0, 1, '2.280', '0.000', 'Estimated', 69, '2026-11-22', '2026-11-21 16:00:00', '2026-11-21 16:00:00'),
(1047, 'Condiment sachets', 'Maasin City', 0, 0, 1, '0.800', '0.000', 'Estimated', 69, '2026-11-22', '2026-11-21 16:00:00', '2026-11-21 16:00:00'),
(1048, 'Plastic cling wraps', 'Maasin City', 0, 0, 1, '0.800', '0.000', 'Estimated', 69, '2026-11-22', '2026-11-21 16:00:00', '2026-11-21 16:00:00'),
(1049, 'Plastic water bottles', 'Maasin City', 146, 1, 1, NULL, '2890.800', 'Estimated', 70, '2026-12-23', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(1050, 'Plastic cups', 'Maasin City', 201, 1, 1, NULL, '1688.400', 'Estimated', 70, '2026-12-23', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(1051, 'Plastic straws', 'Maasin City', 119, 1, 1, NULL, '71.400', 'Estimated', 70, '2026-12-23', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(1052, 'Plastic stirrers', 'Maasin City', 0, 0, 1, NULL, '0.000', 'Estimated', 70, '2026-12-23', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(1053, 'Bread wrappers', 'Maasin City', 0, 0, 1, NULL, '0.000', 'Estimated', 70, '2026-12-23', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(1054, 'Snack wrappers', 'Maasin City', 88, 1, 1, NULL, '1082.400', 'Estimated', 70, '2026-12-23', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(1055, 'Coffee sachets', 'Maasin City', 0, 0, 1, NULL, '0.000', 'Estimated', 70, '2026-12-23', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(1056, 'Plastic lids', 'Maasin City', 96, 1, 1, NULL, '403.200', 'Estimated', 70, '2026-12-23', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(1057, 'Styrofoam boxes', 'Maasin City', 33, 1, 1, NULL, '313.500', 'Estimated', 70, '2026-12-23', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(1058, 'Plastic food containers', 'Maasin City', 34, 1, 1, NULL, '948.600', 'Estimated', 70, '2026-12-23', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(1059, 'Plastic plates', 'Maasin City', 84, 1, 1, NULL, '705.600', 'Estimated', 70, '2026-12-23', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(1060, 'Plastic utensils', 'Maasin City', 125, 1, 1, NULL, '475.000', 'Estimated', 70, '2026-12-23', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(1061, 'Sando bags', 'Maasin City', 0, 0, 1, NULL, '0.000', 'Estimated', 70, '2026-12-23', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(1062, 'Plastic food bags', 'Maasin City', 0, 0, 1, NULL, '0.000', 'Estimated', 70, '2026-12-23', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(1063, 'Condiment sachets', 'Maasin City', 2, 1, 1, NULL, '1.600', 'Estimated', 70, '2026-12-23', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(1064, 'Plastic cling wraps', 'Maasin City', 34, 1, 1, NULL, '27.200', 'Estimated', 70, '2026-12-23', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(1065, 'Plastic water bottles', 'Maasin City', 154, 1, 1, NULL, '3049.200', 'Estimated', 71, '2027-01-19', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(1066, 'Plastic cups', 'Maasin City', 128, 1, 1, NULL, '1075.200', 'Estimated', 71, '2027-01-19', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(1067, 'Plastic straws', 'Maasin City', 73, 1, 1, NULL, '43.800', 'Estimated', 71, '2027-01-19', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(1068, 'Plastic stirrers', 'Maasin City', 9, 1, 1, NULL, '17.100', 'Estimated', 71, '2027-01-19', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(1069, 'Bread wrappers', 'Maasin City', 18, 1, 1, NULL, '50.400', 'Estimated', 71, '2027-01-19', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(1070, 'Snack wrappers', 'Maasin City', 77, 1, 1, NULL, '947.100', 'Estimated', 71, '2027-01-19', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(1071, 'Coffee sachets', 'Maasin City', 0, 0, 1, NULL, '0.000', 'Estimated', 71, '2027-01-19', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(1072, 'Plastic lids', 'Maasin City', 166, 1, 1, NULL, '697.200', 'Estimated', 71, '2027-01-19', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(1073, 'Styrofoam boxes', 'Maasin City', 0, 0, 1, NULL, '0.000', 'Estimated', 71, '2027-01-19', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(1074, 'Plastic food containers', 'Maasin City', 0, 0, 1, NULL, '0.000', 'Estimated', 71, '2027-01-19', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(1075, 'Plastic plates', 'Maasin City', 209, 1, 1, NULL, '1755.600', 'Estimated', 71, '2027-01-19', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(1076, 'Plastic utensils', 'Maasin City', 191, 1, 1, NULL, '725.800', 'Estimated', 71, '2027-01-19', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(1077, 'Sando bags', 'Maasin City', 7, 1, 1, NULL, '57.190', 'Estimated', 71, '2027-01-19', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(1078, 'Plastic food bags', 'Maasin City', 32, 1, 1, NULL, '72.960', 'Estimated', 71, '2027-01-19', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(1079, 'Condiment sachets', 'Maasin City', 0, 0, 1, NULL, '0.000', 'Estimated', 71, '2027-01-19', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(1080, 'Plastic cling wraps', 'Maasin City', 19, 1, 1, NULL, '15.200', 'Estimated', 71, '2027-01-19', '2026-12-13 02:48:12', '2026-12-13 02:48:12'),
(1081, 'Plastic water bottles', 'Main Campus', 205, 1, 1, '19.800', '4059.000', 'Estimated', 72, '2027-01-20', '2026-12-13 04:19:13', '2026-12-13 04:21:34'),
(1082, 'Plastic cups', 'Main Campus', 0, 0, 0, '8.400', '0.000', 'Estimated', 72, '2027-01-20', '2026-12-13 04:19:13', '2026-12-13 04:21:34'),
(1083, 'Plastic straws', 'Main Campus', 0, 0, 0, '0.600', '0.000', 'Estimated', 72, '2027-01-20', '2026-12-13 04:19:13', '2026-12-13 04:21:34'),
(1084, 'Plastic stirrers', 'Main Campus', 0, 0, 1, '1.900', '0.000', 'Estimated', 72, '2027-01-20', '2026-12-13 04:19:13', '2026-12-13 04:21:34'),
(1085, 'Bread wrappers', 'Main Campus', 0, 0, 1, '2.800', '0.000', 'Estimated', 72, '2027-01-20', '2026-12-13 04:19:13', '2026-12-13 04:21:34'),
(1086, 'Snack wrappers', 'Main Campus', 205, 1, 1, '12.300', '2521.500', 'Estimated', 72, '2027-01-20', '2026-12-13 04:19:13', '2026-12-13 04:21:34'),
(1087, 'Coffee sachets', 'Main Campus', 0, 0, 1, '4.400', '0.000', 'Estimated', 72, '2027-01-20', '2026-12-13 04:19:13', '2026-12-13 04:21:34'),
(1088, 'Plastic lids', 'Main Campus', 205, 1, 1, '4.200', '861.000', 'Estimated', 72, '2027-01-20', '2026-12-13 04:19:13', '2026-12-13 04:21:34'),
(1089, 'Styrofoam boxes', 'Main Campus', 0, 0, 1, '9.500', '0.000', 'Estimated', 72, '2027-01-20', '2026-12-13 04:19:13', '2026-12-13 04:21:34'),
(1090, 'Plastic food containers', 'Main Campus', 0, 0, 1, '27.900', '0.000', 'Estimated', 72, '2027-01-20', '2026-12-13 04:19:13', '2026-12-13 04:21:34'),
(1091, 'Plastic plates', 'Main Campus', 205, 1, 1, '8.400', '1722.000', 'Estimated', 72, '2027-01-20', '2026-12-13 04:19:13', '2026-12-13 04:21:34'),
(1092, 'Plastic utensils', 'Main Campus', 205, 1, 1, '3.800', '779.000', 'Estimated', 72, '2027-01-20', '2026-12-13 04:19:13', '2026-12-13 04:21:34'),
(1093, 'Sando bags', 'Main Campus', 50, 1, 0, '8.170', '408.500', 'Estimated', 72, '2027-01-20', '2026-12-13 04:19:13', '2026-12-13 04:21:34'),
(1094, 'Plastic food bags', 'Main Campus', 0, 0, 1, '2.280', '0.000', 'Estimated', 72, '2027-01-20', '2026-12-13 04:19:13', '2026-12-13 04:21:34'),
(1095, 'Condiment sachets', 'Main Campus', 0, 0, 1, '0.800', '0.000', 'Estimated', 72, '2027-01-20', '2026-12-13 04:19:13', '2026-12-13 04:21:34'),
(1096, 'Plastic cling wraps', 'Main Campus', 0, 0, 1, '0.800', '0.000', 'Estimated', 72, '2027-01-20', '2026-12-13 04:19:13', '2026-12-13 04:21:34');

-- --------------------------------------------------------

--
-- Table structure for table `plastic_item_rates`
--

CREATE TABLE `plastic_item_rates` (
  `id` bigint UNSIGNED NOT NULL,
  `item_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `grams_per_item` decimal(12,3) NOT NULL DEFAULT '0.000',
  `items_per_participant` int UNSIGNED NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `plastic_item_rates`
--

INSERT INTO `plastic_item_rates` (`id`, `item_name`, `grams_per_item`, `items_per_participant`, `created_at`, `updated_at`) VALUES
(1, 'Plastic water bottles', '19.800', 1, '2026-12-08 23:52:14', '2026-12-08 23:52:14'),
(2, 'Plastic cups', '8.400', 1, '2026-12-08 23:52:14', '2026-12-09 00:12:04'),
(3, 'Plastic straws', '0.600', 1, '2026-12-08 23:52:14', '2026-12-08 23:52:14'),
(4, 'Plastic stirrers', '1.900', 0, '2026-12-08 23:52:14', '2026-12-08 23:52:14'),
(5, 'Bread wrappers', '2.800', 0, '2026-12-08 23:52:14', '2026-12-08 23:52:14'),
(6, 'Snack wrappers', '12.300', 1, '2026-12-08 23:52:14', '2026-12-08 23:52:14'),
(7, 'Coffee sachets', '4.400', 0, '2026-12-08 23:52:14', '2026-12-08 23:52:14'),
(8, 'Plastic lids', '4.200', 1, '2026-12-08 23:52:14', '2026-12-08 23:52:14'),
(9, 'Styrofoam boxes', '9.500', 0, '2026-12-08 23:52:14', '2026-12-08 23:52:14'),
(10, 'Plastic food containers', '27.900', 0, '2026-12-08 23:52:14', '2026-12-08 23:52:14'),
(11, 'Plastic plates', '8.400', 1, '2026-12-08 23:52:14', '2026-12-08 23:52:14'),
(12, 'Plastic utensils', '3.800', 1, '2026-12-08 23:52:14', '2026-12-08 23:52:14'),
(13, 'Sando bags', '8.170', 0, '2026-12-08 23:52:14', '2026-12-08 23:52:14'),
(14, 'Plastic food bags', '2.280', 0, '2026-12-08 23:52:14', '2026-12-08 23:52:14'),
(15, 'Condiment sachets', '0.800', 0, '2026-12-08 23:52:14', '2026-12-08 23:52:14'),
(16, 'Plastic cling wraps', '0.800', 0, '2026-12-08 23:52:14', '2026-12-08 23:52:14');

-- --------------------------------------------------------

--
-- Table structure for table `plastic_weight_records`
--

CREATE TABLE `plastic_weight_records` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `plastic_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `weight_grams` decimal(12,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `plastic_weight_records`
--

INSERT INTO `plastic_weight_records` (`id`, `user_id`, `plastic_name`, `weight_grams`, `created_at`, `updated_at`) VALUES
(1, 1, 'Water Bottle', '250.00', '2026-12-08 23:19:31', '2026-12-08 23:19:31'),
(2, 3, 'Sando bags', '1636.32', '2026-06-06 03:18:00', '2026-06-06 03:18:00'),
(3, 5, 'Plastic cups', '1843.14', '2026-08-25 05:39:00', '2026-08-25 05:39:00'),
(4, 3, 'Plastic water bottles', '562.78', '2026-09-29 07:32:00', '2026-09-29 07:32:00'),
(5, 3, 'Plastic utensils', '1710.71', '2026-08-18 05:07:00', '2026-08-18 05:07:00'),
(6, 4, 'Plastic water bottles', '1577.52', '2026-07-20 09:57:00', '2026-07-20 09:57:00'),
(7, 4, 'Plastic plates', '45.36', '2026-09-18 02:24:00', '2026-09-18 02:24:00'),
(8, 4, 'Plastic lids', '1133.84', '2026-09-26 04:10:00', '2026-09-26 04:10:00'),
(9, 4, 'Plastic food containers', '113.57', '2026-05-12 09:22:00', '2026-05-12 09:22:00'),
(10, 4, 'Plastic food containers', '1706.98', '2026-06-14 08:04:00', '2026-06-14 08:04:00'),
(11, 2, 'Coffee sachets', '2075.53', '2026-12-02 07:17:00', '2026-12-02 07:17:00'),
(12, 3, 'Plastic utensils', '21.99', '2026-10-14 04:50:00', '2026-10-14 04:50:00'),
(13, 4, 'Plastic food containers', '1939.03', '2026-05-29 08:45:00', '2026-05-29 08:45:00'),
(14, 5, 'Plastic food containers', '2202.14', '2026-08-04 03:23:00', '2026-08-04 03:23:00'),
(15, 3, 'Sando bags', '1735.07', '2026-08-16 07:04:00', '2026-08-16 07:04:00'),
(16, 4, 'Plastic lids', '850.48', '2026-10-05 06:03:00', '2026-10-05 06:03:00'),
(17, 4, 'Plastic water bottles', '1488.67', '2026-09-05 02:00:00', '2026-09-05 02:00:00'),
(18, 3, 'Bread wrappers', '837.13', '2026-05-23 00:53:00', '2026-05-23 00:53:00'),
(19, 5, 'Bread wrappers', '772.64', '2026-07-06 03:37:00', '2026-07-06 03:37:00'),
(20, 5, 'Coffee sachets', '2471.87', '2026-08-20 05:02:00', '2026-08-20 05:02:00'),
(21, 3, 'Plastic plates', '2333.79', '2026-06-21 05:47:00', '2026-06-21 05:47:00'),
(22, 5, 'Snack wrappers', '879.50', '2026-07-01 07:29:00', '2026-07-01 07:29:00'),
(23, 5, 'Plastic food bags', '193.51', '2026-05-27 03:50:00', '2026-05-27 03:50:00'),
(24, 5, 'Plastic utensils', '994.11', '2026-07-30 05:18:00', '2026-07-30 05:18:00'),
(25, 2, 'Sando bags', '1764.75', '2026-04-30 04:56:00', '2026-04-30 04:56:00'),
(26, 2, 'Snack wrappers', '1351.92', '2026-09-09 09:30:00', '2026-09-09 09:30:00'),
(27, 3, 'Plastic utensils', '864.66', '2026-08-06 02:12:00', '2026-08-06 02:12:00'),
(28, 4, 'Plastic stirrers', '125.00', '2026-11-07 06:26:00', '2026-11-07 06:26:00'),
(29, 2, 'Snack wrappers', '427.44', '2026-07-20 03:49:00', '2026-07-20 03:49:00'),
(30, 4, 'Condiment sachets', '720.01', '2026-10-31 09:09:00', '2026-10-31 09:09:00'),
(31, 4, 'Plastic utensils', '905.94', '2026-10-14 09:40:00', '2026-10-14 09:40:00'),
(32, 2, 'Condiment sachets', '213.76', '2026-05-10 09:25:00', '2026-05-10 09:25:00'),
(33, 3, 'Plastic plates', '335.18', '2026-05-15 08:55:00', '2026-05-15 08:55:00'),
(34, 4, 'Condiment sachets', '680.10', '2026-05-22 03:21:00', '2026-05-22 03:21:00'),
(35, 3, 'Plastic utensils', '267.80', '2026-09-22 09:29:00', '2026-09-22 09:29:00'),
(36, 4, 'Plastic plates', '409.49', '2026-09-11 02:37:00', '2026-09-11 02:37:00'),
(37, 3, 'Plastic food containers', '431.81', '2026-11-06 09:08:00', '2026-11-06 09:08:00'),
(38, 3, 'Plastic water bottles', '545.97', '2026-09-16 07:58:00', '2026-09-16 07:58:00'),
(39, 2, 'Bread wrappers', '1574.41', '2026-05-19 00:09:00', '2026-05-19 00:09:00'),
(40, 3, 'Plastic water bottles', '428.51', '2026-11-12 04:42:00', '2026-11-12 04:42:00'),
(41, 3, 'Plastic food containers', '104.61', '2026-05-03 01:44:00', '2026-05-03 01:44:00'),
(42, 4, 'Snack wrappers', '1869.23', '2026-10-23 08:10:00', '2026-10-23 08:10:00'),
(43, 3, 'Plastic utensils', '954.47', '2026-10-14 05:12:00', '2026-10-14 05:12:00'),
(44, 5, 'Sando bags', '2063.22', '2026-05-27 03:11:00', '2026-05-27 03:11:00'),
(45, 4, 'Styrofoam boxes', '949.65', '2026-11-22 00:16:00', '2026-11-22 00:16:00'),
(46, 4, 'Snack wrappers', '511.03', '2026-09-13 07:19:00', '2026-09-13 07:19:00'),
(47, 2, 'Plastic water bottles', '389.51', '2026-05-10 01:41:00', '2026-05-10 01:41:00'),
(48, 4, 'Plastic straws', '808.35', '2026-05-24 02:11:00', '2026-05-24 02:11:00'),
(49, 3, 'Plastic plates', '72.28', '2026-04-30 02:33:00', '2026-04-30 02:33:00'),
(50, 5, 'Plastic utensils', '1818.44', '2026-10-19 00:23:00', '2026-10-19 00:23:00'),
(51, 2, 'Plastic plates', '2086.24', '2026-08-10 00:21:00', '2026-08-10 00:21:00'),
(52, 5, 'Coffee sachets', '1386.38', '2026-06-13 05:56:00', '2026-06-13 05:56:00'),
(53, 2, 'Plastic utensils', '1139.00', '2026-12-09 09:05:00', '2026-12-09 09:05:00'),
(54, 5, 'Styrofoam boxes', '2457.79', '2026-10-11 08:14:00', '2026-10-11 08:14:00'),
(55, 3, 'Snack wrappers', '1791.16', '2026-06-05 08:12:00', '2026-06-05 08:12:00'),
(56, 5, 'Plastic water bottles', '575.65', '2026-05-06 01:46:00', '2026-05-06 01:46:00'),
(57, 5, 'Plastic lids', '1014.95', '2026-10-28 04:24:00', '2026-10-28 04:24:00'),
(58, 3, 'Coffee sachets', '729.28', '2026-10-01 02:45:00', '2026-10-01 02:45:00'),
(59, 2, 'Coffee sachets', '586.06', '2026-09-25 09:12:00', '2026-09-25 09:12:00'),
(60, 3, 'Plastic plates', '420.00', '2026-05-31 04:52:00', '2026-05-31 04:52:00'),
(61, 3, 'Plastic cups', '344.78', '2026-08-14 08:46:00', '2026-08-14 08:46:00');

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
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `is_admin`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Mhel Anthony Gone', 'mgone@southernleytestateu.edu.ph', 0, NULL, '$2y$12$ImtgnhTweI17Rk7jSHzFSOsuRUq7wKYt7LI381Ct/Euk92yJMYEzi', NULL, '2026-12-02 18:11:15', '2026-12-02 18:11:15'),
(2, 'Demo Administrator', 'admin@limpyo.test', 1, '2026-12-13 02:48:09', '$2y$12$ExtDED6ufL8rHTpDXZ7M0urjj173jLqO/vlTChz6qGyLgRQ3qiZ3.', NULL, '2026-12-13 02:48:09', '2026-12-13 02:48:09'),
(3, 'Demo Staff', 'staff@limpyo.test', 0, '2026-12-13 02:48:09', '$2y$12$/aqmH4s/AsxQj8auEBDbo.U/LvNvgttXkL7o6eQq93hsF3QD0Cycu', NULL, '2026-12-13 02:48:09', '2026-12-13 02:48:09'),
(4, 'Maria Santos', 'maria.santos@limpyo.test', 0, '2026-12-13 02:48:09', '$2y$12$17GXpwrIlhSxU8A8li/H7OIuHS8IriMrZh7bYDn.t7tpikCxhAw5.', NULL, '2026-12-13 02:48:09', '2026-12-13 02:48:09'),
(5, 'Juan Dela Cruz', 'juan.delacruz@limpyo.test', 0, '2026-12-13 02:48:09', '$2y$12$pRhaNC75RjwYLpp/Q773veI2i7GOvZCje7yOxULyWXSLywNMRYrCC', NULL, '2026-12-13 02:48:09', '2026-12-13 02:48:09');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `activities`
--
ALTER TABLE `activities`
  ADD PRIMARY KEY (`id`);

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
-- Indexes for table `compliance_assessments`
--
ALTER TABLE `compliance_assessments`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`),
  ADD KEY `failed_jobs_connection_queue_failed_at_index` (`connection`,`queue`,`failed_at`);

--
-- Indexes for table `gad_participation_records`
--
ALTER TABLE `gad_participation_records`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `gad_participation_unique` (`campus`,`activity_name`,`activity_date`),
  ADD KEY `gad_participation_records_campus_activity_date_index` (`campus`,`activity_date`);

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
-- Indexes for table `plastic_item_measurements`
--
ALTER TABLE `plastic_item_measurements`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `plastic_measurement_activity_item_unique` (`activity_id`,`item_name`),
  ADD KEY `plastic_item_measurements_campus_measured_on_index` (`campus`,`measured_on`);

--
-- Indexes for table `plastic_item_rates`
--
ALTER TABLE `plastic_item_rates`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `plastic_item_rates_item_name_unique` (`item_name`);

--
-- Indexes for table `plastic_weight_records`
--
ALTER TABLE `plastic_weight_records`
  ADD PRIMARY KEY (`id`),
  ADD KEY `plastic_weight_records_user_id_foreign` (`user_id`),
  ADD KEY `plastic_weight_records_created_at_index` (`created_at`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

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
-- AUTO_INCREMENT for table `activities`
--
ALTER TABLE `activities`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=73;

--
-- AUTO_INCREMENT for table `compliance_assessments`
--
ALTER TABLE `compliance_assessments`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=39;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `gad_participation_records`
--
ALTER TABLE `gad_participation_records`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=43;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `plastic_item_measurements`
--
ALTER TABLE `plastic_item_measurements`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1097;

--
-- AUTO_INCREMENT for table `plastic_item_rates`
--
ALTER TABLE `plastic_item_rates`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `plastic_weight_records`
--
ALTER TABLE `plastic_weight_records`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=62;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `plastic_item_measurements`
--
ALTER TABLE `plastic_item_measurements`
  ADD CONSTRAINT `plastic_item_measurements_activity_id_foreign` FOREIGN KEY (`activity_id`) REFERENCES `activities` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `plastic_weight_records`
--
ALTER TABLE `plastic_weight_records`
  ADD CONSTRAINT `plastic_weight_records_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
