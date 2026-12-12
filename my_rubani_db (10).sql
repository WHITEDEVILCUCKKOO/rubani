-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 12, 2026 at 05:48 PM
-- Server version: 10.11.19-MariaDB
-- PHP Version: 8.5.13

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `my_rubani_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `about_sections`
--

CREATE TABLE `about_sections` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `section_key` varchar(100) NOT NULL,
  `title` varchar(191) NOT NULL,
  `body` longtext DEFAULT NULL,
  `media_id` bigint(20) UNSIGNED DEFAULT NULL,
  `video_id` bigint(20) UNSIGNED DEFAULT NULL,
  `active` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `sort_order` int(10) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `about_sections`
--

INSERT INTO `about_sections` (`id`, `section_key`, `title`, `body`, `media_id`, `video_id`, `active`, `sort_order`) VALUES
(1, 'banner', 'About My Rubani', 'Empowering learners through quality education and practical skills.', 8, 10, 1, 0),
(2, 'our-history', 'Our History', 'My Rubani was established with a vision to make quality education accessible to everyone through innovative learning experiences.', 11, NULL, 1, 1),
(3, 'why-choose-us', 'Why Choose My Rubani?', 'We offer expert-led courses, flexible learning, practical training and dedicated student support to help learners build a successful future.', 12, NULL, 1, 2);

-- --------------------------------------------------------

--
-- Table structure for table `about_team`
--

CREATE TABLE `about_team` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(191) NOT NULL,
  `designation` varchar(191) NOT NULL,
  `introduction` longtext DEFAULT NULL,
  `description` longtext DEFAULT NULL,
  `media_id` bigint(20) UNSIGNED DEFAULT NULL,
  `social_url` varchar(1024) DEFAULT NULL,
  `sort_order` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `active` tinyint(3) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `about_team`
--

INSERT INTO `about_team` (`id`, `name`, `designation`, `introduction`, `description`, `media_id`, `social_url`, `sort_order`, `active`) VALUES
(1, 'Rahul Sharma', 'Founder & CEO', 'Passionate about education and innovation.', 'Dedicated to building an accessible learning platform that empowers students with practical knowledge and professional skills.', 13, NULL, 1, 1),
(2, 'Priya Verma', 'Academic Director', 'Experienced education professional.', 'Focused on developing high-quality learning programs and improving student experiences.', 14, NULL, 2, 1),
(3, 'Amit Kumar', 'Amit Kumar', 'Technology and digital learning specialist.', 'Responsible for developing innovative technology solutions and maintaining a seamless learning experience.', 15, NULL, 3, 1);

-- --------------------------------------------------------

--
-- Table structure for table `activity_logs`
--

CREATE TABLE `activity_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `actor_id` bigint(20) UNSIGNED DEFAULT NULL,
  `event` varchar(64) NOT NULL,
  `severity` enum('info','warning','error','critical') NOT NULL DEFAULT 'info',
  `target_type` varchar(64) DEFAULT NULL,
  `target_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip` varbinary(16) DEFAULT NULL,
  `details` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`details`)),
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `activity_logs`
--

INSERT INTO `activity_logs` (`id`, `actor_id`, `event`, `severity`, `target_type`, `target_id`, `ip`, `details`, `created_at`, `updated_at`) VALUES
(1, 1, 'owner_theme', 'info', 'user', 1, 0x7f000001, NULL, '2026-12-03 11:11:50.135419', '2026-12-03 11:11:50.135419'),
(2, 1, 'owner_theme', 'info', 'user', 1, 0x7f000001, NULL, '2026-12-03 11:11:52.283488', '2026-12-03 11:11:52.283488'),
(3, 1, 'owner_create_account', 'info', 'user', 2, 0x7f000001, NULL, '2026-12-03 11:13:33.845862', '2026-12-03 11:13:33.845862'),
(4, 1, 'owner_theme', 'info', 'user', 1, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-03 11:20:14.129846', '2026-12-03 11:20:14.129846'),
(5, 1, 'owner_theme', 'info', 'user', 1, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-03 11:20:16.197102', '2026-12-03 11:20:16.197102'),
(6, 1, 'owner_theme', 'info', 'user', 1, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-03 11:27:02.365938', '2026-12-03 11:27:02.365938'),
(7, 1, 'owner_theme', 'info', 'user', 1, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-03 11:27:03.251988', '2026-12-03 11:27:03.251988'),
(8, 1, 'owner_theme', 'info', 'user', 1, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-03 11:27:04.062508', '2026-12-03 11:27:04.062508'),
(9, 1, 'owner_theme', 'info', 'user', 1, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-03 11:27:05.199667', '2026-12-03 11:27:05.199667'),
(10, 1, 'owner_theme', 'info', 'user', 1, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-03 11:27:05.691435', '2026-12-03 11:27:05.691435'),
(11, 1, 'owner_theme', 'info', 'user', 1, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-03 11:27:07.182944', '2026-12-03 11:27:07.182944'),
(12, 1, 'owner_theme', 'info', 'user', 1, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-03 11:27:07.614126', '2026-12-03 11:27:07.614126'),
(13, 1, 'owner_theme', 'info', 'user', 1, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-03 11:27:08.310021', '2026-12-03 11:27:08.310021'),
(14, 1, 'owner_theme', 'info', 'user', 1, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-03 11:27:16.300212', '2026-12-03 11:27:16.300212'),
(15, 1, 'owner_theme', 'info', 'user', 1, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-03 11:27:17.928632', '2026-12-03 11:27:17.928632'),
(16, 1, 'crm_create', 'info', 'categories', 1, 0x7f000001, NULL, '2026-12-05 06:55:23.773981', '2026-12-05 06:55:23.773981'),
(17, 1, 'crm_create', 'info', 'subcategories', 1, 0x7f000001, NULL, '2026-12-05 06:55:46.442782', '2026-12-05 06:55:46.442782'),
(18, 1, 'crm_create', 'info', 'courses', 1, 0x7f000001, NULL, '2026-12-05 06:57:42.274534', '2026-12-05 06:57:42.274534'),
(19, 1, 'crm_create', 'info', 'course_modules', 1, 0x7f000001, NULL, '2026-12-05 06:58:03.224254', '2026-12-05 06:58:03.224254'),
(20, 1, 'crm_create', 'info', 'course_lectures', 1, 0x7f000001, NULL, '2026-12-05 06:58:32.559614', '2026-12-05 06:58:32.559614'),
(21, 1, 'video_publish', 'info', 'video', 1, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-05 07:08:25.566088', '2026-12-05 07:08:25.566088'),
(22, 1, 'video_publish', 'info', 'video', 1, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-05 07:08:31.118233', '2026-12-05 07:08:31.118233'),
(23, 1, 'video_publish', 'info', 'video', 1, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-05 07:09:16.595804', '2026-12-05 07:09:16.595804'),
(24, 1, 'crm_create', 'info', 'website_contacts', 1, 0x7f000001, NULL, '2026-12-05 08:01:45.045687', '2026-12-05 08:01:45.045687'),
(25, 1, 'crm_create', 'info', 'website_contacts', 3, 0x7f000001, NULL, '2026-12-05 08:02:09.439891', '2026-12-05 08:02:09.439891'),
(26, 1, 'video_metadata', 'info', 'video', 2, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-05 08:04:08.665900', '2026-12-05 08:04:08.665900'),
(27, 1, 'video_download', 'info', 'video', 1, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"GET\"}', '2026-12-05 08:05:42.493401', '2026-12-05 08:05:42.493401'),
(28, 1, 'video_download', 'info', 'video', 2, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"GET\"}', '2026-12-05 08:24:03.726527', '2026-12-05 08:24:03.726527'),
(29, 1, 'video_publish', 'info', 'video', 2, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-05 08:24:18.124447', '2026-12-05 08:24:18.124447'),
(30, 1, 'video_archive', 'info', 'video', 2, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-05 08:25:24.889450', '2026-12-05 08:25:24.889450'),
(31, 1, 'video_metadata', 'info', 'video', 3, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-05 08:25:47.145629', '2026-12-05 08:25:47.145629'),
(32, 1, 'video_download', 'info', 'video', 3, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"GET\"}', '2026-12-05 08:26:22.741373', '2026-12-05 08:26:22.741373'),
(33, 1, 'video_metadata', 'info', 'video', 4, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-05 08:28:07.260271', '2026-12-05 08:28:07.260271'),
(34, 1, 'video_publish', 'info', 'video', 3, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-05 08:32:26.555281', '2026-12-05 08:32:26.555281'),
(35, 1, 'video_publish', 'info', 'video', 4, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-05 09:15:43.893254', '2026-12-05 09:15:43.893254'),
(36, 1, 'video_metadata', 'info', 'video', 5, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-05 09:28:29.697665', '2026-12-05 09:28:29.697665'),
(37, 1, 'video_metadata', 'info', 'video', 5, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-05 09:28:44.954716', '2026-12-05 09:28:44.954716'),
(38, 1, 'video_metadata', 'info', 'video', 4, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-05 09:28:50.938617', '2026-12-05 09:28:50.938617'),
(39, 1, 'video_metadata', 'info', 'video', 3, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-05 09:28:56.361737', '2026-12-05 09:28:56.361737'),
(40, 1, 'video_metadata', 'info', 'video', 1, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-05 09:29:01.128677', '2026-12-05 09:29:01.128677'),
(41, 1, 'video_publish', 'info', 'video', 5, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-05 09:29:18.428926', '2026-12-05 09:29:18.428926'),
(42, 1, 'crm_delete', 'info', 'website_contacts', 3, 0x7f000001, NULL, '2026-12-05 09:41:34.790935', '2026-12-05 09:41:34.790935'),
(43, 1, 'crm_delete', 'info', 'website_contacts', 1, 0x7f000001, NULL, '2026-12-05 09:41:37.831577', '2026-12-05 09:41:37.831577'),
(44, 1, 'crm_create', 'info', 'website_contacts', 6, 0x7f000001, NULL, '2026-12-05 09:41:57.745622', '2026-12-05 09:41:57.745622'),
(45, 1, 'crm_create', 'info', 'website_contacts', 8, 0x7f000001, NULL, '2026-12-05 09:42:21.720746', '2026-12-05 09:42:21.720746'),
(46, 1, 'crm_create', 'info', 'website_contacts', 9, 0x7f000001, NULL, '2026-12-05 09:42:54.670633', '2026-12-05 09:42:54.670633'),
(47, 1, 'crm_create', 'info', 'website_contacts', 10, 0x7f000001, NULL, '2026-12-05 09:43:04.764639', '2026-12-05 09:43:04.764639'),
(48, 1, 'crm_update', 'info', 'website_contacts', 8, 0x7f000001, NULL, '2026-12-05 10:03:49.093905', '2026-12-05 10:03:49.093905'),
(49, 1, 'crm_update', 'info', 'website_contacts', 6, 0x7f000001, NULL, '2026-12-05 10:16:14.635441', '2026-12-05 10:16:14.635441'),
(50, 1, 'crm_update', 'info', 'website_contacts', 8, 0x7f000001, NULL, '2026-12-05 10:16:30.306635', '2026-12-05 10:16:30.306635'),
(51, 1, 'crm_create', 'info', 'website_branding', 1, 0x7f000001, NULL, '2026-12-05 11:44:51.464629', '2026-12-05 11:44:51.464629'),
(52, 1, 'crm_delete', 'info', 'website_branding', 1, 0x7f000001, NULL, '2026-12-05 11:46:30.924143', '2026-12-05 11:46:30.924143'),
(53, 1, 'crm_create', 'info', 'website_branding', 2, 0x7f000001, NULL, '2026-12-05 11:46:51.415110', '2026-12-05 11:46:51.415110'),
(54, 1, 'crm_update', 'info', 'website_branding', 2, 0x7f000001, NULL, '2026-12-05 11:47:48.916693', '2026-12-05 11:47:48.916693'),
(55, 1, 'crm_create', 'info', 'website_branding', 3, 0x7f000001, NULL, '2026-12-05 11:50:27.453862', '2026-12-05 11:50:27.453862'),
(56, 1, 'crm_create', 'info', 'website_banners', 1, 0x7f000001, NULL, '2026-12-05 12:12:42.813879', '2026-12-05 12:12:42.813879'),
(57, 1, 'crm_delete', 'info', 'website_banners', 1, 0x7f000001, NULL, '2026-12-05 12:55:48.598723', '2026-12-05 12:55:48.598723'),
(58, 1, 'crm_create', 'info', 'website_banners', 2, 0x7f000001, NULL, '2026-12-07 05:45:47.918252', '2026-12-07 05:45:47.918252'),
(59, 1, 'crm_update', 'info', 'website_banners', 2, 0x7f000001, NULL, '2026-12-07 05:46:59.466535', '2026-12-07 05:46:59.466535'),
(60, 1, 'crm_update', 'info', 'website_banners', 2, 0x7f000001, NULL, '2026-12-07 05:47:19.907517', '2026-12-07 05:47:19.907517'),
(61, 1, 'crm_update', 'info', 'website_banners', 2, 0x7f000001, NULL, '2026-12-07 07:04:45.289803', '2026-12-07 07:04:45.289803'),
(62, 1, 'crm_update', 'info', 'website_banners', 2, 0x7f000001, NULL, '2026-12-07 07:05:03.134123', '2026-12-07 07:05:03.134123'),
(63, 1, 'crm_create', 'info', 'event_categories', 1, 0x7f000001, NULL, '2026-12-07 10:13:15.239310', '2026-12-07 10:13:15.239310'),
(64, 1, 'crm_create', 'info', 'event_categories', 2, 0x7f000001, NULL, '2026-12-07 10:15:21.069028', '2026-12-07 10:15:21.069028'),
(65, 1, 'crm_create', 'info', 'event_categories', 3, 0x7f000001, NULL, '2026-12-07 10:15:30.057804', '2026-12-07 10:15:30.057804'),
(66, 1, 'crm_create', 'info', 'event_categories', 4, 0x7f000001, NULL, '2026-12-07 10:15:35.485115', '2026-12-07 10:15:35.485115'),
(67, 1, 'crm_create', 'info', 'event_categories', 5, 0x7f000001, NULL, '2026-12-07 10:15:40.187445', '2026-12-07 10:15:40.187445'),
(68, 1, 'crm_create', 'info', 'event_categories', 6, 0x7f000001, NULL, '2026-12-07 10:15:45.704167', '2026-12-07 10:15:45.704167'),
(69, 1, 'crm_create', 'info', 'event_categories', 7, 0x7f000001, NULL, '2026-12-07 10:15:50.617519', '2026-12-07 10:15:50.617519'),
(70, 1, 'crm_create', 'info', 'events', 1, 0x7f000001, NULL, '2026-12-07 10:37:58.107989', '2026-12-07 10:37:58.107989'),
(71, 1, 'crm_update', 'info', 'events', 1, 0x7f000001, NULL, '2026-12-07 10:38:12.174090', '2026-12-07 10:38:12.174090'),
(72, 1, 'crm_update', 'info', 'events', 1, 0x7f000001, NULL, '2026-12-07 10:38:20.695405', '2026-12-07 10:38:20.695405'),
(73, 1, 'crm_update', 'info', 'events', 1, 0x7f000001, NULL, '2026-12-07 11:18:57.705544', '2026-12-07 11:18:57.705544'),
(74, 1, 'crm_update', 'info', 'events', 1, 0x7f000001, NULL, '2026-12-07 11:19:21.318619', '2026-12-07 11:19:21.318619'),
(75, 1, 'crm_update', 'info', 'events', 1, 0x7f000001, NULL, '2026-12-07 11:20:07.589379', '2026-12-07 11:20:07.589379'),
(76, 1, 'crm_create', 'info', 'coupons', 1, 0x7f000001, NULL, '2026-12-07 11:44:38.410720', '2026-12-07 11:44:38.410720'),
(77, 1, 'crm_update', 'info', 'coupons', 1, 0x7f000001, NULL, '2026-12-07 11:51:37.021033', '2026-12-07 11:51:37.021033'),
(78, 1, 'crm_create', 'info', 'about_sections', 1, 0x7f000001, NULL, '2026-12-07 12:54:27.386786', '2026-12-07 12:54:27.386786'),
(79, 1, 'crm_update', 'info', 'about_sections', 1, 0x7f000001, NULL, '2026-12-10 06:12:49.352939', '2026-12-10 06:12:49.352939'),
(80, 1, 'crm_create', 'info', 'about_sections', 2, 0x7f000001, NULL, '2026-12-10 06:23:56.396375', '2026-12-10 06:23:56.396375'),
(81, 1, 'crm_create', 'info', 'about_sections', 3, 0x7f000001, NULL, '2026-12-10 06:24:59.039906', '2026-12-10 06:24:59.039906'),
(82, 1, 'crm_create', 'info', 'about_team', 1, 0x7f000001, NULL, '2026-12-10 06:35:23.866064', '2026-12-10 06:35:23.866064'),
(83, 1, 'crm_create', 'info', 'about_team', 2, 0x7f000001, NULL, '2026-12-10 06:36:03.620621', '2026-12-10 06:36:03.620621'),
(84, 1, 'crm_create', 'info', 'about_team', 3, 0x7f000001, NULL, '2026-12-10 06:36:44.638976', '2026-12-10 06:36:44.638976'),
(85, 1, 'crm_create', 'info', 'office_locations', 1, 0x7f000001, NULL, '2026-12-10 07:04:32.686298', '2026-12-10 07:04:32.686298'),
(86, 1, 'crm_update', 'info', 'office_locations', 1, 0x7f000001, NULL, '2026-12-10 07:15:58.843807', '2026-12-10 07:15:58.843807'),
(87, 1, 'crm_create', 'info', 'social_media_links', 1, 0x7f000001, NULL, '2026-12-10 07:33:53.584161', '2026-12-10 07:33:53.584161'),
(88, 1, 'crm_create', 'info', 'social_media_links', 2, 0x7f000001, NULL, '2026-12-10 07:34:07.533152', '2026-12-10 07:34:07.533152'),
(89, 1, 'crm_create', 'info', 'social_media_links', 3, 0x7f000001, NULL, '2026-12-10 07:34:21.729302', '2026-12-10 07:34:21.729302'),
(90, 1, 'crm_create', 'info', 'social_media_links', 4, 0x7f000001, NULL, '2026-12-10 07:34:55.378127', '2026-12-10 07:34:55.378127'),
(91, 1, 'crm_create', 'info', 'social_media_links', 5, 0x7f000001, NULL, '2026-12-10 07:35:18.273672', '2026-12-10 07:35:18.273672'),
(92, 1, 'crm_update', 'info', 'social_media_links', 5, 0x7f000001, NULL, '2026-12-10 07:35:29.524135', '2026-12-10 07:35:29.524135'),
(93, 1, 'owner_theme', 'info', 'user', 1, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-10 08:49:47.790596', '2026-12-10 08:49:47.790596'),
(94, 1, 'owner_theme', 'info', 'user', 1, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-10 08:49:48.612349', '2026-12-10 08:49:48.612349'),
(95, 1, 'owner_create_account', 'info', 'user', 3, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-10 09:40:23.460649', '2026-12-10 09:40:23.460649'),
(96, 1, 'crm_update', 'info', 'courses', 1, 0x7f000001, NULL, '2026-12-10 09:43:34.693005', '2026-12-10 09:43:34.693005'),
(97, 3, 'crm_create', 'info', 'courses', 2, 0x7f000001, NULL, '2026-12-11 06:04:57.736573', '2026-12-11 06:04:57.736573'),
(98, 3, 'crm_update', 'info', 'courses', 2, 0x7f000001, NULL, '2026-12-11 06:05:06.233402', '2026-12-11 06:05:06.233402'),
(99, 3, 'crm_create', 'info', 'courses', 3, 0x7f000001, NULL, '2026-12-11 06:12:27.589108', '2026-12-11 06:12:27.589108'),
(100, 3, 'crm_delete', 'info', 'courses', 3, 0x7f000001, NULL, '2026-12-11 06:12:33.371630', '2026-12-11 06:12:33.371630'),
(101, 3, 'crm_create', 'info', 'courses', 4, 0x7f000001, NULL, '2026-12-11 06:12:58.070214', '2026-12-11 06:12:58.070214'),
(102, 3, 'crm_delete', 'info', 'courses', 4, 0x7f000001, NULL, '2026-12-11 06:14:11.636642', '2026-12-11 06:14:11.636642'),
(103, 3, 'crm_delete', 'info', 'courses', 3, 0x7f000001, NULL, '2026-12-11 06:14:15.820239', '2026-12-11 06:14:15.820239'),
(104, 3, 'crm_delete', 'info', 'courses', 4, 0x7f000001, NULL, '2026-12-11 06:14:27.599861', '2026-12-11 06:14:27.599861'),
(105, 3, 'crm_update', 'info', 'courses', 4, 0x7f000001, NULL, '2026-12-11 06:14:44.099860', '2026-12-11 06:14:44.099860'),
(106, 3, 'crm_update', 'info', 'courses', 3, 0x7f000001, NULL, '2026-12-11 06:14:50.997866', '2026-12-11 06:14:50.997866'),
(107, 3, 'crm_create', 'info', 'course_modules', 2, 0x7f000001, NULL, '2026-12-11 06:18:05.514413', '2026-12-11 06:18:05.514413'),
(108, 3, 'crm_create', 'info', 'course_lectures', 2, 0x7f000001, NULL, '2026-12-11 06:18:46.595318', '2026-12-11 06:18:46.595318'),
(109, 1, 'owner_theme', 'info', 'user', 1, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-11 06:56:12.832376', '2026-12-11 06:56:12.832376'),
(110, 1, 'owner_theme', 'info', 'user', 1, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-11 06:56:13.891979', '2026-12-11 06:56:13.891979'),
(111, 3, 'video_publish', 'info', 'video', 6, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36 Edg\\/158.0.0.0\",\"method\":\"POST\"}', '2026-12-11 07:11:33.833448', '2026-12-11 07:11:33.833448'),
(112, 3, 'crm_create', 'info', 'course_lectures', 3, 0x7f000001, NULL, '2026-12-11 07:15:55.879146', '2026-12-11 07:15:55.879146'),
(113, 3, 'video_publish', 'info', 'video', 7, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36 Edg\\/158.0.0.0\",\"method\":\"POST\"}', '2026-12-11 07:18:28.292945', '2026-12-11 07:18:28.292945'),
(114, 1, 'owner_theme', 'info', 'user', 1, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-11 07:32:55.417066', '2026-12-11 07:32:55.417066'),
(115, 1, 'owner_theme', 'info', 'user', 1, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-11 09:16:57.929361', '2026-12-11 09:16:57.929361'),
(116, 3, 'recycle_move', 'info', 'courses', 3, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36 Edg\\/158.0.0.0\",\"method\":\"POST\"}', '2026-12-11 09:51:28.676482', '2026-12-11 09:51:28.676482'),
(117, 3, 'crm_delete', 'info', 'courses', 3, 0x7f000001, NULL, '2026-12-11 09:51:28.676701', '2026-12-11 09:51:28.676701'),
(118, 1, 'recycle_purge', 'info', 'courses', 3, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-11 09:51:45.557872', '2026-12-11 09:51:45.557872'),
(119, 3, 'video_archive', 'info', 'video', 1, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36 Edg\\/158.0.0.0\",\"method\":\"POST\"}', '2026-12-11 10:03:33.680513', '2026-12-11 10:03:33.680513'),
(120, 3, 'video_deactivate', 'info', 'video', 3, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36 Edg\\/158.0.0.0\",\"method\":\"POST\"}', '2026-12-11 10:03:54.852773', '2026-12-11 10:03:54.852773'),
(121, 3, 'video_archive', 'info', 'video', 3, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36 Edg\\/158.0.0.0\",\"method\":\"POST\"}', '2026-12-11 10:04:00.670404', '2026-12-11 10:04:00.670404'),
(122, 3, 'video_archive', 'info', 'video', 4, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36 Edg\\/158.0.0.0\",\"method\":\"POST\"}', '2026-12-11 10:04:03.931608', '2026-12-11 10:04:03.931608'),
(123, 3, 'video_deactivate', 'info', 'video', 5, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36 Edg\\/158.0.0.0\",\"method\":\"POST\"}', '2026-12-11 10:04:47.546481', '2026-12-11 10:04:47.546481'),
(124, 3, 'video_activate', 'info', 'video', 5, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36 Edg\\/158.0.0.0\",\"method\":\"POST\"}', '2026-12-11 10:04:50.925304', '2026-12-11 10:04:50.925304'),
(125, 3, 'video_archive', 'info', 'video', 5, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36 Edg\\/158.0.0.0\",\"method\":\"POST\"}', '2026-12-11 10:04:53.208733', '2026-12-11 10:04:53.208733'),
(126, 3, 'video_delete', 'info', 'video', 7, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36 Edg\\/158.0.0.0\",\"method\":\"POST\"}', '2026-12-11 10:05:06.819283', '2026-12-11 10:05:06.819283'),
(127, 3, 'recycle_restore', 'info', 'video_files', 7, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36 Edg\\/158.0.0.0\",\"method\":\"POST\"}', '2026-12-11 10:05:22.046684', '2026-12-11 10:05:22.046684'),
(128, 3, 'video_archive', 'info', 'video', 7, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36 Edg\\/158.0.0.0\",\"method\":\"POST\"}', '2026-12-11 10:07:10.551349', '2026-12-11 10:07:10.551349'),
(129, 3, 'video_restore_archive', 'info', 'video', 7, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36 Edg\\/158.0.0.0\",\"method\":\"POST\"}', '2026-12-11 10:12:58.616868', '2026-12-11 10:12:58.616868'),
(130, 3, 'video_activate', 'info', 'video', 7, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36 Edg\\/158.0.0.0\",\"method\":\"POST\"}', '2026-12-11 10:13:03.780849', '2026-12-11 10:13:03.780849'),
(131, 3, 'video_restore_archive', 'info', 'video', 5, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36 Edg\\/158.0.0.0\",\"method\":\"POST\"}', '2026-12-11 10:13:10.484799', '2026-12-11 10:13:10.484799'),
(132, 3, 'video_restore_archive', 'info', 'video', 4, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36 Edg\\/158.0.0.0\",\"method\":\"POST\"}', '2026-12-11 10:13:14.073056', '2026-12-11 10:13:14.073056'),
(133, 3, 'video_restore_archive', 'info', 'video', 3, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36 Edg\\/158.0.0.0\",\"method\":\"POST\"}', '2026-12-11 10:13:19.921523', '2026-12-11 10:13:19.921523'),
(134, 3, 'video_restore_archive', 'info', 'video', 1, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36 Edg\\/158.0.0.0\",\"method\":\"POST\"}', '2026-12-11 10:13:23.552221', '2026-12-11 10:13:23.552221'),
(135, 3, 'video_delete', 'info', 'video', 2, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36 Edg\\/158.0.0.0\",\"method\":\"POST\"}', '2026-12-11 10:13:37.675217', '2026-12-11 10:13:37.675217'),
(136, 3, 'recycle_purge', 'info', 'video_files', 2, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36 Edg\\/158.0.0.0\",\"method\":\"POST\"}', '2026-12-11 10:13:46.776926', '2026-12-11 10:13:46.776926'),
(137, 3, 'video_activate', 'info', 'video', 5, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36 Edg\\/158.0.0.0\",\"method\":\"POST\"}', '2026-12-11 10:14:09.900384', '2026-12-11 10:14:09.900384'),
(138, 3, 'video_activate', 'info', 'video', 3, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36 Edg\\/158.0.0.0\",\"method\":\"POST\"}', '2026-12-11 10:14:11.482264', '2026-12-11 10:14:11.482264'),
(139, 3, 'video_activate', 'info', 'video', 4, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36 Edg\\/158.0.0.0\",\"method\":\"POST\"}', '2026-12-11 10:14:13.350527', '2026-12-11 10:14:13.350527'),
(140, 3, 'video_activate', 'info', 'video', 1, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36 Edg\\/158.0.0.0\",\"method\":\"POST\"}', '2026-12-11 10:14:15.610578', '2026-12-11 10:14:15.610578'),
(141, 3, 'crm_update', 'info', 'courses', 4, 0x7f000001, NULL, '2026-12-11 10:16:56.413495', '2026-12-11 10:16:56.413495'),
(142, 3, 'recycle_move', 'info', 'courses', 4, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36 Edg\\/158.0.0.0\",\"method\":\"POST\"}', '2026-12-11 10:46:07.647455', '2026-12-11 10:46:07.647455'),
(143, 3, 'crm_delete', 'info', 'courses', 4, 0x7f000001, NULL, '2026-12-11 10:46:07.647751', '2026-12-11 10:46:07.647751'),
(144, 3, 'crm_archive', 'info', 'courses', 2, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36 Edg\\/158.0.0.0\",\"method\":\"POST\"}', '2026-12-11 10:46:13.564217', '2026-12-11 10:46:13.564217'),
(145, 3, 'crm_update', 'info', 'courses', 2, 0x7f000001, NULL, '2026-12-11 10:46:13.564393', '2026-12-11 10:46:13.564393'),
(146, 3, 'crm_update', 'info', 'courses', 2, 0x7f000001, NULL, '2026-12-11 10:46:28.529306', '2026-12-11 10:46:28.529306'),
(147, 3, 'crm_update', 'info', 'courses', 2, 0x7f000001, NULL, '2026-12-11 10:55:19.355917', '2026-12-11 10:55:19.355917'),
(148, 3, 'recycle_purge', 'info', 'courses', 4, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36 Edg\\/158.0.0.0\",\"method\":\"POST\"}', '2026-12-11 10:59:33.463695', '2026-12-11 10:59:33.463695'),
(149, 1, 'owner_role_grants', 'info', 'role', 2, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-11 13:04:03.958247', '2026-12-11 13:04:03.958247'),
(150, 3, 'crm_create', 'info', 'course_lectures', 4, 0x7f000001, NULL, '2026-12-12 08:13:50.101813', '2026-12-12 08:13:50.101813'),
(151, 3, 'video_publish', 'info', 'video', 8, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-12 08:14:21.047887', '2026-12-12 08:14:21.047887'),
(152, 3, 'video_metadata', 'info', 'video', 9, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-12 09:31:39.050521', '2026-12-12 09:31:39.050521'),
(153, 3, 'video_publish', 'info', 'video', 9, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-12 09:32:17.290807', '2026-12-12 09:32:17.290807'),
(154, 3, 'video_publish', 'info', 'video', 10, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-12 09:44:34.049975', '2026-12-12 09:44:34.049975'),
(155, 3, 'video_metadata', 'info', 'video', 10, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-12 09:45:22.926182', '2026-12-12 09:45:22.926182'),
(156, 1, 'owner_role_grants', 'info', 'role', 2, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-12 11:04:54.789392', '2026-12-12 11:04:54.789392'),
(157, 1, 'owner_role_grants', 'info', 'role', 2, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-12 11:42:43.897764', '2026-12-12 11:42:43.897764'),
(158, 1, 'owner_role_grants', 'info', 'role', 2, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-12 11:42:52.086102', '2026-12-12 11:42:52.086102'),
(159, 1, 'owner_theme', 'info', 'user', 1, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-12 11:45:42.684636', '2026-12-12 11:45:42.684636'),
(160, 1, 'owner_theme', 'info', 'user', 1, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-12 11:45:45.373227', '2026-12-12 11:45:45.373227'),
(161, 1, 'owner_role_grants', 'info', 'role', 2, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-12 11:52:02.229178', '2026-12-12 11:52:02.229178'),
(162, 3, 'video_delete', 'info', 'video', 1, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36 Edg\\/158.0.0.0\",\"method\":\"POST\"}', '2026-12-12 11:54:48.927247', '2026-12-12 11:54:48.927247'),
(163, 1, 'recycle_restore', 'info', 'video_files', 1, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-12 12:13:51.557753', '2026-12-12 12:13:51.557753');

-- --------------------------------------------------------

--
-- Table structure for table `announcements`
--

CREATE TABLE `announcements` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `slug` varchar(191) NOT NULL,
  `title` varchar(191) NOT NULL,
  `body` longtext DEFAULT NULL,
  `media_id` bigint(20) UNSIGNED DEFAULT NULL,
  `config` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`config`)),
  `sort_order` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `status` varchar(64) NOT NULL DEFAULT 'draft',
  `starts_at` datetime(6) DEFAULT NULL,
  `ends_at` datetime(6) DEFAULT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `assignments`
--

CREATE TABLE `assignments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `lecture_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(191) NOT NULL,
  `instructions` text DEFAULT NULL,
  `due_at` datetime(6) DEFAULT NULL,
  `max_score` int(10) UNSIGNED DEFAULT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `assignment_submissions`
--

CREATE TABLE `assignment_submissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `assignment_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `media_id` bigint(20) UNSIGNED DEFAULT NULL,
  `answer` text DEFAULT NULL,
  `score` int(10) UNSIGNED DEFAULT NULL,
  `feedback` text DEFAULT NULL,
  `graded_by` bigint(20) UNSIGNED DEFAULT NULL,
  `attempt_no` int(10) UNSIGNED NOT NULL DEFAULT 1,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `backup_logs`
--

CREATE TABLE `backup_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `actor_id` bigint(20) UNSIGNED DEFAULT NULL,
  `event` varchar(64) NOT NULL,
  `severity` enum('info','warning','error','critical') NOT NULL DEFAULT 'info',
  `target_type` varchar(64) DEFAULT NULL,
  `target_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip` varbinary(16) DEFAULT NULL,
  `details` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`details`)),
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `blocked_devices`
--

CREATE TABLE `blocked_devices` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `device_id` bigint(20) UNSIGNED NOT NULL,
  `reason` varchar(191) NOT NULL,
  `expires_at` datetime(6) DEFAULT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `blocked_ips`
--

CREATE TABLE `blocked_ips` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `ip` varbinary(16) NOT NULL,
  `reason` varchar(191) NOT NULL,
  `expires_at` datetime(6) DEFAULT NULL,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cart_items`
--

CREATE TABLE `cart_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `course_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(191) NOT NULL,
  `slug` varchar(191) NOT NULL,
  `active` tinyint(3) UNSIGNED NOT NULL DEFAULT 1,
  `sort_order` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `slug`, `active`, `sort_order`, `created_at`, `updated_at`) VALUES
(1, 'Web Development', 'web-development', 1, 1, '2026-12-05 06:55:23.772150', '2026-12-05 06:55:23.772150');

-- --------------------------------------------------------

--
-- Table structure for table `contact_messages`
--

CREATE TABLE `contact_messages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(191) NOT NULL,
  `email` varchar(191) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `subject` varchar(191) DEFAULT NULL,
  `message` text NOT NULL,
  `status` varchar(64) NOT NULL DEFAULT 'new',
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `contact_messages`
--

INSERT INTO `contact_messages` (`id`, `name`, `email`, `phone`, `subject`, `message`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Abhi Kumar', 'test@example.com', '9999999999', 'PHP Course Enquiry', 'I would like to know more about the PHP development course.', 'read', '2026-12-10 06:45:16.172252', '2026-12-10 06:50:59.100478');

-- --------------------------------------------------------

--
-- Table structure for table `content_revisions`
--

CREATE TABLE `content_revisions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `actor_id` bigint(20) UNSIGNED DEFAULT NULL,
  `target_type` varchar(64) NOT NULL,
  `target_id` bigint(20) UNSIGNED NOT NULL,
  `snapshot` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`snapshot`)),
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `coupons`
--

CREATE TABLE `coupons` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(64) NOT NULL,
  `discount_type` enum('fixed','percent') NOT NULL,
  `discount_value` bigint(20) UNSIGNED NOT NULL,
  `currency` char(3) NOT NULL DEFAULT 'INR',
  `starts_at` datetime(6) DEFAULT NULL,
  `ends_at` datetime(6) DEFAULT NULL,
  `usage_limit` int(10) UNSIGNED DEFAULT NULL,
  `per_user_limit` int(10) UNSIGNED DEFAULT NULL,
  `minimum_minor` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `active` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6),
  `title` varchar(191) NOT NULL DEFAULT '',
  `description` text DEFAULT NULL,
  `maximum_minor` bigint(20) UNSIGNED DEFAULT NULL,
  `show_website` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `display_title` tinyint(3) UNSIGNED NOT NULL DEFAULT 1,
  `display_discount` tinyint(3) UNSIGNED NOT NULL DEFAULT 1,
  `display_code` tinyint(3) UNSIGNED NOT NULL DEFAULT 1,
  `display_copy` tinyint(3) UNSIGNED NOT NULL DEFAULT 1,
  `display_description` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `display_remaining` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `display_total` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `display_minimum` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `display_maximum` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `display_expiry` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `display_countdown` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `display_courses` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `display_explore` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `ticket_color` varchar(16) NOT NULL DEFAULT 'purple'
) ;

--
-- Dumping data for table `coupons`
--

INSERT INTO `coupons` (`id`, `code`, `discount_type`, `discount_value`, `currency`, `starts_at`, `ends_at`, `usage_limit`, `per_user_limit`, `minimum_minor`, `active`, `created_at`, `updated_at`, `title`, `description`, `maximum_minor`, `show_website`, `display_title`, `display_discount`, `display_code`, `display_copy`, `display_description`, `display_remaining`, `display_total`, `display_minimum`, `display_maximum`, `display_expiry`, `display_countdown`, `display_courses`, `display_explore`, `ticket_color`) VALUES
(1, 'RUBANI50', 'percent', 5000, 'INR', '2026-12-07 11:51:00.000000', '2026-12-12 13:51:00.000000', 100, 1, 49900, 1, '2026-12-07 11:44:38.409992', '2026-12-07 11:51:37.020775', 'Special Learning Offer', 'Get 50% off on your course', 50000, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 'purple');

-- --------------------------------------------------------

--
-- Table structure for table `coupon_targets`
--

CREATE TABLE `coupon_targets` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `promotion_id` bigint(20) UNSIGNED NOT NULL,
  `course_id` bigint(20) UNSIGNED DEFAULT NULL,
  `category_id` bigint(20) UNSIGNED DEFAULT NULL,
  `plan_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ;

-- --------------------------------------------------------

--
-- Table structure for table `coupon_usage`
--

CREATE TABLE `coupon_usage` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `promotion_id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `discount_minor` bigint(20) UNSIGNED NOT NULL,
  `status` varchar(64) NOT NULL DEFAULT 'reserved',
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `courses`
--

CREATE TABLE `courses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `subcategory_id` bigint(20) UNSIGNED DEFAULT NULL,
  `title` varchar(191) NOT NULL,
  `slug` varchar(191) NOT NULL,
  `description` longtext DEFAULT NULL,
  `thumbnail_id` bigint(20) UNSIGNED DEFAULT NULL,
  `price_minor` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `currency` char(3) NOT NULL DEFAULT 'INR',
  `validity_days` int(10) UNSIGNED DEFAULT NULL,
  `status` enum('draft','published','archived','inactive') NOT NULL DEFAULT 'draft',
  `published_at` datetime(6) DEFAULT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ;

--
-- Dumping data for table `courses`
--

INSERT INTO `courses` (`id`, `category_id`, `subcategory_id`, `title`, `slug`, `description`, `thumbnail_id`, `price_minor`, `currency`, `validity_days`, `status`, `published_at`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 'Complete PHP Course', 'complete-php-course', 'Learn PHP from beginner to advanced', 16, 99900, 'INR', 60, 'published', '2026-12-05 06:57:42.000000', '2026-12-05 06:57:42.273374', '2026-12-10 09:43:34.692307');

-- --------------------------------------------------------

--
-- Table structure for table `course_device_settings`
--

CREATE TABLE `course_device_settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `course_id` bigint(20) UNSIGNED NOT NULL,
  `login_limit` int(10) UNSIGNED DEFAULT NULL,
  `course_device_limit` int(10) UNSIGNED DEFAULT NULL,
  `stream_limit` int(10) UNSIGNED DEFAULT NULL,
  `overflow_action` enum('block','logout_oldest','ask_remove') DEFAULT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `course_instructors`
--

CREATE TABLE `course_instructors` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `course_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `course_lectures`
--

CREATE TABLE `course_lectures` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `module_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(191) NOT NULL,
  `description` text DEFAULT NULL,
  `sort_order` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `is_preview` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `status` enum('draft','published','archived','inactive') NOT NULL DEFAULT 'draft',
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `course_lectures`
--

INSERT INTO `course_lectures` (`id`, `module_id`, `title`, `description`, `sort_order`, `is_preview`, `status`, `created_at`, `updated_at`) VALUES
(1, 1, 'What is PHP?', 'Introduction to PHP programming', 1, 1, 'published', '2026-12-05 06:58:32.559407', '2026-12-05 06:58:32.559407'),
(4, 1, 'Basicin intro', 'sgfe ry', 2, 1, 'published', '2026-12-12 08:13:50.101569', '2026-12-12 08:13:50.101569');

-- --------------------------------------------------------

--
-- Table structure for table `course_modules`
--

CREATE TABLE `course_modules` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `course_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(191) NOT NULL,
  `sort_order` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `status` enum('draft','published','archived','inactive') NOT NULL DEFAULT 'draft',
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `course_modules`
--

INSERT INTO `course_modules` (`id`, `course_id`, `title`, `sort_order`, `status`, `created_at`, `updated_at`) VALUES
(1, 1, 'Introduction to PHP', 1, 'published', '2026-12-05 06:58:03.224067', '2026-12-05 06:58:03.224067');

-- --------------------------------------------------------

--
-- Table structure for table `course_progress`
--

CREATE TABLE `course_progress` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `course_id` bigint(20) UNSIGNED NOT NULL,
  `completed_at` datetime(6) DEFAULT NULL,
  `last_lecture_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `course_progress`
--

INSERT INTO `course_progress` (`id`, `user_id`, `course_id`, `completed_at`, `last_lecture_id`, `created_at`, `updated_at`) VALUES
(1, 8, 1, '2026-12-12 09:58:36.640871', 4, '2026-12-11 11:52:03.448849', '2026-12-12 09:58:36.640871');

-- --------------------------------------------------------

--
-- Table structure for table `crm_recycle_bin`
--

CREATE TABLE `crm_recycle_bin` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `module_name` varchar(64) NOT NULL,
  `record_id` bigint(20) UNSIGNED NOT NULL,
  `snapshot` longtext NOT NULL,
  `deleted_by` bigint(20) UNSIGNED NOT NULL,
  `deleted_at` datetime NOT NULL DEFAULT current_timestamp(),
  `expires_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `crm_recycle_bin`
--

INSERT INTO `crm_recycle_bin` (`id`, `module_name`, `record_id`, `snapshot`, `deleted_by`, `deleted_at`, `expires_at`) VALUES
(3, 'videos_retired', 2, '{}', 3, '2026-12-11 10:13:37', '2027-01-10 10:13:37');

-- --------------------------------------------------------

--
-- Table structure for table `device_activity_logs`
--

CREATE TABLE `device_activity_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `actor_id` bigint(20) UNSIGNED DEFAULT NULL,
  `event` varchar(64) NOT NULL,
  `severity` enum('info','warning','error','critical') NOT NULL DEFAULT 'info',
  `target_type` varchar(64) DEFAULT NULL,
  `target_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip` varbinary(16) DEFAULT NULL,
  `details` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`details`)),
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `device_settings`
--

CREATE TABLE `device_settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `singleton` tinyint(3) UNSIGNED NOT NULL DEFAULT 1,
  `login_limit` int(10) UNSIGNED DEFAULT NULL,
  `course_device_limit` int(10) UNSIGNED DEFAULT NULL,
  `stream_limit` int(10) UNSIGNED DEFAULT NULL,
  `overflow_action` enum('block','logout_oldest','ask_remove') DEFAULT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ;

--
-- Dumping data for table `device_settings`
--

INSERT INTO `device_settings` (`id`, `singleton`, `login_limit`, `course_device_limit`, `stream_limit`, `overflow_action`, `created_at`, `updated_at`) VALUES
(1, 1, 2, 2, 1, 'logout_oldest', '2026-12-03 09:59:15.015910', '2026-12-12 15:40:27.287814');

-- --------------------------------------------------------

--
-- Table structure for table `email_logs`
--

CREATE TABLE `email_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `actor_id` bigint(20) UNSIGNED DEFAULT NULL,
  `event` varchar(64) NOT NULL,
  `severity` enum('info','warning','error','critical') NOT NULL DEFAULT 'info',
  `target_type` varchar(64) DEFAULT NULL,
  `target_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip` varbinary(16) DEFAULT NULL,
  `details` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`details`)),
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `enrollments`
--

CREATE TABLE `enrollments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `course_id` bigint(20) UNSIGNED NOT NULL,
  `order_item_id` bigint(20) UNSIGNED DEFAULT NULL,
  `subscription_id` bigint(20) UNSIGNED DEFAULT NULL,
  `source` enum('purchase','subscription','manual') NOT NULL,
  `grant_key` char(64) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  `starts_at` datetime(6) NOT NULL,
  `ends_at` datetime(6) DEFAULT NULL,
  `revoked_at` datetime(6) DEFAULT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ;

--
-- Dumping data for table `enrollments`
--

INSERT INTO `enrollments` (`id`, `user_id`, `course_id`, `order_item_id`, `subscription_id`, `source`, `grant_key`, `starts_at`, `ends_at`, `revoked_at`, `created_at`, `updated_at`) VALUES
(1, 8, 1, NULL, NULL, 'manual', '192d3456a75460fce79e0831a0c9eee24077f6a9e409ea365f1c48aa9b4385f3', '2026-12-11 05:56:52.000000', '2027-02-09 05:56:52.000000', NULL, '2026-12-11 11:26:52.293583', '2026-12-11 11:26:52.293583');

-- --------------------------------------------------------

--
-- Table structure for table `enrollment_logs`
--

CREATE TABLE `enrollment_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `enrollment_id` bigint(20) UNSIGNED NOT NULL,
  `actor_id` bigint(20) UNSIGNED DEFAULT NULL,
  `event` varchar(64) NOT NULL,
  `details` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`details`)),
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `error_logs`
--

CREATE TABLE `error_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `actor_id` bigint(20) UNSIGNED DEFAULT NULL,
  `event` varchar(64) NOT NULL,
  `severity` enum('info','warning','error','critical') NOT NULL DEFAULT 'info',
  `target_type` varchar(64) DEFAULT NULL,
  `target_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip` varbinary(16) DEFAULT NULL,
  `details` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`details`)),
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `events`
--

CREATE TABLE `events` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `category_id` bigint(20) UNSIGNED DEFAULT NULL,
  `title` varchar(191) NOT NULL,
  `slug` varchar(191) NOT NULL,
  `description` longtext DEFAULT NULL,
  `mode` enum('online','offline','hybrid') NOT NULL,
  `starts_at` datetime(6) NOT NULL,
  `ends_at` datetime(6) NOT NULL,
  `location` text DEFAULT NULL,
  `map_url` varchar(1024) DEFAULT NULL,
  `meeting_url_ciphertext` text DEFAULT NULL,
  `organizer` varchar(191) DEFAULT NULL,
  `speaker` varchar(191) DEFAULT NULL,
  `capacity` int(10) UNSIGNED DEFAULT NULL,
  `price_minor` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `currency` char(3) NOT NULL DEFAULT 'INR',
  `status` varchar(64) NOT NULL DEFAULT 'draft',
  `show_home` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ;

--
-- Dumping data for table `events`
--

INSERT INTO `events` (`id`, `category_id`, `title`, `slug`, `description`, `mode`, `starts_at`, `ends_at`, `location`, `map_url`, `meeting_url_ciphertext`, `organizer`, `speaker`, `capacity`, `price_minor`, `currency`, `status`, `show_home`, `created_at`, `updated_at`) VALUES
(1, NULL, 'PHP Development Workshop', 'php-development-workshop', 'Learn PHP programming from beginner to advanced with practical examples.', 'online', '2026-12-07 10:38:00.000000', '2026-12-07 17:44:00.000000', 'Online', NULL, NULL, 'My Rubani', NULL, 100, 0, 'INR', 'published', 1, '2026-12-07 10:37:58.107220', '2026-12-07 10:38:20.695034');

-- --------------------------------------------------------

--
-- Table structure for table `event_categories`
--

CREATE TABLE `event_categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(191) NOT NULL,
  `slug` varchar(191) NOT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `event_categories`
--

INSERT INTO `event_categories` (`id`, `name`, `slug`, `created_at`, `updated_at`) VALUES
(1, 'workshops', 'workshops', '2026-12-07 10:13:15.238941', '2026-12-07 10:13:15.238941'),
(2, 'Seminars', 'seminars', '2026-12-07 10:15:21.068556', '2026-12-07 10:15:21.068556'),
(3, 'Live Classes', 'live-classes', '2026-12-07 10:15:30.057593', '2026-12-07 10:15:30.057593'),
(4, 'Bootcamps', 'bootcamps', '2026-12-07 10:15:35.484896', '2026-12-07 10:15:35.484896'),
(5, 'Career Guidance', 'career-guidance', '2026-12-07 10:15:40.187260', '2026-12-07 10:15:40.187260'),
(6, 'Training Programs', 'training-programs', '2026-12-07 10:15:45.703991', '2026-12-07 10:15:45.703991'),
(7, 'Competitions', 'competitions', '2026-12-07 10:15:50.617323', '2026-12-07 10:15:50.617323');

-- --------------------------------------------------------

--
-- Table structure for table `event_images`
--

CREATE TABLE `event_images` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `event_id` bigint(20) UNSIGNED NOT NULL,
  `media_id` bigint(20) UNSIGNED NOT NULL,
  `slot` varchar(64) NOT NULL,
  `sort_order` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `event_images`
--

INSERT INTO `event_images` (`id`, `event_id`, `media_id`, `slot`, `sort_order`, `created_at`, `updated_at`) VALUES
(2, 1, 7, 'cover', 0, '2026-12-07 11:20:07.589203', '2026-12-07 11:20:07.589203');

-- --------------------------------------------------------

--
-- Table structure for table `event_registrations`
--

CREATE TABLE `event_registrations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `event_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `status` varchar(64) NOT NULL DEFAULT 'pending',
  `payment_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `faqs`
--

CREATE TABLE `faqs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `slug` varchar(191) NOT NULL,
  `title` varchar(191) NOT NULL,
  `body` longtext DEFAULT NULL,
  `media_id` bigint(20) UNSIGNED DEFAULT NULL,
  `config` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`config`)),
  `sort_order` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `status` varchar(64) NOT NULL DEFAULT 'draft',
  `starts_at` datetime(6) DEFAULT NULL,
  `ends_at` datetime(6) DEFAULT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `feature_flags`
--

CREATE TABLE `feature_flags` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(64) NOT NULL,
  `enabled` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `description` text DEFAULT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `feature_flags`
--

INSERT INTO `feature_flags` (`id`, `code`, `enabled`, `description`, `created_at`, `updated_at`) VALUES
(1, 'certificates', 0, NULL, '2026-12-03 09:59:15.035069', '2026-12-03 09:59:15.035069'),
(2, 'payments', 0, NULL, '2026-12-03 09:59:15.035069', '2026-12-03 09:59:15.035069'),
(3, 'sms_otp', 0, NULL, '2026-12-03 09:59:15.035069', '2026-12-03 09:59:15.035069'),
(4, 'cloud_storage', 0, NULL, '2026-12-03 09:59:15.035069', '2026-12-03 09:59:15.035069'),
(5, 'recurring_billing', 0, NULL, '2026-12-03 09:59:15.035069', '2026-12-03 09:59:15.035069');

-- --------------------------------------------------------

--
-- Table structure for table `footer_sections`
--

CREATE TABLE `footer_sections` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `slug` varchar(191) NOT NULL,
  `title` varchar(191) NOT NULL,
  `body` longtext DEFAULT NULL,
  `media_id` bigint(20) UNSIGNED DEFAULT NULL,
  `config` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`config`)),
  `sort_order` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `status` varchar(64) NOT NULL DEFAULT 'draft',
  `starts_at` datetime(6) DEFAULT NULL,
  `ends_at` datetime(6) DEFAULT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `homepage_sections`
--

CREATE TABLE `homepage_sections` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `slug` varchar(191) NOT NULL,
  `title` varchar(191) NOT NULL,
  `body` longtext DEFAULT NULL,
  `media_id` bigint(20) UNSIGNED DEFAULT NULL,
  `config` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`config`)),
  `sort_order` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `status` varchar(64) NOT NULL DEFAULT 'draft',
  `starts_at` datetime(6) DEFAULT NULL,
  `ends_at` datetime(6) DEFAULT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `invoices`
--

CREATE TABLE `invoices` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `invoice_no` varchar(191) NOT NULL,
  `billing_snapshot` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`billing_snapshot`)),
  `issued_at` datetime(6) NOT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `learning_download_logs`
--

CREATE TABLE `learning_download_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `material_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `download_key` char(24) NOT NULL,
  `mode` enum('preview','download') NOT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `learning_download_logs`
--

INSERT INTO `learning_download_logs` (`id`, `material_id`, `user_id`, `download_key`, `mode`, `created_at`) VALUES
(1, 1, 8, 'b87936d9e7b406c08e4e2375', 'download', '2026-12-12 06:35:09.973487'),
(2, 1, 8, 'b70d133260c4addcc1fd00d6', 'preview', '2026-12-12 06:35:17.298000');

-- --------------------------------------------------------

--
-- Table structure for table `learning_materials`
--

CREATE TABLE `learning_materials` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `lecture_id` bigint(20) UNSIGNED NOT NULL,
  `kind` enum('resource','note') NOT NULL,
  `title` varchar(191) NOT NULL,
  `body` text DEFAULT NULL,
  `object_key` char(64) DEFAULT NULL,
  `original_name` varchar(191) DEFAULT NULL,
  `mime` varchar(191) DEFAULT NULL,
  `size_bytes` bigint(20) UNSIGNED DEFAULT NULL,
  `allow_download` tinyint(3) UNSIGNED NOT NULL DEFAULT 1,
  `allow_preview` tinyint(3) UNSIGNED NOT NULL DEFAULT 1,
  `watermark` tinyint(3) UNSIGNED NOT NULL DEFAULT 1,
  `status` enum('active','inactive','archived') NOT NULL DEFAULT 'inactive',
  `sort_order` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `created_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` datetime(6) DEFAULT current_timestamp(6),
  `updated_at` datetime(6) DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `learning_materials`
--

INSERT INTO `learning_materials` (`id`, `lecture_id`, `kind`, `title`, `body`, `object_key`, `original_name`, `mime`, `size_bytes`, `allow_download`, `allow_preview`, `watermark`, `status`, `sort_order`, `created_by`, `created_at`, `updated_at`) VALUES
(1, 1, 'resource', 'pata nhi kya hau ya', 'asdasdasd', '7d377280c98f41603e9e6bd8d7f82cd27e576f0e434c9d98b2f554556f123da9', 'My_Rubani_Project_Master_Plan_V2.3.pdf', 'application/pdf', 566388, 1, 1, 1, 'active', 0, 3, '2026-12-12 05:59:18.942623', '2026-12-12 05:59:18.942623');

-- --------------------------------------------------------

--
-- Table structure for table `learning_review_settings`
--

CREATE TABLE `learning_review_settings` (
  `course_id` bigint(20) UNSIGNED NOT NULL,
  `minimum_percent` tinyint(3) UNSIGNED NOT NULL CHECK (`minimum_percent` <= 100)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `learning_review_settings`
--

INSERT INTO `learning_review_settings` (`course_id`, `minimum_percent`) VALUES
(0, 80);

-- --------------------------------------------------------

--
-- Table structure for table `lecture_progress`
--

CREATE TABLE `lecture_progress` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `lecture_id` bigint(20) UNSIGNED NOT NULL,
  `position_ms` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `watched_ms` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `completed_at` datetime(6) DEFAULT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `lecture_progress`
--

INSERT INTO `lecture_progress` (`id`, `user_id`, `lecture_id`, `position_ms`, `watched_ms`, `completed_at`, `created_at`, `updated_at`) VALUES
(1, 8, 1, 0, 101257, '2026-12-11 12:07:13.076104', '2026-12-11 11:52:03.447877', '2026-12-12 09:51:42.340752'),
(108, 8, 4, 6012, 188092, '2026-12-12 09:58:36.640291', '2026-12-12 08:52:00.491430', '2026-12-12 09:58:45.177372');

-- --------------------------------------------------------

--
-- Table structure for table `lecture_resources`
--

CREATE TABLE `lecture_resources` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `lecture_id` bigint(20) UNSIGNED NOT NULL,
  `media_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(191) NOT NULL,
  `sort_order` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `lecture_videos`
--

CREATE TABLE `lecture_videos` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `lecture_id` bigint(20) UNSIGNED NOT NULL,
  `video_id` bigint(20) UNSIGNED NOT NULL,
  `version_no` int(10) UNSIGNED NOT NULL,
  `published_at` datetime(6) DEFAULT NULL,
  `retired_at` datetime(6) DEFAULT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6),
  `part_no` int(10) UNSIGNED NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `lecture_videos`
--

INSERT INTO `lecture_videos` (`id`, `lecture_id`, `video_id`, `version_no`, `published_at`, `retired_at`, `created_at`, `updated_at`, `part_no`) VALUES
(1, 1, 1, 1, '2026-12-05 07:08:25.000000', '2026-12-05 07:08:31.000000', '2026-12-05 07:08:25.565227', '2026-12-05 07:08:31.115484', 1),
(2, 1, 1, 2, '2026-12-05 07:08:31.000000', '2026-12-05 07:09:16.000000', '2026-12-05 07:08:31.116900', '2026-12-05 07:09:16.595326', 1),
(3, 1, 1, 3, '2026-12-05 07:09:16.000000', NULL, '2026-12-05 07:09:16.595568', '2026-12-05 07:09:16.595568', 1),
(4, 1, 2, 4, '2026-12-05 08:24:18.000000', '2026-12-05 08:25:24.000000', '2026-12-05 08:24:18.124208', '2026-12-05 08:25:24.889027', 2),
(5, 1, 3, 5, '2026-12-05 08:32:26.000000', NULL, '2026-12-05 08:32:26.554955', '2026-12-05 08:32:26.554955', 2),
(6, 1, 4, 6, '2026-12-05 09:15:43.000000', NULL, '2026-12-05 09:15:43.892878', '2026-12-05 09:15:43.892878', 3),
(7, 1, 5, 7, '2026-12-05 09:29:18.000000', NULL, '2026-12-05 09:29:18.428708', '2026-12-05 09:29:18.428708', 4),
(10, 4, 8, 1, '2026-12-12 08:14:21.000000', '2026-12-12 09:44:34.000000', '2026-12-12 08:14:21.047655', '2026-12-12 09:44:34.049503', 1),
(11, 4, 9, 2, '2026-12-12 09:32:17.000000', NULL, '2026-12-12 09:32:17.290556', '2026-12-12 09:32:17.290556', 2),
(12, 4, 10, 3, '2026-12-12 09:44:34.000000', NULL, '2026-12-12 09:44:34.049756', '2026-12-12 09:44:34.049756', 1);

-- --------------------------------------------------------

--
-- Table structure for table `login_logs`
--

CREATE TABLE `login_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `actor_id` bigint(20) UNSIGNED DEFAULT NULL,
  `event` varchar(64) NOT NULL,
  `severity` enum('info','warning','error','critical') NOT NULL DEFAULT 'info',
  `target_type` varchar(64) DEFAULT NULL,
  `target_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip` varbinary(16) DEFAULT NULL,
  `details` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`details`)),
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `login_logs`
--

INSERT INTO `login_logs` (`id`, `actor_id`, `event`, `severity`, `target_type`, `target_id`, `ip`, `details`, `created_at`, `updated_at`) VALUES
(1, 1, 'login_success', 'info', NULL, NULL, 0x7f000001, NULL, '2026-12-03 10:39:20.919828', '2026-12-03 10:39:20.919828'),
(2, 1, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-05 06:32:31.504768', '2026-12-05 06:32:31.504768'),
(3, 1, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-05 09:38:34.393485', '2026-12-05 09:38:34.393485'),
(4, 1, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-05 12:55:36.649125', '2026-12-05 12:55:36.649125'),
(5, 1, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-07 05:41:13.245961', '2026-12-07 05:41:13.245961'),
(6, 1, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-07 07:02:34.205725', '2026-12-07 07:02:34.205725'),
(7, 1, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-07 07:56:16.223465', '2026-12-07 07:56:16.223465'),
(8, 1, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-07 10:03:21.495904', '2026-12-07 10:03:21.495904'),
(9, 1, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-07 11:17:36.505999', '2026-12-07 11:17:36.505999'),
(10, 1, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-07 12:53:34.342322', '2026-12-07 12:53:34.342322'),
(11, 1, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-07 13:32:51.606115', '2026-12-07 13:32:51.606115'),
(12, 1, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-10 06:12:34.766940', '2026-12-10 06:12:34.766940'),
(13, NULL, 'login_failed', 'warning', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-10 08:48:08.131861', '2026-12-10 08:48:08.131861'),
(14, NULL, 'login_failed', 'warning', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-10 08:48:12.839178', '2026-12-10 08:48:12.839178'),
(15, NULL, 'login_failed', 'warning', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-10 08:48:49.985054', '2026-12-10 08:48:49.985054'),
(16, 1, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-10 08:49:02.375174', '2026-12-10 08:49:02.375174'),
(17, 1, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-10 09:39:02.113908', '2026-12-10 09:39:02.113908'),
(18, 1, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-10 10:24:51.913335', '2026-12-10 10:24:51.913335'),
(19, 3, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-10 10:25:07.878828', '2026-12-10 10:25:07.878828'),
(20, NULL, 'login_failed', 'warning', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-10 10:34:23.965794', '2026-12-10 10:34:23.965794'),
(21, NULL, 'login_failed', 'warning', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-10 10:34:26.964827', '2026-12-10 10:34:26.964827'),
(22, 8, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-10 10:41:55.795776', '2026-12-10 10:41:55.795776'),
(23, 8, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-10 11:33:47.459410', '2026-12-10 11:33:47.459410'),
(24, 8, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-10 11:54:37.459975', '2026-12-10 11:54:37.459975'),
(25, 8, 'student_profile_updated', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-10 12:20:41.189953', '2026-12-10 12:20:41.189953'),
(26, 8, 'student_avatar_updated', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-10 12:32:29.816164', '2026-12-10 12:32:29.816164'),
(27, 8, 'student_avatar_updated', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-10 12:42:03.422981', '2026-12-10 12:42:03.422981'),
(28, 1, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-10 12:43:08.838125', '2026-12-10 12:43:08.838125'),
(29, NULL, 'login_failed', 'warning', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-10 12:52:01.576164', '2026-12-10 12:52:01.576164'),
(30, NULL, 'login_failed', 'warning', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-10 12:52:08.014066', '2026-12-10 12:52:08.014066'),
(31, NULL, 'login_failed', 'warning', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-10 12:52:13.315485', '2026-12-10 12:52:13.315485'),
(32, NULL, 'login_failed', 'warning', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-10 12:52:16.956658', '2026-12-10 12:52:16.956658'),
(33, NULL, 'login_failed', 'warning', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-10 12:52:29.539504', '2026-12-10 12:52:29.539504'),
(34, 1, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-10 12:53:02.314840', '2026-12-10 12:53:02.314840'),
(35, 3, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-10 12:53:25.734790', '2026-12-10 12:53:25.734790'),
(36, 1, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-10 12:53:52.717270', '2026-12-10 12:53:52.717270'),
(37, NULL, 'login_failed', 'warning', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-10 12:54:22.964669', '2026-12-10 12:54:22.964669'),
(38, NULL, 'login_failed', 'warning', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-10 12:57:32.522046', '2026-12-10 12:57:32.522046'),
(39, NULL, 'login_failed', 'warning', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-10 12:57:50.208399', '2026-12-10 12:57:50.208399'),
(40, 8, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-10 12:58:00.275271', '2026-12-10 12:58:00.275271'),
(41, 8, 'student_profile_updated', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-10 12:59:03.206352', '2026-12-10 12:59:03.206352'),
(42, 8, 'student_password_changed', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-10 12:59:29.889934', '2026-12-10 12:59:29.889934'),
(43, 8, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-10 12:59:36.091502', '2026-12-10 12:59:36.091502'),
(44, 8, 'student_password_changed', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-10 13:08:28.334350', '2026-12-10 13:08:28.334350'),
(45, 8, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-10 13:08:36.755205', '2026-12-10 13:08:36.755205'),
(46, 8, 'student_phone_updated', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-10 13:09:06.462709', '2026-12-10 13:09:06.462709'),
(47, 8, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-11 05:33:05.160206', '2026-12-11 05:33:05.160206'),
(48, 3, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36 Edg\\/158.0.0.0\",\"method\":\"POST\"}', '2026-12-11 05:53:15.368444', '2026-12-11 05:53:15.368444'),
(49, 8, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-11 05:53:25.035157', '2026-12-11 05:53:25.035157'),
(50, 1, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-11 06:53:45.565745', '2026-12-11 06:53:45.565745'),
(51, 1, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-11 07:32:17.899966', '2026-12-11 07:32:17.899966'),
(52, 8, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-11 09:14:30.188188', '2026-12-11 09:14:30.188188'),
(53, 3, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36 Edg\\/158.0.0.0\",\"method\":\"POST\"}', '2026-12-11 09:15:40.656450', '2026-12-11 09:15:40.656450'),
(54, 8, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-11 09:15:52.033007', '2026-12-11 09:15:52.033007'),
(55, 1, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-11 09:16:16.806489', '2026-12-11 09:16:16.806489'),
(56, 8, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-11 09:59:17.207913', '2026-12-11 09:59:17.207913'),
(57, 1, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-11 12:07:30.504708', '2026-12-11 12:07:30.504708'),
(58, 3, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36 Edg\\/158.0.0.0\",\"method\":\"POST\"}', '2026-12-11 12:56:44.126945', '2026-12-11 12:56:44.126945'),
(59, 1, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-11 13:02:01.898065', '2026-12-11 13:02:01.898065'),
(60, NULL, 'login_failed', 'warning', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36 Edg\\/158.0.0.0\",\"method\":\"POST\"}', '2026-12-11 13:12:34.999252', '2026-12-11 13:12:34.999252'),
(61, NULL, 'login_failed', 'warning', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36 Edg\\/158.0.0.0\",\"method\":\"POST\"}', '2026-12-11 13:12:38.693214', '2026-12-11 13:12:38.693214'),
(62, 3, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36 Edg\\/158.0.0.0\",\"method\":\"POST\"}', '2026-12-11 13:12:53.410775', '2026-12-11 13:12:53.410775'),
(63, 8, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-12 05:57:35.701805', '2026-12-12 05:57:35.701805'),
(64, 3, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-12 05:58:33.554235', '2026-12-12 05:58:33.554235'),
(65, 3, 'learning_material_save', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-12 05:59:18.945438', '2026-12-12 05:59:18.945438'),
(66, 8, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-12 07:29:24.053221', '2026-12-12 07:29:24.053221'),
(67, 3, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-12 08:10:54.389209', '2026-12-12 08:10:54.389209'),
(68, 8, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-12 08:51:51.706058', '2026-12-12 08:51:51.706058'),
(69, 8, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-12 10:12:08.214796', '2026-12-12 10:12:08.214796'),
(70, 3, 'device_settings_updated', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-12 10:13:33.229095', '2026-12-12 10:13:33.229095'),
(71, 1, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-12 10:20:36.439359', '2026-12-12 10:20:36.439359'),
(72, 3, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36 Edg\\/158.0.0.0\",\"method\":\"POST\"}', '2026-12-12 10:21:32.236690', '2026-12-12 10:21:32.236690'),
(73, 3, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36 Edg\\/158.0.0.0\",\"method\":\"POST\"}', '2026-12-12 10:22:14.635270', '2026-12-12 10:22:14.635270'),
(74, 8, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-12 11:01:59.854844', '2026-12-12 11:01:59.854844'),
(75, 3, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36 Edg\\/158.0.0.0\",\"method\":\"POST\"}', '2026-12-12 11:02:17.541579', '2026-12-12 11:02:17.541579'),
(76, 3, 'device_settings_updated', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36 Edg\\/158.0.0.0\",\"method\":\"POST\"}', '2026-12-12 11:03:21.995949', '2026-12-12 11:03:21.995949'),
(77, 3, 'device_settings_updated', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36 Edg\\/158.0.0.0\",\"method\":\"POST\"}', '2026-12-12 11:03:26.474258', '2026-12-12 11:03:26.474258'),
(78, 3, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36 Edg\\/158.0.0.0\",\"method\":\"POST\"}', '2026-12-12 11:51:11.452723', '2026-12-12 11:51:11.452723'),
(79, 8, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-12 12:13:24.073513', '2026-12-12 12:13:24.073513');

-- --------------------------------------------------------

--
-- Table structure for table `media_library`
--

CREATE TABLE `media_library` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `provider_id` bigint(20) UNSIGNED NOT NULL,
  `object_key` varchar(512) NOT NULL,
  `key_hash` char(64) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  `mime` varchar(191) NOT NULL,
  `size_bytes` bigint(20) UNSIGNED NOT NULL,
  `visibility` enum('private','public') NOT NULL DEFAULT 'private',
  `uploaded_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `media_library`
--

INSERT INTO `media_library` (`id`, `provider_id`, `object_key`, `key_hash`, `mime`, `size_bytes`, `visibility`, `uploaded_by`, `created_at`, `updated_at`) VALUES
(1, 1, 'public-images/61d8b91402355510b38d376422edceeceb847e5cdb549000.webp', 'c15836c14887d2ad877f224750697747715dccf81f02f80ee85b5a096f4ecece', 'image/webp', 2515284, 'public', 1, '2026-12-05 11:44:51.462897', '2026-12-05 11:44:51.462897'),
(2, 1, 'public-images/79d7a3407548109f854d3ffe600566b8c45df68e7f347352.png', '1badd45e552cb50840f1a35142310821b19110c1607f088350417e452bf75d03', 'image/png', 10589, 'public', 1, '2026-12-05 11:46:51.414257', '2026-12-05 11:46:51.414257'),
(3, 1, 'public-images/3d5e996bea2c1443db89592592757eb73f54c666020c2e7d.png', 'f314543816cc5778f158c9aa9ca83e2066cf8000af09c47bdbd194204671fd61', 'image/png', 1373, 'public', 1, '2026-12-05 11:50:27.452792', '2026-12-05 11:50:27.452792'),
(4, 1, 'public-images/201fbcfce60f8abc9887d729abe4e08170bef1efb9be62ce.webp', 'd38023aa3a8e2b6a737f7e80c83786b54d09335c1094c97cf8df90a7e7d61144', 'image/webp', 16474, 'public', 1, '2026-12-07 05:45:47.915474', '2026-12-07 05:45:47.915474'),
(5, 1, 'public-images/8d6d2c65c0680a5fe2bf992ec31e2ee82757adcd3ae57f31.webp', '82b2cad2f9d18c1bda083a67f263be5624d96d9db19e5da671cf606c165c6808', 'image/webp', 39110, 'public', 1, '2026-12-07 05:47:19.906673', '2026-12-07 05:47:19.906673'),
(6, 1, 'public-images/a6b9cf13e63aa74e95b7569a34c24d16af67019898a97f97.png', '4d930ca3cc7a08231c383e9cbea15bada8839d63eb3f6c7eda75c0b2c825ea0a', 'image/png', 974878, 'public', 1, '2026-12-07 11:18:57.701464', '2026-12-07 11:18:57.701464'),
(7, 1, 'public-images/902b0e196951bf846ba4960fc1e4068c1a4c0e230ecdf272.png', 'dbd62f215adf16ff7749b779e71d69343a00df534b461a4a4409fa2ea3d584d8', 'image/png', 18961, 'public', 1, '2026-12-07 11:20:07.588539', '2026-12-07 11:20:07.588539'),
(8, 1, 'public-images/ff7fa19900b4b899daccd2d64bfddb47734aa0f9ba397b65.jpg', '5129cc61699e9344bfd6c712e25698eb589fc9209af65f9dc04febc19351e088', 'image/jpeg', 81386, 'public', 1, '2026-12-07 12:54:27.374326', '2026-12-07 12:54:27.374326'),
(9, 1, 'about-videos/6d0e07e8029837792db20f875aa39d68de67bd896022a52b.mp4', '9a19a9fd0b252e53328e6cf9c0f8b3f375d842a4778d7f64e47a93568ff9b244', 'video/mp4', 6483536, 'public', 1, '2026-12-07 12:54:27.386203', '2026-12-07 12:54:27.386203'),
(10, 1, 'about-videos/5f211520989eed01a39c96c94fcc32f5784f8447c5fd7ac5.mp4', 'a88277dd4100142e1205a47c18499bb1cf4a7377644f2b88d35cd8e65f906463', 'video/mp4', 4098211, 'public', 1, '2026-12-10 06:12:49.343120', '2026-12-10 06:12:49.343120'),
(11, 1, 'public-images/7a53f8c8bb3ba73a251dfe487a97df18bc5189df2a68e7be.png', '3ed51bfaa59db7d901394bd2f968a4ca4af35b281c84af19111d2ea6465e1ce4', 'image/png', 2307456, 'public', 1, '2026-12-10 06:23:56.394987', '2026-12-10 06:23:56.394987'),
(12, 1, 'public-images/c270bdcecfffca7f620829df8ff19a586c9875cd5c55be20.png', '0010ead377d8cd4ac5234f67ff16a85861fe4734963d462c45a3d15da4dcd8b4', 'image/png', 974878, 'public', 1, '2026-12-10 06:24:59.038934', '2026-12-10 06:24:59.038934'),
(13, 1, 'public-images/793b2b3b8b2f193359f20eef388960521101725e82c65d1a.webp', 'ae44a25104382280ccea4b1fd2ba4e30cecffb0aebe41862542ec14b52882fae', 'image/webp', 16474, 'public', 1, '2026-12-10 06:35:23.865043', '2026-12-10 06:35:23.865043'),
(14, 1, 'public-images/e35e74644d823e241b30ec0d8d2cccb73eb5210ad6813808.jpg', '482958cc804d51d2cbacccc2612a319713a4bfb5a308288ce3e14f4b53549835', 'image/jpeg', 254069, 'public', 1, '2026-12-10 06:36:03.619831', '2026-12-10 06:36:03.619831'),
(15, 1, 'public-images/33fcf4eb3e2110a6c1eebf4c266faab0a321ec7ea13246eb.jpg', 'b25b14938d8d04836e8678c89953394a4e8d2cf217f8f7a105321e2b2a85c26f', 'image/jpeg', 147431, 'public', 1, '2026-12-10 06:36:44.638165', '2026-12-10 06:36:44.638165'),
(16, 1, 'public-images/1a6387a693c813ce16d922138be4baf8f20bb3fa7a703bd0.webp', '67146878613276825f5b30fb883a3216502939bcc94421d15b174a0dc1164b90', 'image/webp', 2515284, 'public', 1, '2026-12-10 09:43:34.690203', '2026-12-10 09:43:34.690203'),
(18, 1, 'public-images/8f1e7d374c9d4ff8cc2e8f2ee1025e9a40f31159c0e35bb0.jpg', 'b1bf887406f042f65fccb9582aac2f16bed3d97d529595c1bcc0499bedb66200', 'image/jpeg', 61186, 'public', 3, '2026-12-11 06:04:57.734898', '2026-12-11 06:04:57.734898');

-- --------------------------------------------------------

--
-- Table structure for table `mfa_factors`
--

CREATE TABLE `mfa_factors` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `secret_ciphertext` text NOT NULL,
  `verified_at` datetime(6) DEFAULT NULL,
  `revoked_at` datetime(6) DEFAULT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `mfa_recovery_codes`
--

CREATE TABLE `mfa_recovery_codes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `factor_id` bigint(20) UNSIGNED NOT NULL,
  `code_hash` char(64) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  `used_at` datetime(6) DEFAULT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `navigation_items`
--

CREATE TABLE `navigation_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `menu_id` bigint(20) UNSIGNED NOT NULL,
  `parent_id` bigint(20) UNSIGNED DEFAULT NULL,
  `label` varchar(191) NOT NULL,
  `url` varchar(1024) NOT NULL,
  `sort_order` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `active` tinyint(3) UNSIGNED NOT NULL DEFAULT 1,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `navigation_menus`
--

CREATE TABLE `navigation_menus` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(64) NOT NULL,
  `name` varchar(191) NOT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(191) NOT NULL,
  `body` text DEFAULT NULL,
  `read_at` datetime(6) DEFAULT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `offers`
--

CREATE TABLE `offers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(191) NOT NULL,
  `slug` varchar(191) NOT NULL,
  `description` text DEFAULT NULL,
  `banner_id` bigint(20) UNSIGNED DEFAULT NULL,
  `discount_type` enum('fixed','percent') NOT NULL,
  `discount_value` bigint(20) UNSIGNED NOT NULL,
  `currency` char(3) NOT NULL DEFAULT 'INR',
  `starts_at` datetime(6) NOT NULL,
  `ends_at` datetime(6) NOT NULL,
  `status` enum('draft','scheduled','active','paused','expired','archived') NOT NULL DEFAULT 'draft',
  `priority` int(11) NOT NULL DEFAULT 0,
  `show_home` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `usage_limit` int(10) UNSIGNED DEFAULT NULL,
  `per_user_limit` int(10) UNSIGNED DEFAULT NULL,
  `minimum_minor` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ;

-- --------------------------------------------------------

--
-- Table structure for table `offer_activity_logs`
--

CREATE TABLE `offer_activity_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `offer_id` bigint(20) UNSIGNED NOT NULL,
  `actor_id` bigint(20) UNSIGNED DEFAULT NULL,
  `event` varchar(64) NOT NULL,
  `details` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`details`)),
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `offer_targets`
--

CREATE TABLE `offer_targets` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `promotion_id` bigint(20) UNSIGNED NOT NULL,
  `course_id` bigint(20) UNSIGNED DEFAULT NULL,
  `category_id` bigint(20) UNSIGNED DEFAULT NULL,
  `plan_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ;

-- --------------------------------------------------------

--
-- Table structure for table `offer_usage`
--

CREATE TABLE `offer_usage` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `promotion_id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `discount_minor` bigint(20) UNSIGNED NOT NULL,
  `status` varchar(64) NOT NULL DEFAULT 'reserved',
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `office_locations`
--

CREATE TABLE `office_locations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(191) NOT NULL,
  `address` text NOT NULL,
  `map_url` varchar(1024) DEFAULT NULL,
  `whatsapp` varchar(20) DEFAULT NULL,
  `business_hours` varchar(191) DEFAULT NULL,
  `active` tinyint(3) UNSIGNED NOT NULL DEFAULT 1,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6),
  `direction_url` varchar(1024) DEFAULT NULL,
  `show_contact` tinyint(3) UNSIGNED NOT NULL DEFAULT 1,
  `show_footer` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `show_address` tinyint(3) UNSIGNED NOT NULL DEFAULT 1,
  `show_directions` tinyint(3) UNSIGNED NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `office_locations`
--

INSERT INTO `office_locations` (`id`, `name`, `address`, `map_url`, `whatsapp`, `business_hours`, `active`, `created_at`, `updated_at`, `direction_url`, `show_contact`, `show_footer`, `show_address`, `show_directions`) VALUES
(1, 'My Rubani Office', 'Client ka office address', 'https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d17987.39063614804!2d37.7360303509828!3d55.699004344553074!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x414ab5a55103c859%3A0xda67179c0bc7209a!2sKuzminki%20District%2C%20Moscow%2C%20Russia!5e0!3m2!1sen!2sin!4v1796886177021!5m2!1sen!2sin', 'Office WhatsApp numb', 'Monday – Saturday, 10 AM – 6 PM', 1, '2026-12-10 07:04:32.685482', '2026-12-10 07:15:58.843566', NULL, 1, 1, 1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `order_no` varchar(64) NOT NULL,
  `currency` char(3) NOT NULL DEFAULT 'INR',
  `subtotal_minor` bigint(20) UNSIGNED NOT NULL,
  `discount_minor` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `tax_minor` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `total_minor` bigint(20) UNSIGNED NOT NULL,
  `status` varchar(64) NOT NULL DEFAULT 'pending',
  `idempotency_key` char(64) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ;

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `course_id` bigint(20) UNSIGNED DEFAULT NULL,
  `plan_id` bigint(20) UNSIGNED DEFAULT NULL,
  `title_snapshot` varchar(191) NOT NULL,
  `price_minor` bigint(20) UNSIGNED NOT NULL,
  `discount_minor` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `tax_minor` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `validity_days` int(10) UNSIGNED DEFAULT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ;

-- --------------------------------------------------------

--
-- Table structure for table `otp_requests`
--

CREATE TABLE `otp_requests` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `destination_hash` char(64) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  `channel` enum('email','sms') NOT NULL,
  `purpose` varchar(64) NOT NULL,
  `code_hash` char(64) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  `challenge_hash` char(64) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  `attempts` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `max_attempts` int(10) UNSIGNED NOT NULL DEFAULT 5,
  `expires_at` datetime(6) NOT NULL,
  `consumed_at` datetime(6) DEFAULT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `otp_requests`
--

INSERT INTO `otp_requests` (`id`, `user_id`, `destination_hash`, `channel`, `purpose`, `code_hash`, `challenge_hash`, `attempts`, `max_attempts`, `expires_at`, `consumed_at`, `created_at`, `updated_at`) VALUES
(1, 1, '6d511bd9d5c9744d7c03ae2ae4617620a2e30b92c17bcfeaba5d7d66362a629d', 'email', 'login', '1ec039ae26094f65da1bdd263b113b94ddbb349e47e91545c2e9bae827e467be', '470e9fab7e051285f676f9616ee5020b087e027a4c3777af2564d376e00eb144', 0, 5, '2026-12-03 10:39:31.000000', '2026-12-03 10:34:31.000000', '2026-12-03 10:34:31.006124', '2026-12-03 10:34:31.021703');

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `token_hash` char(64) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  `expires_at` datetime(6) NOT NULL,
  `used_at` datetime(6) DEFAULT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `provider` varchar(64) NOT NULL,
  `merchant_txn_id` varchar(191) NOT NULL,
  `gateway_txn_id` varchar(191) DEFAULT NULL,
  `amount_minor` bigint(20) UNSIGNED NOT NULL,
  `currency` char(3) NOT NULL,
  `status` varchar(64) NOT NULL DEFAULT 'pending',
  `verified_at` datetime(6) DEFAULT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `payment_settings`
--

CREATE TABLE `payment_settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `provider` varchar(64) NOT NULL,
  `enabled` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `mode` enum('test','live') NOT NULL DEFAULT 'test',
  `config` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`config`)),
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `payment_settings`
--

INSERT INTO `payment_settings` (`id`, `provider`, `enabled`, `mode`, `config`, `created_at`, `updated_at`) VALUES
(1, 'phonepe', 0, 'test', NULL, '2026-12-03 09:59:15.028703', '2026-12-03 09:59:15.028703');

-- --------------------------------------------------------

--
-- Table structure for table `payment_webhooks`
--

CREATE TABLE `payment_webhooks` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `provider` varchar(64) NOT NULL,
  `event_key` char(64) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  `payment_id` bigint(20) UNSIGNED DEFAULT NULL,
  `status` varchar(64) NOT NULL DEFAULT 'received',
  `payload_redacted` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`payload_redacted`)),
  `processed_at` datetime(6) DEFAULT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(191) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`id`, `code`, `description`, `created_at`, `updated_at`) VALUES
(1, 'dashboard.view', 'dashboard view', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(2, 'dashboard.create', 'dashboard create', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(3, 'dashboard.update', 'dashboard update', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(4, 'dashboard.delete', 'dashboard delete', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(5, 'users.view', 'users view', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(6, 'users.create', 'users create', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(7, 'users.update', 'users update', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(8, 'users.delete', 'users delete', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(9, 'roles.view', 'roles view', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(10, 'roles.create', 'roles create', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(11, 'roles.update', 'roles update', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(12, 'roles.delete', 'roles delete', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(13, 'permissions.view', 'permissions view', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(14, 'permissions.create', 'permissions create', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(15, 'permissions.update', 'permissions update', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(16, 'permissions.delete', 'permissions delete', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(17, 'courses.view', 'courses view', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(18, 'courses.create', 'courses create', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(19, 'courses.update', 'courses update', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(20, 'courses.delete', 'courses delete', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(21, 'categories.view', 'categories view', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(22, 'categories.create', 'categories create', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(23, 'categories.update', 'categories update', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(24, 'categories.delete', 'categories delete', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(25, 'modules.view', 'modules view', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(26, 'modules.create', 'modules create', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(27, 'modules.update', 'modules update', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(28, 'modules.delete', 'modules delete', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(29, 'lectures.view', 'lectures view', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(30, 'lectures.create', 'lectures create', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(31, 'lectures.update', 'lectures update', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(32, 'lectures.delete', 'lectures delete', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(33, 'videos.view', 'videos view', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(34, 'videos.create', 'videos create', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(35, 'videos.update', 'videos update', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(36, 'videos.delete', 'videos delete', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(37, 'storage.view', 'storage view', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(38, 'storage.create', 'storage create', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(39, 'storage.update', 'storage update', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(40, 'storage.delete', 'storage delete', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(41, 'website.view', 'website view', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(42, 'website.create', 'website create', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(43, 'website.update', 'website update', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(44, 'website.delete', 'website delete', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(45, 'branding.view', 'branding view', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(46, 'branding.create', 'branding create', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(47, 'branding.update', 'branding update', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(48, 'branding.delete', 'branding delete', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(49, 'contacts.view', 'contacts view', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(50, 'contacts.create', 'contacts create', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(51, 'contacts.update', 'contacts update', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(52, 'contacts.delete', 'contacts delete', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(53, 'navigation.view', 'navigation view', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(54, 'navigation.create', 'navigation create', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(55, 'navigation.update', 'navigation update', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(56, 'navigation.delete', 'navigation delete', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(57, 'events.view', 'events view', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(58, 'events.create', 'events create', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(59, 'events.update', 'events update', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(60, 'events.delete', 'events delete', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(61, 'offers.view', 'offers view', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(62, 'offers.create', 'offers create', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(63, 'offers.update', 'offers update', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(64, 'offers.delete', 'offers delete', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(65, 'coupons.view', 'coupons view', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(66, 'coupons.create', 'coupons create', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(67, 'coupons.update', 'coupons update', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(68, 'coupons.delete', 'coupons delete', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(69, 'orders.view', 'orders view', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(70, 'orders.create', 'orders create', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(71, 'orders.update', 'orders update', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(72, 'orders.delete', 'orders delete', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(73, 'payments.view', 'payments view', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(74, 'payments.create', 'payments create', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(75, 'payments.update', 'payments update', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(76, 'payments.delete', 'payments delete', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(77, 'refunds.view', 'refunds view', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(78, 'refunds.create', 'refunds create', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(79, 'refunds.update', 'refunds update', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(80, 'refunds.delete', 'refunds delete', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(81, 'subscriptions.view', 'subscriptions view', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(82, 'subscriptions.create', 'subscriptions create', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(83, 'subscriptions.update', 'subscriptions update', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(84, 'subscriptions.delete', 'subscriptions delete', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(85, 'enrollments.view', 'enrollments view', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(86, 'enrollments.create', 'enrollments create', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(87, 'enrollments.update', 'enrollments update', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(88, 'enrollments.delete', 'enrollments delete', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(89, 'devices.view', 'devices view', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(90, 'devices.create', 'devices create', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(91, 'devices.update', 'devices update', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(92, 'devices.delete', 'devices delete', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(93, 'assignments.view', 'assignments view', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(94, 'assignments.create', 'assignments create', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(95, 'assignments.update', 'assignments update', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(96, 'assignments.delete', 'assignments delete', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(97, 'quizzes.view', 'quizzes view', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(98, 'quizzes.create', 'quizzes create', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(99, 'quizzes.update', 'quizzes update', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(100, 'quizzes.delete', 'quizzes delete', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(101, 'reviews.view', 'reviews view', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(102, 'reviews.create', 'reviews create', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(103, 'reviews.update', 'reviews update', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(104, 'reviews.delete', 'reviews delete', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(105, 'support.view', 'support view', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(106, 'support.create', 'support create', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(107, 'support.update', 'support update', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(108, 'support.delete', 'support delete', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(109, 'reports.view', 'reports view', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(110, 'reports.create', 'reports create', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(111, 'reports.update', 'reports update', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(112, 'reports.delete', 'reports delete', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(113, 'security.view', 'security view', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(114, 'security.create', 'security create', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(115, 'security.update', 'security update', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(116, 'security.delete', 'security delete', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(117, 'logs.view', 'logs view', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(118, 'logs.create', 'logs create', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(119, 'logs.update', 'logs update', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(120, 'logs.delete', 'logs delete', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(121, 'backups.view', 'backups view', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(122, 'backups.create', 'backups create', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(123, 'backups.update', 'backups update', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(124, 'backups.delete', 'backups delete', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(125, 'settings.view', 'settings view', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(126, 'settings.create', 'settings create', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(127, 'settings.update', 'settings update', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(128, 'settings.delete', 'settings delete', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(129, 'scheduler.view', 'scheduler view', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(130, 'scheduler.create', 'scheduler create', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(131, 'scheduler.update', 'scheduler update', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(132, 'scheduler.delete', 'scheduler delete', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(133, 'media.view', 'media view', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(134, 'media.create', 'media create', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(135, 'media.update', 'media update', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(136, 'media.delete', 'media delete', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(137, 'notifications.view', 'notifications view', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(138, 'notifications.create', 'notifications create', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(139, 'notifications.update', 'notifications update', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(140, 'notifications.delete', 'notifications delete', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(141, 'owner.manage', 'owner manage', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(142, 'security.restore', 'security restore', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(143, 'security.force_logout', 'security force_logout', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(144, 'videos.publish', 'videos publish', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(145, 'courses.publish', 'courses publish', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(146, 'payments.verify', 'payments verify', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(147, 'refunds.approve', 'refunds approve', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(148, 'student.learn', 'student learn', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(149, 'student.profile', 'student profile', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(150, 'student.purchase', 'student purchase', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(151, 'student.support', 'student support', '2026-12-03 09:59:14.968802', '2026-12-03 09:59:14.968802'),
(152, 'videos.download', 'Download original video from CRM', '2026-12-05 13:30:40.557658', '2026-12-05 13:30:40.557658'),
(153, 'recycle_bin.view', 'View recycle bin', '2026-12-11 12:21:34.641798', '2026-12-11 12:21:34.641798'),
(154, 'recycle_bin.restore', 'Restore records', '2026-12-11 12:21:34.641798', '2026-12-11 12:21:34.641798'),
(155, 'recycle_bin.delete', 'Permanently delete records', '2026-12-11 12:21:34.641798', '2026-12-11 12:21:34.641798'),
(156, 'learning_resources.view', 'View course resources', '2026-12-11 18:22:21.765336', '2026-12-11 18:22:21.765336'),
(157, 'learning_resources.create', 'Create course resources', '2026-12-11 18:22:21.765336', '2026-12-11 18:22:21.765336'),
(158, 'learning_resources.update', 'Update course resources', '2026-12-11 18:22:21.765336', '2026-12-11 18:22:21.765336'),
(159, 'learning_resources.delete', 'Delete course resources', '2026-12-11 18:22:21.765336', '2026-12-11 18:22:21.765336'),
(160, 'instructor_notes.view', 'View instructor notes', '2026-12-11 18:22:21.765336', '2026-12-11 18:22:21.765336'),
(161, 'instructor_notes.create', 'Create instructor notes', '2026-12-11 18:22:21.765336', '2026-12-11 18:22:21.765336'),
(162, 'instructor_notes.update', 'Update instructor notes', '2026-12-11 18:22:21.765336', '2026-12-11 18:22:21.765336'),
(163, 'instructor_notes.delete', 'Delete instructor notes', '2026-12-11 18:22:21.765336', '2026-12-11 18:22:21.765336'),
(165, 'learning_reviews.view', 'View course reviews', '2026-12-12 12:56:51.019222', '2026-12-12 12:56:51.019222'),
(166, 'learning_reviews.update', 'Moderate course reviews', '2026-12-12 12:56:51.019222', '2026-12-12 12:56:51.019222'),
(167, 'learning_settings.view', 'View learning settings', '2026-12-12 12:56:51.019222', '2026-12-12 12:56:51.019222'),
(168, 'learning_settings.update', 'Change learning settings', '2026-12-12 12:56:51.019222', '2026-12-12 12:56:51.019222'),
(173, 'permission_test.view', 'Permission test / view', '2026-12-12 11:35:27.750687', '2026-12-12 11:35:27.750687'),
(174, 'permission_test.create', 'Permission test / create', '2026-12-12 11:35:27.754155', '2026-12-12 11:35:27.754155'),
(175, 'permission_test.update', 'Permission test / update', '2026-12-12 11:35:27.756623', '2026-12-12 11:35:27.756623'),
(176, 'permission_test.delete', 'Permission test / delete', '2026-12-12 11:35:27.759087', '2026-12-12 11:35:27.759087'),
(177, 'students.view', 'Students / view', '2026-12-12 11:50:11.896076', '2026-12-12 11:50:11.896076');

-- --------------------------------------------------------

--
-- Table structure for table `popups`
--

CREATE TABLE `popups` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `slug` varchar(191) NOT NULL,
  `title` varchar(191) NOT NULL,
  `body` longtext DEFAULT NULL,
  `media_id` bigint(20) UNSIGNED DEFAULT NULL,
  `config` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`config`)),
  `sort_order` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `status` varchar(64) NOT NULL DEFAULT 'draft',
  `starts_at` datetime(6) DEFAULT NULL,
  `ends_at` datetime(6) DEFAULT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `quizzes`
--

CREATE TABLE `quizzes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `lecture_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(191) NOT NULL,
  `pass_percent` tinyint(3) UNSIGNED NOT NULL DEFAULT 60,
  `attempt_limit` int(10) UNSIGNED DEFAULT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ;

-- --------------------------------------------------------

--
-- Table structure for table `quiz_answers`
--

CREATE TABLE `quiz_answers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `attempt_id` bigint(20) UNSIGNED NOT NULL,
  `option_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `quiz_attempts`
--

CREATE TABLE `quiz_attempts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `quiz_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `attempt_no` int(10) UNSIGNED NOT NULL,
  `score` int(10) UNSIGNED DEFAULT NULL,
  `submitted_at` datetime(6) DEFAULT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `quiz_options`
--

CREATE TABLE `quiz_options` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `question_id` bigint(20) UNSIGNED NOT NULL,
  `answer` text NOT NULL,
  `is_correct` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `quiz_questions`
--

CREATE TABLE `quiz_questions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `quiz_id` bigint(20) UNSIGNED NOT NULL,
  `question` text NOT NULL,
  `points` int(10) UNSIGNED NOT NULL DEFAULT 1,
  `sort_order` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `rate_limits`
--

CREATE TABLE `rate_limits` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `scope` varchar(64) NOT NULL,
  `subject_hash` char(64) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  `window_start` datetime(6) NOT NULL,
  `hits` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `expires_at` datetime(6) NOT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `rate_limits`
--

INSERT INTO `rate_limits` (`id`, `scope`, `subject_hash`, `window_start`, `hits`, `expires_at`, `created_at`, `updated_at`) VALUES
(1, 'login_ip', '91e74af5bf8e56fabb6c84cb25466dad664ac88d732c8c0e98e5107328d943e6', '2026-12-03 10:30:00.000000', 2, '2026-12-03 10:45:00.000000', '2026-12-03 10:34:30.662495', '2026-12-03 10:39:20.697445'),
(2, 'login_account', '6d511bd9d5c9744d7c03ae2ae4617620a2e30b92c17bcfeaba5d7d66362a629d', '2026-12-03 10:30:00.000000', 1, '2026-12-03 10:45:00.000000', '2026-12-03 10:34:30.667834', '2026-12-03 10:34:30.667834'),
(3, 'otp_ip', '91e74af5bf8e56fabb6c84cb25466dad664ac88d732c8c0e98e5107328d943e6', '2026-12-03 10:30:00.000000', 1, '2026-12-03 10:45:00.000000', '2026-12-03 10:34:30.994315', '2026-12-03 10:34:30.994315'),
(4, 'otp_send', '63eb57958e4d536430db3835769747f7439b839f6d5743558722142593ddfd05', '2026-12-03 10:34:00.000000', 1, '2026-12-03 10:35:00.000000', '2026-12-03 10:34:30.997685', '2026-12-03 10:34:30.997685'),
(6, 'login_account', '3a9b3dcc3669178dd56aec963262dac71bbd26cee528d86924efbef9ee1300fc', '2026-12-03 10:30:00.000000', 1, '2026-12-03 10:45:00.000000', '2026-12-03 10:39:20.700965', '2026-12-03 10:39:20.700965'),
(7, 'login_ip', '91e74af5bf8e56fabb6c84cb25466dad664ac88d732c8c0e98e5107328d943e6', '2026-12-05 06:30:00.000000', 1, '2026-12-05 06:45:00.000000', '2026-12-05 06:32:30.418875', '2026-12-05 06:32:30.418875'),
(8, 'login_account', '3a9b3dcc3669178dd56aec963262dac71bbd26cee528d86924efbef9ee1300fc', '2026-12-05 06:30:00.000000', 1, '2026-12-05 06:45:00.000000', '2026-12-05 06:32:30.430104', '2026-12-05 06:32:30.430104'),
(9, 'login_ip', '91e74af5bf8e56fabb6c84cb25466dad664ac88d732c8c0e98e5107328d943e6', '2026-12-05 09:30:00.000000', 1, '2026-12-05 09:45:00.000000', '2026-12-05 09:38:33.504621', '2026-12-05 09:38:33.504621'),
(10, 'login_account', '3a9b3dcc3669178dd56aec963262dac71bbd26cee528d86924efbef9ee1300fc', '2026-12-05 09:30:00.000000', 1, '2026-12-05 09:45:00.000000', '2026-12-05 09:38:33.519678', '2026-12-05 09:38:33.519678'),
(11, 'login_ip', '91e74af5bf8e56fabb6c84cb25466dad664ac88d732c8c0e98e5107328d943e6', '2026-12-05 12:45:00.000000', 1, '2026-12-05 13:00:00.000000', '2026-12-05 12:55:36.432684', '2026-12-05 12:55:36.432684'),
(12, 'login_account', '3a9b3dcc3669178dd56aec963262dac71bbd26cee528d86924efbef9ee1300fc', '2026-12-05 12:45:00.000000', 1, '2026-12-05 13:00:00.000000', '2026-12-05 12:55:36.438655', '2026-12-05 12:55:36.438655'),
(13, 'login_ip', '91e74af5bf8e56fabb6c84cb25466dad664ac88d732c8c0e98e5107328d943e6', '2026-12-07 05:30:00.000000', 1, '2026-12-07 05:45:00.000000', '2026-12-07 05:41:13.020254', '2026-12-07 05:41:13.020254'),
(14, 'login_account', '3a9b3dcc3669178dd56aec963262dac71bbd26cee528d86924efbef9ee1300fc', '2026-12-07 05:30:00.000000', 1, '2026-12-07 05:45:00.000000', '2026-12-07 05:41:13.029289', '2026-12-07 05:41:13.029289'),
(15, 'login_ip', '91e74af5bf8e56fabb6c84cb25466dad664ac88d732c8c0e98e5107328d943e6', '2026-12-07 07:00:00.000000', 1, '2026-12-07 07:15:00.000000', '2026-12-07 07:02:33.961211', '2026-12-07 07:02:33.961211'),
(16, 'login_account', '3a9b3dcc3669178dd56aec963262dac71bbd26cee528d86924efbef9ee1300fc', '2026-12-07 07:00:00.000000', 1, '2026-12-07 07:15:00.000000', '2026-12-07 07:02:33.986830', '2026-12-07 07:02:33.986830'),
(17, 'login_ip', '91e74af5bf8e56fabb6c84cb25466dad664ac88d732c8c0e98e5107328d943e6', '2026-12-07 07:45:00.000000', 1, '2026-12-07 08:00:00.000000', '2026-12-07 07:56:15.918463', '2026-12-07 07:56:15.918463'),
(18, 'login_account', '3a9b3dcc3669178dd56aec963262dac71bbd26cee528d86924efbef9ee1300fc', '2026-12-07 07:45:00.000000', 1, '2026-12-07 08:00:00.000000', '2026-12-07 07:56:15.929633', '2026-12-07 07:56:15.929633'),
(19, 'login_ip', '91e74af5bf8e56fabb6c84cb25466dad664ac88d732c8c0e98e5107328d943e6', '2026-12-07 10:00:00.000000', 1, '2026-12-07 10:15:00.000000', '2026-12-07 10:03:21.279636', '2026-12-07 10:03:21.279636'),
(20, 'login_account', '3a9b3dcc3669178dd56aec963262dac71bbd26cee528d86924efbef9ee1300fc', '2026-12-07 10:00:00.000000', 1, '2026-12-07 10:15:00.000000', '2026-12-07 10:03:21.284945', '2026-12-07 10:03:21.284945'),
(21, 'login_ip', '91e74af5bf8e56fabb6c84cb25466dad664ac88d732c8c0e98e5107328d943e6', '2026-12-07 11:15:00.000000', 1, '2026-12-07 11:30:00.000000', '2026-12-07 11:17:36.290870', '2026-12-07 11:17:36.290870'),
(22, 'login_account', '3a9b3dcc3669178dd56aec963262dac71bbd26cee528d86924efbef9ee1300fc', '2026-12-07 11:15:00.000000', 1, '2026-12-07 11:30:00.000000', '2026-12-07 11:17:36.294736', '2026-12-07 11:17:36.294736'),
(23, 'login_ip', '91e74af5bf8e56fabb6c84cb25466dad664ac88d732c8c0e98e5107328d943e6', '2026-12-07 12:45:00.000000', 1, '2026-12-07 13:00:00.000000', '2026-12-07 12:53:34.115541', '2026-12-07 12:53:34.115541'),
(24, 'login_account', '3a9b3dcc3669178dd56aec963262dac71bbd26cee528d86924efbef9ee1300fc', '2026-12-07 12:45:00.000000', 1, '2026-12-07 13:00:00.000000', '2026-12-07 12:53:34.119856', '2026-12-07 12:53:34.119856'),
(25, 'login_ip', '91e74af5bf8e56fabb6c84cb25466dad664ac88d732c8c0e98e5107328d943e6', '2026-12-07 13:30:00.000000', 1, '2026-12-07 13:45:00.000000', '2026-12-07 13:32:50.743405', '2026-12-07 13:32:50.743405'),
(26, 'login_account', '3a9b3dcc3669178dd56aec963262dac71bbd26cee528d86924efbef9ee1300fc', '2026-12-07 13:30:00.000000', 1, '2026-12-07 13:45:00.000000', '2026-12-07 13:32:50.754934', '2026-12-07 13:32:50.754934'),
(27, 'login_ip', '91e74af5bf8e56fabb6c84cb25466dad664ac88d732c8c0e98e5107328d943e6', '2026-12-10 06:00:00.000000', 1, '2026-12-10 06:15:00.000000', '2026-12-10 06:12:34.447971', '2026-12-10 06:12:34.447971'),
(28, 'login_account', '3a9b3dcc3669178dd56aec963262dac71bbd26cee528d86924efbef9ee1300fc', '2026-12-10 06:00:00.000000', 1, '2026-12-10 06:15:00.000000', '2026-12-10 06:12:34.451312', '2026-12-10 06:12:34.451312'),
(29, 'contact_form', 'd125bec6b9eca4e8115401adfded0b365fcb30c16f2881af31d95101b6691c13', '2026-12-10 06:40:00.000000', 1, '2026-12-10 06:50:00.000000', '2026-12-10 06:45:16.167091', '2026-12-10 06:45:16.167091'),
(30, 'login_ip', '91e74af5bf8e56fabb6c84cb25466dad664ac88d732c8c0e98e5107328d943e6', '2026-12-10 08:45:00.000000', 4, '2026-12-10 09:00:00.000000', '2026-12-10 08:48:07.894045', '2026-12-10 08:49:02.146400'),
(31, 'login_account', '3a9b3dcc3669178dd56aec963262dac71bbd26cee528d86924efbef9ee1300fc', '2026-12-10 08:45:00.000000', 4, '2026-12-10 09:00:00.000000', '2026-12-10 08:48:07.899500', '2026-12-10 08:49:02.149952'),
(38, 'login_ip', '91e74af5bf8e56fabb6c84cb25466dad664ac88d732c8c0e98e5107328d943e6', '2026-12-10 09:30:00.000000', 1, '2026-12-10 09:45:00.000000', '2026-12-10 09:39:01.830324', '2026-12-10 09:39:01.830324'),
(39, 'login_account', '3a9b3dcc3669178dd56aec963262dac71bbd26cee528d86924efbef9ee1300fc', '2026-12-10 09:30:00.000000', 1, '2026-12-10 09:45:00.000000', '2026-12-10 09:39:01.835072', '2026-12-10 09:39:01.835072'),
(40, 'login_ip', '91e74af5bf8e56fabb6c84cb25466dad664ac88d732c8c0e98e5107328d943e6', '2026-12-10 10:15:00.000000', 2, '2026-12-10 10:30:00.000000', '2026-12-10 10:24:51.646293', '2026-12-10 10:25:07.589005'),
(41, 'login_account', '3a9b3dcc3669178dd56aec963262dac71bbd26cee528d86924efbef9ee1300fc', '2026-12-10 10:15:00.000000', 1, '2026-12-10 10:30:00.000000', '2026-12-10 10:24:51.651056', '2026-12-10 10:24:51.651056'),
(43, 'login_account', '6318631ade02dc1a302f2af1842199d893779e6889a9923cad9aea91c61647e7', '2026-12-10 10:15:00.000000', 1, '2026-12-10 10:30:00.000000', '2026-12-10 10:25:07.597686', '2026-12-10 10:25:07.597686'),
(44, 'login_ip', '91e74af5bf8e56fabb6c84cb25466dad664ac88d732c8c0e98e5107328d943e6', '2026-12-10 10:30:00.000000', 3, '2026-12-10 10:45:00.000000', '2026-12-10 10:34:23.739470', '2026-12-10 10:41:55.502482'),
(45, 'login_account', '6318631ade02dc1a302f2af1842199d893779e6889a9923cad9aea91c61647e7', '2026-12-10 10:30:00.000000', 1, '2026-12-10 10:45:00.000000', '2026-12-10 10:34:23.744939', '2026-12-10 10:34:23.744939'),
(47, 'login_account', '3a9b3dcc3669178dd56aec963262dac71bbd26cee528d86924efbef9ee1300fc', '2026-12-10 10:30:00.000000', 1, '2026-12-10 10:45:00.000000', '2026-12-10 10:34:26.743157', '2026-12-10 10:34:26.743157'),
(48, 'register', '91e74af5bf8e56fabb6c84cb25466dad664ac88d732c8c0e98e5107328d943e6', '2026-12-10 10:00:00.000000', 5, '2026-12-10 11:00:00.000000', '2026-12-10 10:35:20.490111', '2026-12-10 10:41:34.312635'),
(54, 'login_account', '392992ffa7182b41b7a7f562e332cbea0345b775c2ce912951d7e1a4535fc0ee', '2026-12-10 10:30:00.000000', 1, '2026-12-10 10:45:00.000000', '2026-12-10 10:41:55.531112', '2026-12-10 10:41:55.531112'),
(55, 'login_ip', '91e74af5bf8e56fabb6c84cb25466dad664ac88d732c8c0e98e5107328d943e6', '2026-12-10 11:30:00.000000', 1, '2026-12-10 11:45:00.000000', '2026-12-10 11:33:47.214165', '2026-12-10 11:33:47.214165'),
(56, 'login_account', '392992ffa7182b41b7a7f562e332cbea0345b775c2ce912951d7e1a4535fc0ee', '2026-12-10 11:30:00.000000', 1, '2026-12-10 11:45:00.000000', '2026-12-10 11:33:47.222382', '2026-12-10 11:33:47.222382'),
(57, 'login_ip', '91e74af5bf8e56fabb6c84cb25466dad664ac88d732c8c0e98e5107328d943e6', '2026-12-10 11:45:00.000000', 1, '2026-12-10 12:00:00.000000', '2026-12-10 11:54:37.155336', '2026-12-10 11:54:37.155336'),
(58, 'login_account', '392992ffa7182b41b7a7f562e332cbea0345b775c2ce912951d7e1a4535fc0ee', '2026-12-10 11:45:00.000000', 1, '2026-12-10 12:00:00.000000', '2026-12-10 11:54:37.185863', '2026-12-10 11:54:37.185863'),
(59, 'student_profile', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-10 12:15:00.000000', 1, '2026-12-10 12:30:00.000000', '2026-12-10 12:20:40.981256', '2026-12-10 12:20:40.981256'),
(60, 'student_account', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-10 12:30:00.000000', 4, '2026-12-10 12:45:00.000000', '2026-12-10 12:32:10.638719', '2026-12-10 12:42:03.148074'),
(64, 'login_ip', '91e74af5bf8e56fabb6c84cb25466dad664ac88d732c8c0e98e5107328d943e6', '2026-12-10 12:30:00.000000', 1, '2026-12-10 12:45:00.000000', '2026-12-10 12:43:08.617231', '2026-12-10 12:43:08.617231'),
(65, 'login_account', '3a9b3dcc3669178dd56aec963262dac71bbd26cee528d86924efbef9ee1300fc', '2026-12-10 12:30:00.000000', 1, '2026-12-10 12:45:00.000000', '2026-12-10 12:43:08.618896', '2026-12-10 12:43:08.618896'),
(66, 'login_ip', '91e74af5bf8e56fabb6c84cb25466dad664ac88d732c8c0e98e5107328d943e6', '2026-12-10 12:45:00.000000', 13, '2026-12-10 13:00:00.000000', '2026-12-10 12:52:01.356771', '2026-12-10 12:59:35.874823'),
(67, 'login_account', '392992ffa7182b41b7a7f562e332cbea0345b775c2ce912951d7e1a4535fc0ee', '2026-12-10 12:45:00.000000', 7, '2026-12-10 13:00:00.000000', '2026-12-10 12:52:01.361496', '2026-12-10 12:59:35.878541'),
(71, 'login_account', '3a9b3dcc3669178dd56aec963262dac71bbd26cee528d86924efbef9ee1300fc', '2026-12-10 12:45:00.000000', 3, '2026-12-10 13:00:00.000000', '2026-12-10 12:52:13.077551', '2026-12-10 12:53:52.506648'),
(79, 'login_account', '6318631ade02dc1a302f2af1842199d893779e6889a9923cad9aea91c61647e7', '2026-12-10 12:45:00.000000', 1, '2026-12-10 13:00:00.000000', '2026-12-10 12:53:25.522395', '2026-12-10 12:53:25.522395'),
(87, 'login_account', '28c96e672b664b75e65562f473be027cb3a934f231c7d85a5612dce49c983866', '2026-12-10 12:45:00.000000', 2, '2026-12-10 13:00:00.000000', '2026-12-10 12:57:50.001254', '2026-12-10 12:58:00.056284'),
(90, 'student_profile', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-10 12:45:00.000000', 1, '2026-12-10 13:00:00.000000', '2026-12-10 12:59:02.997472', '2026-12-10 12:59:02.997472'),
(91, 'student_account', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-10 12:45:00.000000', 1, '2026-12-10 13:00:00.000000', '2026-12-10 12:59:29.448695', '2026-12-10 12:59:29.448695'),
(94, 'student_account', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-10 13:00:00.000000', 2, '2026-12-10 13:15:00.000000', '2026-12-10 13:08:27.938349', '2026-12-10 13:09:06.254207'),
(95, 'login_ip', '91e74af5bf8e56fabb6c84cb25466dad664ac88d732c8c0e98e5107328d943e6', '2026-12-10 13:00:00.000000', 1, '2026-12-10 13:15:00.000000', '2026-12-10 13:08:36.530289', '2026-12-10 13:08:36.530289'),
(96, 'login_account', '392992ffa7182b41b7a7f562e332cbea0345b775c2ce912951d7e1a4535fc0ee', '2026-12-10 13:00:00.000000', 1, '2026-12-10 13:15:00.000000', '2026-12-10 13:08:36.541615', '2026-12-10 13:08:36.541615'),
(98, 'login_ip', '91e74af5bf8e56fabb6c84cb25466dad664ac88d732c8c0e98e5107328d943e6', '2026-12-11 05:30:00.000000', 1, '2026-12-11 05:45:00.000000', '2026-12-11 05:33:04.600624', '2026-12-11 05:33:04.600624'),
(99, 'login_account', '392992ffa7182b41b7a7f562e332cbea0345b775c2ce912951d7e1a4535fc0ee', '2026-12-11 05:30:00.000000', 1, '2026-12-11 05:45:00.000000', '2026-12-11 05:33:04.612690', '2026-12-11 05:33:04.612690'),
(100, 'login_ip', '91e74af5bf8e56fabb6c84cb25466dad664ac88d732c8c0e98e5107328d943e6', '2026-12-11 05:45:00.000000', 2, '2026-12-11 06:00:00.000000', '2026-12-11 05:53:15.149693', '2026-12-11 05:53:24.809180'),
(101, 'login_account', '6318631ade02dc1a302f2af1842199d893779e6889a9923cad9aea91c61647e7', '2026-12-11 05:45:00.000000', 1, '2026-12-11 06:00:00.000000', '2026-12-11 05:53:15.154782', '2026-12-11 05:53:15.154782'),
(103, 'login_account', '392992ffa7182b41b7a7f562e332cbea0345b775c2ce912951d7e1a4535fc0ee', '2026-12-11 05:45:00.000000', 1, '2026-12-11 06:00:00.000000', '2026-12-11 05:53:24.813100', '2026-12-11 05:53:24.813100'),
(104, 'login_ip', '91e74af5bf8e56fabb6c84cb25466dad664ac88d732c8c0e98e5107328d943e6', '2026-12-11 06:45:00.000000', 1, '2026-12-11 07:00:00.000000', '2026-12-11 06:53:45.306377', '2026-12-11 06:53:45.306377'),
(105, 'login_account', '3a9b3dcc3669178dd56aec963262dac71bbd26cee528d86924efbef9ee1300fc', '2026-12-11 06:45:00.000000', 1, '2026-12-11 07:00:00.000000', '2026-12-11 06:53:45.352873', '2026-12-11 06:53:45.352873'),
(106, 'login_ip', '91e74af5bf8e56fabb6c84cb25466dad664ac88d732c8c0e98e5107328d943e6', '2026-12-11 07:30:00.000000', 1, '2026-12-11 07:45:00.000000', '2026-12-11 07:32:17.555772', '2026-12-11 07:32:17.555772'),
(107, 'login_account', '3a9b3dcc3669178dd56aec963262dac71bbd26cee528d86924efbef9ee1300fc', '2026-12-11 07:30:00.000000', 1, '2026-12-11 07:45:00.000000', '2026-12-11 07:32:17.614831', '2026-12-11 07:32:17.614831'),
(108, 'login_ip', '91e74af5bf8e56fabb6c84cb25466dad664ac88d732c8c0e98e5107328d943e6', '2026-12-11 09:00:00.000000', 1, '2026-12-11 09:15:00.000000', '2026-12-11 09:14:29.963553', '2026-12-11 09:14:29.963553'),
(109, 'login_account', '392992ffa7182b41b7a7f562e332cbea0345b775c2ce912951d7e1a4535fc0ee', '2026-12-11 09:00:00.000000', 1, '2026-12-11 09:15:00.000000', '2026-12-11 09:14:29.967724', '2026-12-11 09:14:29.967724'),
(110, 'login_ip', '91e74af5bf8e56fabb6c84cb25466dad664ac88d732c8c0e98e5107328d943e6', '2026-12-11 09:15:00.000000', 3, '2026-12-11 09:30:00.000000', '2026-12-11 09:15:40.438688', '2026-12-11 09:16:16.540567'),
(111, 'login_account', '6318631ade02dc1a302f2af1842199d893779e6889a9923cad9aea91c61647e7', '2026-12-11 09:15:00.000000', 1, '2026-12-11 09:30:00.000000', '2026-12-11 09:15:40.444254', '2026-12-11 09:15:40.444254'),
(113, 'login_account', '392992ffa7182b41b7a7f562e332cbea0345b775c2ce912951d7e1a4535fc0ee', '2026-12-11 09:15:00.000000', 1, '2026-12-11 09:30:00.000000', '2026-12-11 09:15:51.812897', '2026-12-11 09:15:51.812897'),
(115, 'login_account', '3a9b3dcc3669178dd56aec963262dac71bbd26cee528d86924efbef9ee1300fc', '2026-12-11 09:15:00.000000', 1, '2026-12-11 09:30:00.000000', '2026-12-11 09:16:16.594311', '2026-12-11 09:16:16.594311'),
(116, 'login_ip', '91e74af5bf8e56fabb6c84cb25466dad664ac88d732c8c0e98e5107328d943e6', '2026-12-11 09:45:00.000000', 1, '2026-12-11 10:00:00.000000', '2026-12-11 09:59:16.988841', '2026-12-11 09:59:16.988841'),
(117, 'login_account', '392992ffa7182b41b7a7f562e332cbea0345b775c2ce912951d7e1a4535fc0ee', '2026-12-11 09:45:00.000000', 1, '2026-12-11 10:00:00.000000', '2026-12-11 09:59:16.992304', '2026-12-11 09:59:16.992304'),
(118, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-11 11:41:00.000000', 9, '2026-12-11 11:42:00.000000', '2026-12-11 11:41:36.414653', '2026-12-11 11:41:56.367507'),
(127, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-11 11:42:00.000000', 10, '2026-12-11 11:43:00.000000', '2026-12-11 11:42:01.287898', '2026-12-11 11:42:59.060956'),
(137, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-11 11:43:00.000000', 8, '2026-12-11 11:44:00.000000', '2026-12-11 11:43:04.087640', '2026-12-11 11:43:23.207985'),
(145, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-11 11:52:00.000000', 17, '2026-12-11 11:53:00.000000', '2026-12-11 11:52:03.443076', '2026-12-11 11:52:48.907814'),
(162, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-11 11:56:00.000000', 2, '2026-12-11 11:57:00.000000', '2026-12-11 11:56:06.686712', '2026-12-11 11:56:08.607989'),
(164, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-11 12:05:00.000000', 14, '2026-12-11 12:06:00.000000', '2026-12-11 12:05:16.529518', '2026-12-11 12:05:58.110768'),
(178, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-11 12:06:00.000000', 19, '2026-12-11 12:07:00.000000', '2026-12-11 12:06:03.158766', '2026-12-11 12:06:56.033320'),
(197, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-11 12:07:00.000000', 11, '2026-12-11 12:08:00.000000', '2026-12-11 12:07:01.000393', '2026-12-11 12:07:38.202264'),
(206, 'login_ip', '91e74af5bf8e56fabb6c84cb25466dad664ac88d732c8c0e98e5107328d943e6', '2026-12-11 12:00:00.000000', 1, '2026-12-11 12:15:00.000000', '2026-12-11 12:07:30.199557', '2026-12-11 12:07:30.199557'),
(207, 'login_account', '3a9b3dcc3669178dd56aec963262dac71bbd26cee528d86924efbef9ee1300fc', '2026-12-11 12:00:00.000000', 1, '2026-12-11 12:15:00.000000', '2026-12-11 12:07:30.203103', '2026-12-11 12:07:30.203103'),
(210, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-11 12:08:00.000000', 2, '2026-12-11 12:09:00.000000', '2026-12-11 12:08:25.682736', '2026-12-11 12:08:34.906301'),
(212, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-11 12:12:00.000000', 1, '2026-12-11 12:13:00.000000', '2026-12-11 12:12:01.865333', '2026-12-11 12:12:01.865333'),
(213, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-11 12:24:00.000000', 1, '2026-12-11 12:25:00.000000', '2026-12-11 12:24:47.411720', '2026-12-11 12:24:47.411720'),
(214, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-11 12:29:00.000000', 1, '2026-12-11 12:30:00.000000', '2026-12-11 12:29:59.602032', '2026-12-11 12:29:59.602032'),
(215, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-11 12:31:00.000000', 1, '2026-12-11 12:32:00.000000', '2026-12-11 12:31:09.637258', '2026-12-11 12:31:09.637258'),
(216, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-11 12:32:00.000000', 1, '2026-12-11 12:33:00.000000', '2026-12-11 12:32:08.849015', '2026-12-11 12:32:08.849015'),
(217, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-11 12:49:00.000000', 1, '2026-12-11 12:50:00.000000', '2026-12-11 12:49:31.497822', '2026-12-11 12:49:31.497822'),
(218, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-11 12:56:00.000000', 2, '2026-12-11 12:57:00.000000', '2026-12-11 12:56:15.870551', '2026-12-11 12:56:17.124541'),
(220, 'login_ip', '91e74af5bf8e56fabb6c84cb25466dad664ac88d732c8c0e98e5107328d943e6', '2026-12-11 12:45:00.000000', 1, '2026-12-11 13:00:00.000000', '2026-12-11 12:56:43.857983', '2026-12-11 12:56:43.857983'),
(221, 'login_account', '6318631ade02dc1a302f2af1842199d893779e6889a9923cad9aea91c61647e7', '2026-12-11 12:45:00.000000', 1, '2026-12-11 13:00:00.000000', '2026-12-11 12:56:43.885529', '2026-12-11 12:56:43.885529'),
(222, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-11 12:58:00.000000', 1, '2026-12-11 12:59:00.000000', '2026-12-11 12:58:24.797362', '2026-12-11 12:58:24.797362'),
(223, 'login_ip', '91e74af5bf8e56fabb6c84cb25466dad664ac88d732c8c0e98e5107328d943e6', '2026-12-11 13:00:00.000000', 4, '2026-12-11 13:15:00.000000', '2026-12-11 13:02:01.553986', '2026-12-11 13:12:53.194588'),
(224, 'login_account', '3a9b3dcc3669178dd56aec963262dac71bbd26cee528d86924efbef9ee1300fc', '2026-12-11 13:00:00.000000', 1, '2026-12-11 13:15:00.000000', '2026-12-11 13:02:01.599552', '2026-12-11 13:02:01.599552'),
(226, 'login_account', '6318631ade02dc1a302f2af1842199d893779e6889a9923cad9aea91c61647e7', '2026-12-11 13:00:00.000000', 3, '2026-12-11 13:15:00.000000', '2026-12-11 13:12:34.798210', '2026-12-11 13:12:53.199944'),
(231, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-11 13:16:00.000000', 1, '2026-12-11 13:17:00.000000', '2026-12-11 13:16:52.649981', '2026-12-11 13:16:52.649981'),
(232, 'login_ip', '91e74af5bf8e56fabb6c84cb25466dad664ac88d732c8c0e98e5107328d943e6', '2026-12-12 05:45:00.000000', 2, '2026-12-12 06:00:00.000000', '2026-12-12 05:57:35.202902', '2026-12-12 05:58:33.271367'),
(233, 'login_account', '392992ffa7182b41b7a7f562e332cbea0345b775c2ce912951d7e1a4535fc0ee', '2026-12-12 05:45:00.000000', 1, '2026-12-12 06:00:00.000000', '2026-12-12 05:57:35.215235', '2026-12-12 05:57:35.215235'),
(234, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-12 05:57:00.000000', 2, '2026-12-12 05:58:00.000000', '2026-12-12 05:57:43.292332', '2026-12-12 05:57:43.388861'),
(237, 'login_account', '6318631ade02dc1a302f2af1842199d893779e6889a9923cad9aea91c61647e7', '2026-12-12 05:45:00.000000', 1, '2026-12-12 06:00:00.000000', '2026-12-12 05:58:33.333026', '2026-12-12 05:58:33.333026'),
(238, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-12 05:59:00.000000', 4, '2026-12-12 06:00:00.000000', '2026-12-12 05:59:24.348770', '2026-12-12 05:59:29.043081'),
(242, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-12 06:18:00.000000', 3, '2026-12-12 06:19:00.000000', '2026-12-12 06:18:40.228559', '2026-12-12 06:18:52.055991'),
(245, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-12 06:19:00.000000', 3, '2026-12-12 06:20:00.000000', '2026-12-12 06:19:04.698076', '2026-12-12 06:19:05.601826'),
(248, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-12 06:29:00.000000', 2, '2026-12-12 06:30:00.000000', '2026-12-12 06:29:21.531504', '2026-12-12 06:29:21.657240'),
(250, 'personal_notes', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-12 06:29:00.000000', 3, '2026-12-12 06:30:00.000000', '2026-12-12 06:29:28.528082', '2026-12-12 06:29:32.129277'),
(253, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-12 06:30:00.000000', 2, '2026-12-12 06:31:00.000000', '2026-12-12 06:30:55.287047', '2026-12-12 06:30:55.400665'),
(255, 'personal_notes', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-12 06:30:00.000000', 3, '2026-12-12 06:31:00.000000', '2026-12-12 06:30:57.800546', '2026-12-12 06:30:59.155801'),
(258, 'personal_notes', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-12 06:31:00.000000', 1, '2026-12-12 06:32:00.000000', '2026-12-12 06:31:03.852476', '2026-12-12 06:31:03.852476'),
(259, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-12 06:32:00.000000', 2, '2026-12-12 06:33:00.000000', '2026-12-12 06:32:10.728389', '2026-12-12 06:32:10.820406'),
(261, 'personal_notes', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-12 06:32:00.000000', 7, '2026-12-12 06:33:00.000000', '2026-12-12 06:32:13.087147', '2026-12-12 06:32:16.288818'),
(268, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-12 06:35:00.000000', 2, '2026-12-12 06:36:00.000000', '2026-12-12 06:35:05.901430', '2026-12-12 06:35:06.008140'),
(270, 'material_download', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-12 06:35:00.000000', 2, '2026-12-12 06:36:00.000000', '2026-12-12 06:35:09.922614', '2026-12-12 06:35:17.281069'),
(272, 'login_ip', '91e74af5bf8e56fabb6c84cb25466dad664ac88d732c8c0e98e5107328d943e6', '2026-12-12 07:15:00.000000', 1, '2026-12-12 07:30:00.000000', '2026-12-12 07:29:23.762984', '2026-12-12 07:29:23.762984'),
(273, 'login_account', '392992ffa7182b41b7a7f562e332cbea0345b775c2ce912951d7e1a4535fc0ee', '2026-12-12 07:15:00.000000', 1, '2026-12-12 07:30:00.000000', '2026-12-12 07:29:23.766278', '2026-12-12 07:29:23.766278'),
(274, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-12 07:29:00.000000', 4, '2026-12-12 07:30:00.000000', '2026-12-12 07:29:28.335481', '2026-12-12 07:29:50.688827'),
(278, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-12 07:45:00.000000', 2, '2026-12-12 07:46:00.000000', '2026-12-12 07:45:57.510263', '2026-12-12 07:45:57.583872'),
(280, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-12 07:46:00.000000', 2, '2026-12-12 07:47:00.000000', '2026-12-12 07:46:01.851123', '2026-12-12 07:46:02.114983'),
(282, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-12 08:08:00.000000', 2, '2026-12-12 08:09:00.000000', '2026-12-12 08:08:32.911468', '2026-12-12 08:08:33.010526'),
(284, 'login_ip', '91e74af5bf8e56fabb6c84cb25466dad664ac88d732c8c0e98e5107328d943e6', '2026-12-12 08:00:00.000000', 1, '2026-12-12 08:15:00.000000', '2026-12-12 08:10:54.137547', '2026-12-12 08:10:54.137547'),
(285, 'login_account', '6318631ade02dc1a302f2af1842199d893779e6889a9923cad9aea91c61647e7', '2026-12-12 08:00:00.000000', 1, '2026-12-12 08:15:00.000000', '2026-12-12 08:10:54.176493', '2026-12-12 08:10:54.176493'),
(286, 'login_ip', '91e74af5bf8e56fabb6c84cb25466dad664ac88d732c8c0e98e5107328d943e6', '2026-12-12 08:45:00.000000', 1, '2026-12-12 09:00:00.000000', '2026-12-12 08:51:51.406753', '2026-12-12 08:51:51.406753'),
(287, 'login_account', '392992ffa7182b41b7a7f562e332cbea0345b775c2ce912951d7e1a4535fc0ee', '2026-12-12 08:45:00.000000', 1, '2026-12-12 09:00:00.000000', '2026-12-12 08:51:51.410766', '2026-12-12 08:51:51.410766'),
(288, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-12 08:51:00.000000', 2, '2026-12-12 08:52:00.000000', '2026-12-12 08:51:54.543725', '2026-12-12 08:51:54.681216'),
(290, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-12 08:52:00.000000', 3, '2026-12-12 08:53:00.000000', '2026-12-12 08:52:00.484012', '2026-12-12 08:52:08.268755'),
(293, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-12 08:53:00.000000', 2, '2026-12-12 08:54:00.000000', '2026-12-12 08:53:23.140507', '2026-12-12 08:53:23.217948'),
(295, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-12 09:02:00.000000', 6, '2026-12-12 09:03:00.000000', '2026-12-12 09:02:07.318026', '2026-12-12 09:02:18.260540'),
(301, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-12 09:06:00.000000', 2, '2026-12-12 09:07:00.000000', '2026-12-12 09:06:41.916975', '2026-12-12 09:06:42.078547'),
(303, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-12 09:07:00.000000', 9, '2026-12-12 09:08:00.000000', '2026-12-12 09:07:05.299421', '2026-12-12 09:07:38.838350'),
(312, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-12 09:16:00.000000', 2, '2026-12-12 09:17:00.000000', '2026-12-12 09:16:28.361225', '2026-12-12 09:16:28.615169'),
(314, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-12 09:28:00.000000', 23, '2026-12-12 09:29:00.000000', '2026-12-12 09:28:01.393615', '2026-12-12 09:28:51.955793'),
(337, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-12 09:32:00.000000', 9, '2026-12-12 09:33:00.000000', '2026-12-12 09:32:41.388881', '2026-12-12 09:32:52.974413'),
(346, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-12 09:33:00.000000', 15, '2026-12-12 09:34:00.000000', '2026-12-12 09:33:29.644420', '2026-12-12 09:33:59.512864'),
(361, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-12 09:34:00.000000', 8, '2026-12-12 09:35:00.000000', '2026-12-12 09:34:01.932201', '2026-12-12 09:34:45.376642'),
(369, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-12 09:37:00.000000', 13, '2026-12-12 09:38:00.000000', '2026-12-12 09:37:21.600734', '2026-12-12 09:37:59.541810'),
(382, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-12 09:38:00.000000', 10, '2026-12-12 09:39:00.000000', '2026-12-12 09:38:04.523908', '2026-12-12 09:38:35.406330'),
(392, 'personal_notes', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-12 09:38:00.000000', 1, '2026-12-12 09:39:00.000000', '2026-12-12 09:38:55.030250', '2026-12-12 09:38:55.030250'),
(393, 'personal_notes', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-12 09:39:00.000000', 1, '2026-12-12 09:40:00.000000', '2026-12-12 09:39:08.223723', '2026-12-12 09:39:08.223723'),
(394, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-12 09:39:00.000000', 1, '2026-12-12 09:40:00.000000', '2026-12-12 09:39:26.333215', '2026-12-12 09:39:26.333215'),
(395, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-12 09:40:00.000000', 2, '2026-12-12 09:41:00.000000', '2026-12-12 09:40:31.123797', '2026-12-12 09:40:34.841933'),
(397, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-12 09:44:00.000000', 3, '2026-12-12 09:45:00.000000', '2026-12-12 09:44:46.058012', '2026-12-12 09:44:49.636738'),
(400, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-12 09:45:00.000000', 7, '2026-12-12 09:46:00.000000', '2026-12-12 09:45:41.463568', '2026-12-12 09:45:54.601557'),
(407, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-12 09:49:00.000000', 20, '2026-12-12 09:50:00.000000', '2026-12-12 09:49:09.716133', '2026-12-12 09:49:59.584950'),
(427, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-12 09:50:00.000000', 14, '2026-12-12 09:51:00.000000', '2026-12-12 09:50:02.040412', '2026-12-12 09:50:59.537068'),
(441, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-12 09:51:00.000000', 11, '2026-12-12 09:52:00.000000', '2026-12-12 09:51:04.589551', '2026-12-12 09:51:42.333245'),
(452, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-12 09:56:00.000000', 12, '2026-12-12 09:57:00.000000', '2026-12-12 09:56:28.092235', '2026-12-12 09:56:56.623710'),
(464, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-12 09:57:00.000000', 12, '2026-12-12 09:58:00.000000', '2026-12-12 09:57:01.580220', '2026-12-12 09:57:56.629198'),
(476, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-12 09:58:00.000000', 12, '2026-12-12 09:59:00.000000', '2026-12-12 09:58:01.582178', '2026-12-12 09:58:45.172469'),
(488, 'login_ip', '91e74af5bf8e56fabb6c84cb25466dad664ac88d732c8c0e98e5107328d943e6', '2026-12-12 10:00:00.000000', 1, '2026-12-12 10:15:00.000000', '2026-12-12 10:12:07.984721', '2026-12-12 10:12:07.984721'),
(489, 'login_account', '392992ffa7182b41b7a7f562e332cbea0345b775c2ce912951d7e1a4535fc0ee', '2026-12-12 10:00:00.000000', 1, '2026-12-12 10:15:00.000000', '2026-12-12 10:12:07.992249', '2026-12-12 10:12:07.992249'),
(490, 'login_ip', '91e74af5bf8e56fabb6c84cb25466dad664ac88d732c8c0e98e5107328d943e6', '2026-12-12 10:15:00.000000', 3, '2026-12-12 10:30:00.000000', '2026-12-12 10:20:36.223432', '2026-12-12 10:22:14.420993'),
(491, 'login_account', '3a9b3dcc3669178dd56aec963262dac71bbd26cee528d86924efbef9ee1300fc', '2026-12-12 10:15:00.000000', 1, '2026-12-12 10:30:00.000000', '2026-12-12 10:20:36.226891', '2026-12-12 10:20:36.226891'),
(493, 'login_account', '6318631ade02dc1a302f2af1842199d893779e6889a9923cad9aea91c61647e7', '2026-12-12 10:15:00.000000', 2, '2026-12-12 10:30:00.000000', '2026-12-12 10:21:32.030602', '2026-12-12 10:22:14.424406'),
(496, 'login_ip', '91e74af5bf8e56fabb6c84cb25466dad664ac88d732c8c0e98e5107328d943e6', '2026-12-12 11:00:00.000000', 2, '2026-12-12 11:15:00.000000', '2026-12-12 11:01:59.591120', '2026-12-12 11:02:17.331719'),
(497, 'login_account', '392992ffa7182b41b7a7f562e332cbea0345b775c2ce912951d7e1a4535fc0ee', '2026-12-12 11:00:00.000000', 1, '2026-12-12 11:15:00.000000', '2026-12-12 11:01:59.630326', '2026-12-12 11:01:59.630326'),
(499, 'login_account', '6318631ade02dc1a302f2af1842199d893779e6889a9923cad9aea91c61647e7', '2026-12-12 11:00:00.000000', 1, '2026-12-12 11:15:00.000000', '2026-12-12 11:02:17.334729', '2026-12-12 11:02:17.334729'),
(500, 'login_ip', '91e74af5bf8e56fabb6c84cb25466dad664ac88d732c8c0e98e5107328d943e6', '2026-12-12 11:45:00.000000', 1, '2026-12-12 12:00:00.000000', '2026-12-12 11:51:11.226612', '2026-12-12 11:51:11.226612'),
(501, 'login_account', '6318631ade02dc1a302f2af1842199d893779e6889a9923cad9aea91c61647e7', '2026-12-12 11:45:00.000000', 1, '2026-12-12 12:00:00.000000', '2026-12-12 11:51:11.230026', '2026-12-12 11:51:11.230026'),
(502, 'login_ip', '91e74af5bf8e56fabb6c84cb25466dad664ac88d732c8c0e98e5107328d943e6', '2026-12-12 12:00:00.000000', 1, '2026-12-12 12:15:00.000000', '2026-12-12 12:13:23.828683', '2026-12-12 12:13:23.828683'),
(503, 'login_account', '392992ffa7182b41b7a7f562e332cbea0345b775c2ce912951d7e1a4535fc0ee', '2026-12-12 12:00:00.000000', 1, '2026-12-12 12:15:00.000000', '2026-12-12 12:13:23.839061', '2026-12-12 12:13:23.839061');

-- --------------------------------------------------------

--
-- Table structure for table `refunds`
--

CREATE TABLE `refunds` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `payment_id` bigint(20) UNSIGNED NOT NULL,
  `refund_no` varchar(191) NOT NULL,
  `amount_minor` bigint(20) UNSIGNED NOT NULL,
  `status` varchar(64) NOT NULL DEFAULT 'pending',
  `reason` text DEFAULT NULL,
  `requested_by` bigint(20) UNSIGNED DEFAULT NULL,
  `gateway_ref` varchar(191) DEFAULT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ;

-- --------------------------------------------------------

--
-- Table structure for table `remember_tokens`
--

CREATE TABLE `remember_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `session_id` bigint(20) UNSIGNED NOT NULL,
  `selector` char(64) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  `validator_hash` char(64) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  `expires_at` datetime(6) NOT NULL,
  `used_at` datetime(6) DEFAULT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `reviews`
--

CREATE TABLE `reviews` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `course_id` bigint(20) UNSIGNED NOT NULL,
  `rating` tinyint(3) UNSIGNED NOT NULL,
  `body` text DEFAULT NULL,
  `status` varchar(64) NOT NULL DEFAULT 'pending',
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ;

--
-- Dumping data for table `reviews`
--

INSERT INTO `reviews` (`id`, `user_id`, `course_id`, `rating`, `body`, `status`, `created_at`, `updated_at`) VALUES
(1, 8, 1, 5, 'Vary Good', 'pending', '2026-12-12 07:29:50.243521', '2026-12-12 07:29:50.243521');

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(64) NOT NULL,
  `name` varchar(191) NOT NULL,
  `is_protected` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `description` text DEFAULT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `code`, `name`, `is_protected`, `description`, `created_at`, `updated_at`) VALUES
(1, 'owner', 'System Owner / Developer', 1, NULL, '2026-12-03 09:59:14.931564', '2026-12-03 09:59:14.931564'),
(2, 'admin', 'Administrator', 0, NULL, '2026-12-03 09:59:14.931564', '2026-12-03 09:59:14.931564'),
(3, 'staff', 'Staff', 0, NULL, '2026-12-03 09:59:14.931564', '2026-12-03 09:59:14.931564'),
(4, 'student', 'Student', 0, NULL, '2026-12-03 09:59:14.931564', '2026-12-03 09:59:14.931564');

-- --------------------------------------------------------

--
-- Table structure for table `role_permissions`
--

CREATE TABLE `role_permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `role_permissions`
--

INSERT INTO `role_permissions` (`id`, `role_id`, `permission_id`, `created_at`, `updated_at`) VALUES
(1, 1, 94, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(2, 1, 96, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(3, 1, 95, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(4, 1, 93, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(5, 1, 122, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(6, 1, 124, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(7, 1, 123, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(8, 1, 121, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(9, 1, 46, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(10, 1, 48, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(11, 1, 47, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(12, 1, 45, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(13, 1, 22, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(14, 1, 24, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(15, 1, 23, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(16, 1, 21, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(17, 1, 50, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(18, 1, 52, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(19, 1, 51, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(20, 1, 49, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(21, 1, 66, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(22, 1, 68, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(23, 1, 67, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(24, 1, 65, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(25, 1, 18, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(26, 1, 20, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(27, 1, 145, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(28, 1, 19, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(29, 1, 17, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(30, 1, 2, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(31, 1, 4, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(32, 1, 3, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(33, 1, 1, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(34, 1, 90, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(35, 1, 92, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(36, 1, 91, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(37, 1, 89, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(38, 1, 86, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(39, 1, 88, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(40, 1, 87, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(41, 1, 85, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(42, 1, 58, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(43, 1, 60, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(44, 1, 59, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(45, 1, 57, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(46, 1, 30, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(47, 1, 32, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(48, 1, 31, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(49, 1, 29, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(50, 1, 118, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(51, 1, 120, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(52, 1, 119, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(53, 1, 117, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(54, 1, 134, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(55, 1, 136, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(56, 1, 135, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(57, 1, 133, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(58, 1, 26, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(59, 1, 28, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(60, 1, 27, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(61, 1, 25, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(62, 1, 54, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(63, 1, 56, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(64, 1, 55, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(65, 1, 53, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(66, 1, 138, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(67, 1, 140, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(68, 1, 139, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(69, 1, 137, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(70, 1, 62, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(71, 1, 64, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(72, 1, 63, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(73, 1, 61, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(74, 1, 70, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(75, 1, 72, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(76, 1, 71, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(77, 1, 69, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(78, 1, 141, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(79, 1, 74, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(80, 1, 76, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(81, 1, 75, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(82, 1, 146, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(83, 1, 73, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(84, 1, 14, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(85, 1, 16, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(86, 1, 15, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(87, 1, 13, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(88, 1, 98, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(89, 1, 100, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(90, 1, 99, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(91, 1, 97, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(92, 1, 147, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(93, 1, 78, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(94, 1, 80, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(95, 1, 79, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(96, 1, 77, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(97, 1, 110, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(98, 1, 112, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(99, 1, 111, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(100, 1, 109, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(101, 1, 102, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(102, 1, 104, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(103, 1, 103, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(104, 1, 101, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(105, 1, 10, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(106, 1, 12, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(107, 1, 11, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(108, 1, 9, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(109, 1, 130, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(110, 1, 132, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(111, 1, 131, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(112, 1, 129, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(113, 1, 114, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(114, 1, 116, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(115, 1, 143, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(116, 1, 142, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(117, 1, 115, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(118, 1, 113, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(119, 1, 126, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(120, 1, 128, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(121, 1, 127, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(122, 1, 125, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(123, 1, 38, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(124, 1, 40, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(125, 1, 39, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(126, 1, 37, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(127, 1, 148, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(128, 1, 149, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(129, 1, 150, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(130, 1, 151, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(131, 1, 82, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(132, 1, 84, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(133, 1, 83, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(134, 1, 81, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(135, 1, 106, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(136, 1, 108, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(137, 1, 107, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(138, 1, 105, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(139, 1, 6, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(140, 1, 8, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(141, 1, 7, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(142, 1, 5, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(143, 1, 34, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(144, 1, 36, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(145, 1, 144, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(146, 1, 35, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(147, 1, 33, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(148, 1, 42, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(149, 1, 44, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(150, 1, 43, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(151, 1, 41, '2026-12-03 09:59:14.977329', '2026-12-03 09:59:14.977329'),
(383, 4, 148, '2026-12-03 09:59:14.994005', '2026-12-03 09:59:14.994005'),
(384, 4, 149, '2026-12-03 09:59:14.994005', '2026-12-03 09:59:14.994005'),
(385, 4, 150, '2026-12-03 09:59:14.994005', '2026-12-03 09:59:14.994005'),
(386, 4, 151, '2026-12-03 09:59:14.994005', '2026-12-03 09:59:14.994005'),
(904, 2, 94, '2026-12-12 11:52:02.179556', '2026-12-12 11:52:02.179556'),
(905, 2, 96, '2026-12-12 11:52:02.179905', '2026-12-12 11:52:02.179905'),
(906, 2, 95, '2026-12-12 11:52:02.180243', '2026-12-12 11:52:02.180243'),
(907, 2, 93, '2026-12-12 11:52:02.180572', '2026-12-12 11:52:02.180572'),
(908, 2, 46, '2026-12-12 11:52:02.180910', '2026-12-12 11:52:02.180910'),
(909, 2, 48, '2026-12-12 11:52:02.181236', '2026-12-12 11:52:02.181236'),
(910, 2, 47, '2026-12-12 11:52:02.181566', '2026-12-12 11:52:02.181566'),
(911, 2, 45, '2026-12-12 11:52:02.181897', '2026-12-12 11:52:02.181897'),
(912, 2, 22, '2026-12-12 11:52:02.182220', '2026-12-12 11:52:02.182220'),
(913, 2, 24, '2026-12-12 11:52:02.182541', '2026-12-12 11:52:02.182541'),
(914, 2, 23, '2026-12-12 11:52:02.182863', '2026-12-12 11:52:02.182863'),
(915, 2, 21, '2026-12-12 11:52:02.183193', '2026-12-12 11:52:02.183193'),
(916, 2, 50, '2026-12-12 11:52:02.183516', '2026-12-12 11:52:02.183516'),
(917, 2, 52, '2026-12-12 11:52:02.183846', '2026-12-12 11:52:02.183846'),
(918, 2, 51, '2026-12-12 11:52:02.184167', '2026-12-12 11:52:02.184167'),
(919, 2, 49, '2026-12-12 11:52:02.184484', '2026-12-12 11:52:02.184484'),
(920, 2, 66, '2026-12-12 11:52:02.184802', '2026-12-12 11:52:02.184802'),
(921, 2, 68, '2026-12-12 11:52:02.185119', '2026-12-12 11:52:02.185119'),
(922, 2, 67, '2026-12-12 11:52:02.185436', '2026-12-12 11:52:02.185436'),
(923, 2, 65, '2026-12-12 11:52:02.185754', '2026-12-12 11:52:02.185754'),
(924, 2, 18, '2026-12-12 11:52:02.186072', '2026-12-12 11:52:02.186072'),
(925, 2, 20, '2026-12-12 11:52:02.186388', '2026-12-12 11:52:02.186388'),
(926, 2, 145, '2026-12-12 11:52:02.189659', '2026-12-12 11:52:02.189659'),
(927, 2, 19, '2026-12-12 11:52:02.190052', '2026-12-12 11:52:02.190052'),
(928, 2, 17, '2026-12-12 11:52:02.190449', '2026-12-12 11:52:02.190449'),
(929, 2, 2, '2026-12-12 11:52:02.190821', '2026-12-12 11:52:02.190821'),
(930, 2, 4, '2026-12-12 11:52:02.191206', '2026-12-12 11:52:02.191206'),
(931, 2, 3, '2026-12-12 11:52:02.191660', '2026-12-12 11:52:02.191660'),
(932, 2, 1, '2026-12-12 11:52:02.192158', '2026-12-12 11:52:02.192158'),
(933, 2, 90, '2026-12-12 11:52:02.192550', '2026-12-12 11:52:02.192550'),
(934, 2, 92, '2026-12-12 11:52:02.192941', '2026-12-12 11:52:02.192941'),
(935, 2, 91, '2026-12-12 11:52:02.193271', '2026-12-12 11:52:02.193271'),
(936, 2, 89, '2026-12-12 11:52:02.193593', '2026-12-12 11:52:02.193593'),
(937, 2, 86, '2026-12-12 11:52:02.193911', '2026-12-12 11:52:02.193911'),
(938, 2, 88, '2026-12-12 11:52:02.194228', '2026-12-12 11:52:02.194228'),
(939, 2, 87, '2026-12-12 11:52:02.194543', '2026-12-12 11:52:02.194543'),
(940, 2, 85, '2026-12-12 11:52:02.194907', '2026-12-12 11:52:02.194907'),
(941, 2, 58, '2026-12-12 11:52:02.195229', '2026-12-12 11:52:02.195229'),
(942, 2, 60, '2026-12-12 11:52:02.195548', '2026-12-12 11:52:02.195548'),
(943, 2, 59, '2026-12-12 11:52:02.195876', '2026-12-12 11:52:02.195876'),
(944, 2, 57, '2026-12-12 11:52:02.196193', '2026-12-12 11:52:02.196193'),
(945, 2, 161, '2026-12-12 11:52:02.196509', '2026-12-12 11:52:02.196509'),
(946, 2, 163, '2026-12-12 11:52:02.196823', '2026-12-12 11:52:02.196823'),
(947, 2, 162, '2026-12-12 11:52:02.197158', '2026-12-12 11:52:02.197158'),
(948, 2, 160, '2026-12-12 11:52:02.197498', '2026-12-12 11:52:02.197498'),
(949, 2, 157, '2026-12-12 11:52:02.197834', '2026-12-12 11:52:02.197834'),
(950, 2, 159, '2026-12-12 11:52:02.198182', '2026-12-12 11:52:02.198182'),
(951, 2, 158, '2026-12-12 11:52:02.198510', '2026-12-12 11:52:02.198510'),
(952, 2, 156, '2026-12-12 11:52:02.198838', '2026-12-12 11:52:02.198838'),
(953, 2, 166, '2026-12-12 11:52:02.199154', '2026-12-12 11:52:02.199154'),
(954, 2, 165, '2026-12-12 11:52:02.199470', '2026-12-12 11:52:02.199470'),
(955, 2, 168, '2026-12-12 11:52:02.199786', '2026-12-12 11:52:02.199786'),
(956, 2, 167, '2026-12-12 11:52:02.200106', '2026-12-12 11:52:02.200106'),
(957, 2, 30, '2026-12-12 11:52:02.200434', '2026-12-12 11:52:02.200434'),
(958, 2, 32, '2026-12-12 11:52:02.200756', '2026-12-12 11:52:02.200756'),
(959, 2, 31, '2026-12-12 11:52:02.201076', '2026-12-12 11:52:02.201076'),
(960, 2, 29, '2026-12-12 11:52:02.201390', '2026-12-12 11:52:02.201390'),
(961, 2, 118, '2026-12-12 11:52:02.201725', '2026-12-12 11:52:02.201725'),
(962, 2, 120, '2026-12-12 11:52:02.202072', '2026-12-12 11:52:02.202072'),
(963, 2, 119, '2026-12-12 11:52:02.202388', '2026-12-12 11:52:02.202388'),
(964, 2, 117, '2026-12-12 11:52:02.202703', '2026-12-12 11:52:02.202703'),
(965, 2, 134, '2026-12-12 11:52:02.203026', '2026-12-12 11:52:02.203026'),
(966, 2, 136, '2026-12-12 11:52:02.203341', '2026-12-12 11:52:02.203341'),
(967, 2, 135, '2026-12-12 11:52:02.203654', '2026-12-12 11:52:02.203654'),
(968, 2, 133, '2026-12-12 11:52:02.203970', '2026-12-12 11:52:02.203970'),
(969, 2, 26, '2026-12-12 11:52:02.204283', '2026-12-12 11:52:02.204283'),
(970, 2, 28, '2026-12-12 11:52:02.204597', '2026-12-12 11:52:02.204597'),
(971, 2, 27, '2026-12-12 11:52:02.204923', '2026-12-12 11:52:02.204923'),
(972, 2, 25, '2026-12-12 11:52:02.205256', '2026-12-12 11:52:02.205256'),
(973, 2, 54, '2026-12-12 11:52:02.205583', '2026-12-12 11:52:02.205583'),
(974, 2, 56, '2026-12-12 11:52:02.205893', '2026-12-12 11:52:02.205893'),
(975, 2, 55, '2026-12-12 11:52:02.206208', '2026-12-12 11:52:02.206208'),
(976, 2, 53, '2026-12-12 11:52:02.206522', '2026-12-12 11:52:02.206522'),
(977, 2, 138, '2026-12-12 11:52:02.206830', '2026-12-12 11:52:02.206830'),
(978, 2, 140, '2026-12-12 11:52:02.207152', '2026-12-12 11:52:02.207152'),
(979, 2, 139, '2026-12-12 11:52:02.207556', '2026-12-12 11:52:02.207556'),
(980, 2, 137, '2026-12-12 11:52:02.207908', '2026-12-12 11:52:02.207908'),
(981, 2, 62, '2026-12-12 11:52:02.208248', '2026-12-12 11:52:02.208248'),
(982, 2, 64, '2026-12-12 11:52:02.208613', '2026-12-12 11:52:02.208613'),
(983, 2, 63, '2026-12-12 11:52:02.208967', '2026-12-12 11:52:02.208967'),
(984, 2, 61, '2026-12-12 11:52:02.209290', '2026-12-12 11:52:02.209290'),
(985, 2, 70, '2026-12-12 11:52:02.209608', '2026-12-12 11:52:02.209608'),
(986, 2, 72, '2026-12-12 11:52:02.209934', '2026-12-12 11:52:02.209934'),
(987, 2, 71, '2026-12-12 11:52:02.210257', '2026-12-12 11:52:02.210257'),
(988, 2, 69, '2026-12-12 11:52:02.210576', '2026-12-12 11:52:02.210576'),
(989, 2, 74, '2026-12-12 11:52:02.210909', '2026-12-12 11:52:02.210909'),
(990, 2, 76, '2026-12-12 11:52:02.211229', '2026-12-12 11:52:02.211229'),
(991, 2, 75, '2026-12-12 11:52:02.211544', '2026-12-12 11:52:02.211544'),
(992, 2, 146, '2026-12-12 11:52:02.211862', '2026-12-12 11:52:02.211862'),
(993, 2, 73, '2026-12-12 11:52:02.212177', '2026-12-12 11:52:02.212177'),
(994, 2, 98, '2026-12-12 11:52:02.212490', '2026-12-12 11:52:02.212490'),
(995, 2, 100, '2026-12-12 11:52:02.212818', '2026-12-12 11:52:02.212818'),
(996, 2, 99, '2026-12-12 11:52:02.213150', '2026-12-12 11:52:02.213150'),
(997, 2, 97, '2026-12-12 11:52:02.213466', '2026-12-12 11:52:02.213466'),
(998, 2, 155, '2026-12-12 11:52:02.213797', '2026-12-12 11:52:02.213797'),
(999, 2, 154, '2026-12-12 11:52:02.214124', '2026-12-12 11:52:02.214124'),
(1000, 2, 153, '2026-12-12 11:52:02.214441', '2026-12-12 11:52:02.214441'),
(1001, 2, 78, '2026-12-12 11:52:02.214755', '2026-12-12 11:52:02.214755'),
(1002, 2, 80, '2026-12-12 11:52:02.215068', '2026-12-12 11:52:02.215068'),
(1003, 2, 79, '2026-12-12 11:52:02.215383', '2026-12-12 11:52:02.215383'),
(1004, 2, 77, '2026-12-12 11:52:02.215698', '2026-12-12 11:52:02.215698'),
(1005, 2, 110, '2026-12-12 11:52:02.216013', '2026-12-12 11:52:02.216013'),
(1006, 2, 112, '2026-12-12 11:52:02.216327', '2026-12-12 11:52:02.216327'),
(1007, 2, 111, '2026-12-12 11:52:02.216643', '2026-12-12 11:52:02.216643'),
(1008, 2, 109, '2026-12-12 11:52:02.216956', '2026-12-12 11:52:02.216956'),
(1009, 2, 102, '2026-12-12 11:52:02.217269', '2026-12-12 11:52:02.217269'),
(1010, 2, 104, '2026-12-12 11:52:02.217621', '2026-12-12 11:52:02.217621'),
(1011, 2, 103, '2026-12-12 11:52:02.217991', '2026-12-12 11:52:02.217991'),
(1012, 2, 101, '2026-12-12 11:52:02.218328', '2026-12-12 11:52:02.218328'),
(1013, 2, 9, '2026-12-12 11:52:02.218667', '2026-12-12 11:52:02.218667'),
(1014, 2, 130, '2026-12-12 11:52:02.218990', '2026-12-12 11:52:02.218990'),
(1015, 2, 132, '2026-12-12 11:52:02.219308', '2026-12-12 11:52:02.219308'),
(1016, 2, 131, '2026-12-12 11:52:02.219639', '2026-12-12 11:52:02.219639'),
(1017, 2, 129, '2026-12-12 11:52:02.219956', '2026-12-12 11:52:02.219956'),
(1018, 2, 38, '2026-12-12 11:52:02.220271', '2026-12-12 11:52:02.220271'),
(1019, 2, 40, '2026-12-12 11:52:02.220587', '2026-12-12 11:52:02.220587'),
(1020, 2, 39, '2026-12-12 11:52:02.220902', '2026-12-12 11:52:02.220902'),
(1021, 2, 37, '2026-12-12 11:52:02.221244', '2026-12-12 11:52:02.221244'),
(1022, 2, 148, '2026-12-12 11:52:02.221577', '2026-12-12 11:52:02.221577'),
(1023, 2, 149, '2026-12-12 11:52:02.221911', '2026-12-12 11:52:02.221911'),
(1024, 2, 150, '2026-12-12 11:52:02.222238', '2026-12-12 11:52:02.222238'),
(1025, 2, 151, '2026-12-12 11:52:02.222612', '2026-12-12 11:52:02.222612'),
(1026, 2, 177, '2026-12-12 11:52:02.222932', '2026-12-12 11:52:02.222932'),
(1027, 2, 82, '2026-12-12 11:52:02.223245', '2026-12-12 11:52:02.223245'),
(1028, 2, 84, '2026-12-12 11:52:02.223575', '2026-12-12 11:52:02.223575'),
(1029, 2, 83, '2026-12-12 11:52:02.223930', '2026-12-12 11:52:02.223930'),
(1030, 2, 81, '2026-12-12 11:52:02.224322', '2026-12-12 11:52:02.224322'),
(1031, 2, 106, '2026-12-12 11:52:02.224713', '2026-12-12 11:52:02.224713'),
(1032, 2, 108, '2026-12-12 11:52:02.225083', '2026-12-12 11:52:02.225083'),
(1033, 2, 107, '2026-12-12 11:52:02.225473', '2026-12-12 11:52:02.225473'),
(1034, 2, 105, '2026-12-12 11:52:02.225791', '2026-12-12 11:52:02.225791'),
(1035, 2, 34, '2026-12-12 11:52:02.226111', '2026-12-12 11:52:02.226111'),
(1036, 2, 36, '2026-12-12 11:52:02.226434', '2026-12-12 11:52:02.226434'),
(1037, 2, 152, '2026-12-12 11:52:02.226753', '2026-12-12 11:52:02.226753'),
(1038, 2, 144, '2026-12-12 11:52:02.227070', '2026-12-12 11:52:02.227070'),
(1039, 2, 35, '2026-12-12 11:52:02.227383', '2026-12-12 11:52:02.227383'),
(1040, 2, 33, '2026-12-12 11:52:02.227703', '2026-12-12 11:52:02.227703'),
(1041, 2, 42, '2026-12-12 11:52:02.228032', '2026-12-12 11:52:02.228032'),
(1042, 2, 44, '2026-12-12 11:52:02.228353', '2026-12-12 11:52:02.228353'),
(1043, 2, 43, '2026-12-12 11:52:02.228674', '2026-12-12 11:52:02.228674'),
(1044, 2, 41, '2026-12-12 11:52:02.228992', '2026-12-12 11:52:02.228992');

-- --------------------------------------------------------

--
-- Table structure for table `scheduler_logs`
--

CREATE TABLE `scheduler_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `actor_id` bigint(20) UNSIGNED DEFAULT NULL,
  `event` varchar(64) NOT NULL,
  `severity` enum('info','warning','error','critical') NOT NULL DEFAULT 'info',
  `target_type` varchar(64) DEFAULT NULL,
  `target_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip` varbinary(16) DEFAULT NULL,
  `details` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`details`)),
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `schema_migrations`
--

CREATE TABLE `schema_migrations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `version` varchar(64) NOT NULL,
  `description` varchar(191) NOT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `schema_migrations`
--

INSERT INTO `schema_migrations` (`id`, `version`, `description`, `created_at`, `updated_at`) VALUES
(1, '1.0.0', 'Initial database schema', '2026-12-03 09:59:15.039280', '2026-12-03 09:59:15.039280');

-- --------------------------------------------------------

--
-- Table structure for table `security_logs`
--

CREATE TABLE `security_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `actor_id` bigint(20) UNSIGNED DEFAULT NULL,
  `event` varchar(64) NOT NULL,
  `severity` enum('info','warning','error','critical') NOT NULL DEFAULT 'info',
  `target_type` varchar(64) DEFAULT NULL,
  `target_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip` varbinary(16) DEFAULT NULL,
  `details` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`details`)),
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `seo_settings`
--

CREATE TABLE `seo_settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `route_key` varchar(191) NOT NULL,
  `title` varchar(191) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `canonical_url` varchar(1024) DEFAULT NULL,
  `robots` varchar(64) DEFAULT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sms_logs`
--

CREATE TABLE `sms_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `actor_id` bigint(20) UNSIGNED DEFAULT NULL,
  `event` varchar(64) NOT NULL,
  `severity` enum('info','warning','error','critical') NOT NULL DEFAULT 'info',
  `target_type` varchar(64) DEFAULT NULL,
  `target_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip` varbinary(16) DEFAULT NULL,
  `details` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`details`)),
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `social_media_links`
--

CREATE TABLE `social_media_links` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `platform` varchar(64) NOT NULL,
  `url` varchar(1024) NOT NULL,
  `active` tinyint(3) UNSIGNED NOT NULL DEFAULT 1,
  `sort_order` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `social_media_links`
--

INSERT INTO `social_media_links` (`id`, `platform`, `url`, `active`, `sort_order`, `created_at`, `updated_at`) VALUES
(1, 'Facebook', 'https://www.facebook.com/?utm_source=chatgpt.com', 1, 1, '2026-12-10 07:33:53.583750', '2026-12-10 07:33:53.583750'),
(2, 'Instagram', 'https://www.instagram.com/', 1, 1, '2026-12-10 07:34:07.532957', '2026-12-10 07:34:07.532957'),
(3, 'Youtube', 'https://www.youtube.com/', 1, 3, '2026-12-10 07:34:21.729129', '2026-12-10 07:34:21.729129'),
(4, 'Linkedin', 'https://www.linkedin.com/', 1, 4, '2026-12-10 07:34:55.377943', '2026-12-10 07:34:55.377943'),
(5, 'x', 'https://x.com/', 1, 5, '2026-12-10 07:35:18.273371', '2026-12-10 07:35:29.523880');

-- --------------------------------------------------------

--
-- Table structure for table `storage_providers`
--

CREATE TABLE `storage_providers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(64) NOT NULL,
  `driver` enum('local','s3','other') NOT NULL,
  `config` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`config`)),
  `enabled` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `storage_providers`
--

INSERT INTO `storage_providers` (`id`, `code`, `driver`, `config`, `enabled`, `created_at`, `updated_at`) VALUES
(1, 'local', 'local', NULL, 1, '2026-12-03 09:59:15.024101', '2026-12-03 09:59:15.024101'),
(2, 'cloud', 's3', NULL, 0, '2026-12-03 09:59:15.024101', '2026-12-03 09:59:15.024101');

-- --------------------------------------------------------

--
-- Table structure for table `streaming_sessions`
--

CREATE TABLE `streaming_sessions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `device_id` bigint(20) UNSIGNED NOT NULL,
  `lecture_video_id` bigint(20) UNSIGNED NOT NULL,
  `token_hash` char(64) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  `expires_at` datetime(6) NOT NULL,
  `heartbeat_at` datetime(6) NOT NULL,
  `revoked_at` datetime(6) DEFAULT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `student_device_settings`
--

CREATE TABLE `student_device_settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `login_limit` int(10) UNSIGNED DEFAULT NULL,
  `course_device_limit` int(10) UNSIGNED DEFAULT NULL,
  `stream_limit` int(10) UNSIGNED DEFAULT NULL,
  `overflow_action` enum('block','logout_oldest','ask_remove') DEFAULT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `student_personal_notes`
--

CREATE TABLE `student_personal_notes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `part_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(191) NOT NULL,
  `body` text NOT NULL,
  `position_ms` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` datetime(6) DEFAULT current_timestamp(6),
  `updated_at` datetime(6) DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `subcategories`
--

CREATE TABLE `subcategories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(191) NOT NULL,
  `slug` varchar(191) NOT NULL,
  `active` tinyint(3) UNSIGNED NOT NULL DEFAULT 1,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6),
  `sort_order` int(10) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `subcategories`
--

INSERT INTO `subcategories` (`id`, `category_id`, `name`, `slug`, `active`, `created_at`, `updated_at`, `sort_order`) VALUES
(1, 1, 'PHP Development', 'php-development', 1, '2026-12-05 06:55:46.442273', '2026-12-05 06:55:46.442273', 0);

-- --------------------------------------------------------

--
-- Table structure for table `subscription_logs`
--

CREATE TABLE `subscription_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `subscription_id` bigint(20) UNSIGNED NOT NULL,
  `event` varchar(64) NOT NULL,
  `details` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`details`)),
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `subscription_plans`
--

CREATE TABLE `subscription_plans` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(191) NOT NULL,
  `slug` varchar(191) NOT NULL,
  `price_minor` bigint(20) UNSIGNED NOT NULL,
  `currency` char(3) NOT NULL DEFAULT 'INR',
  `duration_days` int(10) UNSIGNED NOT NULL,
  `active` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ;

-- --------------------------------------------------------

--
-- Table structure for table `subscription_plan_courses`
--

CREATE TABLE `subscription_plan_courses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `plan_id` bigint(20) UNSIGNED NOT NULL,
  `course_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `subscription_transactions`
--

CREATE TABLE `subscription_transactions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `subscription_id` bigint(20) UNSIGNED NOT NULL,
  `payment_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `support_tickets`
--

CREATE TABLE `support_tickets` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `subject` varchar(191) NOT NULL,
  `status` varchar(64) NOT NULL DEFAULT 'open',
  `assigned_to` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `system_settings`
--

CREATE TABLE `system_settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `setting_key` varchar(191) NOT NULL,
  `setting_value` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`setting_value`)),
  `description` text DEFAULT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `system_settings`
--

INSERT INTO `system_settings` (`id`, `setting_key`, `setting_value`, `description`, `created_at`, `updated_at`) VALUES
(1, 'otp_expiry_seconds', '300', NULL, '2026-12-03 09:59:14.999382', '2026-12-03 09:59:14.999382'),
(2, 'otp_max_attempts', '5', NULL, '2026-12-03 09:59:14.999382', '2026-12-03 09:59:14.999382'),
(3, 'otp_resend_seconds', '60', NULL, '2026-12-03 09:59:14.999382', '2026-12-03 09:59:14.999382'),
(4, 'video_max_bytes', '5368709120', NULL, '2026-12-03 09:59:14.999382', '2026-12-03 09:59:14.999382'),
(5, 'video_chunk_bytes', '10485760', NULL, '2026-12-03 09:59:14.999382', '2026-12-03 09:59:14.999382'),
(6, 'video_parallel_uploads', '3', NULL, '2026-12-03 09:59:14.999382', '2026-12-03 09:59:14.999382'),
(7, 'video_qualities', '[\"360p\", \"480p\", \"720p\", \"1080p\"]', NULL, '2026-12-03 09:59:14.999382', '2026-12-03 09:59:14.999382'),
(8, 'video_segment_seconds', '6', NULL, '2026-12-03 09:59:14.999382', '2026-12-03 09:59:14.999382'),
(9, 'offer_stacking', 'false', NULL, '2026-12-03 09:59:14.999382', '2026-12-03 09:59:14.999382'),
(10, 'privileged_mfa_required', 'true', NULL, '2026-12-03 09:59:14.999382', '2026-12-03 09:59:14.999382'),
(11, 'session_idle_seconds', '1800', NULL, '2026-12-03 09:59:14.999382', '2026-12-03 09:59:14.999382'),
(12, 'session_absolute_seconds', '43200', NULL, '2026-12-03 09:59:14.999382', '2026-12-03 09:59:14.999382'),
(13, 'default_theme', '\"day\"', NULL, '2026-12-03 09:59:14.999382', '2026-12-03 09:59:14.999382');

-- --------------------------------------------------------

--
-- Table structure for table `testimonials`
--

CREATE TABLE `testimonials` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `slug` varchar(191) NOT NULL,
  `title` varchar(191) NOT NULL,
  `body` longtext DEFAULT NULL,
  `media_id` bigint(20) UNSIGNED DEFAULT NULL,
  `config` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`config`)),
  `sort_order` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `status` varchar(64) NOT NULL DEFAULT 'draft',
  `starts_at` datetime(6) DEFAULT NULL,
  `ends_at` datetime(6) DEFAULT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ticket_replies`
--

CREATE TABLE `ticket_replies` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `ticket_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `body` text NOT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `upload_batches`
--

CREATE TABLE `upload_batches` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `module_id` bigint(20) UNSIGNED NOT NULL,
  `status` varchar(64) NOT NULL DEFAULT 'queued',
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `upload_batches`
--

INSERT INTO `upload_batches` (`id`, `user_id`, `module_id`, `status`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 'completed', '2026-12-05 07:00:50.622264', '2026-12-05 07:00:50.784227'),
(2, 1, 1, 'completed', '2026-12-05 07:48:24.529254', '2026-12-05 07:48:24.709602'),
(3, 1, 1, 'completed', '2026-12-05 08:25:39.357377', '2026-12-05 08:25:39.544146'),
(4, 1, 1, 'completed', '2026-12-05 08:27:51.698216', '2026-12-05 08:27:52.401132'),
(5, 1, 1, 'completed', '2026-12-05 09:16:08.320096', '2026-12-05 09:16:08.477165'),
(8, 3, 1, 'completed', '2026-12-12 08:14:12.316414', '2026-12-12 08:14:12.485344'),
(9, 3, 1, 'completed', '2026-12-12 09:31:29.596926', '2026-12-12 09:31:29.946941'),
(10, 3, 1, 'completed', '2026-12-12 09:43:31.494365', '2026-12-12 09:43:34.669382');

-- --------------------------------------------------------

--
-- Table structure for table `upload_chunks`
--

CREATE TABLE `upload_chunks` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `upload_id` bigint(20) UNSIGNED NOT NULL,
  `chunk_no` int(10) UNSIGNED NOT NULL,
  `size_bytes` int(10) UNSIGNED NOT NULL,
  `sha256` char(64) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  `object_key` varchar(512) NOT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `upload_chunks`
--

INSERT INTO `upload_chunks` (`id`, `upload_id`, `chunk_no`, `size_bytes`, `sha256`, `object_key`, `created_at`, `updated_at`) VALUES
(1, 1, 0, 1048576, '0f7a02b4c976f9340ce5f70cc28344a42b4323eb24ed5bd47ff653d34351d8fd', 'f1a64a25a639f112f9f8e41a192ec5c3/chunk-0', '2026-12-05 07:00:50.677584', '2026-12-05 07:00:50.677584'),
(2, 1, 1, 1048576, '1ab90b6d767ca15b3a70316145003ac495295a1c60a6bea5e3bf928e806dee3a', 'f1a64a25a639f112f9f8e41a192ec5c3/chunk-1', '2026-12-05 07:00:50.702515', '2026-12-05 07:00:50.702515'),
(3, 1, 2, 529559, '5166721588567079397ea8964976948d1e6da7626d1153b2d3c8d1d0650b802c', 'f1a64a25a639f112f9f8e41a192ec5c3/chunk-2', '2026-12-05 07:00:50.723550', '2026-12-05 07:00:50.723550'),
(4, 2, 0, 1048576, 'cb345c893a38e580fa680efbfca618627572cdf2e86b4ec0353292f768abb3aa', '44370605a0e587de2b7ffc040721ee11/chunk-0', '2026-12-05 07:48:24.561225', '2026-12-05 07:48:24.561225'),
(5, 2, 1, 1048576, '69b2915354e5826ef28fa258d5a75d285a25ad8172eea2f1eac174ce83f59512', '44370605a0e587de2b7ffc040721ee11/chunk-1', '2026-12-05 07:48:24.587431', '2026-12-05 07:48:24.587431'),
(6, 2, 2, 1048576, '1f0f5c595d9d747740846ff0d0b54b05e285245f4f66d63de95cfaf5901a6e11', '44370605a0e587de2b7ffc040721ee11/chunk-2', '2026-12-05 07:48:24.610661', '2026-12-05 07:48:24.610661'),
(7, 2, 3, 952483, '5aded64a39180265b77ef03645cc5ce066095819c29478f0bb833778b8d5982f', '44370605a0e587de2b7ffc040721ee11/chunk-3', '2026-12-05 07:48:24.632802', '2026-12-05 07:48:24.632802'),
(8, 3, 0, 1048576, 'cb345c893a38e580fa680efbfca618627572cdf2e86b4ec0353292f768abb3aa', '19f4c122cc76146721b25889acc453d1/chunk-0', '2026-12-05 08:25:39.380892', '2026-12-05 08:25:39.380892'),
(9, 3, 1, 1048576, '69b2915354e5826ef28fa258d5a75d285a25ad8172eea2f1eac174ce83f59512', '19f4c122cc76146721b25889acc453d1/chunk-1', '2026-12-05 08:25:39.412866', '2026-12-05 08:25:39.412866'),
(10, 3, 2, 1048576, '1f0f5c595d9d747740846ff0d0b54b05e285245f4f66d63de95cfaf5901a6e11', '19f4c122cc76146721b25889acc453d1/chunk-2', '2026-12-05 08:25:39.444299', '2026-12-05 08:25:39.444299'),
(11, 3, 3, 952483, '5aded64a39180265b77ef03645cc5ce066095819c29478f0bb833778b8d5982f', '19f4c122cc76146721b25889acc453d1/chunk-3', '2026-12-05 08:25:39.475135', '2026-12-05 08:25:39.475135'),
(12, 4, 0, 1048576, '5fc633d796f6695927f6ae33e11d1f630ae2c1f4a057fc386cf13f3271889671', 'b6edc5c90b3695a01fd1dfa36bc51e6d/chunk-0', '2026-12-05 08:27:51.725541', '2026-12-05 08:27:51.725541'),
(13, 4, 1, 1048576, '3ed2cd0f3c5e95e7d99d7ed71014933abc30484a0f7f129aeacbf0b4a824a7da', 'b6edc5c90b3695a01fd1dfa36bc51e6d/chunk-1', '2026-12-05 08:27:51.749809', '2026-12-05 08:27:51.749809'),
(14, 4, 2, 1048576, '938c0e35eb0738da6d1f2be6e0f2bc97a1bd5344829b07d8acc2c4d6e30be248', 'b6edc5c90b3695a01fd1dfa36bc51e6d/chunk-2', '2026-12-05 08:27:51.772074', '2026-12-05 08:27:51.772074'),
(15, 4, 3, 1048576, 'c8aaa367ae2e97a7cafd7864fbeaac4c21b406339e94ab325f0a46d9fd4a9bb2', 'b6edc5c90b3695a01fd1dfa36bc51e6d/chunk-3', '2026-12-05 08:27:51.794962', '2026-12-05 08:27:51.794962'),
(16, 4, 4, 1048576, '79bf6600ee99b532246f6c16577ada33517692ef05507bb5da92b2f1f88a2266', 'b6edc5c90b3695a01fd1dfa36bc51e6d/chunk-4', '2026-12-05 08:27:51.831615', '2026-12-05 08:27:51.831615'),
(17, 4, 5, 1048576, '209fc4679a4833421ea843c56b5a94d3f30b072d9e7e8ed3c285b343de447a95', 'b6edc5c90b3695a01fd1dfa36bc51e6d/chunk-5', '2026-12-05 08:27:51.853795', '2026-12-05 08:27:51.853795'),
(18, 4, 6, 1048576, '3d89f1691b77c7dfabcce4e0a4cfecb69ad070db941d49612ec818df41fea0e9', 'b6edc5c90b3695a01fd1dfa36bc51e6d/chunk-6', '2026-12-05 08:27:51.877483', '2026-12-05 08:27:51.877483'),
(19, 4, 7, 1048576, 'f1e1af309a3537744c69f0d8ef5d8fc41cc10584610754a298421cee684f1d06', 'b6edc5c90b3695a01fd1dfa36bc51e6d/chunk-7', '2026-12-05 08:27:51.923695', '2026-12-05 08:27:51.923695'),
(20, 4, 8, 1048576, 'fd15a6d6cbd9526b251dfa88741135b91e60176454a94efdc98facff7af621aa', 'b6edc5c90b3695a01fd1dfa36bc51e6d/chunk-8', '2026-12-05 08:27:51.945944', '2026-12-05 08:27:51.945944'),
(21, 4, 9, 1048576, '2ea35d1be8b84c2ac3d8b4954b385f829db140ab5a4e983cc1d41648123c71fc', 'b6edc5c90b3695a01fd1dfa36bc51e6d/chunk-9', '2026-12-05 08:27:51.987324', '2026-12-05 08:27:51.987324'),
(22, 4, 10, 1048576, 'eb2b68e8d900c09eabd28964abfce4649c32832b5b93f7a10dd6d00dd81f0025', 'b6edc5c90b3695a01fd1dfa36bc51e6d/chunk-10', '2026-12-05 08:27:52.013208', '2026-12-05 08:27:52.013208'),
(23, 4, 11, 1048576, '50bd91e40a9a9078f0360cd8be43d4b40e5bac2c0a9cfee534a9679c36dd0983', 'b6edc5c90b3695a01fd1dfa36bc51e6d/chunk-11', '2026-12-05 08:27:52.097711', '2026-12-05 08:27:52.097711'),
(24, 4, 12, 1048576, 'dae35f5749b71b9eac8a57a952064a72931474cc021a57a24aa051857d4157f4', 'b6edc5c90b3695a01fd1dfa36bc51e6d/chunk-12', '2026-12-05 08:27:52.132189', '2026-12-05 08:27:52.132189'),
(25, 4, 13, 1048576, '21126de91bc5d32b24384d0d116079dad7015122be78197b8104b0517080ce3e', 'b6edc5c90b3695a01fd1dfa36bc51e6d/chunk-13', '2026-12-05 08:27:52.154861', '2026-12-05 08:27:52.154861'),
(26, 4, 14, 1048576, '0fe7abc5f514f8397b737a7e07d438cb4504d5e4253fc0260a969c29cc2a9a90', 'b6edc5c90b3695a01fd1dfa36bc51e6d/chunk-14', '2026-12-05 08:27:52.177341', '2026-12-05 08:27:52.177341'),
(27, 4, 15, 1048576, 'ea3922b9cbb9056c03ed8e89a041d2f955b52116e8fc69ef079598f145b0c8d6', 'b6edc5c90b3695a01fd1dfa36bc51e6d/chunk-15', '2026-12-05 08:27:52.220366', '2026-12-05 08:27:52.220366'),
(28, 4, 16, 306746, '6768548212b6a40f2baf45cbe2fab59d064c80147b9bc9be02cfe32052fc825a', 'b6edc5c90b3695a01fd1dfa36bc51e6d/chunk-16', '2026-12-05 08:27:52.236075', '2026-12-05 08:27:52.236075'),
(29, 5, 0, 1048576, 'f8c3bb6e3ede861c47fb7c828e3e38bd9bfc0587bad9fd7ca7fe7876f5e86a91', '0f2dcb75e2fa948c589aed27cd0f52e3/chunk-0', '2026-12-05 09:16:08.362862', '2026-12-05 09:16:08.362862'),
(30, 5, 1, 1048576, '645b31ac541837b6b2a9d51291aeb1758ba7afb499ae934c579d4d5d8841ddd1', '0f2dcb75e2fa948c589aed27cd0f52e3/chunk-1', '2026-12-05 09:16:08.386850', '2026-12-05 09:16:08.386850'),
(31, 5, 2, 3293, 'd8405f9386e0f2b59416d063a3a3788009a1e6b455ca05c9c99d469408af62df', '0f2dcb75e2fa948c589aed27cd0f52e3/chunk-2', '2026-12-05 09:16:08.421694', '2026-12-05 09:16:08.421694'),
(73, 8, 0, 1048576, '39850bb8f57a2b8dc0ce1d41d199310d5837ab3566d42038a85d4730a25cacb0', 'e7a34e9f2f92ae1ff1f2e572b8350ffe/chunk-0', '2026-12-12 08:14:12.343149', '2026-12-12 08:14:12.343149'),
(74, 8, 1, 1048576, '7c7710324966531deed52d557cc657b4bd9bbf7381c18361ab0a9452b6e3927c', 'e7a34e9f2f92ae1ff1f2e572b8350ffe/chunk-1', '2026-12-12 08:14:12.395700', '2026-12-12 08:14:12.395700'),
(75, 8, 2, 769044, 'b691072fd4e4b45d349377f665526ccbaf32c59f039470fd1b5eaf1c624ea734', 'e7a34e9f2f92ae1ff1f2e572b8350ffe/chunk-2', '2026-12-12 08:14:12.426225', '2026-12-12 08:14:12.426225'),
(76, 9, 0, 1048576, 'f4c8cf618caf963ec4750b7b0f64c7b853e38da72b55c6db0757f7d4d57399d8', '09a661e5999f18fd4a50626425d42f83/chunk-0', '2026-12-12 09:31:29.635286', '2026-12-12 09:31:29.635286'),
(77, 9, 1, 1048576, '1eff1ddb2c0754a6f7ae6dce89c46e6d3dac862fbc4ba59c296e6cc0358e2e96', '09a661e5999f18fd4a50626425d42f83/chunk-1', '2026-12-12 09:31:29.684000', '2026-12-12 09:31:29.684000'),
(78, 9, 2, 1048576, '7c2362c3c5d89a25873d67b87047ce9b1f122da142220219e05d94721c24580f', '09a661e5999f18fd4a50626425d42f83/chunk-2', '2026-12-12 09:31:29.727113', '2026-12-12 09:31:29.727113'),
(79, 9, 3, 1048576, '904b60feeca453c8d54c3a179d84b2d0b1c607f52c170ac5293ea4765578dc60', '09a661e5999f18fd4a50626425d42f83/chunk-3', '2026-12-12 09:31:29.758239', '2026-12-12 09:31:29.758239'),
(80, 9, 4, 1048576, '1e42de5d1c95527ba3a2f6d0f2356f87dc46e441ea8cffe37c024c18afe436c0', '09a661e5999f18fd4a50626425d42f83/chunk-4', '2026-12-12 09:31:29.788995', '2026-12-12 09:31:29.788995'),
(81, 9, 5, 1048576, '4683494a733a732f3ccd105b0773e0e140679254cd989bba960a7abad6f18e45', '09a661e5999f18fd4a50626425d42f83/chunk-5', '2026-12-12 09:31:29.834601', '2026-12-12 09:31:29.834601'),
(82, 9, 6, 917049, 'ea13b813cf4e1e3292f1f803b680cad63fa11eee15660c2211b1b479164c6286', '09a661e5999f18fd4a50626425d42f83/chunk-6', '2026-12-12 09:31:29.854838', '2026-12-12 09:31:29.854838'),
(83, 10, 0, 1048576, '06e55060f82fc5b8f8b8408770bfca61c689fa632f91db8d1f2ab3ee108e9d2b', '0bfd19ffbc4ad590a6a115cfce054dea/chunk-0', '2026-12-12 09:43:31.531829', '2026-12-12 09:43:31.531829'),
(84, 10, 1, 1048576, 'ae7425af1af339d9679ee3c1e5f085a7787e879020ce9a516cea474f725164f9', '0bfd19ffbc4ad590a6a115cfce054dea/chunk-1', '2026-12-12 09:43:31.578627', '2026-12-12 09:43:31.578627'),
(85, 10, 2, 1048576, 'c69240d0432a60e0ca6d2fde46dbfe8c4bfd47f5fdfea799b43f6397eae05ac9', '0bfd19ffbc4ad590a6a115cfce054dea/chunk-2', '2026-12-12 09:43:31.625831', '2026-12-12 09:43:31.625831'),
(86, 10, 3, 1048576, 'ada5bed6fefaffd0cbb038646db5cf0b9a90b4f6915e33cf75384c1ff1e1f96c', '0bfd19ffbc4ad590a6a115cfce054dea/chunk-3', '2026-12-12 09:43:31.671532', '2026-12-12 09:43:31.671532'),
(87, 10, 4, 1048576, '531380a2eb95708e278b5354c04669319f8fa3c31b43f07785ea8aa540d97cf7', '0bfd19ffbc4ad590a6a115cfce054dea/chunk-4', '2026-12-12 09:43:31.722272', '2026-12-12 09:43:31.722272'),
(88, 10, 5, 1048576, '4ad76968c1a27d04426b3c26eb36ee1ad1a12d174934d81b9233e0bdf11f547f', '0bfd19ffbc4ad590a6a115cfce054dea/chunk-5', '2026-12-12 09:43:31.764762', '2026-12-12 09:43:31.764762'),
(89, 10, 6, 1048576, '3310b7752ddf3ee3587d36e9d7ca14dea87bbdfddc92e9452d2a88fe9285a8d2', '0bfd19ffbc4ad590a6a115cfce054dea/chunk-6', '2026-12-12 09:43:31.795756', '2026-12-12 09:43:31.795756'),
(90, 10, 7, 1048576, '9956134d839f038d201181e8b0db8c664c6352aca26f563de0df11cfd9b73f80', '0bfd19ffbc4ad590a6a115cfce054dea/chunk-7', '2026-12-12 09:43:31.827219', '2026-12-12 09:43:31.827219'),
(91, 10, 8, 1048576, '766b61d7368b558cdd93008c337bf420eca7abce45960f46712272ef98697e74', '0bfd19ffbc4ad590a6a115cfce054dea/chunk-8', '2026-12-12 09:43:31.858231', '2026-12-12 09:43:31.858231'),
(92, 10, 9, 1048576, 'ec6eb22aef92283947b2566bcd78f38046ff37e3a7d9cc7f2b1c57a243a79eaa', '0bfd19ffbc4ad590a6a115cfce054dea/chunk-9', '2026-12-12 09:43:31.889758', '2026-12-12 09:43:31.889758'),
(93, 10, 10, 1048576, '74437419b8e716b3d7e97fdcd2e8777d0c883fff3fbee63f4ca42fda06a30c1f', '0bfd19ffbc4ad590a6a115cfce054dea/chunk-10', '2026-12-12 09:43:31.954302', '2026-12-12 09:43:31.954302'),
(94, 10, 11, 1048576, '757464ac82ded67a39127af38d2fdbbd722ee2fe11808bbfb8ebd88935723df8', '0bfd19ffbc4ad590a6a115cfce054dea/chunk-11', '2026-12-12 09:43:32.000428', '2026-12-12 09:43:32.000428'),
(95, 10, 12, 1048576, '4805233d5a71c6f4e44ee070b03d44c8db7f59a3571938e6ca59a3267ffeab25', '0bfd19ffbc4ad590a6a115cfce054dea/chunk-12', '2026-12-12 09:43:32.027254', '2026-12-12 09:43:32.027254'),
(96, 10, 13, 1048576, 'cd674790484ef886140df931aae6ffdeec2c1c3ecd3309dd65a0b1cf4a185771', '0bfd19ffbc4ad590a6a115cfce054dea/chunk-13', '2026-12-12 09:43:32.064008', '2026-12-12 09:43:32.064008'),
(97, 10, 14, 1048576, '6ce829c5a599a0c798acb7c6ec8dea25359e92fc2a26106edbc17170e1e99b77', '0bfd19ffbc4ad590a6a115cfce054dea/chunk-14', '2026-12-12 09:43:32.086477', '2026-12-12 09:43:32.086477'),
(98, 10, 15, 1048576, '661abaf3d6c700b2735d1bf94c174dbdc4d578f340558a0ba76d830639215b3e', '0bfd19ffbc4ad590a6a115cfce054dea/chunk-15', '2026-12-12 09:43:32.123910', '2026-12-12 09:43:32.123910'),
(99, 10, 16, 1048576, 'cf1cbf50e8a78e42e0aa84474f7b5d8ff563e0d691fc84a79c969d3abe222c0f', '0bfd19ffbc4ad590a6a115cfce054dea/chunk-16', '2026-12-12 09:43:32.154285', '2026-12-12 09:43:32.154285'),
(100, 10, 17, 1048576, '3c9f48fed1ac572e08bc9471483d322f8d4662d29f74d16b3e9d18549a15c45a', '0bfd19ffbc4ad590a6a115cfce054dea/chunk-17', '2026-12-12 09:43:32.184734', '2026-12-12 09:43:32.184734'),
(101, 10, 18, 1048576, '4443e4f9908d3371f75fcbaa1aa4713574b11f6e3f9e96ad242542c5bec1439c', '0bfd19ffbc4ad590a6a115cfce054dea/chunk-18', '2026-12-12 09:43:32.216813', '2026-12-12 09:43:32.216813'),
(102, 10, 19, 1048576, 'a4d69c59dff38e4b63ad1fc0a23c02d46aa27424c68daa049c5c32e5b8038766', '0bfd19ffbc4ad590a6a115cfce054dea/chunk-19', '2026-12-12 09:43:32.248510', '2026-12-12 09:43:32.248510'),
(103, 10, 20, 1048576, '6b5776b2ce244655142956bc3d2c7332a9c57b71fbf0fd139f5c6e93c6360015', '0bfd19ffbc4ad590a6a115cfce054dea/chunk-20', '2026-12-12 09:43:32.295378', '2026-12-12 09:43:32.295378'),
(104, 10, 21, 1048576, '2a4cdfe01064a82288e126f1a55067c43b70510a4a428b2e6038504dfe6e3be4', '0bfd19ffbc4ad590a6a115cfce054dea/chunk-21', '2026-12-12 09:43:32.343247', '2026-12-12 09:43:32.343247'),
(105, 10, 22, 1048576, '00539b67bd2b443eb09d144aa1d3578e734a7ff599963f3539842aa87e40d921', '0bfd19ffbc4ad590a6a115cfce054dea/chunk-22', '2026-12-12 09:43:32.390128', '2026-12-12 09:43:32.390128'),
(106, 10, 23, 1048576, '82b759a1be3ca079dbe06c3ad2addfccd14b74b77c8cb2b5d17a3345b46bc12e', '0bfd19ffbc4ad590a6a115cfce054dea/chunk-23', '2026-12-12 09:43:32.434551', '2026-12-12 09:43:32.434551'),
(107, 10, 24, 1048576, '0737717ef818451a4271ce6171f7d04e10906a9855d3261503771ce52a98379f', '0bfd19ffbc4ad590a6a115cfce054dea/chunk-24', '2026-12-12 09:43:32.466043', '2026-12-12 09:43:32.466043'),
(108, 10, 25, 1048576, '34e70a2cdf2a36ca2f75fe2fdc44e65669ec737e8c715856e71346eda48c794a', '0bfd19ffbc4ad590a6a115cfce054dea/chunk-25', '2026-12-12 09:43:32.496659', '2026-12-12 09:43:32.496659'),
(109, 10, 26, 1048576, '84fc5fb68d302a7992a8d2e949aa9aefa24f35598ba7c2caa32241e5480c4b61', '0bfd19ffbc4ad590a6a115cfce054dea/chunk-26', '2026-12-12 09:43:32.542856', '2026-12-12 09:43:32.542856'),
(110, 10, 27, 1048576, 'b07b3e1d8a65a8ac4169271d97d3b24c2966c98e686d6c19ac458cc7cdfec182', '0bfd19ffbc4ad590a6a115cfce054dea/chunk-27', '2026-12-12 09:43:32.589771', '2026-12-12 09:43:32.589771'),
(111, 10, 28, 1048576, '43db673ef7f923ade729279dd0e86dbf2ca1225f0a1751a391d95410e1f1af30', '0bfd19ffbc4ad590a6a115cfce054dea/chunk-28', '2026-12-12 09:43:32.653042', '2026-12-12 09:43:32.653042'),
(112, 10, 29, 1048576, 'd288f569e0d2037f46f3fa315835f65c8c775cf76fbbb4b67b35fcda4bdb3efd', '0bfd19ffbc4ad590a6a115cfce054dea/chunk-29', '2026-12-12 09:43:32.674073', '2026-12-12 09:43:32.674073'),
(113, 10, 30, 1048576, '0b4fb90aba365eca7a65fd26e41a1bdcdea5b49747e29d506bd56f5542083490', '0bfd19ffbc4ad590a6a115cfce054dea/chunk-30', '2026-12-12 09:43:32.714474', '2026-12-12 09:43:32.714474'),
(114, 10, 31, 1048576, '99d1228772da908f0152d6314ab1a6078e48dd51a2adac485dc6c03dbd8f035a', '0bfd19ffbc4ad590a6a115cfce054dea/chunk-31', '2026-12-12 09:43:32.760218', '2026-12-12 09:43:32.760218'),
(115, 10, 32, 1048576, '31f54e8a0ae87b8b4f79aa67c6d22f56734a4878d164499a2242d56a5bbbb55d', '0bfd19ffbc4ad590a6a115cfce054dea/chunk-32', '2026-12-12 09:43:32.802106', '2026-12-12 09:43:32.802106'),
(116, 10, 33, 1048576, '061289e288490de49aa6db4969b11069a1c8f726bd4e2c943f387e334baf6a9e', '0bfd19ffbc4ad590a6a115cfce054dea/chunk-33', '2026-12-12 09:43:32.837269', '2026-12-12 09:43:32.837269'),
(117, 10, 34, 1048576, 'd628c138cf1db8b21954a4a4d9280def678fa25c4c23484773f12ef3fa6f3c13', '0bfd19ffbc4ad590a6a115cfce054dea/chunk-34', '2026-12-12 09:43:32.883780', '2026-12-12 09:43:32.883780'),
(118, 10, 35, 1048576, 'c914d2344c5691fc970b2b1de8b680ae4d6f5caf633fd48223b4b9d4cb264825', '0bfd19ffbc4ad590a6a115cfce054dea/chunk-35', '2026-12-12 09:43:32.915781', '2026-12-12 09:43:32.915781'),
(119, 10, 36, 1048576, '49de29b333b4937a04d251018c3968b5164cdeed406da15963198be3f9ef4bda', '0bfd19ffbc4ad590a6a115cfce054dea/chunk-36', '2026-12-12 09:43:32.947077', '2026-12-12 09:43:32.947077'),
(120, 10, 37, 1048576, '2ca745ba3af46414d4f22237bcb1d382e76f3b273be21e038da6cca69b8e7c32', '0bfd19ffbc4ad590a6a115cfce054dea/chunk-37', '2026-12-12 09:43:32.993814', '2026-12-12 09:43:32.993814'),
(121, 10, 38, 1048576, 'e513f9268572f932bcf13022943be9d43bad293f9ec93a072e7bd7927b6c68d1', '0bfd19ffbc4ad590a6a115cfce054dea/chunk-38', '2026-12-12 09:43:33.055504', '2026-12-12 09:43:33.055504'),
(122, 10, 39, 1048576, '338889f10c64f1b1be1704898b3920377f1514eb33dc91bf18885dd3143c25fe', '0bfd19ffbc4ad590a6a115cfce054dea/chunk-39', '2026-12-12 09:43:33.102190', '2026-12-12 09:43:33.102190'),
(123, 10, 40, 1048576, '8670e24cbba17de8fb89300bc1e06c1c9460603adacc4f2e93549f3545c76bf0', '0bfd19ffbc4ad590a6a115cfce054dea/chunk-40', '2026-12-12 09:43:33.132700', '2026-12-12 09:43:33.132700'),
(124, 10, 41, 1048576, '2b76d075239bd677d4352bfc655a19522afe28891bae8b3d7e3f112f7c0e8721', '0bfd19ffbc4ad590a6a115cfce054dea/chunk-41', '2026-12-12 09:43:33.163200', '2026-12-12 09:43:33.163200'),
(125, 10, 42, 1048576, '76baf070ef35913e22d6a574450a7450b763d787b83a8e755f83a679b9592830', '0bfd19ffbc4ad590a6a115cfce054dea/chunk-42', '2026-12-12 09:43:33.194674', '2026-12-12 09:43:33.194674'),
(126, 10, 43, 1048576, '82be07f30627056f04bceb36c75a5d0ee1fb45083d654f6c74ad10d0d02fe89a', '0bfd19ffbc4ad590a6a115cfce054dea/chunk-43', '2026-12-12 09:43:33.215773', '2026-12-12 09:43:33.215773'),
(127, 10, 44, 1048576, '82ad3d725c5dc7e3ffd4825fe88d52c1af20eb6dfb5155dc2ca0fe78aa9f657b', '0bfd19ffbc4ad590a6a115cfce054dea/chunk-44', '2026-12-12 09:43:33.256825', '2026-12-12 09:43:33.256825'),
(128, 10, 45, 1048576, 'c5b1040f7581c074860fc0c23ec09969ebfe529b8083c20c6c12e4f3d5295062', '0bfd19ffbc4ad590a6a115cfce054dea/chunk-45', '2026-12-12 09:43:33.288546', '2026-12-12 09:43:33.288546'),
(129, 10, 46, 1048576, 'e7b131e152635ffe195fca403afc11cc8923f26feb47aabbdb1f2ee099340227', '0bfd19ffbc4ad590a6a115cfce054dea/chunk-46', '2026-12-12 09:43:33.319778', '2026-12-12 09:43:33.319778'),
(130, 10, 47, 1048576, 'cac144404f6482ad1bbc83ad5098eaf27cd254e2b2b858aa78a9c59b412e30bb', '0bfd19ffbc4ad590a6a115cfce054dea/chunk-47', '2026-12-12 09:43:33.351192', '2026-12-12 09:43:33.351192'),
(131, 10, 48, 1048576, 'f52dabff52ce2f6d735c46a788f2d34f768bf45baba3e154864e4b453032b22e', '0bfd19ffbc4ad590a6a115cfce054dea/chunk-48', '2026-12-12 09:43:33.382479', '2026-12-12 09:43:33.382479'),
(132, 10, 49, 1048576, 'd4dab390f2f60fc9a4ecb22ba979011d9372d12d1df097c5e95c61fad386cd4c', '0bfd19ffbc4ad590a6a115cfce054dea/chunk-49', '2026-12-12 09:43:33.428996', '2026-12-12 09:43:33.428996'),
(133, 10, 50, 1048576, '97f7249685af821ea1399536306105a2b7c9b672988f6dd5f764c7bf212e715a', '0bfd19ffbc4ad590a6a115cfce054dea/chunk-50', '2026-12-12 09:43:33.475764', '2026-12-12 09:43:33.475764'),
(134, 10, 51, 1048576, 'c6aaf839a194b4e31c2ff677161b3bda1cbdb808c91cedf78b8fdaa9635fef69', '0bfd19ffbc4ad590a6a115cfce054dea/chunk-51', '2026-12-12 09:43:33.507158', '2026-12-12 09:43:33.507158'),
(135, 10, 52, 1048576, '0ae91001563428d94c0ac452889f2e5d00e576e154e3f3800fa811b0cd678dd3', '0bfd19ffbc4ad590a6a115cfce054dea/chunk-52', '2026-12-12 09:43:33.553508', '2026-12-12 09:43:33.553508'),
(136, 10, 53, 1048576, 'b6efe38507af3bb5b1776988c9956c3425abb59bf6a49c1baac3c0fba48d699e', '0bfd19ffbc4ad590a6a115cfce054dea/chunk-53', '2026-12-12 09:43:33.574669', '2026-12-12 09:43:33.574669'),
(137, 10, 54, 1048576, '41dfee066eefe0d11348df7d17b0350350e3a6fd6d9676611478b25cbc49b395', '0bfd19ffbc4ad590a6a115cfce054dea/chunk-54', '2026-12-12 09:43:33.616035', '2026-12-12 09:43:33.616035'),
(138, 10, 55, 1048576, 'aa330b029d8e11892a5e432a0285368722ab30f9d4e2d8639667f2242f41be7f', '0bfd19ffbc4ad590a6a115cfce054dea/chunk-55', '2026-12-12 09:43:33.647452', '2026-12-12 09:43:33.647452'),
(139, 10, 56, 1048576, '0712be8fff55c3bf2035d115f2720ae6b2a2ca94487a69447cf7d5f09ec0fddb', '0bfd19ffbc4ad590a6a115cfce054dea/chunk-56', '2026-12-12 09:43:33.677768', '2026-12-12 09:43:33.677768'),
(140, 10, 57, 1048576, '7a800b68f5b14cedf968b121b2dc16d07f5d38d03dc43073fe782c42b615de07', '0bfd19ffbc4ad590a6a115cfce054dea/chunk-57', '2026-12-12 09:43:33.709137', '2026-12-12 09:43:33.709137'),
(141, 10, 58, 1048576, '6a40ca9afd79afa486d055181ce0e84ef4fdfc7f1d992462a96effebdbad688c', '0bfd19ffbc4ad590a6a115cfce054dea/chunk-58', '2026-12-12 09:43:33.741862', '2026-12-12 09:43:33.741862'),
(142, 10, 59, 1048576, 'd97d0a6e68c33615a2996326d0718faf95109deae7d8f6f76e20c9b66516d341', '0bfd19ffbc4ad590a6a115cfce054dea/chunk-59', '2026-12-12 09:43:33.772017', '2026-12-12 09:43:33.772017'),
(143, 10, 60, 1048576, 'd66318d38dbe892a840619895f2a9675320559ba5fbf37a5d6796b2ae136ac0d', '0bfd19ffbc4ad590a6a115cfce054dea/chunk-60', '2026-12-12 09:43:33.804109', '2026-12-12 09:43:33.804109'),
(144, 10, 61, 1048576, 'b4d6198e23d3c64f2add10bb67486f21c528ceffece8b1e324f3caa782a9ecaa', '0bfd19ffbc4ad590a6a115cfce054dea/chunk-61', '2026-12-12 09:43:33.835553', '2026-12-12 09:43:33.835553'),
(145, 10, 62, 817409, 'ddebc95228b9de3c78883dfdd8a17d71e1212e1e2c15ec9ec10bf85bd93c88c0', '0bfd19ffbc4ad590a6a115cfce054dea/chunk-62', '2026-12-12 09:43:33.866183', '2026-12-12 09:43:33.866183');

-- --------------------------------------------------------

--
-- Table structure for table `upload_sessions`
--

CREATE TABLE `upload_sessions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `batch_id` bigint(20) UNSIGNED NOT NULL,
  `lecture_id` bigint(20) UNSIGNED DEFAULT NULL,
  `provider_id` bigint(20) UNSIGNED NOT NULL,
  `token_hash` char(64) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  `original_name` varchar(191) NOT NULL,
  `total_bytes` bigint(20) UNSIGNED NOT NULL,
  `chunk_bytes` int(10) UNSIGNED NOT NULL,
  `status` varchar(64) NOT NULL DEFAULT 'queued',
  `expires_at` datetime(6) NOT NULL,
  `video_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `upload_sessions`
--

INSERT INTO `upload_sessions` (`id`, `batch_id`, `lecture_id`, `provider_id`, `token_hash`, `original_name`, `total_bytes`, `chunk_bytes`, `status`, `expires_at`, `video_id`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 1, 'f1a64a25a639f112f9f8e41a192ec5c3394f9c2fb0f5dddd5ce2a9c53406e24d', 'd286b8a746ef5322df12dce64957e475.mp4', 2626711, 1048576, 'completed', '2026-12-06 07:00:50.000000', 1, '2026-12-05 07:00:50.623926', '2026-12-05 07:00:50.781556'),
(2, 2, 1, 1, '44370605a0e587de2b7ffc040721ee11949249d840945fc0ea842cb186b47d6a', 'gemini_generated_video_5d53d139.mp4', 4098211, 1048576, 'completed', '2026-12-06 07:48:24.000000', 2, '2026-12-05 07:48:24.530776', '2026-12-05 07:48:24.709257'),
(3, 3, 1, 1, '19f4c122cc76146721b25889acc453d1f4e771ec8ec946f9b7009cad5df92ccd', 'gemini_generated_video_5d53d139 (1).mp4', 4098211, 1048576, 'completed', '2026-12-06 08:25:39.000000', 3, '2026-12-05 08:25:39.357748', '2026-12-05 08:25:39.543817'),
(4, 4, 1, 1, 'b6edc5c90b3695a01fd1dfa36bc51e6dd81a8b3cfea60966d8005a221ebd4188', 'ON-AIR-UNFILTERED-–-Official-Channel-Promo-Raw,-Honest-Unscripte-clip-0m00s-0m34s.mp4', 17083962, 1048576, 'completed', '2026-12-06 08:27:51.000000', 4, '2026-12-05 08:27:51.698512', '2026-12-05 08:27:52.400759'),
(5, 5, 1, 1, '0f2dcb75e2fa948c589aed27cd0f52e38acf514859e1639cf1c2326c5101b198', 'vidssave.com Static King _ Bulk SMS Company India 1080P.mp4', 2100445, 1048576, 'completed', '2026-12-06 09:16:08.000000', 5, '2026-12-05 09:16:08.320517', '2026-12-05 09:16:08.476891'),
(8, 8, 4, 1, 'e7a34e9f2f92ae1ff1f2e572b8350ffe604d78a35934028168e87868ae78e593', '🙃..@the_abhisek46 #fyp #explorepage #instadaily #instagram #instalike.mp4', 2866196, 1048576, 'completed', '2026-12-13 08:14:12.000000', 8, '2026-12-12 08:14:12.317710', '2026-12-12 08:14:12.484101'),
(9, 9, 4, 1, '09a661e5999f18fd4a50626425d42f83219518503aa56c1e8d052dc734b5b8a2', 'DESI CAPTAIN AMERICA 🇮🇳 _ AI Video _ Part 1.mp4', 7208505, 1048576, 'completed', '2026-12-13 09:31:29.000000', 9, '2026-12-12 09:31:29.597532', '2026-12-12 09:31:29.946394'),
(10, 10, 4, 1, '0bfd19ffbc4ad590a6a115cfce054dea8601352e03cfbae58186bd86bc3454c7', '2020 LG OLED l  The Black 4K HDR 60fps.mp4', 65829121, 1048576, 'completed', '2026-12-13 09:43:31.000000', 10, '2026-12-12 09:43:31.495688', '2026-12-12 09:43:34.668148');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `username` varchar(191) NOT NULL,
  `email` varchar(191) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `password_hash` varchar(255) NOT NULL,
  `status` enum('pending','active','blocked','archived') NOT NULL DEFAULT 'pending',
  `email_verified_at` datetime(6) DEFAULT NULL,
  `phone_verified_at` datetime(6) DEFAULT NULL,
  `auth_version` int(10) UNSIGNED NOT NULL DEFAULT 1,
  `last_login_at` datetime(6) DEFAULT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `phone`, `password_hash`, `status`, `email_verified_at`, `phone_verified_at`, `auth_version`, `last_login_at`, `created_at`, `updated_at`) VALUES
(1, 'Abhi', 'abhiweb.69@gmail.com', NULL, '$argon2id$v=19$m=65536,t=4,p=1$UmR6cUVvbWMuNmtsbmJidA$hVQc+UhdafM1bUXMMvFnYUgT7vcbTmiQhAP5kiyW8Ew', 'active', '2026-12-03 10:18:00.000000', NULL, 1, '2026-12-12 10:20:36.000000', '2026-12-03 10:18:00.407577', '2026-12-12 10:20:36.439051'),
(2, 'admin', 'ck8471748@gmail.com', NULL, '$argon2id$v=19$m=65536,t=4,p=1$QjhNbDR5UkxRd3BRLnZrMA$jT6djYNodeARTWUGrP3avuLFeGWPx0CoC5or+MSOsCk', 'active', NULL, NULL, 1, NULL, '2026-12-03 11:13:33.843411', '2026-12-03 11:13:33.843411'),
(3, 'admin_user', 'admin_user@gmail.com', NULL, '$argon2id$v=19$m=65536,t=4,p=1$Sk5nQ0p4RDZ6RXh6aS5yNg$Muf5NNE0cS6z6PLGxr0M+jcrTtpy07qmNf5dRoUeLWU', 'active', NULL, NULL, 1, '2026-12-12 11:51:11.000000', '2026-12-10 09:40:23.458045', '2026-12-12 11:51:11.452323'),
(8, 'pihu__kumari', 'pihu1234@gmail.com', '+917894561230', '$argon2id$v=19$m=65536,t=4,p=1$RFhoZUJ4blFWWVNUZ3draw$DleC1zLJvydUamiryAawF0rSYzlStaZKksuUxwcDeVg', 'active', NULL, NULL, 5, '2026-12-12 12:13:24.000000', '2026-12-10 10:41:34.526090', '2026-12-12 12:13:24.073027');

-- --------------------------------------------------------

--
-- Table structure for table `user_devices`
--

CREATE TABLE `user_devices` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `device_hash` char(64) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  `label` varchar(191) DEFAULT NULL,
  `last_seen_at` datetime(6) DEFAULT NULL,
  `revoked_at` datetime(6) DEFAULT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_devices`
--

INSERT INTO `user_devices` (`id`, `user_id`, `device_hash`, `label`, `last_seen_at`, `revoked_at`, `created_at`, `updated_at`) VALUES
(1, 8, 'be7af4a09719ea2f740f8731905726dd5950cf3154c6d21c9183281e704a092a', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-12 12:13:24.000000', NULL, '2026-12-12 10:12:08.212188', '2026-12-12 12:13:24.071339');

-- --------------------------------------------------------

--
-- Table structure for table `user_permissions`
--

CREATE TABLE `user_permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `permission_id` bigint(20) UNSIGNED NOT NULL,
  `effect` enum('allow','deny') NOT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_profiles`
--

CREATE TABLE `user_profiles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `full_name` varchar(191) NOT NULL,
  `avatar_key` varchar(512) DEFAULT NULL,
  `bio` text DEFAULT NULL,
  `timezone` varchar(191) NOT NULL DEFAULT 'Asia/Kolkata',
  `theme` enum('day','night') NOT NULL DEFAULT 'day',
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_profiles`
--

INSERT INTO `user_profiles` (`id`, `user_id`, `full_name`, `avatar_key`, `bio`, `timezone`, `theme`, `created_at`, `updated_at`) VALUES
(1, 1, 'System Owner', NULL, NULL, 'Asia/Kolkata', 'day', '2026-12-03 10:18:00.451211', '2026-12-12 11:45:45.372739'),
(2, 2, 'admin', NULL, NULL, 'Asia/Kolkata', 'day', '2026-12-03 11:13:33.844747', '2026-12-03 11:13:33.844747'),
(3, 3, 'Admin User', NULL, NULL, 'Asia/Kolkata', 'day', '2026-12-10 09:40:23.459691', '2026-12-10 09:40:23.459691'),
(4, 8, 'Pihu Kumari', 'd3ae866171cdba47b4524e79f5fb78f234bc02c5f91fd58f.jpg', 'asd', 'Asia/Kolkata', 'day', '2026-12-10 10:41:34.526597', '2026-12-10 12:59:03.205984');

-- --------------------------------------------------------

--
-- Table structure for table `user_roles`
--

CREATE TABLE `user_roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `role_id` bigint(20) UNSIGNED NOT NULL,
  `assigned_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_roles`
--

INSERT INTO `user_roles` (`id`, `user_id`, `role_id`, `assigned_by`, `created_at`, `updated_at`) VALUES
(1, 1, 1, NULL, '2026-12-03 10:18:00.452057', '2026-12-03 10:18:00.452057'),
(2, 2, 2, 1, '2026-12-03 11:13:33.845025', '2026-12-03 11:13:33.845025'),
(3, 3, 2, 1, '2026-12-10 09:40:23.459983', '2026-12-10 09:40:23.459983'),
(4, 8, 4, NULL, '2026-12-10 10:41:34.591493', '2026-12-10 10:41:34.591493');

-- --------------------------------------------------------

--
-- Table structure for table `user_sessions`
--

CREATE TABLE `user_sessions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `device_id` bigint(20) UNSIGNED DEFAULT NULL,
  `token_hash` char(64) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  `expires_at` datetime(6) NOT NULL,
  `last_seen_at` datetime(6) NOT NULL,
  `revoked_at` datetime(6) DEFAULT NULL,
  `ip` varbinary(16) DEFAULT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_sessions`
--

INSERT INTO `user_sessions` (`id`, `user_id`, `device_id`, `token_hash`, `expires_at`, `last_seen_at`, `revoked_at`, `ip`, `created_at`, `updated_at`) VALUES
(1, 1, NULL, 'cbad51218b62350b5ce42899aaf946c289326a9192cf75720045884b53c63876', '2026-12-03 22:39:20.000000', '2026-12-03 12:43:06.000000', NULL, 0x7f000001, '2026-12-03 10:39:20.910430', '2026-12-03 12:43:06.400874'),
(2, 1, NULL, 'cb25738002843329db049c90640859a2205e43ca14ecc7e437fa5b0741368f2f', '2026-12-05 18:32:31.000000', '2026-12-05 09:34:15.000000', NULL, 0x7f000001, '2026-12-05 06:32:31.495959', '2026-12-05 09:34:15.730693'),
(3, 1, NULL, 'a30f622bf52e018296e02d8346350a23786a67d1420f062b4778433715535701', '2026-12-05 21:38:34.000000', '2026-12-05 12:12:59.000000', NULL, 0x7f000001, '2026-12-05 09:38:34.385453', '2026-12-05 12:12:59.998584'),
(4, 1, NULL, '66b1d9b733d3e31febb0646cedbc54f61f7e4a54a5ca64b3294b88acf28d4d49', '2026-12-06 00:55:36.000000', '2026-12-05 13:12:33.000000', NULL, 0x7f000001, '2026-12-05 12:55:36.643395', '2026-12-05 13:12:33.086652'),
(5, 1, NULL, 'a7598564158d5c0a6bf48b400fe25d53fa646caf8d2c5574c26d0d276b3907d1', '2026-12-07 17:41:13.000000', '2026-12-07 05:51:08.000000', NULL, 0x7f000001, '2026-12-07 05:41:13.238386', '2026-12-07 05:51:08.522555'),
(6, 1, NULL, '7db9ce54977d53d29fc660e9e4ec711407cef5f705111df6634a81f24811d30f', '2026-12-07 19:02:34.000000', '2026-12-07 07:05:05.000000', NULL, 0x7f000001, '2026-12-07 07:02:34.198223', '2026-12-07 07:05:05.658351'),
(7, 1, NULL, '27098277f1cd1bd840e6215175209796a0b87b42c101a2eecbcdc6be5cd6d7ac', '2026-12-07 19:56:16.000000', '2026-12-07 08:57:10.000000', NULL, 0x7f000001, '2026-12-07 07:56:16.143615', '2026-12-07 08:57:10.089377'),
(8, 1, NULL, '1c36a6cad650ccb778bffda834e5a395e6ca71b596361675750dd6a0cb19b0cd', '2026-12-07 22:03:21.000000', '2026-12-07 10:38:22.000000', NULL, 0x7f000001, '2026-12-07 10:03:21.487465', '2026-12-07 10:38:22.073848'),
(9, 1, NULL, '56fc08bb19ea4316cdc32a75dfced984a30f9919c4002acaac329f6194f64aee', '2026-12-07 23:17:36.000000', '2026-12-07 12:16:54.000000', NULL, 0x7f000001, '2026-12-07 11:17:36.498997', '2026-12-07 12:16:54.381483'),
(10, 1, NULL, 'a679f33b4dcb19c1f86553667fec684615691dd4822158ff0b9364a3784ad3ba', '2026-12-08 00:53:34.000000', '2026-12-07 13:04:28.000000', NULL, 0x7f000001, '2026-12-07 12:53:34.332793', '2026-12-07 13:04:28.856318'),
(11, 1, NULL, '279fa7a7e6792065efc7a3c7c2a4840357be0727d75e82a44de3dfeca9466c71', '2026-12-08 01:32:51.000000', '2026-12-07 13:38:43.000000', NULL, 0x7f000001, '2026-12-07 13:32:51.595043', '2026-12-07 13:38:43.594982'),
(12, 1, NULL, '1d4f0778ff851ba102095e7d666dd5503d826cd07154071abfe6b315439d43ba', '2026-12-10 18:12:34.000000', '2026-12-10 07:45:02.000000', NULL, 0x7f000001, '2026-12-10 06:12:34.760916', '2026-12-10 07:45:02.057257'),
(13, 1, NULL, '8e1b592393ae5ebe1cd70f7b1d250b9b259c3faa4c2823f9f3bf7d6065bf2703', '2026-12-10 20:49:02.000000', '2026-12-10 08:56:52.000000', '2026-12-10 08:56:52.000000', 0x7f000001, '2026-12-10 08:49:02.367475', '2026-12-10 08:56:52.753189'),
(14, 1, NULL, '959a351883d9426a4c4fe6db1fd6714ed2cc24e2345f6394258dc711498d5f00', '2026-12-10 21:39:02.000000', '2026-12-10 09:43:39.000000', NULL, 0x7f000001, '2026-12-10 09:39:02.105552', '2026-12-10 09:43:39.180341'),
(15, 1, NULL, '75b4d783f2c210028e5fa2a722d5b0468942bee5c567409d96d49b87c9a6f9fe', '2026-12-10 22:24:51.000000', '2026-12-10 10:24:58.000000', '2026-12-10 10:25:02.000000', 0x7f000001, '2026-12-10 10:24:51.903722', '2026-12-10 10:25:02.258377'),
(16, 3, NULL, 'b8ff2d110f94c1dff0c3732d48adbd746ee37254f5ddbf9a19441c930cc4f237', '2026-12-10 22:25:07.000000', '2026-12-10 10:34:14.000000', '2026-12-10 10:34:20.000000', 0x7f000001, '2026-12-10 10:25:07.815322', '2026-12-10 10:34:20.013910'),
(17, 8, NULL, '069f7b77acb335c9eb75d3c315d40b19cdf655a71802166c60eb449a046b5cde', '2026-12-10 22:41:55.000000', '2026-12-10 10:42:08.000000', '2026-12-10 13:08:28.000000', 0x7f000001, '2026-12-10 10:41:55.750974', '2026-12-10 13:08:28.333714'),
(18, 8, NULL, '12fe23a66a380981f95a286a0cd8d86be3e14a8a85e49f045ffa79a0f950a37e', '2026-12-10 23:33:47.000000', '2026-12-10 11:54:34.000000', '2026-12-10 13:08:28.000000', 0x7f000001, '2026-12-10 11:33:47.452700', '2026-12-10 13:08:28.333714'),
(19, 8, NULL, '90f3ff84b2e22b9e32125aec1b08c211f85ad46bbd8c83768245d9542ca64b00', '2026-12-10 23:54:37.000000', '2026-12-10 12:43:02.000000', '2026-12-10 13:08:28.000000', 0x7f000001, '2026-12-10 11:54:37.407053', '2026-12-10 13:08:28.333714'),
(20, 1, NULL, 'bc070e91cf98448d3c91db16398039519911eea8b585f978adaacb133b882b3d', '2026-12-11 00:43:08.000000', '2026-12-10 12:51:55.000000', '2026-12-10 12:51:58.000000', 0x7f000001, '2026-12-10 12:43:08.832143', '2026-12-10 12:51:58.059337'),
(21, 1, NULL, 'aef90956f87b2e8a9d7cc50948610371353abf1c3bec85f548dd3a61e80b9ae8', '2026-12-11 00:53:02.000000', '2026-12-10 12:53:18.000000', '2026-12-10 12:53:23.000000', 0x7f000001, '2026-12-10 12:53:02.308042', '2026-12-10 12:53:23.181343'),
(22, 3, NULL, 'd483a2ee6e5ddd15f336c2dc86bc9abe209f6c45f9471db084055315fbb5123b', '2026-12-11 00:53:25.000000', '2026-12-10 12:54:15.000000', '2026-12-10 12:54:19.000000', 0x7f000001, '2026-12-10 12:53:25.729297', '2026-12-10 12:54:19.420700'),
(23, 1, NULL, '786602354b5c2ca545566e97adf32a14184a602876523443b68e78fad2ed6387', '2026-12-11 00:53:52.000000', '2026-12-10 12:54:07.000000', NULL, 0x7f000001, '2026-12-10 12:53:52.710966', '2026-12-10 12:54:07.233346'),
(24, 8, NULL, '33a6541357e794c05243ed249e98da1c8a320fce834064a266c898c26205395e', '2026-12-11 00:58:00.000000', '2026-12-10 12:59:29.000000', '2026-12-10 13:08:28.000000', 0x7f000001, '2026-12-10 12:58:00.269409', '2026-12-10 13:08:28.333714'),
(25, 8, NULL, '2ffe3ed9b35ed27f3e746ff953879c79e92516b8189c4db182223a7a28e63fa7', '2026-12-11 00:59:36.000000', '2026-12-10 13:08:27.000000', '2026-12-10 13:08:28.000000', 0x7f000001, '2026-12-10 12:59:36.085445', '2026-12-10 13:08:28.333714'),
(26, 8, NULL, '6dabdaff508a5e269eaf443374ad3927dad68903f08b21ce0f030bd273f6ec1f', '2026-12-11 01:08:36.000000', '2026-12-10 13:16:50.000000', NULL, 0x7f000001, '2026-12-10 13:08:36.749823', '2026-12-10 13:16:50.209582'),
(27, 8, NULL, '4ebf5882e5f8c40323749749582a4ee77c0ffe665c61e75a01250a1adf11756d', '2026-12-11 17:33:05.000000', '2026-12-11 05:52:39.000000', '2026-12-11 05:53:02.000000', 0x7f000001, '2026-12-11 05:33:05.146274', '2026-12-11 05:53:02.897172'),
(28, 3, NULL, 'e80af2476d79dbbe2568db291d1d8a9c9d545931338c6a3aa238b07a00dc957b', '2026-12-11 17:53:15.000000', '2026-12-11 07:36:56.000000', NULL, 0x7f000001, '2026-12-11 05:53:15.362705', '2026-12-11 07:36:56.629157'),
(29, 8, NULL, '652ad4de0c80c197e57f2971d46618de247d01e1a243180620dfd391051d5200', '2026-12-11 17:53:25.000000', '2026-12-11 07:19:25.000000', NULL, 0x7f000001, '2026-12-11 05:53:25.029410', '2026-12-11 07:19:25.977353'),
(30, 1, NULL, '65917364e629e285aa1897c5b6971593a319147eece738a677aaf10f5a46179b', '2026-12-11 18:53:45.000000', '2026-12-11 06:58:29.000000', NULL, 0x7f000001, '2026-12-11 06:53:45.558278', '2026-12-11 06:58:29.296805'),
(31, 1, NULL, 'b6fd9aad5ba83e573b25336a159c98781004c51f1badd8556e3d89226aef95a0', '2026-12-11 19:32:17.000000', '2026-12-11 07:33:00.000000', NULL, 0x7f000001, '2026-12-11 07:32:17.851541', '2026-12-11 07:33:00.218538'),
(32, 8, NULL, '709aafbe35b08dd0521b05e5d986bf03a697056ad3d7c9d49c7d3a604000d218', '2026-12-11 21:14:30.000000', '2026-12-11 09:15:25.000000', '2026-12-11 09:15:25.000000', 0x7f000001, '2026-12-11 09:14:30.179382', '2026-12-11 09:15:25.748524'),
(33, 3, NULL, '3db584492cab7ad0e7c9c1a980d6c4753afd134b6cf1acce596514b95e28eee9', '2026-12-11 21:15:40.000000', '2026-12-11 11:40:56.000000', NULL, 0x7f000001, '2026-12-11 09:15:40.650799', '2026-12-11 11:40:56.605019'),
(34, 8, NULL, '1bfe94f639315bfa7474355e27effacd1b586be7ebfa8cade2cbc9cf69bd7fdf', '2026-12-11 21:15:52.000000', '2026-12-11 09:25:55.000000', NULL, 0x7f000001, '2026-12-11 09:15:52.027396', '2026-12-11 09:25:55.471753'),
(35, 1, NULL, '7f3d61eb35d4bb5e50495dcad8b74fcc2e172163451a694c8b87f5b5907c8793', '2026-12-11 21:16:16.000000', '2026-12-11 10:06:31.000000', NULL, 0x7f000001, '2026-12-11 09:16:16.800959', '2026-12-11 10:06:31.606125'),
(36, 8, NULL, 'b9b632e606c6d1f7205f7be2f62f06cbb1c9211a23a921c922f5426f3bbd4db9', '2026-12-11 21:59:17.000000', '2026-12-11 13:16:52.000000', NULL, 0x7f000001, '2026-12-11 09:59:17.198907', '2026-12-11 13:16:52.644030'),
(37, 1, NULL, 'b4cf0f37424696cf743600dc5156de940a19d64274587ecfd180218da26e841a', '2026-12-12 00:07:30.000000', '2026-12-11 12:07:51.000000', NULL, 0x7f000001, '2026-12-11 12:07:30.418343', '2026-12-11 12:07:51.658201'),
(38, 3, NULL, '97d723bbd249d6a2fd85ee9ea9072c696310bf921db3d54de3c6e25d7ef15632', '2026-12-12 00:56:44.000000', '2026-12-11 13:12:30.000000', '2026-12-11 13:12:32.000000', 0x7f000001, '2026-12-11 12:56:44.121394', '2026-12-11 13:12:32.523416'),
(39, 1, NULL, 'a529390a9c68b9785a716a541499f803e42659e6a3f2a10cd919dc6de7b2505d', '2026-12-12 01:02:01.000000', '2026-12-11 13:04:30.000000', NULL, 0x7f000001, '2026-12-11 13:02:01.846576', '2026-12-11 13:04:30.302314'),
(40, 3, NULL, '559f3ed2090085aa084f8a63ec9cc1f6fa6749364c6e6dee9758ce5444d0dcb7', '2026-12-12 01:12:53.000000', '2026-12-11 13:13:25.000000', NULL, 0x7f000001, '2026-12-11 13:12:53.404323', '2026-12-11 13:13:25.519913'),
(41, 8, NULL, 'fc3a6ac4106f2cd1e977387941a694806d3107313f3e295aeabefe43d3abcef6', '2026-12-12 17:57:35.000000', '2026-12-12 06:35:33.000000', NULL, 0x7f000001, '2026-12-12 05:57:35.691065', '2026-12-12 06:35:33.649252'),
(42, 3, NULL, '1c42ef6489b2d27b95fa599c052b73a168cdcbc438ff9ca506b7d03532e14674', '2026-12-12 17:58:33.000000', '2026-12-12 05:59:18.000000', NULL, 0x7f000001, '2026-12-12 05:58:33.544527', '2026-12-12 05:59:18.908031'),
(43, 8, NULL, '41d35d77dbd75e24a8673105f37f57ae3ab63b3c51e72949f58610a424343cc5', '2026-12-12 19:29:24.000000', '2026-12-12 08:08:33.000000', NULL, 0x7f000001, '2026-12-12 07:29:24.046275', '2026-12-12 08:08:33.006006'),
(44, 3, NULL, '88613ef9b21ef71a56f474ea9f7bc703740c390f35f500fde5b6e345a2324d9e', '2026-12-12 20:10:54.000000', '2026-12-12 10:20:31.000000', '2026-12-12 10:20:33.000000', 0x7f000001, '2026-12-12 08:10:54.383208', '2026-12-12 10:20:33.668943'),
(45, 8, NULL, '3ba8c606d5a10ee8a097dff9f50aa5453669a9b7eacda6ebad3404163dfe7aa2', '2026-12-12 20:51:51.000000', '2026-12-12 09:58:46.000000', NULL, 0x7f000001, '2026-12-12 08:51:51.651376', '2026-12-12 09:58:46.287539'),
(46, 8, 1, '08b66e603c63b6577cdc14f15b43cf999e11498698c4d55234aac1c54722306f', '2026-12-12 22:12:08.000000', '2026-12-12 10:12:49.000000', NULL, 0x7f000001, '2026-12-12 10:12:08.213268', '2026-12-12 10:12:49.234565'),
(47, 1, NULL, 'bc81f81063b636d51d183ec6cd1133afcb35b025657742a2c27f5b8db97c9aff', '2026-12-12 22:20:36.000000', '2026-12-12 12:18:38.000000', NULL, 0x7f000001, '2026-12-12 10:20:36.438672', '2026-12-12 12:18:38.784888'),
(48, 3, NULL, 'e6522d48da61f7720a0d70ca7d5aec44ca1c2ca9fc01900fe882cc86dc81c3a4', '2026-12-12 22:21:32.000000', '2026-12-12 10:21:48.000000', NULL, 0x7f000001, '2026-12-12 10:21:32.236003', '2026-12-12 10:21:48.509539'),
(49, 3, NULL, '9aef5ea70a858184ce3abaecc25d5148b2de6ed8cb7001b41fbfaf39e350e84f', '2026-12-12 22:22:14.000000', '2026-12-12 10:31:53.000000', NULL, 0x7f000001, '2026-12-12 10:22:14.634584', '2026-12-12 10:31:53.779731'),
(50, 8, 1, '7411d82894bbc4ed44bc35c4191e05a6ff00774d5bb29e2c916163e73a04a3d3', '2026-12-12 23:01:59.000000', '2026-12-12 11:01:59.000000', NULL, 0x7f000001, '2026-12-12 11:01:59.853778', '2026-12-12 11:01:59.853778'),
(51, 3, NULL, '95a617a01438077b666d6229a95d4e2abf31849e3748c5837913e3cb374e2bdb', '2026-12-12 23:02:17.000000', '2026-12-12 11:04:59.000000', NULL, 0x7f000001, '2026-12-12 11:02:17.540933', '2026-12-12 11:04:59.946270'),
(52, 3, NULL, '7cd0eb415518d9d35e61c6a10968611e21e8e013a35aa3d708ef77be48f6a1be', '2026-12-12 23:51:11.000000', '2026-12-12 11:55:13.000000', NULL, 0x7f000001, '2026-12-12 11:51:11.451545', '2026-12-12 11:55:13.534831'),
(53, 8, 1, '729794a9351ed36c13d9b5bb2cadadc1a42ce55e1833e5a86ddc621c3db7b76c', '2026-12-13 00:13:24.000000', '2026-12-12 12:13:27.000000', NULL, 0x7f000001, '2026-12-12 12:13:24.072146', '2026-12-12 12:13:27.302147');

-- --------------------------------------------------------

--
-- Table structure for table `user_subscriptions`
--

CREATE TABLE `user_subscriptions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `plan_id` bigint(20) UNSIGNED NOT NULL,
  `order_item_id` bigint(20) UNSIGNED DEFAULT NULL,
  `starts_at` datetime(6) NOT NULL,
  `ends_at` datetime(6) NOT NULL,
  `status` varchar(64) NOT NULL DEFAULT 'pending',
  `auto_renew` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `gateway_mandate_ref` varchar(191) DEFAULT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ;

-- --------------------------------------------------------

--
-- Table structure for table `video_access_logs`
--

CREATE TABLE `video_access_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `stream_id` bigint(20) UNSIGNED DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `video_id` bigint(20) UNSIGNED NOT NULL,
  `event` varchar(64) NOT NULL,
  `position_ms` bigint(20) UNSIGNED DEFAULT NULL,
  `details` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`details`)),
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `video_captions`
--

CREATE TABLE `video_captions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `video_id` bigint(20) UNSIGNED NOT NULL,
  `media_id` bigint(20) UNSIGNED NOT NULL,
  `language` varchar(64) NOT NULL,
  `label` varchar(191) NOT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `video_files`
--

CREATE TABLE `video_files` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `provider_id` bigint(20) UNSIGNED NOT NULL,
  `object_key` varchar(512) NOT NULL,
  `key_hash` char(64) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  `original_name` varchar(191) NOT NULL,
  `size_bytes` bigint(20) UNSIGNED NOT NULL,
  `duration_ms` bigint(20) UNSIGNED DEFAULT NULL,
  `sha256` char(64) CHARACTER SET ascii COLLATE ascii_bin DEFAULT NULL,
  `thumbnail_id` bigint(20) UNSIGNED DEFAULT NULL,
  `status` enum('uploaded','processing','ready','failed','archived') NOT NULL DEFAULT 'uploaded',
  `uploaded_by` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6),
  `part_no` int(10) UNSIGNED NOT NULL DEFAULT 1,
  `part_title` varchar(191) DEFAULT NULL,
  `lifecycle_active` tinyint(3) UNSIGNED NOT NULL DEFAULT 1,
  `lifecycle_archived` tinyint(3) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `video_files`
--

INSERT INTO `video_files` (`id`, `provider_id`, `object_key`, `key_hash`, `original_name`, `size_bytes`, `duration_ms`, `sha256`, `thumbnail_id`, `status`, `uploaded_by`, `created_at`, `updated_at`, `part_no`, `part_title`, `lifecycle_active`, `lifecycle_archived`) VALUES
(1, 1, 'f1a64a25a639f112f9f8e41a192ec5c3/original', 'f8e9f6390d5d64a263aade701bf9356c577087b9fd504fb8f5ac344128f95ebd', 'd286b8a746ef5322df12dce64957e475.mp4', 2626711, 32000, '1b111cd614e6195842e03074fdd099ef4f01e41d046e5f334bbdf7e41e8e4c43', NULL, 'ready', 1, '2026-12-05 07:00:50.776619', '2026-12-12 12:13:51.557282', 1, 'part 1', 1, 0),
(2, 1, '44370605a0e587de2b7ffc040721ee11/original', 'e0d8742b60847973d6ca5fe3acc16150c2f84c3878c81b26fd142514828d522b', 'gemini_generated_video_5d53d139.mp4', 4098211, NULL, '1253534cbcb23656281be36645af8a5b27514776ae7e6cb726b2391aadd84a6d', NULL, 'archived', 1, '2026-12-05 07:48:24.706991', '2026-12-11 10:13:37.674945', 2, '', 0, 0),
(3, 1, '19f4c122cc76146721b25889acc453d1/original', '901fd0f38d3e8023975cd97bdfb316f25f78fcd535710663432650d4a5c31ae0', 'gemini_generated_video_5d53d139 (1).mp4', 4098211, 10000, '1253534cbcb23656281be36645af8a5b27514776ae7e6cb726b2391aadd84a6d', NULL, 'ready', 1, '2026-12-05 08:25:39.543205', '2026-12-11 11:47:42.157168', 2, 'part 2', 1, 0),
(4, 1, 'b6edc5c90b3695a01fd1dfa36bc51e6d/original', '48664cf2fd42daa940eb26968950decf8f9f18b586253f7b0f702a490ba76f4a', 'ON-AIR-UNFILTERED-–-Official-Channel-Promo-Raw,-Honest-Unscripte-clip-0m00s-0m34s.mp4', 17083962, 34533, '0d013481b6b6586e02997f2a50459f1bc74d2d74c29f812e9a58ea39d9a820b4', NULL, 'ready', 1, '2026-12-05 08:27:52.399128', '2026-12-11 11:47:42.160990', 3, 'part 3', 1, 0),
(5, 1, '0f2dcb75e2fa948c589aed27cd0f52e3/original', 'b592f45afd48ac6931a8d3f1478ed64a456e81a196021beb0e4689435fcf4b37', 'vidssave.com Static King _ Bulk SMS Company India 1080P.mp4', 2100445, 24733, '53b0da1e0e631acb3969761bc56bbd9342aa987de7880f5b8231c5ec124c6f3d', NULL, 'ready', 1, '2026-12-05 09:16:08.476280', '2026-12-11 11:47:42.165284', 4, 'part 4', 1, 0),
(6, 1, 'e92460ae8016989244c54eddf341df4b/original', '61a833aa4a52eb208f38eb6eedfc2ba71dd6c498506d9cd4cdcc8c0f53632094', '2176ba1ef89e12c95fdfcf99e615f302.mp4', 18586427, 21067, 'c2f0d379ec846df2be1745ad8713651ca120180ab615b1b560590c84274c14e1', NULL, 'ready', 3, '2026-12-11 06:19:03.209220', '2026-12-11 11:47:42.169188', 1, NULL, 1, 0),
(7, 1, '52ee26d14dace237175677c04f433528/original', '864eecb480e987c55e6bb7d9e19a492ca7afc91462d6e77b3a455900416ac82d', 'gabimaru-hollow-flame.3840x2160.mp4', 23782424, 12667, '7a28eb70088182683ee9deff5d48002a637b64bef4bad91e4fe0735f056c14f0', NULL, 'ready', 3, '2026-12-11 07:16:19.178425', '2026-12-11 11:47:42.172862', 1, NULL, 1, 0),
(8, 1, 'e7a34e9f2f92ae1ff1f2e572b8350ffe/original', 'c83c31ef1612873cbf153da4af4a2fab3abc916b4e68b0ce1b32979b4b89d44c', '🙃..@the_abhisek46 #fyp #explorepage #instadaily #instagram #instalike.mp4', 2866196, 14418, '9439e23fd5c3c5b53605a9087bf2ef8a80cdb05eba9cb6ae6a4baaace70151e3', NULL, 'ready', 3, '2026-12-12 08:14:12.482312', '2026-12-12 08:14:15.488824', 1, NULL, 1, 0),
(9, 1, '09a661e5999f18fd4a50626425d42f83/original', 'fc1aef17119be31bca29c21c330c1b56c410457677ae81505766bd10eaa3f0dc', 'DESI CAPTAIN AMERICA 🇮🇳 _ AI Video _ Part 1.mp4', 7208505, 61497, '8e1c5d70daa794bdcce7f2e0cc253b796b204205c36eb2aa37d9a764f4f2e6b0', NULL, 'ready', 3, '2026-12-12 09:31:29.942734', '2026-12-12 09:31:42.286016', 2, '', 1, 0),
(10, 1, '0bfd19ffbc4ad590a6a115cfce054dea/original', '4ccf5faa902d08d6f15464efd137bf0f678f143cf58c9ec70519051f49dfe6e3', '2020 LG OLED l  The Black 4K HDR 60fps.mp4', 65829121, 126595, '452a7fb505f23fed20b08832328ea7238fd10b5f998d65c49c88b322ea911f72', NULL, 'ready', 3, '2026-12-12 09:43:34.452153', '2026-12-12 09:45:22.925949', 1, 'part', 1, 0);

-- --------------------------------------------------------

--
-- Table structure for table `video_part_progress`
--

CREATE TABLE `video_part_progress` (
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `part_id` bigint(20) UNSIGNED NOT NULL,
  `position_ms` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `watched_ms` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `completed_at` datetime(6) DEFAULT NULL,
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `video_part_progress`
--

INSERT INTO `video_part_progress` (`user_id`, `part_id`, `position_ms`, `watched_ms`, `completed_at`, `updated_at`) VALUES
(8, 3, 0, 31999, '2026-12-11 11:52:37.696792', '2026-12-12 09:56:28.096497'),
(8, 5, 3299, 10000, '2026-12-11 12:05:30.435895', '2026-12-12 08:51:54.686194'),
(8, 6, 34533, 34525, '2026-12-11 12:07:13.075341', '2026-12-11 12:07:13.075341'),
(8, 7, 0, 24733, '2026-12-11 12:06:06.262893', '2026-12-11 12:58:24.802365'),
(8, 10, 0, 14204, '2026-12-12 09:28:51.329247', '2026-12-12 09:32:41.397418'),
(8, 11, 6012, 61497, '2026-12-12 09:38:33.315228', '2026-12-12 09:58:45.176404'),
(8, 12, 126595, 126595, '2026-12-12 09:58:36.638069', '2026-12-12 09:58:41.333574');

-- --------------------------------------------------------

--
-- Table structure for table `video_processing_jobs`
--

CREATE TABLE `video_processing_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `video_id` bigint(20) UNSIGNED NOT NULL,
  `job_type` varchar(64) NOT NULL,
  `status` varchar(64) NOT NULL DEFAULT 'queued',
  `attempts` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `available_at` datetime(6) NOT NULL,
  `lease_until` datetime(6) DEFAULT NULL,
  `worker_token` char(64) CHARACTER SET ascii COLLATE ascii_bin DEFAULT NULL,
  `last_error` text DEFAULT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `video_processing_jobs`
--

INSERT INTO `video_processing_jobs` (`id`, `video_id`, `job_type`, `status`, `attempts`, `available_at`, `lease_until`, `worker_token`, `last_error`, `created_at`, `updated_at`) VALUES
(1, 1, 'hls', 'completed', 1, '2026-12-05 07:00:50.000000', NULL, NULL, NULL, '2026-12-05 07:00:50.779720', '2026-12-05 07:06:21.340355'),
(2, 2, 'hls', 'completed', 1, '2026-12-05 07:48:24.000000', NULL, NULL, NULL, '2026-12-05 07:48:24.708891', '2026-12-05 08:20:28.051554'),
(3, 3, 'hls', 'completed', 1, '2026-12-05 08:25:39.000000', NULL, NULL, NULL, '2026-12-05 08:25:39.543605', '2026-12-05 08:31:27.558996'),
(4, 4, 'hls', 'completed', 1, '2026-12-05 08:27:52.000000', NULL, NULL, NULL, '2026-12-05 08:27:52.400449', '2026-12-05 08:32:44.232922'),
(5, 5, 'hls', 'completed', 1, '2026-12-05 09:16:08.000000', NULL, NULL, NULL, '2026-12-05 09:16:08.476671', '2026-12-05 09:16:17.431404'),
(6, 6, 'hls', 'completed', 1, '2026-12-11 06:19:03.000000', NULL, NULL, NULL, '2026-12-11 06:19:03.211205', '2026-12-11 07:06:25.528669'),
(7, 7, 'hls', 'completed', 1, '2026-12-11 07:16:19.000000', NULL, NULL, NULL, '2026-12-11 07:16:19.181788', '2026-12-11 07:17:17.835111'),
(8, 8, 'hls', 'completed', 1, '2026-12-12 08:14:12.000000', NULL, NULL, NULL, '2026-12-12 08:14:12.483824', '2026-12-12 08:14:15.489066'),
(9, 9, 'hls', 'completed', 1, '2026-12-12 09:31:29.000000', NULL, NULL, NULL, '2026-12-12 09:31:29.944875', '2026-12-12 09:31:42.287092'),
(10, 10, 'hls', 'completed', 1, '2026-12-12 09:43:34.000000', NULL, NULL, NULL, '2026-12-12 09:43:34.475502', '2026-12-12 09:44:21.946809');

-- --------------------------------------------------------

--
-- Table structure for table `video_processing_logs`
--

CREATE TABLE `video_processing_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `job_id` bigint(20) UNSIGNED NOT NULL,
  `message` text NOT NULL,
  `level` varchar(64) NOT NULL DEFAULT 'info',
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `video_qualities`
--

CREATE TABLE `video_qualities` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `video_id` bigint(20) UNSIGNED NOT NULL,
  `provider_id` bigint(20) UNSIGNED NOT NULL,
  `quality` varchar(64) NOT NULL,
  `playlist_key` varchar(512) NOT NULL,
  `bitrate` int(10) UNSIGNED DEFAULT NULL,
  `width` int(10) UNSIGNED DEFAULT NULL,
  `height` int(10) UNSIGNED DEFAULT NULL,
  `size_bytes` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `video_qualities`
--

INSERT INTO `video_qualities` (`id`, `video_id`, `provider_id`, `quality`, `playlist_key`, `bitrate`, `width`, `height`, `size_bytes`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 'master', 'f1a64a25a639f112f9f8e41a192ec5c3/index.m3u8', NULL, NULL, NULL, NULL, '2026-12-05 07:06:21.339364', '2026-12-05 07:06:21.339364'),
(2, 2, 1, 'master', '44370605a0e587de2b7ffc040721ee11/index.m3u8', NULL, NULL, NULL, NULL, '2026-12-05 08:20:28.048057', '2026-12-05 08:20:28.048057'),
(3, 3, 1, 'master', '19f4c122cc76146721b25889acc453d1/index.m3u8', NULL, NULL, NULL, NULL, '2026-12-05 08:31:27.558440', '2026-12-05 08:31:27.558440'),
(4, 4, 1, 'master', 'b6edc5c90b3695a01fd1dfa36bc51e6d/index.m3u8', NULL, NULL, NULL, NULL, '2026-12-05 08:32:44.232292', '2026-12-05 08:32:44.232292'),
(5, 5, 1, 'master', '0f2dcb75e2fa948c589aed27cd0f52e3/index.m3u8', NULL, NULL, NULL, NULL, '2026-12-05 09:16:17.430798', '2026-12-05 09:16:17.430798'),
(6, 6, 1, 'master', 'e92460ae8016989244c54eddf341df4b/index.m3u8', NULL, NULL, NULL, NULL, '2026-12-11 07:06:25.527472', '2026-12-11 07:06:25.527472'),
(7, 7, 1, 'master', '52ee26d14dace237175677c04f433528/index.m3u8', NULL, NULL, NULL, NULL, '2026-12-11 07:17:17.834574', '2026-12-11 07:17:17.834574'),
(8, 6, 1, '360p', 'e92460ae8016989244c54eddf341df4b/q-4e0047b9e09c6230/360p/index.m3u8', 928000, 480, 360, 2226672, '2026-12-12 07:51:17.906244', '2026-12-12 07:51:17.906244'),
(9, 6, 1, '480p', 'e92460ae8016989244c54eddf341df4b/q-4e0047b9e09c6230/480p/index.m3u8', 1528000, 640, 480, 3808504, '2026-12-12 07:51:17.939678', '2026-12-12 07:51:17.939678'),
(10, 6, 1, '720p', 'e92460ae8016989244c54eddf341df4b/q-4e0047b9e09c6230/720p/index.m3u8', 2928000, 960, 720, 7418292, '2026-12-12 07:51:17.941334', '2026-12-12 07:51:17.941334'),
(11, 6, 1, '1080p', 'e92460ae8016989244c54eddf341df4b/q-4e0047b9e09c6230/1080p/index.m3u8', 5128000, 1440, 1080, 13371124, '2026-12-12 07:51:17.942541', '2026-12-12 07:51:17.942541'),
(12, 8, 1, 'master', 'e7a34e9f2f92ae1ff1f2e572b8350ffe/index.m3u8', NULL, NULL, NULL, NULL, '2026-12-12 08:14:15.488520', '2026-12-12 08:14:15.488520'),
(13, 8, 1, '360p', 'e7a34e9f2f92ae1ff1f2e572b8350ffe/q-a871b7cdcca0ac34/360p/index.m3u8', 928000, 640, 360, 1809688, '2026-12-12 08:15:04.214532', '2026-12-12 08:15:04.214532'),
(14, 8, 1, '480p', 'e7a34e9f2f92ae1ff1f2e572b8350ffe/q-a871b7cdcca0ac34/480p/index.m3u8', 1528000, 854, 480, 2914940, '2026-12-12 08:15:04.214807', '2026-12-12 08:15:04.214807'),
(15, 8, 1, '720p', 'e7a34e9f2f92ae1ff1f2e572b8350ffe/q-a871b7cdcca0ac34/720p/index.m3u8', 2928000, 1280, 720, 5512912, '2026-12-12 08:15:04.215017', '2026-12-12 08:15:04.215017'),
(16, 9, 1, 'master', '09a661e5999f18fd4a50626425d42f83/index.m3u8', NULL, NULL, NULL, NULL, '2026-12-12 09:31:42.252739', '2026-12-12 09:31:42.252739'),
(17, 9, 1, '360p', '09a661e5999f18fd4a50626425d42f83/q-4054059942fb2dfa/360p/index.m3u8', 928000, 640, 360, 7380316, '2026-12-12 09:32:51.006935', '2026-12-12 09:32:51.006935'),
(18, 9, 1, '480p', '09a661e5999f18fd4a50626425d42f83/q-4054059942fb2dfa/480p/index.m3u8', 1528000, 854, 480, 11895136, '2026-12-12 09:32:51.007250', '2026-12-12 09:32:51.007250'),
(19, 9, 1, '720p', '09a661e5999f18fd4a50626425d42f83/q-4054059942fb2dfa/720p/index.m3u8', 2928000, 1280, 720, 22049204, '2026-12-12 09:32:51.007474', '2026-12-12 09:32:51.007474'),
(20, 5, 1, '360p', '0f2dcb75e2fa948c589aed27cd0f52e3/q-13d1501fa84c55f7/360p/index.m3u8', 928000, 640, 360, 1992048, '2026-12-12 09:41:24.519168', '2026-12-12 09:41:24.519168'),
(21, 5, 1, '480p', '0f2dcb75e2fa948c589aed27cd0f52e3/q-13d1501fa84c55f7/480p/index.m3u8', 1528000, 854, 480, 2854968, '2026-12-12 09:41:24.519530', '2026-12-12 09:41:24.519530'),
(22, 5, 1, '720p', '0f2dcb75e2fa948c589aed27cd0f52e3/q-13d1501fa84c55f7/720p/index.m3u8', 2928000, 1280, 720, 4592088, '2026-12-12 09:41:24.519773', '2026-12-12 09:41:24.519773'),
(23, 5, 1, '1080p', '0f2dcb75e2fa948c589aed27cd0f52e3/q-13d1501fa84c55f7/1080p/index.m3u8', 5128000, 1920, 1080, 6382036, '2026-12-12 09:41:24.519973', '2026-12-12 09:41:24.519973'),
(24, 10, 1, 'master', '0bfd19ffbc4ad590a6a115cfce054dea/index.m3u8', NULL, NULL, NULL, NULL, '2026-12-12 09:44:21.945697', '2026-12-12 09:44:21.945697'),
(25, 10, 1, '360p', '0bfd19ffbc4ad590a6a115cfce054dea/q-32956fe2668befaa/360p/index.m3u8', 928000, 640, 360, 15430664, '2026-12-12 09:48:43.046418', '2026-12-12 09:48:43.046418'),
(26, 10, 1, '480p', '0bfd19ffbc4ad590a6a115cfce054dea/q-32956fe2668befaa/480p/index.m3u8', 1528000, 854, 480, 24530992, '2026-12-12 09:48:43.046671', '2026-12-12 09:48:43.046671'),
(27, 10, 1, '720p', '0bfd19ffbc4ad590a6a115cfce054dea/q-32956fe2668befaa/720p/index.m3u8', 2928000, 1280, 720, 45734572, '2026-12-12 09:48:43.046944', '2026-12-12 09:48:43.046944'),
(28, 10, 1, '1080p', '0bfd19ffbc4ad590a6a115cfce054dea/q-32956fe2668befaa/1080p/index.m3u8', 5128000, 1920, 1080, 78531172, '2026-12-12 09:48:43.047126', '2026-12-12 09:48:43.047126');

-- --------------------------------------------------------

--
-- Table structure for table `video_watch_logs`
--

CREATE TABLE `video_watch_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `stream_id` bigint(20) UNSIGNED DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `video_id` bigint(20) UNSIGNED NOT NULL,
  `event` varchar(64) NOT NULL,
  `position_ms` bigint(20) UNSIGNED DEFAULT NULL,
  `details` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`details`)),
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `website_banners`
--

CREATE TABLE `website_banners` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `slug` varchar(191) NOT NULL,
  `title` varchar(191) NOT NULL,
  `body` longtext DEFAULT NULL,
  `media_id` bigint(20) UNSIGNED DEFAULT NULL,
  `config` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`config`)),
  `sort_order` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `status` varchar(64) NOT NULL DEFAULT 'draft',
  `starts_at` datetime(6) DEFAULT NULL,
  `ends_at` datetime(6) DEFAULT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `website_banners`
--

INSERT INTO `website_banners` (`id`, `slug`, `title`, `body`, `media_id`, `config`, `sort_order`, `status`, `starts_at`, `ends_at`, `created_at`, `updated_at`) VALUES
(2, 'upgrade-your-skills-with-my-rubani', 'Upgrade Your Skills with My Rubani', 'Learn practical skills with expert-led online courses and build your future.', 5, '{\"button_text\":\"Explore Courses\",\"button_url\":\"\\/courses.php\"}', 1, 'published', '2026-12-07 05:45:00.000000', '2026-12-07 07:59:00.000000', '2026-12-07 05:45:47.917755', '2026-12-07 07:05:03.133742');

-- --------------------------------------------------------

--
-- Table structure for table `website_branding`
--

CREATE TABLE `website_branding` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `slot` varchar(64) NOT NULL,
  `media_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `website_branding`
--

INSERT INTO `website_branding` (`id`, `slot`, `media_id`, `created_at`, `updated_at`) VALUES
(2, 'logo', 2, '2026-12-05 11:46:51.414941', '2026-12-05 11:47:48.916448'),
(3, 'favicon', 3, '2026-12-05 11:50:27.453643', '2026-12-05 11:50:27.453643');

-- --------------------------------------------------------

--
-- Table structure for table `website_contacts`
--

CREATE TABLE `website_contacts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `kind` enum('phone','email') NOT NULL,
  `slot` int(10) UNSIGNED NOT NULL,
  `value` varchar(191) NOT NULL,
  `active` tinyint(3) UNSIGNED NOT NULL DEFAULT 1,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ;

--
-- Dumping data for table `website_contacts`
--

INSERT INTO `website_contacts` (`id`, `kind`, `slot`, `value`, `active`, `created_at`, `updated_at`) VALUES
(6, 'phone', 1, '+917894561230', 1, '2026-12-05 09:41:57.745419', '2026-12-05 09:41:57.745419'),
(8, 'phone', 2, '+917898563201', 1, '2026-12-05 09:42:21.720467', '2026-12-05 10:16:30.306048'),
(9, 'email', 1, 'admin1234@gmail.com', 1, '2026-12-05 09:42:54.670351', '2026-12-05 09:42:54.670351'),
(10, 'email', 2, 'admin12345@gmail.com', 1, '2026-12-05 09:43:04.764452', '2026-12-05 09:43:04.764452');

-- --------------------------------------------------------

--
-- Table structure for table `website_pages`
--

CREATE TABLE `website_pages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `slug` varchar(191) NOT NULL,
  `title` varchar(191) NOT NULL,
  `body` longtext DEFAULT NULL,
  `media_id` bigint(20) UNSIGNED DEFAULT NULL,
  `config` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`config`)),
  `sort_order` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `status` varchar(64) NOT NULL DEFAULT 'draft',
  `starts_at` datetime(6) DEFAULT NULL,
  `ends_at` datetime(6) DEFAULT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `website_settings`
--

CREATE TABLE `website_settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `setting_key` varchar(191) NOT NULL,
  `setting_value` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`setting_value`)),
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `website_settings`
--

INSERT INTO `website_settings` (`id`, `setting_key`, `setting_value`, `created_at`, `updated_at`) VALUES
(1, 'site_name', '\"My Rubani Project\"', '2026-12-03 09:59:15.003941', '2026-12-03 09:59:15.003941'),
(2, 'timezone', '\"Asia/Kolkata\"', '2026-12-03 09:59:15.003941', '2026-12-03 09:59:15.003941'),
(3, 'currency', '\"INR\"', '2026-12-03 09:59:15.003941', '2026-12-03 09:59:15.003941');

-- --------------------------------------------------------

--
-- Table structure for table `wishlists`
--

CREATE TABLE `wishlists` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `course_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` datetime(6) NOT NULL DEFAULT current_timestamp(6),
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `about_sections`
--
ALTER TABLE `about_sections`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `section_key` (`section_key`),
  ADD KEY `media_id` (`media_id`),
  ADD KEY `video_id` (`video_id`);

--
-- Indexes for table `about_team`
--
ALTER TABLE `about_team`
  ADD PRIMARY KEY (`id`),
  ADD KEY `media_id` (`media_id`);

--
-- Indexes for table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `event` (`event`,`created_at`),
  ADD KEY `actor_id` (`actor_id`,`created_at`);

--
-- Indexes for table `announcements`
--
ALTER TABLE `announcements`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD KEY `media_id` (`media_id`),
  ADD KEY `status` (`status`,`starts_at`,`ends_at`);

--
-- Indexes for table `assignments`
--
ALTER TABLE `assignments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `lecture_id` (`lecture_id`);

--
-- Indexes for table `assignment_submissions`
--
ALTER TABLE `assignment_submissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `assignment_id` (`assignment_id`,`user_id`,`attempt_no`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `media_id` (`media_id`),
  ADD KEY `graded_by` (`graded_by`);

--
-- Indexes for table `backup_logs`
--
ALTER TABLE `backup_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `event` (`event`,`created_at`),
  ADD KEY `actor_id` (`actor_id`,`created_at`);

--
-- Indexes for table `blocked_devices`
--
ALTER TABLE `blocked_devices`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `device_id` (`device_id`);

--
-- Indexes for table `blocked_ips`
--
ALTER TABLE `blocked_ips`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `ip` (`ip`),
  ADD KEY `created_by` (`created_by`);

--
-- Indexes for table `cart_items`
--
ALTER TABLE `cart_items`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_id` (`user_id`,`course_id`),
  ADD KEY `course_id` (`course_id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indexes for table `contact_messages`
--
ALTER TABLE `contact_messages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `content_revisions`
--
ALTER TABLE `content_revisions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `actor_id` (`actor_id`),
  ADD KEY `target_type` (`target_type`,`target_id`,`created_at`);

--
-- Indexes for table `coupons`
--
ALTER TABLE `coupons`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`);

--
-- Indexes for table `coupon_targets`
--
ALTER TABLE `coupon_targets`
  ADD PRIMARY KEY (`id`),
  ADD KEY `promotion_id` (`promotion_id`),
  ADD KEY `course_id` (`course_id`),
  ADD KEY `category_id` (`category_id`),
  ADD KEY `plan_id` (`plan_id`);

--
-- Indexes for table `coupon_usage`
--
ALTER TABLE `coupon_usage`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `promotion_id` (`promotion_id`,`order_id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `promotion_id_2` (`promotion_id`,`user_id`,`status`);

--
-- Indexes for table `courses`
--
ALTER TABLE `courses`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD KEY `category_id` (`category_id`),
  ADD KEY `thumbnail_id` (`thumbnail_id`),
  ADD KEY `status` (`status`,`category_id`),
  ADD KEY `fk_course_subcategory_category` (`subcategory_id`,`category_id`);

--
-- Indexes for table `course_device_settings`
--
ALTER TABLE `course_device_settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `course_id` (`course_id`);

--
-- Indexes for table `course_instructors`
--
ALTER TABLE `course_instructors`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `course_id` (`course_id`,`user_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `course_lectures`
--
ALTER TABLE `course_lectures`
  ADD PRIMARY KEY (`id`),
  ADD KEY `module_id` (`module_id`,`sort_order`);

--
-- Indexes for table `course_modules`
--
ALTER TABLE `course_modules`
  ADD PRIMARY KEY (`id`),
  ADD KEY `course_id` (`course_id`,`sort_order`);

--
-- Indexes for table `course_progress`
--
ALTER TABLE `course_progress`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_id` (`user_id`,`course_id`),
  ADD KEY `course_id` (`course_id`),
  ADD KEY `last_lecture_id` (`last_lecture_id`);

--
-- Indexes for table `crm_recycle_bin`
--
ALTER TABLE `crm_recycle_bin`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `module_name` (`module_name`,`record_id`),
  ADD KEY `expires_at` (`expires_at`);

--
-- Indexes for table `device_activity_logs`
--
ALTER TABLE `device_activity_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `event` (`event`,`created_at`),
  ADD KEY `actor_id` (`actor_id`,`created_at`);

--
-- Indexes for table `device_settings`
--
ALTER TABLE `device_settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `singleton` (`singleton`);

--
-- Indexes for table `email_logs`
--
ALTER TABLE `email_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `event` (`event`,`created_at`),
  ADD KEY `actor_id` (`actor_id`,`created_at`);

--
-- Indexes for table `enrollments`
--
ALTER TABLE `enrollments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `grant_key` (`grant_key`),
  ADD KEY `course_id` (`course_id`),
  ADD KEY `order_item_id` (`order_item_id`),
  ADD KEY `subscription_id` (`subscription_id`),
  ADD KEY `user_id` (`user_id`,`course_id`,`ends_at`);

--
-- Indexes for table `enrollment_logs`
--
ALTER TABLE `enrollment_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `enrollment_id` (`enrollment_id`),
  ADD KEY `actor_id` (`actor_id`);

--
-- Indexes for table `error_logs`
--
ALTER TABLE `error_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `event` (`event`,`created_at`),
  ADD KEY `actor_id` (`actor_id`,`created_at`);

--
-- Indexes for table `events`
--
ALTER TABLE `events`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD KEY `category_id` (`category_id`),
  ADD KEY `status` (`status`,`starts_at`);

--
-- Indexes for table `event_categories`
--
ALTER TABLE `event_categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indexes for table `event_images`
--
ALTER TABLE `event_images`
  ADD PRIMARY KEY (`id`),
  ADD KEY `event_id` (`event_id`),
  ADD KEY `media_id` (`media_id`);

--
-- Indexes for table `event_registrations`
--
ALTER TABLE `event_registrations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `event_id` (`event_id`,`user_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `payment_id` (`payment_id`);

--
-- Indexes for table `faqs`
--
ALTER TABLE `faqs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD KEY `media_id` (`media_id`),
  ADD KEY `status` (`status`,`starts_at`,`ends_at`);

--
-- Indexes for table `feature_flags`
--
ALTER TABLE `feature_flags`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`);

--
-- Indexes for table `footer_sections`
--
ALTER TABLE `footer_sections`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD KEY `media_id` (`media_id`),
  ADD KEY `status` (`status`,`starts_at`,`ends_at`);

--
-- Indexes for table `homepage_sections`
--
ALTER TABLE `homepage_sections`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD KEY `media_id` (`media_id`),
  ADD KEY `status` (`status`,`starts_at`,`ends_at`);

--
-- Indexes for table `invoices`
--
ALTER TABLE `invoices`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `invoice_no` (`invoice_no`),
  ADD UNIQUE KEY `order_id` (`order_id`);

--
-- Indexes for table `learning_download_logs`
--
ALTER TABLE `learning_download_logs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `download_key` (`download_key`),
  ADD KEY `material_id` (`material_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `learning_materials`
--
ALTER TABLE `learning_materials`
  ADD PRIMARY KEY (`id`),
  ADD KEY `lecture_id` (`lecture_id`,`kind`,`status`,`sort_order`),
  ADD KEY `created_by` (`created_by`);

--
-- Indexes for table `learning_review_settings`
--
ALTER TABLE `learning_review_settings`
  ADD PRIMARY KEY (`course_id`);

--
-- Indexes for table `lecture_progress`
--
ALTER TABLE `lecture_progress`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_id` (`user_id`,`lecture_id`),
  ADD KEY `lecture_id` (`lecture_id`);

--
-- Indexes for table `lecture_resources`
--
ALTER TABLE `lecture_resources`
  ADD PRIMARY KEY (`id`),
  ADD KEY `lecture_id` (`lecture_id`),
  ADD KEY `media_id` (`media_id`);

--
-- Indexes for table `lecture_videos`
--
ALTER TABLE `lecture_videos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `lecture_id` (`lecture_id`,`version_no`),
  ADD KEY `video_id` (`video_id`);

--
-- Indexes for table `login_logs`
--
ALTER TABLE `login_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `event` (`event`,`created_at`),
  ADD KEY `actor_id` (`actor_id`,`created_at`);

--
-- Indexes for table `media_library`
--
ALTER TABLE `media_library`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `provider_id` (`provider_id`,`key_hash`),
  ADD KEY `uploaded_by` (`uploaded_by`);

--
-- Indexes for table `mfa_factors`
--
ALTER TABLE `mfa_factors`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `mfa_recovery_codes`
--
ALTER TABLE `mfa_recovery_codes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `factor_id` (`factor_id`,`code_hash`);

--
-- Indexes for table `navigation_items`
--
ALTER TABLE `navigation_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `menu_id` (`menu_id`),
  ADD KEY `parent_id` (`parent_id`);

--
-- Indexes for table `navigation_menus`
--
ALTER TABLE `navigation_menus`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`,`read_at`);

--
-- Indexes for table `offers`
--
ALTER TABLE `offers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD KEY `banner_id` (`banner_id`),
  ADD KEY `status` (`status`,`starts_at`,`ends_at`);

--
-- Indexes for table `offer_activity_logs`
--
ALTER TABLE `offer_activity_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `offer_id` (`offer_id`),
  ADD KEY `actor_id` (`actor_id`);

--
-- Indexes for table `offer_targets`
--
ALTER TABLE `offer_targets`
  ADD PRIMARY KEY (`id`),
  ADD KEY `promotion_id` (`promotion_id`),
  ADD KEY `course_id` (`course_id`),
  ADD KEY `category_id` (`category_id`),
  ADD KEY `plan_id` (`plan_id`);

--
-- Indexes for table `offer_usage`
--
ALTER TABLE `offer_usage`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `promotion_id` (`promotion_id`,`order_id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `promotion_id_2` (`promotion_id`,`user_id`,`status`);

--
-- Indexes for table `office_locations`
--
ALTER TABLE `office_locations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `order_no` (`order_no`),
  ADD UNIQUE KEY `idempotency_key` (`idempotency_key`),
  ADD KEY `user_id` (`user_id`,`created_at`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `course_id` (`course_id`),
  ADD KEY `plan_id` (`plan_id`);

--
-- Indexes for table `otp_requests`
--
ALTER TABLE `otp_requests`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `challenge_hash` (`challenge_hash`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `destination_hash` (`destination_hash`,`purpose`,`created_at`);

--
-- Indexes for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `token_hash` (`token_hash`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `merchant_txn_id` (`merchant_txn_id`),
  ADD UNIQUE KEY `provider` (`provider`,`gateway_txn_id`),
  ADD KEY `order_id` (`order_id`);

--
-- Indexes for table `payment_settings`
--
ALTER TABLE `payment_settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `provider` (`provider`);

--
-- Indexes for table `payment_webhooks`
--
ALTER TABLE `payment_webhooks`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `provider` (`provider`,`event_key`),
  ADD KEY `payment_id` (`payment_id`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`);

--
-- Indexes for table `popups`
--
ALTER TABLE `popups`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD KEY `media_id` (`media_id`),
  ADD KEY `status` (`status`,`starts_at`,`ends_at`);

--
-- Indexes for table `quizzes`
--
ALTER TABLE `quizzes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `lecture_id` (`lecture_id`);

--
-- Indexes for table `quiz_answers`
--
ALTER TABLE `quiz_answers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `attempt_id` (`attempt_id`,`option_id`),
  ADD KEY `option_id` (`option_id`);

--
-- Indexes for table `quiz_attempts`
--
ALTER TABLE `quiz_attempts`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `quiz_id` (`quiz_id`,`user_id`,`attempt_no`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `quiz_options`
--
ALTER TABLE `quiz_options`
  ADD PRIMARY KEY (`id`),
  ADD KEY `question_id` (`question_id`);

--
-- Indexes for table `quiz_questions`
--
ALTER TABLE `quiz_questions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `quiz_id` (`quiz_id`);

--
-- Indexes for table `rate_limits`
--
ALTER TABLE `rate_limits`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `scope` (`scope`,`subject_hash`,`window_start`),
  ADD KEY `expires_at` (`expires_at`);

--
-- Indexes for table `refunds`
--
ALTER TABLE `refunds`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `refund_no` (`refund_no`),
  ADD KEY `payment_id` (`payment_id`),
  ADD KEY `requested_by` (`requested_by`);

--
-- Indexes for table `remember_tokens`
--
ALTER TABLE `remember_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `selector` (`selector`),
  ADD KEY `session_id` (`session_id`);

--
-- Indexes for table `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_id` (`user_id`,`course_id`),
  ADD KEY `course_id` (`course_id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`);

--
-- Indexes for table `role_permissions`
--
ALTER TABLE `role_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `role_id` (`role_id`,`permission_id`),
  ADD KEY `permission_id` (`permission_id`);

--
-- Indexes for table `scheduler_logs`
--
ALTER TABLE `scheduler_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `event` (`event`,`created_at`),
  ADD KEY `actor_id` (`actor_id`,`created_at`);

--
-- Indexes for table `schema_migrations`
--
ALTER TABLE `schema_migrations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `version` (`version`);

--
-- Indexes for table `security_logs`
--
ALTER TABLE `security_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `event` (`event`,`created_at`),
  ADD KEY `actor_id` (`actor_id`,`created_at`);

--
-- Indexes for table `seo_settings`
--
ALTER TABLE `seo_settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `route_key` (`route_key`);

--
-- Indexes for table `sms_logs`
--
ALTER TABLE `sms_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `event` (`event`,`created_at`),
  ADD KEY `actor_id` (`actor_id`,`created_at`);

--
-- Indexes for table `social_media_links`
--
ALTER TABLE `social_media_links`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `storage_providers`
--
ALTER TABLE `storage_providers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`);

--
-- Indexes for table `streaming_sessions`
--
ALTER TABLE `streaming_sessions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `token_hash` (`token_hash`),
  ADD KEY `device_id` (`device_id`),
  ADD KEY `lecture_video_id` (`lecture_video_id`),
  ADD KEY `user_id` (`user_id`,`revoked_at`,`expires_at`);

--
-- Indexes for table `student_device_settings`
--
ALTER TABLE `student_device_settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_id` (`user_id`);

--
-- Indexes for table `student_personal_notes`
--
ALTER TABLE `student_personal_notes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`,`part_id`),
  ADD KEY `part_id` (`part_id`);

--
-- Indexes for table `subcategories`
--
ALTER TABLE `subcategories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `category_id` (`category_id`,`slug`),
  ADD UNIQUE KEY `id` (`id`,`category_id`);

--
-- Indexes for table `subscription_logs`
--
ALTER TABLE `subscription_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `subscription_id` (`subscription_id`);

--
-- Indexes for table `subscription_plans`
--
ALTER TABLE `subscription_plans`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indexes for table `subscription_plan_courses`
--
ALTER TABLE `subscription_plan_courses`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `plan_id` (`plan_id`,`course_id`),
  ADD KEY `course_id` (`course_id`);

--
-- Indexes for table `subscription_transactions`
--
ALTER TABLE `subscription_transactions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `subscription_id` (`subscription_id`,`payment_id`),
  ADD KEY `payment_id` (`payment_id`);

--
-- Indexes for table `support_tickets`
--
ALTER TABLE `support_tickets`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `assigned_to` (`assigned_to`);

--
-- Indexes for table `system_settings`
--
ALTER TABLE `system_settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `setting_key` (`setting_key`);

--
-- Indexes for table `testimonials`
--
ALTER TABLE `testimonials`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD KEY `media_id` (`media_id`),
  ADD KEY `status` (`status`,`starts_at`,`ends_at`);

--
-- Indexes for table `ticket_replies`
--
ALTER TABLE `ticket_replies`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ticket_id` (`ticket_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `upload_batches`
--
ALTER TABLE `upload_batches`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `module_id` (`module_id`);

--
-- Indexes for table `upload_chunks`
--
ALTER TABLE `upload_chunks`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `upload_id` (`upload_id`,`chunk_no`);

--
-- Indexes for table `upload_sessions`
--
ALTER TABLE `upload_sessions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `token_hash` (`token_hash`),
  ADD KEY `batch_id` (`batch_id`),
  ADD KEY `lecture_id` (`lecture_id`),
  ADD KEY `provider_id` (`provider_id`),
  ADD KEY `video_id` (`video_id`),
  ADD KEY `status` (`status`,`expires_at`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `phone` (`phone`),
  ADD KEY `status` (`status`);

--
-- Indexes for table `user_devices`
--
ALTER TABLE `user_devices`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_id` (`user_id`,`device_hash`);

--
-- Indexes for table `user_permissions`
--
ALTER TABLE `user_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_id` (`user_id`,`permission_id`),
  ADD KEY `permission_id` (`permission_id`);

--
-- Indexes for table `user_profiles`
--
ALTER TABLE `user_profiles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_id` (`user_id`);

--
-- Indexes for table `user_roles`
--
ALTER TABLE `user_roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_id` (`user_id`,`role_id`),
  ADD KEY `role_id` (`role_id`),
  ADD KEY `assigned_by` (`assigned_by`);

--
-- Indexes for table `user_sessions`
--
ALTER TABLE `user_sessions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `token_hash` (`token_hash`),
  ADD KEY `device_id` (`device_id`),
  ADD KEY `user_id` (`user_id`,`revoked_at`,`expires_at`);

--
-- Indexes for table `user_subscriptions`
--
ALTER TABLE `user_subscriptions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `plan_id` (`plan_id`),
  ADD KEY `order_item_id` (`order_item_id`),
  ADD KEY `user_id` (`user_id`,`status`,`ends_at`);

--
-- Indexes for table `video_access_logs`
--
ALTER TABLE `video_access_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `stream_id` (`stream_id`),
  ADD KEY `video_id` (`video_id`),
  ADD KEY `user_id` (`user_id`,`created_at`);

--
-- Indexes for table `video_captions`
--
ALTER TABLE `video_captions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `video_id` (`video_id`,`language`),
  ADD KEY `media_id` (`media_id`);

--
-- Indexes for table `video_files`
--
ALTER TABLE `video_files`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `provider_id` (`provider_id`,`key_hash`),
  ADD KEY `thumbnail_id` (`thumbnail_id`),
  ADD KEY `uploaded_by` (`uploaded_by`);

--
-- Indexes for table `video_part_progress`
--
ALTER TABLE `video_part_progress`
  ADD PRIMARY KEY (`user_id`,`part_id`),
  ADD KEY `part_id` (`part_id`);

--
-- Indexes for table `video_processing_jobs`
--
ALTER TABLE `video_processing_jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `video_id` (`video_id`),
  ADD KEY `status` (`status`,`available_at`);

--
-- Indexes for table `video_processing_logs`
--
ALTER TABLE `video_processing_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `job_id` (`job_id`);

--
-- Indexes for table `video_qualities`
--
ALTER TABLE `video_qualities`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `video_id` (`video_id`,`quality`),
  ADD KEY `provider_id` (`provider_id`);

--
-- Indexes for table `video_watch_logs`
--
ALTER TABLE `video_watch_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `stream_id` (`stream_id`),
  ADD KEY `video_id` (`video_id`),
  ADD KEY `user_id` (`user_id`,`created_at`);

--
-- Indexes for table `website_banners`
--
ALTER TABLE `website_banners`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD KEY `media_id` (`media_id`),
  ADD KEY `status` (`status`,`starts_at`,`ends_at`);

--
-- Indexes for table `website_branding`
--
ALTER TABLE `website_branding`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slot` (`slot`),
  ADD KEY `media_id` (`media_id`);

--
-- Indexes for table `website_contacts`
--
ALTER TABLE `website_contacts`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `kind` (`kind`,`slot`);

--
-- Indexes for table `website_pages`
--
ALTER TABLE `website_pages`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD KEY `media_id` (`media_id`),
  ADD KEY `status` (`status`,`starts_at`,`ends_at`);

--
-- Indexes for table `website_settings`
--
ALTER TABLE `website_settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `setting_key` (`setting_key`);

--
-- Indexes for table `wishlists`
--
ALTER TABLE `wishlists`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_id` (`user_id`,`course_id`),
  ADD KEY `course_id` (`course_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `about_sections`
--
ALTER TABLE `about_sections`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `about_team`
--
ALTER TABLE `about_team`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `activity_logs`
--
ALTER TABLE `activity_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=164;

--
-- AUTO_INCREMENT for table `announcements`
--
ALTER TABLE `announcements`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `assignments`
--
ALTER TABLE `assignments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `assignment_submissions`
--
ALTER TABLE `assignment_submissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `backup_logs`
--
ALTER TABLE `backup_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `blocked_devices`
--
ALTER TABLE `blocked_devices`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `blocked_ips`
--
ALTER TABLE `blocked_ips`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `cart_items`
--
ALTER TABLE `cart_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `contact_messages`
--
ALTER TABLE `contact_messages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `content_revisions`
--
ALTER TABLE `content_revisions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `coupons`
--
ALTER TABLE `coupons`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `coupon_targets`
--
ALTER TABLE `coupon_targets`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `coupon_usage`
--
ALTER TABLE `coupon_usage`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `courses`
--
ALTER TABLE `courses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `course_device_settings`
--
ALTER TABLE `course_device_settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `course_instructors`
--
ALTER TABLE `course_instructors`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `course_lectures`
--
ALTER TABLE `course_lectures`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `course_modules`
--
ALTER TABLE `course_modules`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `course_progress`
--
ALTER TABLE `course_progress`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=304;

--
-- AUTO_INCREMENT for table `crm_recycle_bin`
--
ALTER TABLE `crm_recycle_bin`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `device_activity_logs`
--
ALTER TABLE `device_activity_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `device_settings`
--
ALTER TABLE `device_settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `email_logs`
--
ALTER TABLE `email_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `enrollments`
--
ALTER TABLE `enrollments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `enrollment_logs`
--
ALTER TABLE `enrollment_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `error_logs`
--
ALTER TABLE `error_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `events`
--
ALTER TABLE `events`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `event_categories`
--
ALTER TABLE `event_categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `event_images`
--
ALTER TABLE `event_images`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `event_registrations`
--
ALTER TABLE `event_registrations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `faqs`
--
ALTER TABLE `faqs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `feature_flags`
--
ALTER TABLE `feature_flags`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `footer_sections`
--
ALTER TABLE `footer_sections`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `homepage_sections`
--
ALTER TABLE `homepage_sections`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `invoices`
--
ALTER TABLE `invoices`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `learning_download_logs`
--
ALTER TABLE `learning_download_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `learning_materials`
--
ALTER TABLE `learning_materials`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `lecture_progress`
--
ALTER TABLE `lecture_progress`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=304;

--
-- AUTO_INCREMENT for table `lecture_resources`
--
ALTER TABLE `lecture_resources`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `lecture_videos`
--
ALTER TABLE `lecture_videos`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `login_logs`
--
ALTER TABLE `login_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=80;

--
-- AUTO_INCREMENT for table `media_library`
--
ALTER TABLE `media_library`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `mfa_factors`
--
ALTER TABLE `mfa_factors`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `mfa_recovery_codes`
--
ALTER TABLE `mfa_recovery_codes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `navigation_items`
--
ALTER TABLE `navigation_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `navigation_menus`
--
ALTER TABLE `navigation_menus`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `offers`
--
ALTER TABLE `offers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `offer_activity_logs`
--
ALTER TABLE `offer_activity_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `offer_targets`
--
ALTER TABLE `offer_targets`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `offer_usage`
--
ALTER TABLE `offer_usage`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `office_locations`
--
ALTER TABLE `office_locations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `otp_requests`
--
ALTER TABLE `otp_requests`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `password_resets`
--
ALTER TABLE `password_resets`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `payment_settings`
--
ALTER TABLE `payment_settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `payment_webhooks`
--
ALTER TABLE `payment_webhooks`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=178;

--
-- AUTO_INCREMENT for table `popups`
--
ALTER TABLE `popups`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `quizzes`
--
ALTER TABLE `quizzes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `quiz_answers`
--
ALTER TABLE `quiz_answers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `quiz_attempts`
--
ALTER TABLE `quiz_attempts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `quiz_options`
--
ALTER TABLE `quiz_options`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `quiz_questions`
--
ALTER TABLE `quiz_questions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `rate_limits`
--
ALTER TABLE `rate_limits`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=504;

--
-- AUTO_INCREMENT for table `refunds`
--
ALTER TABLE `refunds`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `remember_tokens`
--
ALTER TABLE `remember_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `reviews`
--
ALTER TABLE `reviews`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `role_permissions`
--
ALTER TABLE `role_permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1045;

--
-- AUTO_INCREMENT for table `scheduler_logs`
--
ALTER TABLE `scheduler_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `schema_migrations`
--
ALTER TABLE `schema_migrations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `security_logs`
--
ALTER TABLE `security_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `seo_settings`
--
ALTER TABLE `seo_settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sms_logs`
--
ALTER TABLE `sms_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `social_media_links`
--
ALTER TABLE `social_media_links`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `storage_providers`
--
ALTER TABLE `storage_providers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `streaming_sessions`
--
ALTER TABLE `streaming_sessions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `student_device_settings`
--
ALTER TABLE `student_device_settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `student_personal_notes`
--
ALTER TABLE `student_personal_notes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `subcategories`
--
ALTER TABLE `subcategories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `subscription_logs`
--
ALTER TABLE `subscription_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `subscription_plans`
--
ALTER TABLE `subscription_plans`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `subscription_plan_courses`
--
ALTER TABLE `subscription_plan_courses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `subscription_transactions`
--
ALTER TABLE `subscription_transactions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `support_tickets`
--
ALTER TABLE `support_tickets`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `system_settings`
--
ALTER TABLE `system_settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `testimonials`
--
ALTER TABLE `testimonials`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ticket_replies`
--
ALTER TABLE `ticket_replies`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `upload_batches`
--
ALTER TABLE `upload_batches`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `upload_chunks`
--
ALTER TABLE `upload_chunks`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=146;

--
-- AUTO_INCREMENT for table `upload_sessions`
--
ALTER TABLE `upload_sessions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `user_devices`
--
ALTER TABLE `user_devices`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `user_permissions`
--
ALTER TABLE `user_permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_profiles`
--
ALTER TABLE `user_profiles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `user_roles`
--
ALTER TABLE `user_roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `user_sessions`
--
ALTER TABLE `user_sessions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=54;

--
-- AUTO_INCREMENT for table `user_subscriptions`
--
ALTER TABLE `user_subscriptions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `video_access_logs`
--
ALTER TABLE `video_access_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `video_captions`
--
ALTER TABLE `video_captions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `video_files`
--
ALTER TABLE `video_files`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `video_processing_jobs`
--
ALTER TABLE `video_processing_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `video_processing_logs`
--
ALTER TABLE `video_processing_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `video_qualities`
--
ALTER TABLE `video_qualities`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `video_watch_logs`
--
ALTER TABLE `video_watch_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `website_banners`
--
ALTER TABLE `website_banners`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `website_branding`
--
ALTER TABLE `website_branding`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `website_contacts`
--
ALTER TABLE `website_contacts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `website_pages`
--
ALTER TABLE `website_pages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `website_settings`
--
ALTER TABLE `website_settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `wishlists`
--
ALTER TABLE `wishlists`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `about_sections`
--
ALTER TABLE `about_sections`
  ADD CONSTRAINT `about_sections_ibfk_1` FOREIGN KEY (`media_id`) REFERENCES `media_library` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `about_sections_ibfk_2` FOREIGN KEY (`video_id`) REFERENCES `media_library` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `about_team`
--
ALTER TABLE `about_team`
  ADD CONSTRAINT `about_team_ibfk_1` FOREIGN KEY (`media_id`) REFERENCES `media_library` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD CONSTRAINT `activity_logs_ibfk_1` FOREIGN KEY (`actor_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `announcements`
--
ALTER TABLE `announcements`
  ADD CONSTRAINT `announcements_ibfk_1` FOREIGN KEY (`media_id`) REFERENCES `media_library` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `assignments`
--
ALTER TABLE `assignments`
  ADD CONSTRAINT `assignments_ibfk_1` FOREIGN KEY (`lecture_id`) REFERENCES `course_lectures` (`id`);

--
-- Constraints for table `assignment_submissions`
--
ALTER TABLE `assignment_submissions`
  ADD CONSTRAINT `assignment_submissions_ibfk_1` FOREIGN KEY (`assignment_id`) REFERENCES `assignments` (`id`),
  ADD CONSTRAINT `assignment_submissions_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `assignment_submissions_ibfk_3` FOREIGN KEY (`media_id`) REFERENCES `media_library` (`id`),
  ADD CONSTRAINT `assignment_submissions_ibfk_4` FOREIGN KEY (`graded_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `backup_logs`
--
ALTER TABLE `backup_logs`
  ADD CONSTRAINT `backup_logs_ibfk_1` FOREIGN KEY (`actor_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `blocked_devices`
--
ALTER TABLE `blocked_devices`
  ADD CONSTRAINT `blocked_devices_ibfk_1` FOREIGN KEY (`device_id`) REFERENCES `user_devices` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `blocked_ips`
--
ALTER TABLE `blocked_ips`
  ADD CONSTRAINT `blocked_ips_ibfk_1` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `cart_items`
--
ALTER TABLE `cart_items`
  ADD CONSTRAINT `cart_items_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `cart_items_ibfk_2` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`);

--
-- Constraints for table `content_revisions`
--
ALTER TABLE `content_revisions`
  ADD CONSTRAINT `content_revisions_ibfk_1` FOREIGN KEY (`actor_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `coupon_targets`
--
ALTER TABLE `coupon_targets`
  ADD CONSTRAINT `coupon_targets_ibfk_1` FOREIGN KEY (`promotion_id`) REFERENCES `coupons` (`id`),
  ADD CONSTRAINT `coupon_targets_ibfk_2` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`),
  ADD CONSTRAINT `coupon_targets_ibfk_3` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`),
  ADD CONSTRAINT `coupon_targets_ibfk_4` FOREIGN KEY (`plan_id`) REFERENCES `subscription_plans` (`id`);

--
-- Constraints for table `coupon_usage`
--
ALTER TABLE `coupon_usage`
  ADD CONSTRAINT `coupon_usage_ibfk_1` FOREIGN KEY (`promotion_id`) REFERENCES `coupons` (`id`),
  ADD CONSTRAINT `coupon_usage_ibfk_2` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`),
  ADD CONSTRAINT `coupon_usage_ibfk_3` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `courses`
--
ALTER TABLE `courses`
  ADD CONSTRAINT `courses_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`),
  ADD CONSTRAINT `courses_ibfk_2` FOREIGN KEY (`subcategory_id`) REFERENCES `subcategories` (`id`),
  ADD CONSTRAINT `courses_ibfk_3` FOREIGN KEY (`thumbnail_id`) REFERENCES `media_library` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_course_subcategory_category` FOREIGN KEY (`subcategory_id`,`category_id`) REFERENCES `subcategories` (`id`, `category_id`);

--
-- Constraints for table `course_device_settings`
--
ALTER TABLE `course_device_settings`
  ADD CONSTRAINT `course_device_settings_ibfk_1` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`);

--
-- Constraints for table `course_instructors`
--
ALTER TABLE `course_instructors`
  ADD CONSTRAINT `course_instructors_ibfk_1` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `course_instructors_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `course_lectures`
--
ALTER TABLE `course_lectures`
  ADD CONSTRAINT `course_lectures_ibfk_1` FOREIGN KEY (`module_id`) REFERENCES `course_modules` (`id`);

--
-- Constraints for table `course_modules`
--
ALTER TABLE `course_modules`
  ADD CONSTRAINT `course_modules_ibfk_1` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`);

--
-- Constraints for table `course_progress`
--
ALTER TABLE `course_progress`
  ADD CONSTRAINT `course_progress_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `course_progress_ibfk_2` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`),
  ADD CONSTRAINT `course_progress_ibfk_3` FOREIGN KEY (`last_lecture_id`) REFERENCES `course_lectures` (`id`);

--
-- Constraints for table `device_activity_logs`
--
ALTER TABLE `device_activity_logs`
  ADD CONSTRAINT `device_activity_logs_ibfk_1` FOREIGN KEY (`actor_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `email_logs`
--
ALTER TABLE `email_logs`
  ADD CONSTRAINT `email_logs_ibfk_1` FOREIGN KEY (`actor_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `enrollments`
--
ALTER TABLE `enrollments`
  ADD CONSTRAINT `enrollments_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `enrollments_ibfk_2` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`),
  ADD CONSTRAINT `enrollments_ibfk_3` FOREIGN KEY (`order_item_id`) REFERENCES `order_items` (`id`),
  ADD CONSTRAINT `enrollments_ibfk_4` FOREIGN KEY (`subscription_id`) REFERENCES `user_subscriptions` (`id`);

--
-- Constraints for table `enrollment_logs`
--
ALTER TABLE `enrollment_logs`
  ADD CONSTRAINT `enrollment_logs_ibfk_1` FOREIGN KEY (`enrollment_id`) REFERENCES `enrollments` (`id`),
  ADD CONSTRAINT `enrollment_logs_ibfk_2` FOREIGN KEY (`actor_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `error_logs`
--
ALTER TABLE `error_logs`
  ADD CONSTRAINT `error_logs_ibfk_1` FOREIGN KEY (`actor_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `events`
--
ALTER TABLE `events`
  ADD CONSTRAINT `events_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `event_categories` (`id`);

--
-- Constraints for table `event_images`
--
ALTER TABLE `event_images`
  ADD CONSTRAINT `event_images_ibfk_1` FOREIGN KEY (`event_id`) REFERENCES `events` (`id`),
  ADD CONSTRAINT `event_images_ibfk_2` FOREIGN KEY (`media_id`) REFERENCES `media_library` (`id`);

--
-- Constraints for table `event_registrations`
--
ALTER TABLE `event_registrations`
  ADD CONSTRAINT `event_registrations_ibfk_1` FOREIGN KEY (`event_id`) REFERENCES `events` (`id`),
  ADD CONSTRAINT `event_registrations_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `event_registrations_ibfk_3` FOREIGN KEY (`payment_id`) REFERENCES `payments` (`id`);

--
-- Constraints for table `faqs`
--
ALTER TABLE `faqs`
  ADD CONSTRAINT `faqs_ibfk_1` FOREIGN KEY (`media_id`) REFERENCES `media_library` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `footer_sections`
--
ALTER TABLE `footer_sections`
  ADD CONSTRAINT `footer_sections_ibfk_1` FOREIGN KEY (`media_id`) REFERENCES `media_library` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `homepage_sections`
--
ALTER TABLE `homepage_sections`
  ADD CONSTRAINT `homepage_sections_ibfk_1` FOREIGN KEY (`media_id`) REFERENCES `media_library` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `invoices`
--
ALTER TABLE `invoices`
  ADD CONSTRAINT `invoices_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`);

--
-- Constraints for table `learning_materials`
--
ALTER TABLE `learning_materials`
  ADD CONSTRAINT `learning_materials_ibfk_1` FOREIGN KEY (`lecture_id`) REFERENCES `course_lectures` (`id`),
  ADD CONSTRAINT `learning_materials_ibfk_2` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `lecture_progress`
--
ALTER TABLE `lecture_progress`
  ADD CONSTRAINT `lecture_progress_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `lecture_progress_ibfk_2` FOREIGN KEY (`lecture_id`) REFERENCES `course_lectures` (`id`);

--
-- Constraints for table `lecture_resources`
--
ALTER TABLE `lecture_resources`
  ADD CONSTRAINT `lecture_resources_ibfk_1` FOREIGN KEY (`lecture_id`) REFERENCES `course_lectures` (`id`),
  ADD CONSTRAINT `lecture_resources_ibfk_2` FOREIGN KEY (`media_id`) REFERENCES `media_library` (`id`);

--
-- Constraints for table `lecture_videos`
--
ALTER TABLE `lecture_videos`
  ADD CONSTRAINT `lecture_videos_ibfk_1` FOREIGN KEY (`lecture_id`) REFERENCES `course_lectures` (`id`),
  ADD CONSTRAINT `lecture_videos_ibfk_2` FOREIGN KEY (`video_id`) REFERENCES `video_files` (`id`);

--
-- Constraints for table `login_logs`
--
ALTER TABLE `login_logs`
  ADD CONSTRAINT `login_logs_ibfk_1` FOREIGN KEY (`actor_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `media_library`
--
ALTER TABLE `media_library`
  ADD CONSTRAINT `media_library_ibfk_1` FOREIGN KEY (`provider_id`) REFERENCES `storage_providers` (`id`),
  ADD CONSTRAINT `media_library_ibfk_2` FOREIGN KEY (`uploaded_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `mfa_factors`
--
ALTER TABLE `mfa_factors`
  ADD CONSTRAINT `mfa_factors_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `mfa_recovery_codes`
--
ALTER TABLE `mfa_recovery_codes`
  ADD CONSTRAINT `mfa_recovery_codes_ibfk_1` FOREIGN KEY (`factor_id`) REFERENCES `mfa_factors` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `navigation_items`
--
ALTER TABLE `navigation_items`
  ADD CONSTRAINT `navigation_items_ibfk_1` FOREIGN KEY (`menu_id`) REFERENCES `navigation_menus` (`id`),
  ADD CONSTRAINT `navigation_items_ibfk_2` FOREIGN KEY (`parent_id`) REFERENCES `navigation_items` (`id`);

--
-- Constraints for table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `notifications_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `offers`
--
ALTER TABLE `offers`
  ADD CONSTRAINT `offers_ibfk_1` FOREIGN KEY (`banner_id`) REFERENCES `media_library` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `offer_activity_logs`
--
ALTER TABLE `offer_activity_logs`
  ADD CONSTRAINT `offer_activity_logs_ibfk_1` FOREIGN KEY (`offer_id`) REFERENCES `offers` (`id`),
  ADD CONSTRAINT `offer_activity_logs_ibfk_2` FOREIGN KEY (`actor_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `offer_targets`
--
ALTER TABLE `offer_targets`
  ADD CONSTRAINT `offer_targets_ibfk_1` FOREIGN KEY (`promotion_id`) REFERENCES `offers` (`id`),
  ADD CONSTRAINT `offer_targets_ibfk_2` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`),
  ADD CONSTRAINT `offer_targets_ibfk_3` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`),
  ADD CONSTRAINT `offer_targets_ibfk_4` FOREIGN KEY (`plan_id`) REFERENCES `subscription_plans` (`id`);

--
-- Constraints for table `offer_usage`
--
ALTER TABLE `offer_usage`
  ADD CONSTRAINT `offer_usage_ibfk_1` FOREIGN KEY (`promotion_id`) REFERENCES `offers` (`id`),
  ADD CONSTRAINT `offer_usage_ibfk_2` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`),
  ADD CONSTRAINT `offer_usage_ibfk_3` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`),
  ADD CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`),
  ADD CONSTRAINT `order_items_ibfk_3` FOREIGN KEY (`plan_id`) REFERENCES `subscription_plans` (`id`);

--
-- Constraints for table `otp_requests`
--
ALTER TABLE `otp_requests`
  ADD CONSTRAINT `otp_requests_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD CONSTRAINT `password_resets_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`);

--
-- Constraints for table `payment_webhooks`
--
ALTER TABLE `payment_webhooks`
  ADD CONSTRAINT `payment_webhooks_ibfk_1` FOREIGN KEY (`payment_id`) REFERENCES `payments` (`id`);

--
-- Constraints for table `popups`
--
ALTER TABLE `popups`
  ADD CONSTRAINT `popups_ibfk_1` FOREIGN KEY (`media_id`) REFERENCES `media_library` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `quizzes`
--
ALTER TABLE `quizzes`
  ADD CONSTRAINT `quizzes_ibfk_1` FOREIGN KEY (`lecture_id`) REFERENCES `course_lectures` (`id`);

--
-- Constraints for table `quiz_answers`
--
ALTER TABLE `quiz_answers`
  ADD CONSTRAINT `quiz_answers_ibfk_1` FOREIGN KEY (`attempt_id`) REFERENCES `quiz_attempts` (`id`),
  ADD CONSTRAINT `quiz_answers_ibfk_2` FOREIGN KEY (`option_id`) REFERENCES `quiz_options` (`id`);

--
-- Constraints for table `quiz_attempts`
--
ALTER TABLE `quiz_attempts`
  ADD CONSTRAINT `quiz_attempts_ibfk_1` FOREIGN KEY (`quiz_id`) REFERENCES `quizzes` (`id`),
  ADD CONSTRAINT `quiz_attempts_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `quiz_options`
--
ALTER TABLE `quiz_options`
  ADD CONSTRAINT `quiz_options_ibfk_1` FOREIGN KEY (`question_id`) REFERENCES `quiz_questions` (`id`);

--
-- Constraints for table `quiz_questions`
--
ALTER TABLE `quiz_questions`
  ADD CONSTRAINT `quiz_questions_ibfk_1` FOREIGN KEY (`quiz_id`) REFERENCES `quizzes` (`id`);

--
-- Constraints for table `refunds`
--
ALTER TABLE `refunds`
  ADD CONSTRAINT `refunds_ibfk_1` FOREIGN KEY (`payment_id`) REFERENCES `payments` (`id`),
  ADD CONSTRAINT `refunds_ibfk_2` FOREIGN KEY (`requested_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `remember_tokens`
--
ALTER TABLE `remember_tokens`
  ADD CONSTRAINT `remember_tokens_ibfk_1` FOREIGN KEY (`session_id`) REFERENCES `user_sessions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `reviews`
--
ALTER TABLE `reviews`
  ADD CONSTRAINT `reviews_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `reviews_ibfk_2` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`);

--
-- Constraints for table `role_permissions`
--
ALTER TABLE `role_permissions`
  ADD CONSTRAINT `role_permissions_ibfk_1` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_permissions_ibfk_2` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `scheduler_logs`
--
ALTER TABLE `scheduler_logs`
  ADD CONSTRAINT `scheduler_logs_ibfk_1` FOREIGN KEY (`actor_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `security_logs`
--
ALTER TABLE `security_logs`
  ADD CONSTRAINT `security_logs_ibfk_1` FOREIGN KEY (`actor_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `sms_logs`
--
ALTER TABLE `sms_logs`
  ADD CONSTRAINT `sms_logs_ibfk_1` FOREIGN KEY (`actor_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `streaming_sessions`
--
ALTER TABLE `streaming_sessions`
  ADD CONSTRAINT `streaming_sessions_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `streaming_sessions_ibfk_2` FOREIGN KEY (`device_id`) REFERENCES `user_devices` (`id`),
  ADD CONSTRAINT `streaming_sessions_ibfk_3` FOREIGN KEY (`lecture_video_id`) REFERENCES `lecture_videos` (`id`);

--
-- Constraints for table `student_device_settings`
--
ALTER TABLE `student_device_settings`
  ADD CONSTRAINT `student_device_settings_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `student_personal_notes`
--
ALTER TABLE `student_personal_notes`
  ADD CONSTRAINT `student_personal_notes_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `student_personal_notes_ibfk_2` FOREIGN KEY (`part_id`) REFERENCES `lecture_videos` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `subcategories`
--
ALTER TABLE `subcategories`
  ADD CONSTRAINT `subcategories_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`);

--
-- Constraints for table `subscription_logs`
--
ALTER TABLE `subscription_logs`
  ADD CONSTRAINT `subscription_logs_ibfk_1` FOREIGN KEY (`subscription_id`) REFERENCES `user_subscriptions` (`id`);

--
-- Constraints for table `subscription_plan_courses`
--
ALTER TABLE `subscription_plan_courses`
  ADD CONSTRAINT `subscription_plan_courses_ibfk_1` FOREIGN KEY (`plan_id`) REFERENCES `subscription_plans` (`id`),
  ADD CONSTRAINT `subscription_plan_courses_ibfk_2` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`);

--
-- Constraints for table `subscription_transactions`
--
ALTER TABLE `subscription_transactions`
  ADD CONSTRAINT `subscription_transactions_ibfk_1` FOREIGN KEY (`subscription_id`) REFERENCES `user_subscriptions` (`id`),
  ADD CONSTRAINT `subscription_transactions_ibfk_2` FOREIGN KEY (`payment_id`) REFERENCES `payments` (`id`);

--
-- Constraints for table `support_tickets`
--
ALTER TABLE `support_tickets`
  ADD CONSTRAINT `support_tickets_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `support_tickets_ibfk_2` FOREIGN KEY (`assigned_to`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `testimonials`
--
ALTER TABLE `testimonials`
  ADD CONSTRAINT `testimonials_ibfk_1` FOREIGN KEY (`media_id`) REFERENCES `media_library` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `ticket_replies`
--
ALTER TABLE `ticket_replies`
  ADD CONSTRAINT `ticket_replies_ibfk_1` FOREIGN KEY (`ticket_id`) REFERENCES `support_tickets` (`id`),
  ADD CONSTRAINT `ticket_replies_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `upload_batches`
--
ALTER TABLE `upload_batches`
  ADD CONSTRAINT `upload_batches_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `upload_batches_ibfk_2` FOREIGN KEY (`module_id`) REFERENCES `course_modules` (`id`);

--
-- Constraints for table `upload_chunks`
--
ALTER TABLE `upload_chunks`
  ADD CONSTRAINT `upload_chunks_ibfk_1` FOREIGN KEY (`upload_id`) REFERENCES `upload_sessions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `upload_sessions`
--
ALTER TABLE `upload_sessions`
  ADD CONSTRAINT `upload_sessions_ibfk_1` FOREIGN KEY (`batch_id`) REFERENCES `upload_batches` (`id`),
  ADD CONSTRAINT `upload_sessions_ibfk_2` FOREIGN KEY (`lecture_id`) REFERENCES `course_lectures` (`id`),
  ADD CONSTRAINT `upload_sessions_ibfk_3` FOREIGN KEY (`provider_id`) REFERENCES `storage_providers` (`id`),
  ADD CONSTRAINT `upload_sessions_ibfk_4` FOREIGN KEY (`video_id`) REFERENCES `video_files` (`id`);

--
-- Constraints for table `user_devices`
--
ALTER TABLE `user_devices`
  ADD CONSTRAINT `user_devices_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `user_permissions`
--
ALTER TABLE `user_permissions`
  ADD CONSTRAINT `user_permissions_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `user_permissions_ibfk_2` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `user_profiles`
--
ALTER TABLE `user_profiles`
  ADD CONSTRAINT `user_profiles_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `user_roles`
--
ALTER TABLE `user_roles`
  ADD CONSTRAINT `user_roles_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `user_roles_ibfk_2` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`),
  ADD CONSTRAINT `user_roles_ibfk_3` FOREIGN KEY (`assigned_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `user_sessions`
--
ALTER TABLE `user_sessions`
  ADD CONSTRAINT `user_sessions_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `user_sessions_ibfk_2` FOREIGN KEY (`device_id`) REFERENCES `user_devices` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `user_subscriptions`
--
ALTER TABLE `user_subscriptions`
  ADD CONSTRAINT `user_subscriptions_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `user_subscriptions_ibfk_2` FOREIGN KEY (`plan_id`) REFERENCES `subscription_plans` (`id`),
  ADD CONSTRAINT `user_subscriptions_ibfk_3` FOREIGN KEY (`order_item_id`) REFERENCES `order_items` (`id`);

--
-- Constraints for table `video_access_logs`
--
ALTER TABLE `video_access_logs`
  ADD CONSTRAINT `video_access_logs_ibfk_1` FOREIGN KEY (`stream_id`) REFERENCES `streaming_sessions` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `video_access_logs_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `video_access_logs_ibfk_3` FOREIGN KEY (`video_id`) REFERENCES `video_files` (`id`);

--
-- Constraints for table `video_captions`
--
ALTER TABLE `video_captions`
  ADD CONSTRAINT `video_captions_ibfk_1` FOREIGN KEY (`video_id`) REFERENCES `video_files` (`id`),
  ADD CONSTRAINT `video_captions_ibfk_2` FOREIGN KEY (`media_id`) REFERENCES `media_library` (`id`);

--
-- Constraints for table `video_files`
--
ALTER TABLE `video_files`
  ADD CONSTRAINT `video_files_ibfk_1` FOREIGN KEY (`provider_id`) REFERENCES `storage_providers` (`id`),
  ADD CONSTRAINT `video_files_ibfk_2` FOREIGN KEY (`thumbnail_id`) REFERENCES `media_library` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `video_files_ibfk_3` FOREIGN KEY (`uploaded_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `video_part_progress`
--
ALTER TABLE `video_part_progress`
  ADD CONSTRAINT `video_part_progress_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `video_part_progress_ibfk_2` FOREIGN KEY (`part_id`) REFERENCES `lecture_videos` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `video_processing_jobs`
--
ALTER TABLE `video_processing_jobs`
  ADD CONSTRAINT `video_processing_jobs_ibfk_1` FOREIGN KEY (`video_id`) REFERENCES `video_files` (`id`);

--
-- Constraints for table `video_processing_logs`
--
ALTER TABLE `video_processing_logs`
  ADD CONSTRAINT `video_processing_logs_ibfk_1` FOREIGN KEY (`job_id`) REFERENCES `video_processing_jobs` (`id`);

--
-- Constraints for table `video_qualities`
--
ALTER TABLE `video_qualities`
  ADD CONSTRAINT `video_qualities_ibfk_1` FOREIGN KEY (`video_id`) REFERENCES `video_files` (`id`),
  ADD CONSTRAINT `video_qualities_ibfk_2` FOREIGN KEY (`provider_id`) REFERENCES `storage_providers` (`id`);

--
-- Constraints for table `video_watch_logs`
--
ALTER TABLE `video_watch_logs`
  ADD CONSTRAINT `video_watch_logs_ibfk_1` FOREIGN KEY (`stream_id`) REFERENCES `streaming_sessions` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `video_watch_logs_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `video_watch_logs_ibfk_3` FOREIGN KEY (`video_id`) REFERENCES `video_files` (`id`);

--
-- Constraints for table `website_banners`
--
ALTER TABLE `website_banners`
  ADD CONSTRAINT `website_banners_ibfk_1` FOREIGN KEY (`media_id`) REFERENCES `media_library` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `website_branding`
--
ALTER TABLE `website_branding`
  ADD CONSTRAINT `website_branding_ibfk_1` FOREIGN KEY (`media_id`) REFERENCES `media_library` (`id`);

--
-- Constraints for table `website_pages`
--
ALTER TABLE `website_pages`
  ADD CONSTRAINT `website_pages_ibfk_1` FOREIGN KEY (`media_id`) REFERENCES `media_library` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `wishlists`
--
ALTER TABLE `wishlists`
  ADD CONSTRAINT `wishlists_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `wishlists_ibfk_2` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
