-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 14, 2026 at 05:30 PM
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
(163, 1, 'recycle_restore', 'info', 'video_files', 1, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-12 12:13:51.557753', '2026-12-12 12:13:51.557753'),
(164, 1, 'owner_theme', 'info', 'user', 1, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-12 12:22:43.155694', '2026-12-12 12:22:43.155694'),
(165, 1, 'owner_theme', 'info', 'user', 1, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-12 12:22:43.706974', '2026-12-12 12:22:43.706974'),
(166, 1, 'owner_theme', 'info', 'user', 1, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-12 12:22:52.695651', '2026-12-12 12:22:52.695651'),
(167, 1, 'owner_theme', 'info', 'user', 1, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-12 12:22:53.164566', '2026-12-12 12:22:53.164566'),
(168, 1, 'video_delete', 'info', 'video', 1, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-12 12:24:10.362841', '2026-12-12 12:24:10.362841'),
(169, 1, 'recycle_restore', 'info', 'video_files', 1, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-12 12:35:58.677011', '2026-12-12 12:35:58.677011'),
(170, 1, 'owner_theme', 'info', 'user', 1, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-12 12:36:17.036186', '2026-12-12 12:36:17.036186'),
(171, 1, 'owner_theme', 'info', 'user', 1, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-12 12:36:17.503390', '2026-12-12 12:36:17.503390'),
(172, 1, 'owner_theme', 'info', 'user', 1, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-12 12:38:54.636992', '2026-12-12 12:38:54.636992'),
(173, 1, 'owner_theme', 'info', 'user', 1, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-12 12:38:59.903642', '2026-12-12 12:38:59.903642'),
(174, 1, 'owner_theme', 'info', 'user', 1, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-12 12:39:00.325976', '2026-12-12 12:39:00.325976'),
(175, 1, 'owner_theme', 'info', 'user', 1, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-12 12:39:02.641999', '2026-12-12 12:39:02.641999'),
(176, 1, 'owner_theme', 'info', 'user', 1, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-12 12:39:03.340532', '2026-12-12 12:39:03.340532'),
(177, 1, 'owner_theme', 'info', 'user', 1, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-14 05:34:06.179387', '2026-12-14 05:34:06.179387'),
(178, 3, 'video_publish', 'info', 'video', 8, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/159.0.0.0 Safari\\/537.36 Edg\\/159.0.0.0\",\"method\":\"POST\"}', '2026-12-14 05:36:05.880738', '2026-12-14 05:36:05.880738'),
(179, 3, 'video_metadata', 'info', 'video', 10, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/159.0.0.0 Safari\\/537.36 Edg\\/159.0.0.0\",\"method\":\"POST\"}', '2026-12-14 05:36:30.757314', '2026-12-14 05:36:30.757314'),
(180, 1, 'owner_role_grants', 'info', 'role', 2, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-14 05:49:13.634759', '2026-12-14 05:49:13.634759'),
(181, 3, 'video_delete', 'info', 'video', 1, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/159.0.0.0 Safari\\/537.36 Edg\\/159.0.0.0\",\"method\":\"POST\"}', '2026-12-14 06:15:31.419584', '2026-12-14 06:15:31.419584'),
(182, 3, 'video_delete', 'info', 'video', 3, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/159.0.0.0 Safari\\/537.36 Edg\\/159.0.0.0\",\"method\":\"POST\"}', '2026-12-14 06:15:36.514654', '2026-12-14 06:15:36.514654'),
(183, 3, 'video_delete', 'info', 'video', 10, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/159.0.0.0 Safari\\/537.36 Edg\\/159.0.0.0\",\"method\":\"POST\"}', '2026-12-14 06:15:41.611213', '2026-12-14 06:15:41.611213'),
(184, 3, 'video_delete', 'info', 'video', 9, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/159.0.0.0 Safari\\/537.36 Edg\\/159.0.0.0\",\"method\":\"POST\"}', '2026-12-14 06:15:47.358700', '2026-12-14 06:15:47.358700'),
(185, 3, 'video_delete', 'info', 'video', 8, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/159.0.0.0 Safari\\/537.36 Edg\\/159.0.0.0\",\"method\":\"POST\"}', '2026-12-14 06:16:00.020472', '2026-12-14 06:16:00.020472'),
(186, 3, 'video_delete', 'info', 'video', 5, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/159.0.0.0 Safari\\/537.36 Edg\\/159.0.0.0\",\"method\":\"POST\"}', '2026-12-14 06:16:06.884027', '2026-12-14 06:16:06.884027'),
(187, 3, 'video_delete', 'info', 'video', 4, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/159.0.0.0 Safari\\/537.36 Edg\\/159.0.0.0\",\"method\":\"POST\"}', '2026-12-14 06:16:11.621257', '2026-12-14 06:16:11.621257'),
(188, 3, 'recycle_restore', 'info', 'video_files', 1, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/159.0.0.0 Safari\\/537.36 Edg\\/159.0.0.0\",\"method\":\"POST\"}', '2026-12-14 06:17:10.406979', '2026-12-14 06:17:10.406979'),
(189, 3, 'recycle_restore', 'info', 'video_files', 4, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/159.0.0.0 Safari\\/537.36 Edg\\/159.0.0.0\",\"method\":\"POST\"}', '2026-12-14 06:17:29.419723', '2026-12-14 06:17:29.419723'),
(190, 3, 'recycle_restore', 'info', 'video_files', 5, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/159.0.0.0 Safari\\/537.36 Edg\\/159.0.0.0\",\"method\":\"POST\"}', '2026-12-14 06:17:30.406863', '2026-12-14 06:17:30.406863'),
(191, 3, 'recycle_restore', 'info', 'video_files', 8, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/159.0.0.0 Safari\\/537.36 Edg\\/159.0.0.0\",\"method\":\"POST\"}', '2026-12-14 06:17:30.982952', '2026-12-14 06:17:30.982952'),
(192, 3, 'recycle_restore', 'info', 'video_files', 9, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/159.0.0.0 Safari\\/537.36 Edg\\/159.0.0.0\",\"method\":\"POST\"}', '2026-12-14 06:17:31.531488', '2026-12-14 06:17:31.531488'),
(193, 3, 'recycle_restore', 'info', 'video_files', 10, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/159.0.0.0 Safari\\/537.36 Edg\\/159.0.0.0\",\"method\":\"POST\"}', '2026-12-14 06:17:32.116995', '2026-12-14 06:17:32.116995'),
(194, 3, 'recycle_restore', 'info', 'video_files', 3, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/159.0.0.0 Safari\\/537.36 Edg\\/159.0.0.0\",\"method\":\"POST\"}', '2026-12-14 06:17:33.062642', '2026-12-14 06:17:33.062642'),
(195, 3, 'video_delete', 'info', 'video', 9, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/159.0.0.0 Safari\\/537.36 Edg\\/159.0.0.0\",\"method\":\"POST\"}', '2026-12-14 06:18:05.050293', '2026-12-14 06:18:05.050293'),
(196, 3, 'video_download', 'info', 'video', 10, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/159.0.0.0 Safari\\/537.36 Edg\\/159.0.0.0\",\"method\":\"GET\"}', '2026-12-14 06:18:08.132105', '2026-12-14 06:18:08.132105'),
(197, 3, 'video_delete', 'info', 'video', 10, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/159.0.0.0 Safari\\/537.36 Edg\\/159.0.0.0\",\"method\":\"POST\"}', '2026-12-14 06:18:21.978382', '2026-12-14 06:18:21.978382'),
(198, 3, 'video_delete', 'info', 'video', 8, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/159.0.0.0 Safari\\/537.36 Edg\\/159.0.0.0\",\"method\":\"POST\"}', '2026-12-14 06:18:27.041353', '2026-12-14 06:18:27.041353'),
(199, 3, 'video_delete', 'info', 'video', 5, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/159.0.0.0 Safari\\/537.36 Edg\\/159.0.0.0\",\"method\":\"POST\"}', '2026-12-14 06:18:33.080730', '2026-12-14 06:18:33.080730'),
(200, 3, 'video_delete', 'info', 'video', 4, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/159.0.0.0 Safari\\/537.36 Edg\\/159.0.0.0\",\"method\":\"POST\"}', '2026-12-14 06:18:38.839820', '2026-12-14 06:18:38.839820'),
(201, 3, 'video_delete', 'info', 'video', 3, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/159.0.0.0 Safari\\/537.36 Edg\\/159.0.0.0\",\"method\":\"POST\"}', '2026-12-14 06:18:42.729020', '2026-12-14 06:18:42.729020'),
(202, 3, 'video_delete', 'info', 'video', 1, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/159.0.0.0 Safari\\/537.36 Edg\\/159.0.0.0\",\"method\":\"POST\"}', '2026-12-14 06:18:46.605034', '2026-12-14 06:18:46.605034'),
(203, 3, 'recycle_purge', 'info', 'video_files', 1, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/159.0.0.0 Safari\\/537.36 Edg\\/159.0.0.0\",\"method\":\"POST\"}', '2026-12-14 06:20:56.054240', '2026-12-14 06:20:56.054240'),
(204, 3, 'recycle_purge', 'info', 'video_files', 3, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/159.0.0.0 Safari\\/537.36 Edg\\/159.0.0.0\",\"method\":\"POST\"}', '2026-12-14 06:20:59.757490', '2026-12-14 06:20:59.757490'),
(205, 3, 'recycle_purge', 'info', 'video_files', 4, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/159.0.0.0 Safari\\/537.36 Edg\\/159.0.0.0\",\"method\":\"POST\"}', '2026-12-14 06:21:02.540824', '2026-12-14 06:21:02.540824'),
(206, 3, 'recycle_purge', 'info', 'video_files', 5, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/159.0.0.0 Safari\\/537.36 Edg\\/159.0.0.0\",\"method\":\"POST\"}', '2026-12-14 06:21:05.844160', '2026-12-14 06:21:05.844160'),
(207, 3, 'recycle_purge', 'info', 'video_files', 8, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/159.0.0.0 Safari\\/537.36 Edg\\/159.0.0.0\",\"method\":\"POST\"}', '2026-12-14 06:21:09.048736', '2026-12-14 06:21:09.048736'),
(208, 3, 'recycle_purge', 'info', 'video_files', 10, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/159.0.0.0 Safari\\/537.36 Edg\\/159.0.0.0\",\"method\":\"POST\"}', '2026-12-14 06:21:12.244856', '2026-12-14 06:21:12.244856'),
(209, 3, 'recycle_purge', 'info', 'video_files', 9, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/159.0.0.0 Safari\\/537.36 Edg\\/159.0.0.0\",\"method\":\"POST\"}', '2026-12-14 06:21:15.701810', '2026-12-14 06:21:15.701810'),
(210, 3, 'video_publish', 'info', 'video', 11, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/159.0.0.0 Safari\\/537.36 Edg\\/159.0.0.0\",\"method\":\"POST\"}', '2026-12-14 06:23:03.042168', '2026-12-14 06:23:03.042168'),
(211, 3, 'video_metadata', 'info', 'video', 11, 0x7f000001, '{\"old_part\":5,\"new_part\":1,\"swap_video\":null,\"old_title\":null,\"new_title\":\"intro\"}', '2026-12-14 06:23:17.578882', '2026-12-14 06:23:17.578882'),
(212, 3, 'video_publish', 'info', 'video', 12, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/159.0.0.0 Safari\\/537.36 Edg\\/159.0.0.0\",\"method\":\"POST\"}', '2026-12-14 07:53:38.879849', '2026-12-14 07:53:38.879849'),
(213, 3, 'crm_create', 'info', 'course_lectures', 5, 0x7f000001, NULL, '2026-12-14 08:03:45.523990', '2026-12-14 08:03:45.523990'),
(214, 3, 'crm_update', 'info', 'course_lectures', 5, 0x7f000001, NULL, '2026-12-14 08:03:53.293869', '2026-12-14 08:03:53.293869'),
(215, 3, 'video_publish', 'info', 'video', 13, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/159.0.0.0 Safari\\/537.36 Edg\\/159.0.0.0\",\"method\":\"POST\"}', '2026-12-14 08:45:09.037537', '2026-12-14 08:45:09.037537'),
(216, 3, 'crm_create', 'info', 'course_lectures', 6, 0x7f000001, NULL, '2026-12-14 09:14:08.568512', '2026-12-14 09:14:08.568512'),
(217, 3, 'crm_update', 'info', 'course_lectures', 6, 0x7f000001, NULL, '2026-12-14 09:14:15.600056', '2026-12-14 09:14:15.600056'),
(218, 3, 'video_publish', 'info', 'video', 14, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/159.0.0.0 Safari\\/537.36 Edg\\/159.0.0.0\",\"method\":\"POST\"}', '2026-12-14 09:15:57.470677', '2026-12-14 09:15:57.470677');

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
(4, 1, 'Basicin intro', 'sgfe ry', 2, 1, 'published', '2026-12-12 08:13:50.101569', '2026-12-12 08:13:50.101569'),
(5, 1, 'INSATALL DARFT', 'HEDBSD54A5SD15', 3, 1, 'published', '2026-12-14 08:03:45.523731', '2026-12-14 08:03:53.293596'),
(6, 1, 'Code 1', 'ewe510 asd 1', 3, 1, 'published', '2026-12-14 09:14:08.568221', '2026-12-14 09:14:15.599811');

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
(1, 8, 1, NULL, 6, '2026-12-11 11:52:03.448849', '2026-12-14 11:13:53.075795');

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
(3, 'videos_retired', 2, '{}', 3, '2026-12-11 10:13:37', '2027-01-10 10:13:37'),
(14, 'videos_retired', 9, '{}', 3, '2026-12-14 06:18:05', '2027-01-13 06:18:05'),
(15, 'videos_retired', 10, '{}', 3, '2026-12-14 06:18:21', '2027-01-13 06:18:21'),
(16, 'videos_retired', 8, '{}', 3, '2026-12-14 06:18:27', '2027-01-13 06:18:27'),
(17, 'videos_retired', 5, '{}', 3, '2026-12-14 06:18:33', '2027-01-13 06:18:33'),
(18, 'videos_retired', 4, '{}', 3, '2026-12-14 06:18:38', '2027-01-13 06:18:38'),
(19, 'videos_retired', 3, '{}', 3, '2026-12-14 06:18:42', '2027-01-13 06:18:42'),
(20, 'videos_retired', 1, '{}', 3, '2026-12-14 06:18:46', '2027-01-13 06:18:46');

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
(1, 1, 1, 2, 1, 'logout_oldest', '2026-12-03 09:59:15.015910', '2026-12-12 12:28:27.293019');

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
(1, 8, 1, 75337, 75268, NULL, '2026-12-11 11:52:03.447877', '2026-12-14 06:46:08.630696'),
(108, 8, 4, 0, 61497, NULL, '2026-12-12 08:52:00.491430', '2026-12-14 06:17:55.225205'),
(362, 8, 6, 13509, 46828, NULL, '2026-12-14 09:59:00.960626', '2026-12-14 11:40:41.837266'),
(409, 8, 5, 125527, 1996, NULL, '2026-12-14 11:13:47.843420', '2026-12-14 11:13:52.672358');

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
(12, 4, 10, 3, '2026-12-12 09:44:34.000000', '2026-12-14 05:36:05.000000', '2026-12-12 09:44:34.049756', '2026-12-14 05:36:05.878099', 1),
(13, 4, 8, 4, '2026-12-14 05:36:05.000000', NULL, '2026-12-14 05:36:05.879468', '2026-12-14 05:36:05.879468', 1),
(14, 1, 11, 8, '2026-12-14 06:23:03.000000', NULL, '2026-12-14 06:23:03.041937', '2026-12-14 06:23:17.578702', 1),
(15, 4, 12, 5, '2026-12-14 07:53:38.000000', NULL, '2026-12-14 07:53:38.879599', '2026-12-14 07:53:38.879599', 3),
(16, 5, 13, 1, '2026-12-14 08:45:09.000000', NULL, '2026-12-14 08:45:09.037217', '2026-12-14 08:45:09.037217', 1),
(17, 6, 14, 1, '2026-12-14 09:15:57.000000', NULL, '2026-12-14 09:15:57.470473', '2026-12-14 09:15:57.470473', 1);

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
(79, 8, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-12 12:13:24.073513', '2026-12-12 12:13:24.073513'),
(80, 1, 'device_settings_updated', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-12 12:28:27.293263', '2026-12-12 12:28:27.293263'),
(81, 1, 'device_settings_updated', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-12 12:28:40.777695', '2026-12-12 12:28:40.777695'),
(82, 8, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-14 05:01:28.860799', '2026-12-14 05:01:28.860799'),
(83, 8, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-14 05:32:48.872731', '2026-12-14 05:32:48.872731'),
(84, 1, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-14 05:33:54.455563', '2026-12-14 05:33:54.455563'),
(85, 3, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/159.0.0.0 Safari\\/537.36 Edg\\/159.0.0.0\",\"method\":\"POST\"}', '2026-12-14 05:35:54.248868', '2026-12-14 05:35:54.248868'),
(86, 8, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-14 06:17:49.424639', '2026-12-14 06:17:49.424639'),
(87, 3, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/159.0.0.0 Safari\\/537.36 Edg\\/159.0.0.0\",\"method\":\"POST\"}', '2026-12-14 07:51:01.889472', '2026-12-14 07:51:01.889472'),
(88, NULL, 'login_failed', 'warning', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/159.0.0.0 Safari\\/537.36 Edg\\/159.0.0.0\",\"method\":\"POST\"}', '2026-12-14 09:03:14.026702', '2026-12-14 09:03:14.026702'),
(89, NULL, 'login_failed', 'warning', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/159.0.0.0 Safari\\/537.36 Edg\\/159.0.0.0\",\"method\":\"POST\"}', '2026-12-14 09:03:17.130968', '2026-12-14 09:03:17.130968'),
(90, 3, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/159.0.0.0 Safari\\/537.36 Edg\\/159.0.0.0\",\"method\":\"POST\"}', '2026-12-14 09:03:24.592470', '2026-12-14 09:03:24.592470'),
(91, 3, 'learning_review_admin_update', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/159.0.0.0 Safari\\/537.36 Edg\\/159.0.0.0\",\"method\":\"POST\"}', '2026-12-14 09:16:28.800383', '2026-12-14 09:16:28.800383'),
(92, 3, 'learning_review_admin_update', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/159.0.0.0 Safari\\/537.36 Edg\\/159.0.0.0\",\"method\":\"POST\"}', '2026-12-14 09:16:32.460890', '2026-12-14 09:16:32.460890'),
(93, 3, 'learning_review_admin_update', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/159.0.0.0 Safari\\/537.36 Edg\\/159.0.0.0\",\"method\":\"POST\"}', '2026-12-14 09:16:34.382901', '2026-12-14 09:16:34.382901'),
(94, 8, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-14 09:58:52.662168', '2026-12-14 09:58:52.662168'),
(95, 1, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-14 10:56:54.354605', '2026-12-14 10:56:54.354605'),
(96, 8, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-14 11:06:42.111601', '2026-12-14 11:06:42.111601'),
(97, 8, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-14 11:07:02.575136', '2026-12-14 11:07:02.575136'),
(98, 1, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-14 11:08:08.966659', '2026-12-14 11:08:08.966659'),
(99, 8, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64; rv:161.0) Gecko\\/20100101 Firefox\\/161.0\",\"method\":\"POST\"}', '2026-12-14 11:11:02.669479', '2026-12-14 11:11:02.669479'),
(100, 1, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/158.0.0.0 Safari\\/537.36\",\"method\":\"POST\"}', '2026-12-14 11:11:07.039763', '2026-12-14 11:11:07.039763'),
(101, 3, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/159.0.0.0 Safari\\/537.36 Edg\\/159.0.0.0\",\"method\":\"POST\"}', '2026-12-14 11:14:12.258222', '2026-12-14 11:14:12.258222'),
(102, 3, 'device_settings_updated', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/159.0.0.0 Safari\\/537.36 Edg\\/159.0.0.0\",\"method\":\"POST\"}', '2026-12-14 11:37:42.582356', '2026-12-14 11:37:42.582356'),
(103, 8, 'student_device_replaced', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/159.0.0.0 Safari\\/537.36 Edg\\/159.0.0.0\",\"method\":\"POST\"}', '2026-12-14 11:40:23.036317', '2026-12-14 11:40:23.036317'),
(104, 8, 'login_success', 'info', NULL, NULL, 0x7f000001, '{\"user_agent\":\"Mozilla\\/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit\\/537.36 (KHTML, like Gecko) Chrome\\/159.0.0.0 Safari\\/537.36 Edg\\/159.0.0.0\",\"method\":\"POST\"}', '2026-12-14 11:40:23.039034', '2026-12-14 11:40:23.039034');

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
(177, 'students.view', 'Students / view', '2026-12-12 11:50:11.896076', '2026-12-12 11:50:11.896076'),
(178, 'videos.upload', 'Videos / upload', '2026-12-14 05:48:33.620727', '2026-12-14 05:48:33.620727'),
(179, 'videos.preview', 'Videos / preview', '2026-12-14 05:48:33.624819', '2026-12-14 05:48:33.624819'),
(180, 'videos.retry', 'Videos / retry', '2026-12-14 05:48:33.627835', '2026-12-14 05:48:33.627835'),
(181, 'videos.activate', 'Videos / activate', '2026-12-14 05:48:33.630911', '2026-12-14 05:48:33.630911'),
(182, 'videos.archive', 'Videos / archive', '2026-12-14 05:48:33.633987', '2026-12-14 05:48:33.633987'),
(183, 'students.update', 'Students / update', '2026-12-14 10:13:56.201331', '2026-12-14 10:13:56.201331'),
(184, 'students.activate', 'Students / activate', '2026-12-14 10:13:56.204655', '2026-12-14 10:13:56.204655'),
(185, 'students.block', 'Students / block', '2026-12-14 10:13:56.207342', '2026-12-14 10:13:56.207342'),
(186, 'learning_progress.view', 'Learning progress / view', '2026-12-14 10:13:56.210065', '2026-12-14 10:13:56.210065'),
(187, 'learning_progress.reset', 'Learning progress / reset', '2026-12-14 10:13:56.212763', '2026-12-14 10:13:56.212763'),
(188, 'student_sessions.view', 'Student sessions / view', '2026-12-14 10:13:56.215793', '2026-12-14 10:13:56.215793'),
(189, 'student_sessions.terminate', 'Student sessions / terminate', '2026-12-14 10:13:56.218702', '2026-12-14 10:13:56.218702'),
(190, 'student_activity.view', 'Student activity / view', '2026-12-14 10:13:56.221683', '2026-12-14 10:13:56.221683');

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
(503, 'login_account', '392992ffa7182b41b7a7f562e332cbea0345b775c2ce912951d7e1a4535fc0ee', '2026-12-12 12:00:00.000000', 1, '2026-12-12 12:15:00.000000', '2026-12-12 12:13:23.839061', '2026-12-12 12:13:23.839061'),
(504, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-12 12:50:00.000000', 6, '2026-12-12 12:51:00.000000', '2026-12-12 12:50:25.760569', '2026-12-12 12:50:33.572618'),
(510, 'login_ip', '91e74af5bf8e56fabb6c84cb25466dad664ac88d732c8c0e98e5107328d943e6', '2026-12-14 05:00:00.000000', 1, '2026-12-14 05:15:00.000000', '2026-12-14 05:01:28.391089', '2026-12-14 05:01:28.391089'),
(511, 'login_account', '392992ffa7182b41b7a7f562e332cbea0345b775c2ce912951d7e1a4535fc0ee', '2026-12-14 05:00:00.000000', 1, '2026-12-14 05:15:00.000000', '2026-12-14 05:01:28.411344', '2026-12-14 05:01:28.411344'),
(512, 'login_ip', '91e74af5bf8e56fabb6c84cb25466dad664ac88d732c8c0e98e5107328d943e6', '2026-12-14 05:30:00.000000', 3, '2026-12-14 05:45:00.000000', '2026-12-14 05:32:48.612543', '2026-12-14 05:35:53.978046'),
(513, 'login_account', '392992ffa7182b41b7a7f562e332cbea0345b775c2ce912951d7e1a4535fc0ee', '2026-12-14 05:30:00.000000', 1, '2026-12-14 05:45:00.000000', '2026-12-14 05:32:48.625370', '2026-12-14 05:32:48.625370'),
(515, 'login_account', '3a9b3dcc3669178dd56aec963262dac71bbd26cee528d86924efbef9ee1300fc', '2026-12-14 05:30:00.000000', 1, '2026-12-14 05:45:00.000000', '2026-12-14 05:33:54.237381', '2026-12-14 05:33:54.237381'),
(516, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-14 05:34:00.000000', 19, '2026-12-14 05:35:00.000000', '2026-12-14 05:34:24.705728', '2026-12-14 05:34:58.866104'),
(535, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-14 05:35:00.000000', 4, '2026-12-14 05:36:00.000000', '2026-12-14 05:35:14.280665', '2026-12-14 05:35:27.454648'),
(540, 'login_account', '6318631ade02dc1a302f2af1842199d893779e6889a9923cad9aea91c61647e7', '2026-12-14 05:30:00.000000', 1, '2026-12-14 05:45:00.000000', '2026-12-14 05:35:53.981907', '2026-12-14 05:35:53.981907'),
(541, 'login_ip', '91e74af5bf8e56fabb6c84cb25466dad664ac88d732c8c0e98e5107328d943e6', '2026-12-14 06:15:00.000000', 1, '2026-12-14 06:30:00.000000', '2026-12-14 06:17:49.152928', '2026-12-14 06:17:49.152928'),
(542, 'login_account', '392992ffa7182b41b7a7f562e332cbea0345b775c2ce912951d7e1a4535fc0ee', '2026-12-14 06:15:00.000000', 1, '2026-12-14 06:30:00.000000', '2026-12-14 06:17:49.171014', '2026-12-14 06:17:49.171014'),
(543, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-14 06:17:00.000000', 3, '2026-12-14 06:18:00.000000', '2026-12-14 06:17:53.093999', '2026-12-14 06:17:55.220256'),
(546, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-14 06:44:00.000000', 4, '2026-12-14 06:45:00.000000', '2026-12-14 06:44:48.174451', '2026-12-14 06:44:58.000022'),
(550, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-14 06:45:00.000000', 13, '2026-12-14 06:46:00.000000', '2026-12-14 06:45:03.067010', '2026-12-14 06:45:58.537922'),
(563, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-14 06:46:00.000000', 7, '2026-12-14 06:47:00.000000', '2026-12-14 06:46:03.043970', '2026-12-14 06:46:14.343576'),
(570, 'login_ip', '91e74af5bf8e56fabb6c84cb25466dad664ac88d732c8c0e98e5107328d943e6', '2026-12-14 07:45:00.000000', 1, '2026-12-14 08:00:00.000000', '2026-12-14 07:51:01.657741', '2026-12-14 07:51:01.657741'),
(571, 'login_account', '6318631ade02dc1a302f2af1842199d893779e6889a9923cad9aea91c61647e7', '2026-12-14 07:45:00.000000', 1, '2026-12-14 08:00:00.000000', '2026-12-14 07:51:01.662625', '2026-12-14 07:51:01.662625'),
(572, 'login_ip', '91e74af5bf8e56fabb6c84cb25466dad664ac88d732c8c0e98e5107328d943e6', '2026-12-14 09:00:00.000000', 3, '2026-12-14 09:15:00.000000', '2026-12-14 09:03:13.805814', '2026-12-14 09:03:24.345093'),
(573, 'login_account', '6318631ade02dc1a302f2af1842199d893779e6889a9923cad9aea91c61647e7', '2026-12-14 09:00:00.000000', 3, '2026-12-14 09:15:00.000000', '2026-12-14 09:03:13.816194', '2026-12-14 09:03:24.384334'),
(578, 'login_ip', '91e74af5bf8e56fabb6c84cb25466dad664ac88d732c8c0e98e5107328d943e6', '2026-12-14 09:45:00.000000', 1, '2026-12-14 10:00:00.000000', '2026-12-14 09:58:52.368934', '2026-12-14 09:58:52.368934'),
(579, 'login_account', '392992ffa7182b41b7a7f562e332cbea0345b775c2ce912951d7e1a4535fc0ee', '2026-12-14 09:45:00.000000', 1, '2026-12-14 10:00:00.000000', '2026-12-14 09:58:52.376413', '2026-12-14 09:58:52.376413'),
(580, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-14 09:58:00.000000', 2, '2026-12-14 09:59:00.000000', '2026-12-14 09:58:55.615437', '2026-12-14 09:58:56.318687'),
(582, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-14 09:59:00.000000', 17, '2026-12-14 10:00:00.000000', '2026-12-14 09:59:00.954140', '2026-12-14 09:59:24.766016'),
(599, 'login_ip', '91e74af5bf8e56fabb6c84cb25466dad664ac88d732c8c0e98e5107328d943e6', '2026-12-14 10:45:00.000000', 1, '2026-12-14 11:00:00.000000', '2026-12-14 10:56:54.078967', '2026-12-14 10:56:54.078967'),
(600, 'login_account', '3a9b3dcc3669178dd56aec963262dac71bbd26cee528d86924efbef9ee1300fc', '2026-12-14 10:45:00.000000', 1, '2026-12-14 11:00:00.000000', '2026-12-14 10:56:54.131406', '2026-12-14 10:56:54.131406'),
(601, 'login_ip', '91e74af5bf8e56fabb6c84cb25466dad664ac88d732c8c0e98e5107328d943e6', '2026-12-14 11:00:00.000000', 6, '2026-12-14 11:15:00.000000', '2026-12-14 11:06:41.862107', '2026-12-14 11:14:12.008430'),
(602, 'login_account', '392992ffa7182b41b7a7f562e332cbea0345b775c2ce912951d7e1a4535fc0ee', '2026-12-14 11:00:00.000000', 3, '2026-12-14 11:15:00.000000', '2026-12-14 11:06:41.865880', '2026-12-14 11:11:02.449333'),
(605, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-14 11:07:00.000000', 7, '2026-12-14 11:08:00.000000', '2026-12-14 11:07:04.660680', '2026-12-14 11:07:24.225303'),
(613, 'login_account', '3a9b3dcc3669178dd56aec963262dac71bbd26cee528d86924efbef9ee1300fc', '2026-12-14 11:00:00.000000', 2, '2026-12-14 11:15:00.000000', '2026-12-14 11:08:08.757857', '2026-12-14 11:11:06.789818'),
(614, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-14 11:09:00.000000', 12, '2026-12-14 11:10:00.000000', '2026-12-14 11:09:21.642617', '2026-12-14 11:09:59.568724'),
(626, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-14 11:10:00.000000', 2, '2026-12-14 11:11:00.000000', '2026-12-14 11:10:01.346176', '2026-12-14 11:10:01.437357'),
(632, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-14 11:11:00.000000', 2, '2026-12-14 11:12:00.000000', '2026-12-14 11:11:14.458157', '2026-12-14 11:11:14.836972'),
(634, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-14 11:13:00.000000', 16, '2026-12-14 11:14:00.000000', '2026-12-14 11:13:01.762411', '2026-12-14 11:13:54.244926'),
(651, 'login_account', '6318631ade02dc1a302f2af1842199d893779e6889a9923cad9aea91c61647e7', '2026-12-14 11:00:00.000000', 1, '2026-12-14 11:15:00.000000', '2026-12-14 11:14:12.011978', '2026-12-14 11:14:12.011978'),
(652, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-14 11:22:00.000000', 2, '2026-12-14 11:23:00.000000', '2026-12-14 11:22:12.557183', '2026-12-14 11:22:19.069538'),
(654, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-14 11:26:00.000000', 1, '2026-12-14 11:27:00.000000', '2026-12-14 11:26:19.960977', '2026-12-14 11:26:19.960977'),
(655, 'login_ip', '91e74af5bf8e56fabb6c84cb25466dad664ac88d732c8c0e98e5107328d943e6', '2026-12-14 11:30:00.000000', 1, '2026-12-14 11:45:00.000000', '2026-12-14 11:38:35.077814', '2026-12-14 11:38:35.077814'),
(656, 'login_account', '392992ffa7182b41b7a7f562e332cbea0345b775c2ce912951d7e1a4535fc0ee', '2026-12-14 11:30:00.000000', 1, '2026-12-14 11:45:00.000000', '2026-12-14 11:38:35.081726', '2026-12-14 11:38:35.081726'),
(657, 'device_choice_ip', '91e74af5bf8e56fabb6c84cb25466dad664ac88d732c8c0e98e5107328d943e6', '2026-12-14 11:30:00.000000', 1, '2026-12-14 11:45:00.000000', '2026-12-14 11:40:22.794165', '2026-12-14 11:40:22.794165'),
(658, 'device_choice_user', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-14 11:30:00.000000', 1, '2026-12-14 11:45:00.000000', '2026-12-14 11:40:22.824089', '2026-12-14 11:40:22.824089'),
(659, 'video_progress', '5a43e1805a911df23dd4a39d9714d33e41a522a9ce661d081de5aed9e8657031', '2026-12-14 11:40:00.000000', 5, '2026-12-14 11:41:00.000000', '2026-12-14 11:40:27.528523', '2026-12-14 11:40:41.829601');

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
(1, 8, 1, 5, 'Vary Good', 'approved', '2026-12-12 07:29:50.243521', '2026-12-14 09:16:34.338452');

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
(1045, 2, 94, '2026-12-14 05:49:13.583184', '2026-12-14 05:49:13.583184'),
(1046, 2, 96, '2026-12-14 05:49:13.583609', '2026-12-14 05:49:13.583609'),
(1047, 2, 95, '2026-12-14 05:49:13.584024', '2026-12-14 05:49:13.584024'),
(1048, 2, 93, '2026-12-14 05:49:13.584441', '2026-12-14 05:49:13.584441'),
(1049, 2, 46, '2026-12-14 05:49:13.584846', '2026-12-14 05:49:13.584846'),
(1050, 2, 48, '2026-12-14 05:49:13.585250', '2026-12-14 05:49:13.585250'),
(1051, 2, 47, '2026-12-14 05:49:13.585648', '2026-12-14 05:49:13.585648'),
(1052, 2, 45, '2026-12-14 05:49:13.586062', '2026-12-14 05:49:13.586062'),
(1053, 2, 22, '2026-12-14 05:49:13.586424', '2026-12-14 05:49:13.586424'),
(1054, 2, 24, '2026-12-14 05:49:13.586774', '2026-12-14 05:49:13.586774'),
(1055, 2, 23, '2026-12-14 05:49:13.590627', '2026-12-14 05:49:13.590627'),
(1056, 2, 21, '2026-12-14 05:49:13.591046', '2026-12-14 05:49:13.591046'),
(1057, 2, 50, '2026-12-14 05:49:13.591376', '2026-12-14 05:49:13.591376'),
(1058, 2, 52, '2026-12-14 05:49:13.591694', '2026-12-14 05:49:13.591694'),
(1059, 2, 51, '2026-12-14 05:49:13.592011', '2026-12-14 05:49:13.592011'),
(1060, 2, 49, '2026-12-14 05:49:13.592323', '2026-12-14 05:49:13.592323'),
(1061, 2, 66, '2026-12-14 05:49:13.592640', '2026-12-14 05:49:13.592640'),
(1062, 2, 68, '2026-12-14 05:49:13.592950', '2026-12-14 05:49:13.592950'),
(1063, 2, 67, '2026-12-14 05:49:13.593266', '2026-12-14 05:49:13.593266'),
(1064, 2, 65, '2026-12-14 05:49:13.593575', '2026-12-14 05:49:13.593575'),
(1065, 2, 18, '2026-12-14 05:49:13.593890', '2026-12-14 05:49:13.593890'),
(1066, 2, 20, '2026-12-14 05:49:13.594199', '2026-12-14 05:49:13.594199'),
(1067, 2, 145, '2026-12-14 05:49:13.594514', '2026-12-14 05:49:13.594514'),
(1068, 2, 19, '2026-12-14 05:49:13.594822', '2026-12-14 05:49:13.594822'),
(1069, 2, 17, '2026-12-14 05:49:13.595135', '2026-12-14 05:49:13.595135'),
(1070, 2, 2, '2026-12-14 05:49:13.595442', '2026-12-14 05:49:13.595442'),
(1071, 2, 4, '2026-12-14 05:49:13.595759', '2026-12-14 05:49:13.595759'),
(1072, 2, 3, '2026-12-14 05:49:13.596067', '2026-12-14 05:49:13.596067'),
(1073, 2, 1, '2026-12-14 05:49:13.596380', '2026-12-14 05:49:13.596380'),
(1074, 2, 90, '2026-12-14 05:49:13.596699', '2026-12-14 05:49:13.596699'),
(1075, 2, 92, '2026-12-14 05:49:13.597012', '2026-12-14 05:49:13.597012'),
(1076, 2, 91, '2026-12-14 05:49:13.597321', '2026-12-14 05:49:13.597321'),
(1077, 2, 89, '2026-12-14 05:49:13.597632', '2026-12-14 05:49:13.597632'),
(1078, 2, 86, '2026-12-14 05:49:13.597940', '2026-12-14 05:49:13.597940'),
(1079, 2, 88, '2026-12-14 05:49:13.598252', '2026-12-14 05:49:13.598252'),
(1080, 2, 87, '2026-12-14 05:49:13.598561', '2026-12-14 05:49:13.598561'),
(1081, 2, 85, '2026-12-14 05:49:13.598873', '2026-12-14 05:49:13.598873'),
(1082, 2, 58, '2026-12-14 05:49:13.599179', '2026-12-14 05:49:13.599179'),
(1083, 2, 60, '2026-12-14 05:49:13.599490', '2026-12-14 05:49:13.599490'),
(1084, 2, 59, '2026-12-14 05:49:13.599796', '2026-12-14 05:49:13.599796'),
(1085, 2, 57, '2026-12-14 05:49:13.600108', '2026-12-14 05:49:13.600108'),
(1086, 2, 161, '2026-12-14 05:49:13.600414', '2026-12-14 05:49:13.600414'),
(1087, 2, 163, '2026-12-14 05:49:13.600726', '2026-12-14 05:49:13.600726'),
(1088, 2, 162, '2026-12-14 05:49:13.601032', '2026-12-14 05:49:13.601032'),
(1089, 2, 160, '2026-12-14 05:49:13.601342', '2026-12-14 05:49:13.601342'),
(1090, 2, 157, '2026-12-14 05:49:13.601649', '2026-12-14 05:49:13.601649'),
(1091, 2, 159, '2026-12-14 05:49:13.601959', '2026-12-14 05:49:13.601959'),
(1092, 2, 158, '2026-12-14 05:49:13.602265', '2026-12-14 05:49:13.602265'),
(1093, 2, 156, '2026-12-14 05:49:13.602580', '2026-12-14 05:49:13.602580'),
(1094, 2, 166, '2026-12-14 05:49:13.602882', '2026-12-14 05:49:13.602882'),
(1095, 2, 165, '2026-12-14 05:49:13.603193', '2026-12-14 05:49:13.603193'),
(1096, 2, 168, '2026-12-14 05:49:13.603496', '2026-12-14 05:49:13.603496'),
(1097, 2, 167, '2026-12-14 05:49:13.603805', '2026-12-14 05:49:13.603805'),
(1098, 2, 30, '2026-12-14 05:49:13.604153', '2026-12-14 05:49:13.604153'),
(1099, 2, 32, '2026-12-14 05:49:13.604481', '2026-12-14 05:49:13.604481'),
(1100, 2, 31, '2026-12-14 05:49:13.604854', '2026-12-14 05:49:13.604854'),
(1101, 2, 29, '2026-12-14 05:49:13.605215', '2026-12-14 05:49:13.605215'),
(1102, 2, 118, '2026-12-14 05:49:13.605604', '2026-12-14 05:49:13.605604'),
(1103, 2, 120, '2026-12-14 05:49:13.605944', '2026-12-14 05:49:13.605944'),
(1104, 2, 119, '2026-12-14 05:49:13.606275', '2026-12-14 05:49:13.606275'),
(1105, 2, 117, '2026-12-14 05:49:13.606585', '2026-12-14 05:49:13.606585'),
(1106, 2, 134, '2026-12-14 05:49:13.606899', '2026-12-14 05:49:13.606899'),
(1107, 2, 136, '2026-12-14 05:49:13.607212', '2026-12-14 05:49:13.607212'),
(1108, 2, 135, '2026-12-14 05:49:13.607527', '2026-12-14 05:49:13.607527'),
(1109, 2, 133, '2026-12-14 05:49:13.607835', '2026-12-14 05:49:13.607835'),
(1110, 2, 26, '2026-12-14 05:49:13.608146', '2026-12-14 05:49:13.608146'),
(1111, 2, 28, '2026-12-14 05:49:13.608453', '2026-12-14 05:49:13.608453'),
(1112, 2, 27, '2026-12-14 05:49:13.608767', '2026-12-14 05:49:13.608767'),
(1113, 2, 25, '2026-12-14 05:49:13.609080', '2026-12-14 05:49:13.609080'),
(1114, 2, 54, '2026-12-14 05:49:13.609391', '2026-12-14 05:49:13.609391'),
(1115, 2, 56, '2026-12-14 05:49:13.609699', '2026-12-14 05:49:13.609699'),
(1116, 2, 55, '2026-12-14 05:49:13.610009', '2026-12-14 05:49:13.610009'),
(1117, 2, 53, '2026-12-14 05:49:13.610316', '2026-12-14 05:49:13.610316'),
(1118, 2, 138, '2026-12-14 05:49:13.610627', '2026-12-14 05:49:13.610627'),
(1119, 2, 140, '2026-12-14 05:49:13.610933', '2026-12-14 05:49:13.610933'),
(1120, 2, 139, '2026-12-14 05:49:13.611248', '2026-12-14 05:49:13.611248'),
(1121, 2, 137, '2026-12-14 05:49:13.611554', '2026-12-14 05:49:13.611554'),
(1122, 2, 62, '2026-12-14 05:49:13.611864', '2026-12-14 05:49:13.611864'),
(1123, 2, 64, '2026-12-14 05:49:13.612170', '2026-12-14 05:49:13.612170'),
(1124, 2, 63, '2026-12-14 05:49:13.612484', '2026-12-14 05:49:13.612484'),
(1125, 2, 61, '2026-12-14 05:49:13.612791', '2026-12-14 05:49:13.612791'),
(1126, 2, 70, '2026-12-14 05:49:13.613101', '2026-12-14 05:49:13.613101'),
(1127, 2, 72, '2026-12-14 05:49:13.613406', '2026-12-14 05:49:13.613406'),
(1128, 2, 71, '2026-12-14 05:49:13.613716', '2026-12-14 05:49:13.613716'),
(1129, 2, 69, '2026-12-14 05:49:13.614021', '2026-12-14 05:49:13.614021'),
(1130, 2, 74, '2026-12-14 05:49:13.614330', '2026-12-14 05:49:13.614330'),
(1131, 2, 76, '2026-12-14 05:49:13.614634', '2026-12-14 05:49:13.614634'),
(1132, 2, 75, '2026-12-14 05:49:13.614944', '2026-12-14 05:49:13.614944'),
(1133, 2, 146, '2026-12-14 05:49:13.615248', '2026-12-14 05:49:13.615248'),
(1134, 2, 73, '2026-12-14 05:49:13.615558', '2026-12-14 05:49:13.615558'),
(1135, 2, 98, '2026-12-14 05:49:13.615863', '2026-12-14 05:49:13.615863'),
(1136, 2, 100, '2026-12-14 05:49:13.616172', '2026-12-14 05:49:13.616172'),
(1137, 2, 99, '2026-12-14 05:49:13.616477', '2026-12-14 05:49:13.616477'),
(1138, 2, 97, '2026-12-14 05:49:13.616785', '2026-12-14 05:49:13.616785'),
(1139, 2, 155, '2026-12-14 05:49:13.617090', '2026-12-14 05:49:13.617090'),
(1140, 2, 154, '2026-12-14 05:49:13.617400', '2026-12-14 05:49:13.617400'),
(1141, 2, 153, '2026-12-14 05:49:13.617704', '2026-12-14 05:49:13.617704'),
(1142, 2, 78, '2026-12-14 05:49:13.618014', '2026-12-14 05:49:13.618014'),
(1143, 2, 80, '2026-12-14 05:49:13.618316', '2026-12-14 05:49:13.618316'),
(1144, 2, 79, '2026-12-14 05:49:13.618628', '2026-12-14 05:49:13.618628'),
(1145, 2, 77, '2026-12-14 05:49:13.618932', '2026-12-14 05:49:13.618932'),
(1146, 2, 110, '2026-12-14 05:49:13.619306', '2026-12-14 05:49:13.619306'),
(1147, 2, 112, '2026-12-14 05:49:13.619611', '2026-12-14 05:49:13.619611'),
(1148, 2, 111, '2026-12-14 05:49:13.620009', '2026-12-14 05:49:13.620009'),
(1149, 2, 109, '2026-12-14 05:49:13.620392', '2026-12-14 05:49:13.620392'),
(1150, 2, 102, '2026-12-14 05:49:13.620751', '2026-12-14 05:49:13.620751'),
(1151, 2, 104, '2026-12-14 05:49:13.621078', '2026-12-14 05:49:13.621078'),
(1152, 2, 103, '2026-12-14 05:49:13.621513', '2026-12-14 05:49:13.621513'),
(1153, 2, 101, '2026-12-14 05:49:13.621904', '2026-12-14 05:49:13.621904'),
(1154, 2, 9, '2026-12-14 05:49:13.622302', '2026-12-14 05:49:13.622302'),
(1155, 2, 130, '2026-12-14 05:49:13.622718', '2026-12-14 05:49:13.622718'),
(1156, 2, 132, '2026-12-14 05:49:13.623069', '2026-12-14 05:49:13.623069'),
(1157, 2, 131, '2026-12-14 05:49:13.623391', '2026-12-14 05:49:13.623391'),
(1158, 2, 129, '2026-12-14 05:49:13.623709', '2026-12-14 05:49:13.623709'),
(1159, 2, 38, '2026-12-14 05:49:13.624023', '2026-12-14 05:49:13.624023'),
(1160, 2, 40, '2026-12-14 05:49:13.624336', '2026-12-14 05:49:13.624336'),
(1161, 2, 39, '2026-12-14 05:49:13.624647', '2026-12-14 05:49:13.624647'),
(1162, 2, 37, '2026-12-14 05:49:13.624959', '2026-12-14 05:49:13.624959'),
(1163, 2, 148, '2026-12-14 05:49:13.625274', '2026-12-14 05:49:13.625274'),
(1164, 2, 149, '2026-12-14 05:49:13.625582', '2026-12-14 05:49:13.625582'),
(1165, 2, 150, '2026-12-14 05:49:13.626384', '2026-12-14 05:49:13.626384'),
(1166, 2, 151, '2026-12-14 05:49:13.626748', '2026-12-14 05:49:13.626748'),
(1167, 2, 177, '2026-12-14 05:49:13.627118', '2026-12-14 05:49:13.627118'),
(1168, 2, 82, '2026-12-14 05:49:13.627517', '2026-12-14 05:49:13.627517'),
(1169, 2, 84, '2026-12-14 05:49:13.627870', '2026-12-14 05:49:13.627870'),
(1170, 2, 83, '2026-12-14 05:49:13.628204', '2026-12-14 05:49:13.628204'),
(1171, 2, 81, '2026-12-14 05:49:13.628523', '2026-12-14 05:49:13.628523'),
(1172, 2, 106, '2026-12-14 05:49:13.628840', '2026-12-14 05:49:13.628840'),
(1173, 2, 108, '2026-12-14 05:49:13.629158', '2026-12-14 05:49:13.629158'),
(1174, 2, 107, '2026-12-14 05:49:13.629469', '2026-12-14 05:49:13.629469'),
(1175, 2, 105, '2026-12-14 05:49:13.629782', '2026-12-14 05:49:13.629782'),
(1176, 2, 181, '2026-12-14 05:49:13.630093', '2026-12-14 05:49:13.630093'),
(1177, 2, 182, '2026-12-14 05:49:13.630403', '2026-12-14 05:49:13.630403'),
(1178, 2, 34, '2026-12-14 05:49:13.630710', '2026-12-14 05:49:13.630710'),
(1179, 2, 36, '2026-12-14 05:49:13.631026', '2026-12-14 05:49:13.631026'),
(1180, 2, 152, '2026-12-14 05:49:13.631335', '2026-12-14 05:49:13.631335'),
(1181, 2, 179, '2026-12-14 05:49:13.631646', '2026-12-14 05:49:13.631646'),
(1182, 2, 144, '2026-12-14 05:49:13.631949', '2026-12-14 05:49:13.631949'),
(1183, 2, 180, '2026-12-14 05:49:13.632259', '2026-12-14 05:49:13.632259'),
(1184, 2, 35, '2026-12-14 05:49:13.632565', '2026-12-14 05:49:13.632565'),
(1185, 2, 178, '2026-12-14 05:49:13.632877', '2026-12-14 05:49:13.632877'),
(1186, 2, 33, '2026-12-14 05:49:13.633196', '2026-12-14 05:49:13.633196'),
(1187, 2, 42, '2026-12-14 05:49:13.633545', '2026-12-14 05:49:13.633545'),
(1188, 2, 44, '2026-12-14 05:49:13.633894', '2026-12-14 05:49:13.633894'),
(1189, 2, 43, '2026-12-14 05:49:13.634265', '2026-12-14 05:49:13.634265'),
(1190, 2, 41, '2026-12-14 05:49:13.634582', '2026-12-14 05:49:13.634582');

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

--
-- Dumping data for table `student_device_settings`
--

INSERT INTO `student_device_settings` (`id`, `user_id`, `login_limit`, `course_device_limit`, `stream_limit`, `overflow_action`, `created_at`, `updated_at`) VALUES
(3, 8, 3, NULL, NULL, 'ask_remove', '2026-12-12 12:28:40.776565', '2026-12-14 11:37:42.582014');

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
-- Table structure for table `student_playback_locks`
--

CREATE TABLE `student_playback_locks` (
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `session_id` bigint(20) UNSIGNED NOT NULL,
  `player_key` char(64) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  `expires_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `student_playback_locks`
--

INSERT INTO `student_playback_locks` (`user_id`, `session_id`, `player_key`, `expires_at`) VALUES
(8, 69, '27efa4e1735f2ab3ca689ade85faf522a898bb5d94b3f6a98b5b145d27d40767', '2026-12-14 11:41:46');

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
(10, 3, 1, 'completed', '2026-12-12 09:43:31.494365', '2026-12-12 09:43:34.669382'),
(11, 3, 1, 'completed', '2026-12-14 06:19:02.416413', '2026-12-14 06:19:05.649031'),
(12, 3, 1, 'completed', '2026-12-14 06:56:23.973941', '2026-12-14 06:56:32.258330'),
(13, 3, 1, 'completed', '2026-12-14 08:04:10.292088', '2026-12-14 08:04:20.052584'),
(14, 3, 1, 'completed', '2026-12-14 09:14:28.767645', '2026-12-14 09:14:35.615628');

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
(145, 10, 62, 817409, 'ddebc95228b9de3c78883dfdd8a17d71e1212e1e2c15ec9ec10bf85bd93c88c0', '0bfd19ffbc4ad590a6a115cfce054dea/chunk-62', '2026-12-12 09:43:33.866183', '2026-12-12 09:43:33.866183'),
(146, 11, 0, 1048576, '06e55060f82fc5b8f8b8408770bfca61c689fa632f91db8d1f2ab3ee108e9d2b', '199389be076c73243d85fc5e519a2c30/chunk-0', '2026-12-14 06:19:02.444719', '2026-12-14 06:19:02.444719'),
(147, 11, 1, 1048576, 'ae7425af1af339d9679ee3c1e5f085a7787e879020ce9a516cea474f725164f9', '199389be076c73243d85fc5e519a2c30/chunk-1', '2026-12-14 06:19:02.491863', '2026-12-14 06:19:02.491863'),
(148, 11, 2, 1048576, 'c69240d0432a60e0ca6d2fde46dbfe8c4bfd47f5fdfea799b43f6397eae05ac9', '199389be076c73243d85fc5e519a2c30/chunk-2', '2026-12-14 06:19:02.539639', '2026-12-14 06:19:02.539639'),
(149, 11, 3, 1048576, 'ada5bed6fefaffd0cbb038646db5cf0b9a90b4f6915e33cf75384c1ff1e1f96c', '199389be076c73243d85fc5e519a2c30/chunk-3', '2026-12-14 06:19:02.575374', '2026-12-14 06:19:02.575374'),
(150, 11, 4, 1048576, '531380a2eb95708e278b5354c04669319f8fa3c31b43f07785ea8aa540d97cf7', '199389be076c73243d85fc5e519a2c30/chunk-4', '2026-12-14 06:19:02.625306', '2026-12-14 06:19:02.625306'),
(151, 11, 5, 1048576, '4ad76968c1a27d04426b3c26eb36ee1ad1a12d174934d81b9233e0bdf11f547f', '199389be076c73243d85fc5e519a2c30/chunk-5', '2026-12-14 06:19:02.662422', '2026-12-14 06:19:02.662422'),
(152, 11, 6, 1048576, '3310b7752ddf3ee3587d36e9d7ca14dea87bbdfddc92e9452d2a88fe9285a8d2', '199389be076c73243d85fc5e519a2c30/chunk-6', '2026-12-14 06:19:02.691004', '2026-12-14 06:19:02.691004'),
(153, 11, 7, 1048576, '9956134d839f038d201181e8b0db8c664c6352aca26f563de0df11cfd9b73f80', '199389be076c73243d85fc5e519a2c30/chunk-7', '2026-12-14 06:19:02.725243', '2026-12-14 06:19:02.725243'),
(154, 11, 8, 1048576, '766b61d7368b558cdd93008c337bf420eca7abce45960f46712272ef98697e74', '199389be076c73243d85fc5e519a2c30/chunk-8', '2026-12-14 06:19:02.774910', '2026-12-14 06:19:02.774910'),
(155, 11, 9, 1048576, 'ec6eb22aef92283947b2566bcd78f38046ff37e3a7d9cc7f2b1c57a243a79eaa', '199389be076c73243d85fc5e519a2c30/chunk-9', '2026-12-14 06:19:02.808662', '2026-12-14 06:19:02.808662'),
(156, 11, 10, 1048576, '74437419b8e716b3d7e97fdcd2e8777d0c883fff3fbee63f4ca42fda06a30c1f', '199389be076c73243d85fc5e519a2c30/chunk-10', '2026-12-14 06:19:02.842865', '2026-12-14 06:19:02.842865'),
(157, 11, 11, 1048576, '757464ac82ded67a39127af38d2fdbbd722ee2fe11808bbfb8ebd88935723df8', '199389be076c73243d85fc5e519a2c30/chunk-11', '2026-12-14 06:19:02.882227', '2026-12-14 06:19:02.882227'),
(158, 11, 12, 1048576, '4805233d5a71c6f4e44ee070b03d44c8db7f59a3571938e6ca59a3267ffeab25', '199389be076c73243d85fc5e519a2c30/chunk-12', '2026-12-14 06:19:02.928870', '2026-12-14 06:19:02.928870'),
(159, 11, 13, 1048576, 'cd674790484ef886140df931aae6ffdeec2c1c3ecd3309dd65a0b1cf4a185771', '199389be076c73243d85fc5e519a2c30/chunk-13', '2026-12-14 06:19:02.995335', '2026-12-14 06:19:02.995335'),
(160, 11, 14, 1048576, '6ce829c5a599a0c798acb7c6ec8dea25359e92fc2a26106edbc17170e1e99b77', '199389be076c73243d85fc5e519a2c30/chunk-14', '2026-12-14 06:19:03.032633', '2026-12-14 06:19:03.032633'),
(161, 11, 15, 1048576, '661abaf3d6c700b2735d1bf94c174dbdc4d578f340558a0ba76d830639215b3e', '199389be076c73243d85fc5e519a2c30/chunk-15', '2026-12-14 06:19:03.076797', '2026-12-14 06:19:03.076797'),
(162, 11, 16, 1048576, 'cf1cbf50e8a78e42e0aa84474f7b5d8ff563e0d691fc84a79c969d3abe222c0f', '199389be076c73243d85fc5e519a2c30/chunk-16', '2026-12-14 06:19:03.123891', '2026-12-14 06:19:03.123891'),
(163, 11, 17, 1048576, '3c9f48fed1ac572e08bc9471483d322f8d4662d29f74d16b3e9d18549a15c45a', '199389be076c73243d85fc5e519a2c30/chunk-17', '2026-12-14 06:19:03.173396', '2026-12-14 06:19:03.173396'),
(164, 11, 18, 1048576, '4443e4f9908d3371f75fcbaa1aa4713574b11f6e3f9e96ad242542c5bec1439c', '199389be076c73243d85fc5e519a2c30/chunk-18', '2026-12-14 06:19:03.209588', '2026-12-14 06:19:03.209588'),
(165, 11, 19, 1048576, 'a4d69c59dff38e4b63ad1fc0a23c02d46aa27424c68daa049c5c32e5b8038766', '199389be076c73243d85fc5e519a2c30/chunk-19', '2026-12-14 06:19:03.260321', '2026-12-14 06:19:03.260321'),
(166, 11, 20, 1048576, '6b5776b2ce244655142956bc3d2c7332a9c57b71fbf0fd139f5c6e93c6360015', '199389be076c73243d85fc5e519a2c30/chunk-20', '2026-12-14 06:19:03.310392', '2026-12-14 06:19:03.310392'),
(167, 11, 21, 1048576, '2a4cdfe01064a82288e126f1a55067c43b70510a4a428b2e6038504dfe6e3be4', '199389be076c73243d85fc5e519a2c30/chunk-21', '2026-12-14 06:19:03.344664', '2026-12-14 06:19:03.344664'),
(168, 11, 22, 1048576, '00539b67bd2b443eb09d144aa1d3578e734a7ff599963f3539842aa87e40d921', '199389be076c73243d85fc5e519a2c30/chunk-22', '2026-12-14 06:19:03.393876', '2026-12-14 06:19:03.393876'),
(169, 11, 23, 1048576, '82b759a1be3ca079dbe06c3ad2addfccd14b74b77c8cb2b5d17a3345b46bc12e', '199389be076c73243d85fc5e519a2c30/chunk-23', '2026-12-14 06:19:03.457733', '2026-12-14 06:19:03.457733'),
(170, 11, 24, 1048576, '0737717ef818451a4271ce6171f7d04e10906a9855d3261503771ce52a98379f', '199389be076c73243d85fc5e519a2c30/chunk-24', '2026-12-14 06:19:03.491303', '2026-12-14 06:19:03.491303'),
(171, 11, 25, 1048576, '34e70a2cdf2a36ca2f75fe2fdc44e65669ec737e8c715856e71346eda48c794a', '199389be076c73243d85fc5e519a2c30/chunk-25', '2026-12-14 06:19:03.541663', '2026-12-14 06:19:03.541663'),
(172, 11, 26, 1048576, '84fc5fb68d302a7992a8d2e949aa9aefa24f35598ba7c2caa32241e5480c4b61', '199389be076c73243d85fc5e519a2c30/chunk-26', '2026-12-14 06:19:03.574658', '2026-12-14 06:19:03.574658'),
(173, 11, 27, 1048576, 'b07b3e1d8a65a8ac4169271d97d3b24c2966c98e686d6c19ac458cc7cdfec182', '199389be076c73243d85fc5e519a2c30/chunk-27', '2026-12-14 06:19:03.652870', '2026-12-14 06:19:03.652870'),
(174, 11, 28, 1048576, '43db673ef7f923ade729279dd0e86dbf2ca1225f0a1751a391d95410e1f1af30', '199389be076c73243d85fc5e519a2c30/chunk-28', '2026-12-14 06:19:03.691306', '2026-12-14 06:19:03.691306'),
(175, 11, 29, 1048576, 'd288f569e0d2037f46f3fa315835f65c8c775cf76fbbb4b67b35fcda4bdb3efd', '199389be076c73243d85fc5e519a2c30/chunk-29', '2026-12-14 06:19:03.740676', '2026-12-14 06:19:03.740676'),
(176, 11, 30, 1048576, '0b4fb90aba365eca7a65fd26e41a1bdcdea5b49747e29d506bd56f5542083490', '199389be076c73243d85fc5e519a2c30/chunk-30', '2026-12-14 06:19:03.774343', '2026-12-14 06:19:03.774343'),
(177, 11, 31, 1048576, '99d1228772da908f0152d6314ab1a6078e48dd51a2adac485dc6c03dbd8f035a', '199389be076c73243d85fc5e519a2c30/chunk-31', '2026-12-14 06:19:03.807772', '2026-12-14 06:19:03.807772'),
(178, 11, 32, 1048576, '31f54e8a0ae87b8b4f79aa67c6d22f56734a4878d164499a2242d56a5bbbb55d', '199389be076c73243d85fc5e519a2c30/chunk-32', '2026-12-14 06:19:03.833554', '2026-12-14 06:19:03.833554'),
(179, 11, 33, 1048576, '061289e288490de49aa6db4969b11069a1c8f726bd4e2c943f387e334baf6a9e', '199389be076c73243d85fc5e519a2c30/chunk-33', '2026-12-14 06:19:03.890114', '2026-12-14 06:19:03.890114'),
(180, 11, 34, 1048576, 'd628c138cf1db8b21954a4a4d9280def678fa25c4c23484773f12ef3fa6f3c13', '199389be076c73243d85fc5e519a2c30/chunk-34', '2026-12-14 06:19:03.913279', '2026-12-14 06:19:03.913279'),
(181, 11, 35, 1048576, 'c914d2344c5691fc970b2b1de8b680ae4d6f5caf633fd48223b4b9d4cb264825', '199389be076c73243d85fc5e519a2c30/chunk-35', '2026-12-14 06:19:03.957774', '2026-12-14 06:19:03.957774'),
(182, 11, 36, 1048576, '49de29b333b4937a04d251018c3968b5164cdeed406da15963198be3f9ef4bda', '199389be076c73243d85fc5e519a2c30/chunk-36', '2026-12-14 06:19:04.004838', '2026-12-14 06:19:04.004838'),
(183, 11, 37, 1048576, '2ca745ba3af46414d4f22237bcb1d382e76f3b273be21e038da6cca69b8e7c32', '199389be076c73243d85fc5e519a2c30/chunk-37', '2026-12-14 06:19:04.042988', '2026-12-14 06:19:04.042988'),
(184, 11, 38, 1048576, 'e513f9268572f932bcf13022943be9d43bad293f9ec93a072e7bd7927b6c68d1', '199389be076c73243d85fc5e519a2c30/chunk-38', '2026-12-14 06:19:04.090497', '2026-12-14 06:19:04.090497'),
(185, 11, 39, 1048576, '338889f10c64f1b1be1704898b3920377f1514eb33dc91bf18885dd3143c25fe', '199389be076c73243d85fc5e519a2c30/chunk-39', '2026-12-14 06:19:04.123905', '2026-12-14 06:19:04.123905'),
(186, 11, 40, 1048576, '8670e24cbba17de8fb89300bc1e06c1c9460603adacc4f2e93549f3545c76bf0', '199389be076c73243d85fc5e519a2c30/chunk-40', '2026-12-14 06:19:04.171744', '2026-12-14 06:19:04.171744'),
(187, 11, 41, 1048576, '2b76d075239bd677d4352bfc655a19522afe28891bae8b3d7e3f112f7c0e8721', '199389be076c73243d85fc5e519a2c30/chunk-41', '2026-12-14 06:19:04.207797', '2026-12-14 06:19:04.207797'),
(188, 11, 42, 1048576, '76baf070ef35913e22d6a574450a7450b763d787b83a8e755f83a679b9592830', '199389be076c73243d85fc5e519a2c30/chunk-42', '2026-12-14 06:19:04.241026', '2026-12-14 06:19:04.241026'),
(189, 11, 43, 1048576, '82be07f30627056f04bceb36c75a5d0ee1fb45083d654f6c74ad10d0d02fe89a', '199389be076c73243d85fc5e519a2c30/chunk-43', '2026-12-14 06:19:04.274355', '2026-12-14 06:19:04.274355'),
(190, 11, 44, 1048576, '82ad3d725c5dc7e3ffd4825fe88d52c1af20eb6dfb5155dc2ca0fe78aa9f657b', '199389be076c73243d85fc5e519a2c30/chunk-44', '2026-12-14 06:19:04.323222', '2026-12-14 06:19:04.323222'),
(191, 11, 45, 1048576, 'c5b1040f7581c074860fc0c23ec09969ebfe529b8083c20c6c12e4f3d5295062', '199389be076c73243d85fc5e519a2c30/chunk-45', '2026-12-14 06:19:04.357464', '2026-12-14 06:19:04.357464'),
(192, 11, 46, 1048576, 'e7b131e152635ffe195fca403afc11cc8923f26feb47aabbdb1f2ee099340227', '199389be076c73243d85fc5e519a2c30/chunk-46', '2026-12-14 06:19:04.390833', '2026-12-14 06:19:04.390833'),
(193, 11, 47, 1048576, 'cac144404f6482ad1bbc83ad5098eaf27cd254e2b2b858aa78a9c59b412e30bb', '199389be076c73243d85fc5e519a2c30/chunk-47', '2026-12-14 06:19:04.424104', '2026-12-14 06:19:04.424104'),
(194, 11, 48, 1048576, 'f52dabff52ce2f6d735c46a788f2d34f768bf45baba3e154864e4b453032b22e', '199389be076c73243d85fc5e519a2c30/chunk-48', '2026-12-14 06:19:04.462071', '2026-12-14 06:19:04.462071'),
(195, 11, 49, 1048576, 'd4dab390f2f60fc9a4ecb22ba979011d9372d12d1df097c5e95c61fad386cd4c', '199389be076c73243d85fc5e519a2c30/chunk-49', '2026-12-14 06:19:04.508050', '2026-12-14 06:19:04.508050'),
(196, 11, 50, 1048576, '97f7249685af821ea1399536306105a2b7c9b672988f6dd5f764c7bf212e715a', '199389be076c73243d85fc5e519a2c30/chunk-50', '2026-12-14 06:19:04.542341', '2026-12-14 06:19:04.542341'),
(197, 11, 51, 1048576, 'c6aaf839a194b4e31c2ff677161b3bda1cbdb808c91cedf78b8fdaa9635fef69', '199389be076c73243d85fc5e519a2c30/chunk-51', '2026-12-14 06:19:04.584880', '2026-12-14 06:19:04.584880'),
(198, 11, 52, 1048576, '0ae91001563428d94c0ac452889f2e5d00e576e154e3f3800fa811b0cd678dd3', '199389be076c73243d85fc5e519a2c30/chunk-52', '2026-12-14 06:19:04.632712', '2026-12-14 06:19:04.632712'),
(199, 11, 53, 1048576, 'b6efe38507af3bb5b1776988c9956c3425abb59bf6a49c1baac3c0fba48d699e', '199389be076c73243d85fc5e519a2c30/chunk-53', '2026-12-14 06:19:04.690920', '2026-12-14 06:19:04.690920'),
(200, 11, 54, 1048576, '41dfee066eefe0d11348df7d17b0350350e3a6fd6d9676611478b25cbc49b395', '199389be076c73243d85fc5e519a2c30/chunk-54', '2026-12-14 06:19:04.739481', '2026-12-14 06:19:04.739481'),
(201, 11, 55, 1048576, 'aa330b029d8e11892a5e432a0285368722ab30f9d4e2d8639667f2242f41be7f', '199389be076c73243d85fc5e519a2c30/chunk-55', '2026-12-14 06:19:04.787213', '2026-12-14 06:19:04.787213'),
(202, 11, 56, 1048576, '0712be8fff55c3bf2035d115f2720ae6b2a2ca94487a69447cf7d5f09ec0fddb', '199389be076c73243d85fc5e519a2c30/chunk-56', '2026-12-14 06:19:04.834154', '2026-12-14 06:19:04.834154'),
(203, 11, 57, 1048576, '7a800b68f5b14cedf968b121b2dc16d07f5d38d03dc43073fe782c42b615de07', '199389be076c73243d85fc5e519a2c30/chunk-57', '2026-12-14 06:19:04.872714', '2026-12-14 06:19:04.872714'),
(204, 11, 58, 1048576, '6a40ca9afd79afa486d055181ce0e84ef4fdfc7f1d992462a96effebdbad688c', '199389be076c73243d85fc5e519a2c30/chunk-58', '2026-12-14 06:19:04.907411', '2026-12-14 06:19:04.907411'),
(205, 11, 59, 1048576, 'd97d0a6e68c33615a2996326d0718faf95109deae7d8f6f76e20c9b66516d341', '199389be076c73243d85fc5e519a2c30/chunk-59', '2026-12-14 06:19:04.940532', '2026-12-14 06:19:04.940532'),
(206, 11, 60, 1048576, 'd66318d38dbe892a840619895f2a9675320559ba5fbf37a5d6796b2ae136ac0d', '199389be076c73243d85fc5e519a2c30/chunk-60', '2026-12-14 06:19:04.973968', '2026-12-14 06:19:04.973968'),
(207, 11, 61, 1048576, 'b4d6198e23d3c64f2add10bb67486f21c528ceffece8b1e324f3caa782a9ecaa', '199389be076c73243d85fc5e519a2c30/chunk-61', '2026-12-14 06:19:05.024712', '2026-12-14 06:19:05.024712'),
(208, 11, 62, 817409, 'ddebc95228b9de3c78883dfdd8a17d71e1212e1e2c15ec9ec10bf85bd93c88c0', '199389be076c73243d85fc5e519a2c30/chunk-62', '2026-12-14 06:19:05.056760', '2026-12-14 06:19:05.056760'),
(209, 12, 0, 1048576, 'a55bf7aa2021df2bfd7c9c74f20378c2e6f70a9335e51ea1ff84ab786ed2faf6', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-0', '2026-12-14 06:56:24.026967', '2026-12-14 06:56:24.026967'),
(210, 12, 1, 1048576, '670103b5fa7efe356e7fa6f52ac81a44dfeba6a14e30bf274d5530740392d779', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-1', '2026-12-14 06:56:24.061375', '2026-12-14 06:56:24.061375'),
(211, 12, 2, 1048576, 'd3397b69b542a11137f6fbef4db89f1b8a6ce22c552c32d4d269cfda7e7c715a', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-2', '2026-12-14 06:56:24.112057', '2026-12-14 06:56:24.112057'),
(212, 12, 3, 1048576, 'fb062067ab78e20feff88ccdcc1b09145ffa269c0bf88470e26f651eec4dc4bf', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-3', '2026-12-14 06:56:24.161586', '2026-12-14 06:56:24.161586'),
(213, 12, 4, 1048576, '5604bb73d213aa78b9c69d558ea195b897f56dac4abb383bac06566fb6ce2e3b', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-4', '2026-12-14 06:56:24.195154', '2026-12-14 06:56:24.195154'),
(214, 12, 5, 1048576, '951d66d737de1c396d2084887988c322ee64257bae6a300df0bfece4e85cfcad', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-5', '2026-12-14 06:56:24.253419', '2026-12-14 06:56:24.253419'),
(215, 12, 6, 1048576, '38f40837a64643a34018197e82c56c2720cc6348e33e082e3304100359f721e6', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-6', '2026-12-14 06:56:24.309996', '2026-12-14 06:56:24.309996'),
(216, 12, 7, 1048576, 'a9be790d46f4592a1c4437ead9273b1ae540f40eade8009e768a90d1e4f862e4', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-7', '2026-12-14 06:56:24.344264', '2026-12-14 06:56:24.344264'),
(217, 12, 8, 1048576, '768a89bdef9c87d8e4a54cf8db92cb08f752cbe811a3626fcf854045b2ee49af', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-8', '2026-12-14 06:56:24.392918', '2026-12-14 06:56:24.392918'),
(218, 12, 9, 1048576, 'dd28c82b134fcd976e61ff59e960c9a08ee2e02c515078293fc1b8fb6b03c7d5', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-9', '2026-12-14 06:56:24.478198', '2026-12-14 06:56:24.478198'),
(219, 12, 10, 1048576, '0e3a121f23fb34ba40e277e98b448b85a2045aaf19381b28ada8a4a3b1d4e021', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-10', '2026-12-14 06:56:24.528332', '2026-12-14 06:56:24.528332'),
(220, 12, 11, 1048576, 'b1bbd1fe6a442d1e5d88125cfce7b46ca77eec851af4f7697945a37929c2b02c', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-11', '2026-12-14 06:56:24.576047', '2026-12-14 06:56:24.576047'),
(221, 12, 12, 1048576, '13ef2812647e459b59b8584e6587cb27019b1ee94d9a9c17aed1b29ba4769b53', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-12', '2026-12-14 06:56:24.610237', '2026-12-14 06:56:24.610237'),
(222, 12, 13, 1048576, '94f231aa042059bf6ce2575d4aaeaecb21ddc5c3f7b900c66199d7e40e19c1f8', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-13', '2026-12-14 06:56:24.643718', '2026-12-14 06:56:24.643718'),
(223, 12, 14, 1048576, '48bcd65ea7ba36b66b1aacee07f7097c9fe8012a0a98a6b42b4f1636c6e73181', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-14', '2026-12-14 06:56:24.676940', '2026-12-14 06:56:24.676940'),
(224, 12, 15, 1048576, 'a65701e15ef5bd3fcaea885a5736a5b987ae03627abd1cd3c7da0ce6248250f1', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-15', '2026-12-14 06:56:24.710825', '2026-12-14 06:56:24.710825'),
(225, 12, 16, 1048576, '2b632957e75f734c1827c027438a0712436e1c3b889ce086aa9378b30014c5c1', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-16', '2026-12-14 06:56:24.759203', '2026-12-14 06:56:24.759203'),
(226, 12, 17, 1048576, 'bc09ada95899ab1a0aebb096b4f46088dcfc2751b9d6f8404cad86f42b4d6221', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-17', '2026-12-14 06:56:24.794115', '2026-12-14 06:56:24.794115'),
(227, 12, 18, 1048576, '69c86bb7b050209964249b84614cb51d2d6b9d1e94b8755dc94c50f328234102', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-18', '2026-12-14 06:56:24.842559', '2026-12-14 06:56:24.842559'),
(228, 12, 19, 1048576, 'ee316dbaf3d8e281fa6539bd356c4208cb907b3a56f5226d3aefde5247c5695f', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-19', '2026-12-14 06:56:24.876944', '2026-12-14 06:56:24.876944'),
(229, 12, 20, 1048576, 'b77af19d43645cd5304163f442d308ef411c26f95a4975c98f1ce33c66419ba4', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-20', '2026-12-14 06:56:24.926039', '2026-12-14 06:56:24.926039'),
(230, 12, 21, 1048576, '1bb6b3ff45c2c16234fecbd923af8c861cc4839af89a6e14bd6cc752eb112d4a', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-21', '2026-12-14 06:56:24.975968', '2026-12-14 06:56:24.975968'),
(231, 12, 22, 1048576, 'eccf07ea4d86cc7b02b08f9b770bfc69181451d8f3c5dc6019964418f54f33b2', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-22', '2026-12-14 06:56:25.012674', '2026-12-14 06:56:25.012674'),
(232, 12, 23, 1048576, 'd65b10dabc62e9773f9665f4323667c4877967355ab1a6574725326a1aa120ff', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-23', '2026-12-14 06:56:25.059727', '2026-12-14 06:56:25.059727'),
(233, 12, 24, 1048576, 'ca98d916913b8d318c1943d75d144f38c8d1747dcb535db520a6b722e3f89a41', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-24', '2026-12-14 06:56:25.093313', '2026-12-14 06:56:25.093313'),
(234, 12, 25, 1048576, '5279266cdc521d299d81a4a1cb2a0366ecb9239a8ddd084592d151d599fccd93', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-25', '2026-12-14 06:56:25.142217', '2026-12-14 06:56:25.142217'),
(235, 12, 26, 1048576, 'c65cb6b0faafc01aeb91f8be604a9daf13b864b7f545f7dc0a778892386aef8a', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-26', '2026-12-14 06:56:25.192426', '2026-12-14 06:56:25.192426'),
(236, 12, 27, 1048576, '30eca604a287e692b5ab82059aa9738d85c16ec201e7e37911818fd8b0b8753d', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-27', '2026-12-14 06:56:25.242702', '2026-12-14 06:56:25.242702'),
(237, 12, 28, 1048576, '515d8b8c00bd9bee9db44e3d5cf0929a9281c4934a085b19825971e47126f1ff', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-28', '2026-12-14 06:56:25.291702', '2026-12-14 06:56:25.291702'),
(238, 12, 29, 1048576, '55c4a6d72d55e2df1fcb62f91e427c53b7e89d485042a7e78d3ecc863750a25c', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-29', '2026-12-14 06:56:25.327088', '2026-12-14 06:56:25.327088'),
(239, 12, 30, 1048576, '86eb7c5eab3b73b38fb7492badbbbc818108132d40d4e9d84ab9f1716af954f9', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-30', '2026-12-14 06:56:25.359903', '2026-12-14 06:56:25.359903'),
(240, 12, 31, 1048576, '73643a34605764de3bb2635994b17bbf13fa7e136c1d93963eba2646a760b4af', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-31', '2026-12-14 06:56:25.393431', '2026-12-14 06:56:25.393431'),
(241, 12, 32, 1048576, '160796a201aa37a04b052b5c2ca3e7ae4cb9b8e02b8a903e8b5728967b1e3aa5', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-32', '2026-12-14 06:56:25.442380', '2026-12-14 06:56:25.442380'),
(242, 12, 33, 1048576, '50ab14fe0432db981e60dcbfa33fdf3213bdd0d80b9ad6fb8c2a19d93257b879', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-33', '2026-12-14 06:56:25.476498', '2026-12-14 06:56:25.476498'),
(243, 12, 34, 1048576, 'c7f254b8d711569ee3ddb47af6f3721106c147fbdea3be5cee8d99945c8bb696', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-34', '2026-12-14 06:56:25.509861', '2026-12-14 06:56:25.509861'),
(244, 12, 35, 1048576, 'b1562180dadcdf89373c77e0944752ffef4211c520356ee808f2afd474129cbc', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-35', '2026-12-14 06:56:25.543173', '2026-12-14 06:56:25.543173'),
(245, 12, 36, 1048576, '38575a1c0a216418d3cef6a4ccf1686f42080dd0cea982806c969ccf890164ff', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-36', '2026-12-14 06:56:25.591891', '2026-12-14 06:56:25.591891'),
(246, 12, 37, 1048576, '3aff897414f0e7b54950494f05bf4ead3720c0a1e4e9f16756bdb540588da268', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-37', '2026-12-14 06:56:25.626644', '2026-12-14 06:56:25.626644'),
(247, 12, 38, 1048576, '5416bfcc7eb7328bd2ef2e77a333ac4b9de214ee146d622d1e9fe535a4b616ae', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-38', '2026-12-14 06:56:25.706895', '2026-12-14 06:56:25.706895'),
(248, 12, 39, 1048576, 'ca55a2dca5db9ef10ce0d3dbd7384f85cbf163de545e3470063c2892f99f830a', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-39', '2026-12-14 06:56:25.759419', '2026-12-14 06:56:25.759419'),
(249, 12, 40, 1048576, '10f75d2b5c404ebebf819b5fac3a4a8a181eb5a486561a069f4004732d6ff1c5', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-40', '2026-12-14 06:56:25.808864', '2026-12-14 06:56:25.808864'),
(250, 12, 41, 1048576, '7e0eb771466187f1b230c55040dd01158fea70bd9223e0195a86fd79bb61b645', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-41', '2026-12-14 06:56:25.897150', '2026-12-14 06:56:25.897150'),
(251, 12, 42, 1048576, 'eed68584f51a24a8b3c49e62fcb8e77fdfdde102b0c3f115abaf4232a40f43fe', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-42', '2026-12-14 06:56:25.928983', '2026-12-14 06:56:25.928983'),
(252, 12, 43, 1048576, '09deaa7fba7409876379b7f765272f40fafe4bcb13a1fb6dafea6567f173f9ae', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-43', '2026-12-14 06:56:25.976627', '2026-12-14 06:56:25.976627'),
(253, 12, 44, 1048576, '5c7acc5057fe91bfef9221556d8c49af313c3201e2f54960cb1610bf3bd85f17', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-44', '2026-12-14 06:56:26.028752', '2026-12-14 06:56:26.028752'),
(254, 12, 45, 1048576, '123f627edf8856cc19daac25176e4e9bd6a51966822fbf9ee9ff1d27e70e0280', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-45', '2026-12-14 06:56:26.059794', '2026-12-14 06:56:26.059794'),
(255, 12, 46, 1048576, '0deb4f6e6c7d0aab8a0c553e1a4293934e7fd39470083d5d3907a95c48a10fc4', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-46', '2026-12-14 06:56:26.092966', '2026-12-14 06:56:26.092966'),
(256, 12, 47, 1048576, '7513d8a9a0476c7b7c5df0f18d2f21a691032eb368c55933b811f636e0293c83', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-47', '2026-12-14 06:56:26.126789', '2026-12-14 06:56:26.126789'),
(257, 12, 48, 1048576, 'fe2e149307ca3ece160032a4e0187339a6a1a77e7e2f63a8a52504856c6ce315', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-48', '2026-12-14 06:56:26.177421', '2026-12-14 06:56:26.177421'),
(258, 12, 49, 1048576, '7fb325f1a913c552d1f4228beccbf4f121d6607e53d12bd918cb2a9912082956', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-49', '2026-12-14 06:56:26.225098', '2026-12-14 06:56:26.225098'),
(259, 12, 50, 1048576, 'badd0e27159046d12c520e3066ef23bbe7691e59c6ad1b0e39d9a3e8bce24559', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-50', '2026-12-14 06:56:26.259015', '2026-12-14 06:56:26.259015'),
(260, 12, 51, 1048576, '827ea73a4c98d639e62be134185ec996816b8f0d530f8551a278dd994263aa61', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-51', '2026-12-14 06:56:26.292544', '2026-12-14 06:56:26.292544'),
(261, 12, 52, 1048576, 'a894777c040fa54d04274f9f45c5647c28e0c7f86561c9cde1227add7b40adff', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-52', '2026-12-14 06:56:26.326873', '2026-12-14 06:56:26.326873'),
(262, 12, 53, 1048576, '1fdf91b26ee00856245087b34109bf3f92012244b6e3f69b76bc618024529f1c', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-53', '2026-12-14 06:56:26.374919', '2026-12-14 06:56:26.374919'),
(263, 12, 54, 1048576, '512e35d6113114a56a2f3025b542b120ef548ca319f8c350ec2937d2555e9a57', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-54', '2026-12-14 06:56:26.409174', '2026-12-14 06:56:26.409174'),
(264, 12, 55, 1048576, '97b39105e6e7636ce46d5bea3f5873460a726d61edbf2f6b1c8ca6be27b2c809', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-55', '2026-12-14 06:56:26.442206', '2026-12-14 06:56:26.442206'),
(265, 12, 56, 1048576, 'ed88d037cc4026ddb75cc13303d42e33f5ba1752d1949744addd5ddad3f79d15', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-56', '2026-12-14 06:56:26.476598', '2026-12-14 06:56:26.476598'),
(266, 12, 57, 1048576, '23d270a6efeeff1bad05e2e058c774b22f0e151667129409ee8ca7c6b5a13104', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-57', '2026-12-14 06:56:26.523395', '2026-12-14 06:56:26.523395'),
(267, 12, 58, 1048576, '8baeaac2ad22b1bfcb82ac5b3bff5eb024da3ecbdd5770f63842c76dd65c698c', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-58', '2026-12-14 06:56:26.611874', '2026-12-14 06:56:26.611874'),
(268, 12, 59, 1048576, '8c640e6a135772ccb96ca10724cabe2dea17939159e95b8cf26e454eb6c2dfbd', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-59', '2026-12-14 06:56:26.642812', '2026-12-14 06:56:26.642812'),
(269, 12, 60, 1048576, '99c70f1e02e9819adfbd389f9131d3b611c8165f3bcb8957648c763c2ffd03f3', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-60', '2026-12-14 06:56:26.689959', '2026-12-14 06:56:26.689959'),
(270, 12, 61, 1048576, 'cb95a512c278c14728315a4bbf0714a2c3d27bd848eeacaba2f40061bf8e7611', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-61', '2026-12-14 06:56:26.741415', '2026-12-14 06:56:26.741415'),
(271, 12, 62, 1048576, '22847e0f32bf774763634e2f192bb8d0c621fcd46302ab864cda1d09880af5bb', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-62', '2026-12-14 06:56:26.775556', '2026-12-14 06:56:26.775556'),
(272, 12, 63, 1048576, '04d3945d670e6fcfd0b885cde4ec82e6832a1850eca7a18a6f34af130ea3ecec', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-63', '2026-12-14 06:56:26.808596', '2026-12-14 06:56:26.808596'),
(273, 12, 64, 1048576, '1f65dc3fe8495423057518b92d5c20a6be66dcc41c56eccfe13cb4047e8a531b', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-64', '2026-12-14 06:56:26.842054', '2026-12-14 06:56:26.842054'),
(274, 12, 65, 1048576, 'c28e7ca48de493ffff5f917b21c4a166674f67be27ec5e249fd393bb4319c235', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-65', '2026-12-14 06:56:26.875966', '2026-12-14 06:56:26.875966'),
(275, 12, 66, 1048576, '9070b0fd0a22ea39985d9eb45101c654058c6f4ce098a6bc00875c47157c1c9d', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-66', '2026-12-14 06:56:26.898284', '2026-12-14 06:56:26.898284'),
(276, 12, 67, 1048576, '26f0cb9bc502ecd16997cbd77ae943f133dfaba7ce27214317c5c5d078760ec7', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-67', '2026-12-14 06:56:26.942700', '2026-12-14 06:56:26.942700'),
(277, 12, 68, 1048576, 'abf263046d01cf8ac6a965bca41634333c03e330d7ba64f84b1fa13ff7d993c5', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-68', '2026-12-14 06:56:26.975897', '2026-12-14 06:56:26.975897'),
(278, 12, 69, 1048576, 'd37aae5389a55ead8d61378310707990ca82bedc203a14cc87af5f71ea0af3b4', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-69', '2026-12-14 06:56:27.030869', '2026-12-14 06:56:27.030869'),
(279, 12, 70, 1048576, 'c4aea14b159f9780a93ad4cd75384ddf63d28ee026c00be082773921bbf66abd', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-70', '2026-12-14 06:56:27.074685', '2026-12-14 06:56:27.074685'),
(280, 12, 71, 1048576, 'a9b77fa705dcb831629d1a249121aefeea03a0d612fd58915bfa131ecf233b82', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-71', '2026-12-14 06:56:27.109031', '2026-12-14 06:56:27.109031'),
(281, 12, 72, 1048576, 'a3732b979c1ab8431e9c3e938b28100ff9ddb35c25791545ea86a88c43f83af5', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-72', '2026-12-14 06:56:27.142304', '2026-12-14 06:56:27.142304'),
(282, 12, 73, 1048576, '4f64310d9e9ed668d29de8abb6fe52978c53f0542e749a97a10230b5fd221189', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-73', '2026-12-14 06:56:27.175637', '2026-12-14 06:56:27.175637'),
(283, 12, 74, 1048576, '285d0e0857ad9e532af02ff552bbafbae0c1aabf05c088473f735eba94010876', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-74', '2026-12-14 06:56:27.224455', '2026-12-14 06:56:27.224455'),
(284, 12, 75, 1048576, '2dcfbe32e1b452d81e2134d2f7f7bcca09cf852a479689c648560c648420b7e9', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-75', '2026-12-14 06:56:27.259140', '2026-12-14 06:56:27.259140'),
(285, 12, 76, 1048576, '65db2fa4edd4cd807c66a18a591468a85f22b9b8c7927bbd3ede50d4f48ccea1', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-76', '2026-12-14 06:56:27.307944', '2026-12-14 06:56:27.307944'),
(286, 12, 77, 1048576, '30c1922454cba647c7b75291680901d355f6cd7af828a0eddfc52bbdb3ae92ea', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-77', '2026-12-14 06:56:27.388587', '2026-12-14 06:56:27.388587'),
(287, 12, 78, 1048576, '61a45934241f0d7c4f3f48a6f89c75a38c44a83d5ad1484015af288b0b52adb3', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-78', '2026-12-14 06:56:27.444777', '2026-12-14 06:56:27.444777'),
(288, 12, 79, 1048576, '0e3e4d424d31c055a49eaf19dd552195b53dceb5ba733d034f41a4b1b79f6cac', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-79', '2026-12-14 06:56:27.491820', '2026-12-14 06:56:27.491820'),
(289, 12, 80, 1048576, '73e1aec8d7f7e0f18eeac2ebdb97920ede630b4e14fa8230d6c366ab81bd22dd', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-80', '2026-12-14 06:56:27.525652', '2026-12-14 06:56:27.525652'),
(290, 12, 81, 1048576, 'e3cbe62a6fa3bac1bf6390bd971ea77435e2249a1ef983e320df3aae7b3cf522', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-81', '2026-12-14 06:56:27.559039', '2026-12-14 06:56:27.559039'),
(291, 12, 82, 1048576, '219705fd5da7cf127c34187318bc9deaf696c35267ec79e4d218ea41bff7d7a8', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-82', '2026-12-14 06:56:27.592350', '2026-12-14 06:56:27.592350'),
(292, 12, 83, 1048576, '8012cb96fe8bf8c8b85936f57e38a89bc0e14f894d55fcc144397dfd17dd1363', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-83', '2026-12-14 06:56:27.625365', '2026-12-14 06:56:27.625365'),
(293, 12, 84, 1048576, '4ed0039f695024ba2d46ecb21fb5958da95fda9280c8753befb370720a6038e9', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-84', '2026-12-14 06:56:27.658832', '2026-12-14 06:56:27.658832'),
(294, 12, 85, 1048576, '0134cf79708a3b4d1378012866f2642d136dfb54d82a3fff9f8f85cfe6dc094b', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-85', '2026-12-14 06:56:27.691980', '2026-12-14 06:56:27.691980'),
(295, 12, 86, 1048576, '9748809b8bc55cf306db096567049daeef0e31f36978dccd38b7e08698ed9bcd', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-86', '2026-12-14 06:56:27.725902', '2026-12-14 06:56:27.725902'),
(296, 12, 87, 1048576, 'ffd81960e3822517b657346f1e4f6f61ea8ea14fda00a6427027d34b959de264', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-87', '2026-12-14 06:56:27.758289', '2026-12-14 06:56:27.758289'),
(297, 12, 88, 1048576, '2665ff33d8c44edc7a349956b3efba44fa3fcc4a582fa8cc257a6ad61d84533a', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-88', '2026-12-14 06:56:27.807716', '2026-12-14 06:56:27.807716');
INSERT INTO `upload_chunks` (`id`, `upload_id`, `chunk_no`, `size_bytes`, `sha256`, `object_key`, `created_at`, `updated_at`) VALUES
(298, 12, 89, 1048576, '1d752eb42a5a2fdd8539c819a20312a7eae6fc80040d84b1a20e193841dec0c6', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-89', '2026-12-14 06:56:27.841714', '2026-12-14 06:56:27.841714'),
(299, 12, 90, 1048576, '9a1d2ae96a9d44ec43d3ac0a0f26a02caed480312b8a5fc050436f07171b240d', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-90', '2026-12-14 06:56:27.875563', '2026-12-14 06:56:27.875563'),
(300, 12, 91, 1048576, 'f284cf67bae5a99d4456e309f06751b3a86867aa98d409ec3d4744fe55cc65e9', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-91', '2026-12-14 06:56:27.908933', '2026-12-14 06:56:27.908933'),
(301, 12, 92, 1048576, 'bd21ea2da5c2ac3e6248026bbd4d3e286a996ab17a5af08ad93d17af5680d5fe', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-92', '2026-12-14 06:56:27.942091', '2026-12-14 06:56:27.942091'),
(302, 12, 93, 1048576, '2bc9b0dc1d0aff49f6df4b1af28f08c02dc47759be8ad1355a3067fb64374075', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-93', '2026-12-14 06:56:27.975508', '2026-12-14 06:56:27.975508'),
(303, 12, 94, 1048576, '854633b12caf1817f422ab9a95a98ea991917de7cd8de049333c25da3b899e06', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-94', '2026-12-14 06:56:28.049512', '2026-12-14 06:56:28.049512'),
(304, 12, 95, 1048576, 'd346b97dae4e6653a0bcc7d71136bb86102b8275b750729000df2828059b917c', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-95', '2026-12-14 06:56:28.090365', '2026-12-14 06:56:28.090365'),
(305, 12, 96, 1048576, 'b1ce6857e00d4504d99ff311136d520c77702965e671e3b9443901c2ba68a115', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-96', '2026-12-14 06:56:28.125641', '2026-12-14 06:56:28.125641'),
(306, 12, 97, 1048576, 'f9b8bc1059844fafb682157c82acf63aa45fd6eb321a0bd353c80e1ba73c6a72', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-97', '2026-12-14 06:56:28.151358', '2026-12-14 06:56:28.151358'),
(307, 12, 98, 1048576, '9a75a486df258e100da596521db6b9ec8f7c81da5796b2410f773a27ae2840c6', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-98', '2026-12-14 06:56:28.183411', '2026-12-14 06:56:28.183411'),
(308, 12, 99, 1048576, '594e292c1b4f41e4bcbad9c2e22289469c123aef2af99c4359352f2f866443e7', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-99', '2026-12-14 06:56:28.225582', '2026-12-14 06:56:28.225582'),
(309, 12, 100, 1048576, '97398b9872c1939562261567e563d547fb9a2e2ac047e5516cfac66ff4852fbb', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-100', '2026-12-14 06:56:28.258480', '2026-12-14 06:56:28.258480'),
(310, 12, 101, 1048576, 'b1a86b5bc1b2b2a889d3687a42e63db1bf8bb951aaadaa6f1d4416447076dc48', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-101', '2026-12-14 06:56:28.291942', '2026-12-14 06:56:28.291942'),
(311, 12, 102, 1048576, 'f3446c68f600417f71763e32a84970d9e4898fdb9bb303e56d723434da9f7908', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-102', '2026-12-14 06:56:28.314591', '2026-12-14 06:56:28.314591'),
(312, 12, 103, 1048576, 'b3122b78cc0888a947562ec429e9c4f13991fd028099cdb50e8991c76c4a4e8d', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-103', '2026-12-14 06:56:28.358724', '2026-12-14 06:56:28.358724'),
(313, 12, 104, 1048576, 'b731591bb6b9c9863d19cc1a02c35fc9b62cdf84026357e1962604ac96e7ca03', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-104', '2026-12-14 06:56:28.406201', '2026-12-14 06:56:28.406201'),
(314, 12, 105, 1048576, '52fa7ec520c9a86c781f6b309314939eeeecc818a9f583b7f97db10c138197c8', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-105', '2026-12-14 06:56:28.442141', '2026-12-14 06:56:28.442141'),
(315, 12, 106, 1048576, 'b284ea8526d4d9519880d2d00bf630a074f1d3b9743b728b0f24d28987df05a0', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-106', '2026-12-14 06:56:28.505402', '2026-12-14 06:56:28.505402'),
(316, 12, 107, 1048576, '4752c14e98318c6f6245a4371d7eaccfce1b5c34232e63e5e98bc669b0a63cc7', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-107', '2026-12-14 06:56:28.584358', '2026-12-14 06:56:28.584358'),
(317, 12, 108, 1048576, '93ff504ddf397067ef8dd5ef5d141e21f267fa8d4f54df2dbac6fbe83aefd112', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-108', '2026-12-14 06:56:28.624254', '2026-12-14 06:56:28.624254'),
(318, 12, 109, 1048576, '5af52be7056a4b9e93c2aaa0ad15e8470e20ca8eb2a94cbea71104971949b006', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-109', '2026-12-14 06:56:28.673155', '2026-12-14 06:56:28.673155'),
(319, 12, 110, 1048576, 'a667486c09004d55310ba22993595a8b855d530852184dcf6469654c3b42ad27', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-110', '2026-12-14 06:56:28.708156', '2026-12-14 06:56:28.708156'),
(320, 12, 111, 1048576, '2566370fe57bf3ee1f5d47e7baec09e379d10699f73196636572d2581c883d31', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-111', '2026-12-14 06:56:28.742117', '2026-12-14 06:56:28.742117'),
(321, 12, 112, 1048576, 'fe87b73b4687944b25ebed6f4353b7bd84a3f9d8550377350383600c54de3c3f', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-112', '2026-12-14 06:56:28.775734', '2026-12-14 06:56:28.775734'),
(322, 12, 113, 1048576, '82b0dac0274149c1d927fd422e82884c3b8d2f846656217eb7f53ea54a582bf8', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-113', '2026-12-14 06:56:28.823425', '2026-12-14 06:56:28.823425'),
(323, 12, 114, 1048576, '2741bb3eee494712a57a19364bcc05ffd443980dd8322a72b8b36eed967ab1c4', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-114', '2026-12-14 06:56:28.858884', '2026-12-14 06:56:28.858884'),
(324, 12, 115, 1048576, '1a8833c4a27af72e1f95d22bb2c43720999d1eacbb8d347ec5984319b1c7ee4d', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-115', '2026-12-14 06:56:28.907384', '2026-12-14 06:56:28.907384'),
(325, 12, 116, 1048576, 'd2a7d6fbb97f2eaf81c25e6d29c9a5781ce2e992e4ff2900d4b24dd4b0560746', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-116', '2026-12-14 06:56:28.988232', '2026-12-14 06:56:28.988232'),
(326, 12, 117, 1048576, '3de2e19e10cb09800535772b63d190bdea1614ef86caddd3723d076dc1ca6a32', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-117', '2026-12-14 06:56:29.046607', '2026-12-14 06:56:29.046607'),
(327, 12, 118, 1048576, '5ccdbd4f647aca89cd3762292ab4a7dbb906d185c141fb25fd9cf256c2cc8297', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-118', '2026-12-14 06:56:29.079044', '2026-12-14 06:56:29.079044'),
(328, 12, 119, 1048576, '06f1d3f3389433ce72cc346f5167de769a7506d6db865d1c96a8ee48ed15a511', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-119', '2026-12-14 06:56:29.124044', '2026-12-14 06:56:29.124044'),
(329, 12, 120, 1048576, '85e8460026249c4b1d163356fedac3bab70885689a7d240bf9e88028f687f4aa', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-120', '2026-12-14 06:56:29.157727', '2026-12-14 06:56:29.157727'),
(330, 12, 121, 1048576, '02de78ea25e82da94fae5eae56bb494bc60ec224a1b476e5cd72011254287939', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-121', '2026-12-14 06:56:29.191596', '2026-12-14 06:56:29.191596'),
(331, 12, 122, 1048576, 'c543f1ff655963835494cbde5b07cb7684d8fe6e6edf3b69179ef37a7d0594bb', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-122', '2026-12-14 06:56:29.241365', '2026-12-14 06:56:29.241365'),
(332, 12, 123, 1048576, 'b9352e98b2f38bc560a1ce5a9d394ee8d44dde28a75eec0a9b591eab9bd28a58', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-123', '2026-12-14 06:56:29.274927', '2026-12-14 06:56:29.274927'),
(333, 12, 124, 1048576, '75781ac25ad828ed53003b89cb2540abbe5817e176da8ed4308060ce7d8c2ff9', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-124', '2026-12-14 06:56:29.308173', '2026-12-14 06:56:29.308173'),
(334, 12, 125, 1048576, 'c25d8352d33281e0ee9452ade32838f92ac544df405dae87b35f9cb63b70b739', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-125', '2026-12-14 06:56:29.357242', '2026-12-14 06:56:29.357242'),
(335, 12, 126, 1048576, 'e99dd5f82ba5e8786244f9b072a12ee42ede4a9ad630f58da46cace5e84949e9', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-126', '2026-12-14 06:56:29.391564', '2026-12-14 06:56:29.391564'),
(336, 12, 127, 1048576, '11138b93c9b2796724976f8dfd295b191f27988350e3fc5fa9119ec75c6eda24', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-127', '2026-12-14 06:56:29.470560', '2026-12-14 06:56:29.470560'),
(337, 12, 128, 1048576, '7dbd1d5e5aef041eec4d608028a2722ef22524b4989cdc0978c83fee6e4b0913', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-128', '2026-12-14 06:56:29.508122', '2026-12-14 06:56:29.508122'),
(338, 12, 129, 1048576, 'd1e06b5c264d18ba84a88b4f291274e53121b17d95d8f235a03b2eb01ff25226', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-129', '2026-12-14 06:56:29.587090', '2026-12-14 06:56:29.587090'),
(339, 12, 130, 1048576, '381818af2223bd637fd280ccf52a243d3c9ccd6e83f2429667ec9875f0b3df14', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-130', '2026-12-14 06:56:29.623641', '2026-12-14 06:56:29.623641'),
(340, 12, 131, 1048576, '257eb4639da726b2b5b47e5a0f1a32b75f602b42a6797d1d13d11cd96406fee1', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-131', '2026-12-14 06:56:29.658223', '2026-12-14 06:56:29.658223'),
(341, 12, 132, 1048576, '16fbe2c000c7dc737f00c3d36ceb7940d4e472c2ccc7e29fc6c60e460acf93b9', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-132', '2026-12-14 06:56:29.707246', '2026-12-14 06:56:29.707246'),
(342, 12, 133, 1048576, '9fdbfde62ce03ba488e7bbec0ab9872e4e1b8f748878f01eda3a744fca74693f', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-133', '2026-12-14 06:56:29.741187', '2026-12-14 06:56:29.741187'),
(343, 12, 134, 1048576, '2f2a8eb49ce0137e7dee8c4d6436acdc33b6b6fcd332f51e848446aba7536c0a', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-134', '2026-12-14 06:56:29.774739', '2026-12-14 06:56:29.774739'),
(344, 12, 135, 1048576, '2588bb9e6026cfe33c8f8894775e0152da9dd5a4560b2c0b4f0fde86b2bf6d7d', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-135', '2026-12-14 06:56:29.807824', '2026-12-14 06:56:29.807824'),
(345, 12, 136, 1048576, '3ae32133363d73a5806569155436e9365c67437ab0374d296500aaf996c18d2d', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-136', '2026-12-14 06:56:29.854760', '2026-12-14 06:56:29.854760'),
(346, 12, 137, 1048576, '22deefd767bde50fb48843946fc1ab6560801e47b0839e6faf605deb5a8efac4', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-137', '2026-12-14 06:56:29.891193', '2026-12-14 06:56:29.891193'),
(347, 12, 138, 1048576, '685892b383a47c56faa3cb109371e5a1f5a6dff1a75b71d8894de517a34cf240', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-138', '2026-12-14 06:56:29.923014', '2026-12-14 06:56:29.923014'),
(348, 12, 139, 1048576, '9c52c8de506f6006e5d14815b88d1a994bf2096b408e59c7ef0e2c09d2efc4c5', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-139', '2026-12-14 06:56:29.973127', '2026-12-14 06:56:29.973127'),
(349, 12, 140, 1048576, '9503f6086cdd13a492879159f6beed421b639979642884d13cbd780921a0173c', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-140', '2026-12-14 06:56:30.011177', '2026-12-14 06:56:30.011177'),
(350, 12, 141, 1048576, '1517033cf6e80acd4167d4c3d9e04438edff2ea3372729fffe80a7cc6f98b90a', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-141', '2026-12-14 06:56:30.042577', '2026-12-14 06:56:30.042577'),
(351, 12, 142, 1048576, '013cfe276031ef385749d1f15bf5c9ab8fbb53ae4b0282b85bfb2c351d8c30e2', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-142', '2026-12-14 06:56:30.090165', '2026-12-14 06:56:30.090165'),
(352, 12, 143, 1048576, 'a01e98920f00b9d0458b7e2aba188f39623b0a7b77cbc84d42b5653a8bd2c669', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-143', '2026-12-14 06:56:30.112020', '2026-12-14 06:56:30.112020'),
(353, 12, 144, 1048576, '011b33350ff6a63b1983e149ec17b4f5acba8282a383e9bac8b569bbec287ff1', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-144', '2026-12-14 06:56:30.159280', '2026-12-14 06:56:30.159280'),
(354, 12, 145, 1048576, '907123ce89cbd69b64ff85a1e80b12aae3af0ff30069443e014d829806122787', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-145', '2026-12-14 06:56:30.206680', '2026-12-14 06:56:30.206680'),
(355, 12, 146, 1048576, 'c0e543899306fa512003a6a6af1b261a1ea4ee4817a4296e4536f1e273ff7cb3', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-146', '2026-12-14 06:56:30.241278', '2026-12-14 06:56:30.241278'),
(356, 12, 147, 1048576, 'c416dc94d2c142c803a606c533aadded11b4116b3b35c54790f6d3a21cb583eb', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-147', '2026-12-14 06:56:30.325535', '2026-12-14 06:56:30.325535'),
(357, 12, 148, 1048576, '82d217de14515ed29b74ee455a5d081b0afb561ca0f31660f9b01d06ca7dfff2', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-148', '2026-12-14 06:56:30.357653', '2026-12-14 06:56:30.357653'),
(358, 12, 149, 1048576, 'e06e9cc704677a632548d61afb0cdb2b85db1db2ca3addb1c1da24971ea600d1', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-149', '2026-12-14 06:56:30.390571', '2026-12-14 06:56:30.390571'),
(359, 12, 150, 1048576, '173b79777dc4fe2f8618d2204034768dd12b10c2b24a899f166979a68672a1ae', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-150', '2026-12-14 06:56:30.424183', '2026-12-14 06:56:30.424183'),
(360, 12, 151, 1048576, '89947f89bdb3942886bd224124bad100755ce03a2de40b25f5908ab643fd296b', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-151', '2026-12-14 06:56:30.471447', '2026-12-14 06:56:30.471447'),
(361, 12, 152, 1048576, '328692c29d5890110d30f6d8ac14a3ec076e9fd2b658bae3031e84594fbddbc3', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-152', '2026-12-14 06:56:30.523071', '2026-12-14 06:56:30.523071'),
(362, 12, 153, 1048576, '3fee7d5ff51f4b180d16d4950b85f86c26e7ad1845659d10119e2b24eafd6ab1', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-153', '2026-12-14 06:56:30.557558', '2026-12-14 06:56:30.557558'),
(363, 12, 154, 1048576, 'e4164560e59df842e38c104fd723880155a2cbfee12efd1d0f40f86a91b9693a', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-154', '2026-12-14 06:56:30.607039', '2026-12-14 06:56:30.607039'),
(364, 12, 155, 1048576, 'af1d35394416669c00931cdc7fd9ced92751d69a7094497ae5122f7d39a40dbe', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-155', '2026-12-14 06:56:30.684718', '2026-12-14 06:56:30.684718'),
(365, 12, 156, 1048576, '0c85fe6a74cb816ee73043ed902ba739081beabad59435e41b3a2cc1ff3083fd', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-156', '2026-12-14 06:56:30.724039', '2026-12-14 06:56:30.724039'),
(366, 12, 157, 1048576, '5c0a6c0c23453c6282dec49c746d300fe6b9da6535fad00502a5c91ce0d63072', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-157', '2026-12-14 06:56:30.757662', '2026-12-14 06:56:30.757662'),
(367, 12, 158, 275254, '82254089f35e859cc4586def8f30fc4870aa67c2d391d42a6b6f8f2c6de386e1', '1fa2df7d939a2fba40d755f4b57b9e77/chunk-158', '2026-12-14 06:56:30.786010', '2026-12-14 06:56:30.786010'),
(368, 13, 0, 1048576, '7e0f0a2c705f645dc4fd67d7d6dbf2f83e75cd4d95fb03fe91f14cf464970b42', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-0', '2026-12-14 08:04:10.330084', '2026-12-14 08:04:10.330084'),
(369, 13, 1, 1048576, 'b92ed4d0fd766b2e3ef5c5dd027ccabc74e2e8841776b50b9f8cb50005fae82f', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-1', '2026-12-14 08:04:10.376972', '2026-12-14 08:04:10.376972'),
(370, 13, 2, 1048576, '33c6a12b35eeac0f816d9f4bcdb1638b381a3a402e94720ccfb095eb20d55d5f', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-2', '2026-12-14 08:04:10.411819', '2026-12-14 08:04:10.411819'),
(371, 13, 3, 1048576, '11583d66e1a34fd368981a55ae07aa9067412160b33a640c84bcef543a33a8b7', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-3', '2026-12-14 08:04:10.458962', '2026-12-14 08:04:10.458962'),
(372, 13, 4, 1048576, '11bb1b4caa019d28e81536b24278292474dfd27808d3bac5658511a47ad0b85a', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-4', '2026-12-14 08:04:10.511484', '2026-12-14 08:04:10.511484'),
(373, 13, 5, 1048576, '1e4d0aa14431c7e589256dba333130a53f50310167855c4bd8a1f054fce29810', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-5', '2026-12-14 08:04:10.545032', '2026-12-14 08:04:10.545032'),
(374, 13, 6, 1048576, 'bb9bea3794f25e7dbeb1bba290d9e89aac85414a66faa646949df2eee0a052fb', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-6', '2026-12-14 08:04:10.578279', '2026-12-14 08:04:10.578279'),
(375, 13, 7, 1048576, '0ad48615e2cd8a4329d836c808fae27f9128528bdc67068b2b83c7da55e1d997', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-7', '2026-12-14 08:04:10.611888', '2026-12-14 08:04:10.611888'),
(376, 13, 8, 1048576, 'f60eac3f5ca3365429d21f022cfc9dcc2bc0195d784431e3d9261f75a2f84860', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-8', '2026-12-14 08:04:10.644409', '2026-12-14 08:04:10.644409'),
(377, 13, 9, 1048576, '32404c359e28f34d83aa4792581e4c0500e4ec28f18e38c9b54bcecd5dd86e6d', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-9', '2026-12-14 08:04:10.677768', '2026-12-14 08:04:10.677768'),
(378, 13, 10, 1048576, 'd1750adc9d24b85ad2bfc82a7e6e9fba8656bc52727cc9e332f7b24aa6392bc3', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-10', '2026-12-14 08:04:10.711131', '2026-12-14 08:04:10.711131'),
(379, 13, 11, 1048576, 'c34f575d2cf9bb93feef3a350552691b43c2382b9ef4cd59cdbb542e1462b6a9', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-11', '2026-12-14 08:04:10.744498', '2026-12-14 08:04:10.744498'),
(380, 13, 12, 1048576, '5882b650f00cc2e0d0fe4aef23fc30f5cc45f0b1d1b5917bd4647fbd930e1a87', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-12', '2026-12-14 08:04:10.777867', '2026-12-14 08:04:10.777867'),
(381, 13, 13, 1048576, '5642efcb5678627eb424f2c0487a149486eca11041c9b130c51eb871c4c49123', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-13', '2026-12-14 08:04:10.827162', '2026-12-14 08:04:10.827162'),
(382, 13, 14, 1048576, 'c6a2fc9c8aefaceb41a3919e90c84648ddcb3bafa36a0226cb99be8dd431f4a8', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-14', '2026-12-14 08:04:10.862807', '2026-12-14 08:04:10.862807'),
(383, 13, 15, 1048576, '5d74a1fc157de80b33e26e170ab0e19c5f38382205005ef260e799e16173253a', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-15', '2026-12-14 08:04:10.894817', '2026-12-14 08:04:10.894817'),
(384, 13, 16, 1048576, 'a70ec4d7eae27adb2edae4fb195f4c8ee532d253db9c1da53ad156fda23b23d4', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-16', '2026-12-14 08:04:10.960904', '2026-12-14 08:04:10.960904'),
(385, 13, 17, 1048576, '551f25ca7138748e36af3c6c9d11ab594d7143361c12e0fb205b48570f233303', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-17', '2026-12-14 08:04:11.007098', '2026-12-14 08:04:11.007098'),
(386, 13, 18, 1048576, '625cf69aad1d1107b8cde21f6b0872bd4c4ac469527db9c89a1b7e9eb3eb20a1', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-18', '2026-12-14 08:04:11.044803', '2026-12-14 08:04:11.044803'),
(387, 13, 19, 1048576, '6368156af50aac94bc4bd02364666a3ad343f25cf9d0e392d64934d8ceeba757', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-19', '2026-12-14 08:04:11.091578', '2026-12-14 08:04:11.091578'),
(388, 13, 20, 1048576, '32186a317020e3a781fe91d627d97f16cb8a96e4f6110443c57a727b8fd021bf', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-20', '2026-12-14 08:04:11.128580', '2026-12-14 08:04:11.128580'),
(389, 13, 21, 1048576, '0eaf94e731d0ed8c907d0e3965fe89b9cbb2935b4b9524b6f2d1884617a43370', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-21', '2026-12-14 08:04:11.163010', '2026-12-14 08:04:11.163010'),
(390, 13, 22, 1048576, 'b7e0e13947b4e291b0feffac9292a4df1d6e504f0bb045e9c4aadaf2dfd1279e', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-22', '2026-12-14 08:04:11.199068', '2026-12-14 08:04:11.199068'),
(391, 13, 23, 1048576, 'f2b03e873e698c74be6c14a6303aa07dcc33cf08d77e841bf5b2da67b4ca6533', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-23', '2026-12-14 08:04:11.262651', '2026-12-14 08:04:11.262651'),
(392, 13, 24, 1048576, '2666ce83cb7e7a7d525820d9875272ce499fe0b0f0ccb5c07d0c25905d0a9faa', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-24', '2026-12-14 08:04:11.295140', '2026-12-14 08:04:11.295140'),
(393, 13, 25, 1048576, '2a2a2f68e2147e57c7398476be39d8e78a131ed4dd403cedfa98edb14ea73742', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-25', '2026-12-14 08:04:11.345392', '2026-12-14 08:04:11.345392'),
(394, 13, 26, 1048576, '4e7edf46b2596d80f2c20bf6bf9c934151bc005627e087923e828550f82934f3', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-26', '2026-12-14 08:04:11.401299', '2026-12-14 08:04:11.401299'),
(395, 13, 27, 1048576, 'e09df9b5cbc827c16695d7fbe75f88fdd4fc365ff30b5d8c984c2f29b2865547', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-27', '2026-12-14 08:04:11.444672', '2026-12-14 08:04:11.444672'),
(396, 13, 28, 1048576, '57c66c6c96c5de3330b00f5d5c6bdb6a323bafc00468c2b97719be687c699ff1', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-28', '2026-12-14 08:04:11.477824', '2026-12-14 08:04:11.477824'),
(397, 13, 29, 1048576, 'ecd5cded06f3eb5d6dc3a1f8778d889b927391484473154612f4e5155c7d5a3e', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-29', '2026-12-14 08:04:11.511016', '2026-12-14 08:04:11.511016'),
(398, 13, 30, 1048576, '17d3eadb7bcc560292ad3fd261c2d82b57e478503836574f31506fec753789b6', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-30', '2026-12-14 08:04:11.544415', '2026-12-14 08:04:11.544415'),
(399, 13, 31, 1048576, '6c82ff6bdfcb011e8d7ddd381471f2daf30836b6d1a6f88b12ea43bf4f26be34', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-31', '2026-12-14 08:04:11.593378', '2026-12-14 08:04:11.593378'),
(400, 13, 32, 1048576, '42a68339a139def292b180f52b742ff3f4fada4fc423109b035e304e11f76abb', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-32', '2026-12-14 08:04:11.648430', '2026-12-14 08:04:11.648430'),
(401, 13, 33, 1048576, '1d07770cdf287c1efbd9812eefefba45a7755c5f632bb8aa670535e7fd2a163e', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-33', '2026-12-14 08:04:11.695442', '2026-12-14 08:04:11.695442'),
(402, 13, 34, 1048576, 'dae75a1fcdd46c536670e530c7fd33ed55cd43b44a9c1d38e225f17e80991aec', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-34', '2026-12-14 08:04:11.743335', '2026-12-14 08:04:11.743335'),
(403, 13, 35, 1048576, 'd16dc39267c6caf95092651c873a115f4c85ad6ed5fc83e1f2997c419fbfc7ea', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-35', '2026-12-14 08:04:11.778530', '2026-12-14 08:04:11.778530'),
(404, 13, 36, 1048576, '503023c2dae7371008b91bba10ac6228921be763dc285597f9e3e37bb5b7b5d7', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-36', '2026-12-14 08:04:11.827622', '2026-12-14 08:04:11.827622'),
(405, 13, 37, 1048576, '4e2cc15041abb28a15d70a89b1a2189a59079650461426ed2dfbe5c0779df559', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-37', '2026-12-14 08:04:11.861222', '2026-12-14 08:04:11.861222'),
(406, 13, 38, 1048576, 'd453597d6f0445749c9a1b1201c1813038779b24f1005d21dd4978c8f8414021', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-38', '2026-12-14 08:04:11.894441', '2026-12-14 08:04:11.894441'),
(407, 13, 39, 1048576, 'e6e9760147d92284c1a036584fe6636e516825b3f8efcb67a70066a52a2246a5', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-39', '2026-12-14 08:04:11.941431', '2026-12-14 08:04:11.941431'),
(408, 13, 40, 1048576, 'fef062ede6d7049503ea06e0ecde5eaa9a35a6439f00f992d695216a35547157', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-40', '2026-12-14 08:04:11.977133', '2026-12-14 08:04:11.977133'),
(409, 13, 41, 1048576, 'e51216b3e38c9326ae85b6b50df75404f334b39f94b79d4e31ef445dbdbc727f', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-41', '2026-12-14 08:04:12.035787', '2026-12-14 08:04:12.035787'),
(410, 13, 42, 1048576, 'd5dc360f7c60a6897a4dc21f818cd9ab8772af23efca75da60799a9df2172c5c', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-42', '2026-12-14 08:04:12.076933', '2026-12-14 08:04:12.076933'),
(411, 13, 43, 1048576, 'b8aaf4f42e16b740487f94c39ad03dd59e71c8b09da514748ab81396bfe29c5c', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-43', '2026-12-14 08:04:12.110736', '2026-12-14 08:04:12.110736'),
(412, 13, 44, 1048576, 'f09f86bc3e82712babaf4ac2ebb5038253ecc14966e51a18d7b1aee1a15b1462', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-44', '2026-12-14 08:04:12.160275', '2026-12-14 08:04:12.160275'),
(413, 13, 45, 1048576, 'f303e53a9413f812e1308e9ce30f91a96b6e868a567335524df5df81e509d0fc', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-45', '2026-12-14 08:04:12.185399', '2026-12-14 08:04:12.185399'),
(414, 13, 46, 1048576, 'a602c6aaa4713062484c5dfa38172d28067495c651671f9b33ae45f011c0a942', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-46', '2026-12-14 08:04:12.227208', '2026-12-14 08:04:12.227208'),
(415, 13, 47, 1048576, 'e4bcae553053e2d6d6690e746a7c9c68e83c3e1b9203c79bdc8370a8f7cbfd16', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-47', '2026-12-14 08:04:12.260410', '2026-12-14 08:04:12.260410'),
(416, 13, 48, 1048576, '17d856d786847038cdadcff6f96da2f45d51422aa9b65a17a318da9cf48964a3', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-48', '2026-12-14 08:04:12.310244', '2026-12-14 08:04:12.310244'),
(417, 13, 49, 1048576, '9b6cc092502332d343ba73c6ee60598d5f2f1d443d13fd1cbf3101d9be8b87aa', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-49', '2026-12-14 08:04:12.344079', '2026-12-14 08:04:12.344079'),
(418, 13, 50, 1048576, '3c0fb00104293d33e73c31d750f9f7b6be538f19cb6a79db6289aa6a586770c3', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-50', '2026-12-14 08:04:12.392370', '2026-12-14 08:04:12.392370'),
(419, 13, 51, 1048576, 'c598049864ca81d5f1dbf45a67d357980ee02e3bd4f15e91e8893b0764306b6a', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-51', '2026-12-14 08:04:12.427422', '2026-12-14 08:04:12.427422'),
(420, 13, 52, 1048576, '0482732510c7f749cda91d5c1f002a2160b3f254b99fdc530ffb0cf6d94fb54c', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-52', '2026-12-14 08:04:12.460796', '2026-12-14 08:04:12.460796'),
(421, 13, 53, 1048576, '7867d2d12aeb71a3b89113fdd7439c6ea5f00477321798d515c87dec601a0eaa', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-53', '2026-12-14 08:04:12.494419', '2026-12-14 08:04:12.494419'),
(422, 13, 54, 1048576, 'bda01037c30947cb93e8c3c7b4d7bf3dee2fbec812737399ec7a63db71ba5e60', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-54', '2026-12-14 08:04:12.538963', '2026-12-14 08:04:12.538963'),
(423, 13, 55, 1048576, 'aba9b218af4ead8883486a157be0441fe5d0df643b4b29b4a0b5f3cfbe2e0cd8', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-55', '2026-12-14 08:04:12.576722', '2026-12-14 08:04:12.576722'),
(424, 13, 56, 1048576, 'db67fd0bd34f1d4a09508e6acfa86bf59bde8b2ddb69dbf9e744a77a3ae30ba7', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-56', '2026-12-14 08:04:12.610394', '2026-12-14 08:04:12.610394'),
(425, 13, 57, 1048576, '80a0efb737d12621c0ee830383dfb4832daa40b41e463941e8a0aa9208adc5be', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-57', '2026-12-14 08:04:12.643628', '2026-12-14 08:04:12.643628'),
(426, 13, 58, 1048576, 'd424780f5636edaa76166a9b8f9d2fbec6df44e933b70be22d6cf3740825b1bf', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-58', '2026-12-14 08:04:12.677964', '2026-12-14 08:04:12.677964'),
(427, 13, 59, 1048576, 'd066f29d9408f1440d7f5bb57f4249544af1c449400a3d487d2e6dcd9bfbf025', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-59', '2026-12-14 08:04:12.710799', '2026-12-14 08:04:12.710799'),
(428, 13, 60, 1048576, '11145e87911a0336b8a2cb0703a5f1b651e3c9563748d41dbf424fee3d5cf519', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-60', '2026-12-14 08:04:12.760081', '2026-12-14 08:04:12.760081'),
(429, 13, 61, 1048576, '8bdaad4a06255d611b8dce97104cc53c2091bad38809e5a3ac627166150fa252', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-61', '2026-12-14 08:04:12.826706', '2026-12-14 08:04:12.826706'),
(430, 13, 62, 1048576, '05dd735ed98eac972a71f8c52515ed21b536f465fef2ee78f086162e18957383', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-62', '2026-12-14 08:04:12.875197', '2026-12-14 08:04:12.875197'),
(431, 13, 63, 1048576, 'b59fd98255825b8d5771b5774eeec9ccf0e56f79fb2d231306e0e865979ab1dd', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-63', '2026-12-14 08:04:12.924258', '2026-12-14 08:04:12.924258'),
(432, 13, 64, 1048576, 'e4da44f88bd81c1dd2789b2de99da665b8725ea94c612564a0b0e5f7b418467f', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-64', '2026-12-14 08:04:12.957736', '2026-12-14 08:04:12.957736'),
(433, 13, 65, 1048576, '401815f81f5d4ed2beb31dfd61e6175136d44924474ec64417a3f185e90e79e3', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-65', '2026-12-14 08:04:12.980452', '2026-12-14 08:04:12.980452'),
(434, 13, 66, 1048576, '47502d0dbf29c18a1df164a40e44c9d51b4f68375df3e38b9273311241eddc14', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-66', '2026-12-14 08:04:13.029898', '2026-12-14 08:04:13.029898'),
(435, 13, 67, 1048576, '2f3b6e98f7b0cff884f034554ca21322aa2d1d11e5d665c5adbea6aa62659108', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-67', '2026-12-14 08:04:13.060387', '2026-12-14 08:04:13.060387'),
(436, 13, 68, 1048576, 'da0ed34df41bdc4a77eacbc1cd01900cd217f4ed7a4868a5f03486a76d0f0747', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-68', '2026-12-14 08:04:13.110028', '2026-12-14 08:04:13.110028'),
(437, 13, 69, 1048576, '6f34f92435139e27dd8c142bb23dd566088310a79019113a61be83584d5c8fc3', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-69', '2026-12-14 08:04:13.144713', '2026-12-14 08:04:13.144713'),
(438, 13, 70, 1048576, '8fd6c03853be1a7a6923152c484f0c72e394418b1e869a9c8f201baa352fc4dd', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-70', '2026-12-14 08:04:13.177997', '2026-12-14 08:04:13.177997'),
(439, 13, 71, 1048576, '5ca7dcb9df594c7642af4d90bd1d091fe053ee1eab2c05081000bf5cde08154a', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-71', '2026-12-14 08:04:13.211288', '2026-12-14 08:04:13.211288'),
(440, 13, 72, 1048576, '16bb1d864e61602b3b4db18e6cafaf4c987fa7da52a398b91ae3544de3f7115e', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-72', '2026-12-14 08:04:13.258696', '2026-12-14 08:04:13.258696'),
(441, 13, 73, 1048576, 'dd8b8e03f7d2d713f635e8da610d0ee6b14a2be53a1273b8d9145776b88af477', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-73', '2026-12-14 08:04:13.293387', '2026-12-14 08:04:13.293387'),
(442, 13, 74, 1048576, '24ad2bb9fb3361d43cba6e52185185d8f60e812951386b2b9d48e5494c1e66fd', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-74', '2026-12-14 08:04:13.343087', '2026-12-14 08:04:13.343087'),
(443, 13, 75, 1048576, '0a27539738553a02ca2d42a809a8942d648690424b436f03638232467ab3c17d', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-75', '2026-12-14 08:04:13.376893', '2026-12-14 08:04:13.376893'),
(444, 13, 76, 1048576, 'fcd26f15b302a6e5744ecd3a6beb086306a91f4a99b37996555f1a44d2a48407', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-76', '2026-12-14 08:04:13.424353', '2026-12-14 08:04:13.424353'),
(445, 13, 77, 1048576, '60492afabc5577f9ff4093735f9adabbb79805cd3318ffaed0720fb03bcf166d', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-77', '2026-12-14 08:04:13.459555', '2026-12-14 08:04:13.459555'),
(446, 13, 78, 1048576, '7e931e458454828090ef7808a9c39a22664936576a352d395236400f4135260e', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-78', '2026-12-14 08:04:13.493426', '2026-12-14 08:04:13.493426'),
(447, 13, 79, 1048576, '72e9a15c85c16a92572ef6cd784aeac2d00f053f98ef4b023ace01ee8d85e528', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-79', '2026-12-14 08:04:13.526463', '2026-12-14 08:04:13.526463'),
(448, 13, 80, 1048576, 'd8aa47f4a84e870f844180df22f6b548de635e689c364807cbc5618a6bb99beb', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-80', '2026-12-14 08:04:13.573361', '2026-12-14 08:04:13.573361'),
(449, 13, 81, 1048576, '7dbfcc4db2f932ab7f3d8fbc49bbe5648b8221bdf209e4913bd09a61f3d2649d', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-81', '2026-12-14 08:04:13.625631', '2026-12-14 08:04:13.625631'),
(450, 13, 82, 1048576, 'e90b67f911cfbaee5dcb95b6f56c7f1a5ecac189c922f7dfee821f85f6850fe4', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-82', '2026-12-14 08:04:13.675278', '2026-12-14 08:04:13.675278'),
(451, 13, 83, 1048576, '7ef7a8f9a5eb9c731e5b202472cc3ab9b8024027b6848fd54ea172a8f9afac7e', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-83', '2026-12-14 08:04:13.742134', '2026-12-14 08:04:13.742134'),
(452, 13, 84, 1048576, '331da1c68c35c5a34419163fe37633bf7b51e4d148ce84107ba881358dc4f4cf', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-84', '2026-12-14 08:04:13.764242', '2026-12-14 08:04:13.764242'),
(453, 13, 85, 1048576, '6215e352c3f25cc52319c73a3cca2e7344c7c2f9d6e81eaaff1c1c39e531e0bf', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-85', '2026-12-14 08:04:13.809620', '2026-12-14 08:04:13.809620'),
(454, 13, 86, 1048576, '77a90907d57828420f77e9627405eb6c35b2c8b4b43136b750cca1efa8d9fc96', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-86', '2026-12-14 08:04:13.843601', '2026-12-14 08:04:13.843601'),
(455, 13, 87, 1048576, '838f18be83b645757b365de855d41a1ff68d6b5df176a2a428bd28790377ad18', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-87', '2026-12-14 08:04:13.893175', '2026-12-14 08:04:13.893175'),
(456, 13, 88, 1048576, 'b99acf0c0b9f8563620aa929a46920c9c6f52a32216cc3f029b7437341424dc2', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-88', '2026-12-14 08:04:13.926628', '2026-12-14 08:04:13.926628'),
(457, 13, 89, 1048576, '672d5dc7f4048b095257dd7bea341475ca188240fff9750f0f50a3708c445450', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-89', '2026-12-14 08:04:13.960956', '2026-12-14 08:04:13.960956'),
(458, 13, 90, 1048576, 'cb7c93ad0fa7809a15fd818d4b6b7c41237bd64bf3b91a3dd3ec807c983dc0a6', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-90', '2026-12-14 08:04:13.993387', '2026-12-14 08:04:13.993387'),
(459, 13, 91, 1048576, '1ff20e0ca054603653e6a51e4852b2b39522bf17ff1a3f239224cef0e746ba68', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-91', '2026-12-14 08:04:14.029290', '2026-12-14 08:04:14.029290'),
(460, 13, 92, 1048576, 'f9368de829e59d387d5e92323f776a48356619758a5e9636df054d3504d7d88e', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-92', '2026-12-14 08:04:14.095138', '2026-12-14 08:04:14.095138'),
(461, 13, 93, 1048576, 'abd32e3180898ebfe4bb0945c2b0016f97df564596a1dd0476b1d5b2c07229cb', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-93', '2026-12-14 08:04:14.125644', '2026-12-14 08:04:14.125644'),
(462, 13, 94, 1048576, '60bcc13575e099362e9a21a208d34df0680004b7be28120a66e32eede2d6a723', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-94', '2026-12-14 08:04:14.159909', '2026-12-14 08:04:14.159909'),
(463, 13, 95, 1048576, 'acf8d9263717bfc50a5e0afe67d9dda716fea58a110d82367d712ae591b4f225', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-95', '2026-12-14 08:04:14.210075', '2026-12-14 08:04:14.210075'),
(464, 13, 96, 1048576, 'f87ad284fdaca4fb396ffce031853fc82aea8e6cece0caf9a4b40b40287fe199', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-96', '2026-12-14 08:04:14.243284', '2026-12-14 08:04:14.243284'),
(465, 13, 97, 1048576, 'fbdf5274642e1741f98661e90b638b7430a18f7ea9fac53d66635b19bf80665b', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-97', '2026-12-14 08:04:14.327778', '2026-12-14 08:04:14.327778'),
(466, 13, 98, 1048576, '2f162e4884faae0d2cc68b138dbe9ea875dea56ce5b9dbec581b11c9b023047a', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-98', '2026-12-14 08:04:14.360311', '2026-12-14 08:04:14.360311'),
(467, 13, 99, 1048576, 'ff153283588e624466fcaaa21927d145ba31d3bcaf67a12fe25021c61353a015', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-99', '2026-12-14 08:04:14.407661', '2026-12-14 08:04:14.407661'),
(468, 13, 100, 1048576, 'dbf0cf18236c9320a2078ad50c7f651ee5f241f4fe923d8ff81980fbb52bd218', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-100', '2026-12-14 08:04:14.442545', '2026-12-14 08:04:14.442545'),
(469, 13, 101, 1048576, '07291ba68e81053e37196befb26ea131634efe4df4cb88ff787e89dbfd0f0b84', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-101', '2026-12-14 08:04:14.476132', '2026-12-14 08:04:14.476132'),
(470, 13, 102, 1048576, '24725695e927c909bfeeebc60f5181aa6edc48f43ec251d11eccc95a13d81c3f', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-102', '2026-12-14 08:04:14.510855', '2026-12-14 08:04:14.510855'),
(471, 13, 103, 1048576, 'f9b041946242f327e3d94d91659cc3a60cf1df5b3c197059e2b87ae16231e5a7', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-103', '2026-12-14 08:04:14.559749', '2026-12-14 08:04:14.559749'),
(472, 13, 104, 1048576, '6dcb7de6284c37461f3169dd949b4fde0ee622b0fa7e816d6adb65385e9b5cdd', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-104', '2026-12-14 08:04:14.593028', '2026-12-14 08:04:14.593028'),
(473, 13, 105, 1048576, 'd2a1f94a7899653d322732ea916468cbc22d67b3c0655f891a2d285c3b124a85', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-105', '2026-12-14 08:04:14.626194', '2026-12-14 08:04:14.626194'),
(474, 13, 106, 1048576, '180e536500656595a09e83b708e8413058e6282b37d00da41f4f4fa6b3643f77', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-106', '2026-12-14 08:04:14.674517', '2026-12-14 08:04:14.674517'),
(475, 13, 107, 1048576, '7e92205b298ec7ed20e416e6a30a30d85577c6f05abfedad1da1f83e7bd0c86e', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-107', '2026-12-14 08:04:14.709075', '2026-12-14 08:04:14.709075'),
(476, 13, 108, 1048576, 'a8ddbdf83fcc3d24a585d6ae7f1eaadb1f938d889e8d08a036e415830853ca8f', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-108', '2026-12-14 08:04:14.742476', '2026-12-14 08:04:14.742476'),
(477, 13, 109, 1048576, '98570809436b2d616475e8ab3f13aed98a08d4de3e1182a6c1f73170fffe8a95', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-109', '2026-12-14 08:04:14.791321', '2026-12-14 08:04:14.791321'),
(478, 13, 110, 1048576, 'd0895ea42e4615d4969793e04109f5f7e70efe39ad01bf78d1414cc4822d9605', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-110', '2026-12-14 08:04:14.825912', '2026-12-14 08:04:14.825912'),
(479, 13, 111, 1048576, '315bb65dfbf0005690706644c05901ae292d8aec300d9ae40e0167b103d46e9b', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-111', '2026-12-14 08:04:14.862491', '2026-12-14 08:04:14.862491'),
(480, 13, 112, 1048576, '867e67274e27de431a7307993b570fb71e9c0831299c50d4c7b9417307caff62', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-112', '2026-12-14 08:04:14.909551', '2026-12-14 08:04:14.909551'),
(481, 13, 113, 1048576, 'db6714374a77262f33f84f354f587efbeadb2b6430fb17c6d7d4a2c87bd7e518', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-113', '2026-12-14 08:04:14.942775', '2026-12-14 08:04:14.942775'),
(482, 13, 114, 1048576, '455a200dbb6048388c1515fbed6f22320bb5e6117b83cb90c9c6a1bf0a49b598', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-114', '2026-12-14 08:04:14.976081', '2026-12-14 08:04:14.976081'),
(483, 13, 115, 1048576, '854b1516f8d882bfe2add3f99201c8b48d859808dd6c88489ab4d94412311e39', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-115', '2026-12-14 08:04:15.012889', '2026-12-14 08:04:15.012889'),
(484, 13, 116, 1048576, '9eec2fccc15d5d5e7c9da2ad4683651ce8ad44e19cdab120e3fbabac8b738914', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-116', '2026-12-14 08:04:15.058693', '2026-12-14 08:04:15.058693'),
(485, 13, 117, 1048576, '6a9ec20fc7fb2ec25e1d56be7760f0980458a2181e66a7bcc172c2d5ee3e3e63', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-117', '2026-12-14 08:04:15.092501', '2026-12-14 08:04:15.092501'),
(486, 13, 118, 1048576, 'a7e1502e19c3fee312ac7cf2e2984a801fcb987333d5aab786590aecab4ce7b4', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-118', '2026-12-14 08:04:15.125628', '2026-12-14 08:04:15.125628'),
(487, 13, 119, 1048576, 'edf1c65b03791aab4492938f4dc4265119c1b8ba9eea20392960cac5c2cbb158', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-119', '2026-12-14 08:04:15.159102', '2026-12-14 08:04:15.159102'),
(488, 13, 120, 1048576, '4d50db71775e7ec0cd33950cf9ace5accaf0ba3999abe28d2623f043c55ff9c4', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-120', '2026-12-14 08:04:15.192531', '2026-12-14 08:04:15.192531'),
(489, 13, 121, 1048576, '80b8377216923f67245582a47701b0a86e4c07e9ba3dc473dd0d4e99ead8ea38', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-121', '2026-12-14 08:04:15.225753', '2026-12-14 08:04:15.225753'),
(490, 13, 122, 1048576, 'ea4172ee844ee738d7feb1a4453dbfbaadba780dcfa2bd9a313f47169472e8d6', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-122', '2026-12-14 08:04:15.259165', '2026-12-14 08:04:15.259165'),
(491, 13, 123, 1048576, '2ca59f31f81f951e499685900e61a61d6ac60d2f78eea491b8c79b53dac5d380', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-123', '2026-12-14 08:04:15.306597', '2026-12-14 08:04:15.306597'),
(492, 13, 124, 1048576, '89a7b274bedd6cad9401d90fe404afae2f66551ebfd0abe897aeed21410983dc', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-124', '2026-12-14 08:04:15.328370', '2026-12-14 08:04:15.328370'),
(493, 13, 125, 1048576, '15a66f8c2ab01412e8d32dbf8cac8313905ed3242971416438d88eaf79ab9b0f', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-125', '2026-12-14 08:04:15.358924', '2026-12-14 08:04:15.358924'),
(494, 13, 126, 1048576, '9868b87d27dd29533486a63af62b2f5b8e4111949566f145bbcc59363d5ba30a', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-126', '2026-12-14 08:04:15.392266', '2026-12-14 08:04:15.392266'),
(495, 13, 127, 1048576, '0f8a3f1dae3c2755213952705b8b16debfbedb1a38be8305828b85eab094801a', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-127', '2026-12-14 08:04:15.425474', '2026-12-14 08:04:15.425474'),
(496, 13, 128, 1048576, '49819540750a24b227910e943a10850fc7d501914c78483b08bab5b57eddb6fc', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-128', '2026-12-14 08:04:15.518225', '2026-12-14 08:04:15.518225'),
(497, 13, 129, 1048576, 'e46972f7b5305bdd5785369224df8de87d56af175ae85e2114de099906014542', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-129', '2026-12-14 08:04:15.559283', '2026-12-14 08:04:15.559283'),
(498, 13, 130, 1048576, '9cf17e9a5cca2d8ad609af33fd31495c050911e7c1acd672771db90f176a4a2f', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-130', '2026-12-14 08:04:15.593465', '2026-12-14 08:04:15.593465'),
(499, 13, 131, 1048576, '8276b9f76d2e38f33b0880ccdfc1309d0ecc89441e136ea3b84ad0453c2d49e6', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-131', '2026-12-14 08:04:15.640283', '2026-12-14 08:04:15.640283'),
(500, 13, 132, 1048576, 'b3b11d70ec5320663af58889e34dbdffe4ab6ee8ee79e9915ce118efe35e1358', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-132', '2026-12-14 08:04:15.690242', '2026-12-14 08:04:15.690242'),
(501, 13, 133, 1048576, '362a71875719214f36a4a2a26257122a9638e2338859c5faeb7095ddf1f77fc2', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-133', '2026-12-14 08:04:15.712361', '2026-12-14 08:04:15.712361'),
(502, 13, 134, 1048576, '49edd4c96fac1c9598b5087a60ddaae6795c81692509422bafd8f8cf575127c2', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-134', '2026-12-14 08:04:15.742333', '2026-12-14 08:04:15.742333'),
(503, 13, 135, 1048576, '5da958dbb964306694918b2fed8dfeff4a5b7188d6e8b7ab57c7a9d18919278e', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-135', '2026-12-14 08:04:15.775813', '2026-12-14 08:04:15.775813'),
(504, 13, 136, 1048576, '4314f2c00465dcfe1b8e98d1a512abfb78a1c812f51fdc09d476719328d474ac', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-136', '2026-12-14 08:04:15.824836', '2026-12-14 08:04:15.824836'),
(505, 13, 137, 1048576, '610ae84a25873f8793a590d60ef8a739ba43df5b569b216516bc140cd6517b0a', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-137', '2026-12-14 08:04:15.858983', '2026-12-14 08:04:15.858983'),
(506, 13, 138, 1048576, 'c797f72042b8e330ed2229ea777a63938f7b3f38fc368b44ff1674bd896cbf72', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-138', '2026-12-14 08:04:15.905587', '2026-12-14 08:04:15.905587'),
(507, 13, 139, 1048576, '08c6164b91d13e10ae6c790d1690bded8ff34797f7f97fc80182b9cd8e71b83f', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-139', '2026-12-14 08:04:15.956941', '2026-12-14 08:04:15.956941'),
(508, 13, 140, 1048576, '74e6cb1f0effda8c0c7de5debbf0b69c00d97c161835f995c5e5913c742ba1e7', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-140', '2026-12-14 08:04:15.991547', '2026-12-14 08:04:15.991547'),
(509, 13, 141, 1048576, '83f8eedd0591c3cd48653c310e4f544b759293db1fa471e77eaa2d63568a7e4a', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-141', '2026-12-14 08:04:16.032091', '2026-12-14 08:04:16.032091'),
(510, 13, 142, 1048576, '2cc355d86a26e44612c7c340cca9f1a1ec9cb759934badf4d3255faed6e17eee', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-142', '2026-12-14 08:04:16.063415', '2026-12-14 08:04:16.063415'),
(511, 13, 143, 1048576, 'bf291e989a64e5a5fa53e3f3749e63e815164a71baf14928d8bdd1061c1fa1cf', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-143', '2026-12-14 08:04:16.108894', '2026-12-14 08:04:16.108894'),
(512, 13, 144, 1048576, '95fdc8580951a4aea867511e0af8034c2d6d1e65b878a5514b959d73570106b8', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-144', '2026-12-14 08:04:16.142152', '2026-12-14 08:04:16.142152'),
(513, 13, 145, 1048576, '793f2ee722a872816822ebaae32f7e547cbae8fa549c47ba88441f24d0226d96', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-145', '2026-12-14 08:04:16.176025', '2026-12-14 08:04:16.176025'),
(514, 13, 146, 1048576, 'd9b37c137d85a022320425945a385271ba0479cca64ab32d88e44a227950cf10', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-146', '2026-12-14 08:04:16.198753', '2026-12-14 08:04:16.198753'),
(515, 13, 147, 1048576, '516b24140468fbdf9e9e504ddef44cdafb9459aa3c6d2f1e0acc9afbd263f0dc', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-147', '2026-12-14 08:04:16.226119', '2026-12-14 08:04:16.226119'),
(516, 13, 148, 1048576, 'd18eb8447bb48b066c6d6b669f9ea6c0617404bbfbe3af32f13f84114acb410d', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-148', '2026-12-14 08:04:16.248967', '2026-12-14 08:04:16.248967'),
(517, 13, 149, 1048576, 'cbc6574d481a77a70b552dffb093c271c7055bd1099676b0b0c81c134d6ab9cb', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-149', '2026-12-14 08:04:16.291653', '2026-12-14 08:04:16.291653'),
(518, 13, 150, 1048576, 'fe84aeab9e8d4c8c379e5cbce3d83dd8031cae2311f66e7498922cc2ba71969f', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-150', '2026-12-14 08:04:16.325276', '2026-12-14 08:04:16.325276'),
(519, 13, 151, 1048576, '5a55df8b8442fc36726b22d44ca4834479675b6f348aefd9776a926cba65c54a', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-151', '2026-12-14 08:04:16.358509', '2026-12-14 08:04:16.358509'),
(520, 13, 152, 1048576, 'ca0236891e6734bf34fbe167fae91719cc0febfae94456abfa8ea65ce237e13c', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-152', '2026-12-14 08:04:16.391828', '2026-12-14 08:04:16.391828'),
(521, 13, 153, 1048576, '2928093f3e0a15153c9c68df8b32b2577d6f4d6f58dace70c2904cb7b4b6503f', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-153', '2026-12-14 08:04:16.425474', '2026-12-14 08:04:16.425474'),
(522, 13, 154, 1048576, '007dae201000adbf28adac36f5be4c51df7af251b1924466b3d5f2878fa77cd9', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-154', '2026-12-14 08:04:16.472240', '2026-12-14 08:04:16.472240'),
(523, 13, 155, 1048576, 'e5c6d63ca3b90dab0cb7bcec156984828ced534e5a9af1f297f9c52ad947dc13', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-155', '2026-12-14 08:04:16.524604', '2026-12-14 08:04:16.524604'),
(524, 13, 156, 1048576, 'c88a2c7cec6dd2ce8e9213e82924c245b7f9ff0f6a212046b0690a1ec94163b1', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-156', '2026-12-14 08:04:16.559045', '2026-12-14 08:04:16.559045'),
(525, 13, 157, 1048576, '1db5203a8a28684c07a6c5be72e9f3acf02c5e8bad54135db5f095006bec921a', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-157', '2026-12-14 08:04:16.591418', '2026-12-14 08:04:16.591418'),
(526, 13, 158, 1048576, '2378f20ce62b1c34cf540cccb781d308a446788206cd4d7e1fee586963056cc9', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-158', '2026-12-14 08:04:16.624868', '2026-12-14 08:04:16.624868'),
(527, 13, 159, 1048576, '217abee06e9d8e562ee7c3c057ec27e2c1f3f64bdcdef951675ee6c7c9f2700d', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-159', '2026-12-14 08:04:16.658534', '2026-12-14 08:04:16.658534'),
(528, 13, 160, 1048576, '136bc1701e4493b16554e87e1a135dd80163e89ebc805104846e1a8a6164d8cc', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-160', '2026-12-14 08:04:16.691988', '2026-12-14 08:04:16.691988'),
(529, 13, 161, 1048576, 'a6274570d46dac6e87127c04d570a4566005e37169b646b23f49786148ca3abb', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-161', '2026-12-14 08:04:16.724957', '2026-12-14 08:04:16.724957'),
(530, 13, 162, 1048576, '01eaf9c14f22ae417595ee07af93461c3c7966c70bb167ed671c166a3bbb64b0', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-162', '2026-12-14 08:04:16.774460', '2026-12-14 08:04:16.774460'),
(531, 13, 163, 1048576, 'e591e5580f926cf49a9b9aa1b97745c0601d626504ee9498540d345e9e130f62', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-163', '2026-12-14 08:04:16.808454', '2026-12-14 08:04:16.808454'),
(532, 13, 164, 1048576, '4704d5b88893bfd238ff5534d541bbef2b3666a5d7db78d73450953b38c29882', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-164', '2026-12-14 08:04:16.841887', '2026-12-14 08:04:16.841887'),
(533, 13, 165, 1048576, 'de81635a0f15c931c3ed9f2d2561c8ca4d15857d79cc4018bf0bdca275072a53', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-165', '2026-12-14 08:04:16.875729', '2026-12-14 08:04:16.875729'),
(534, 13, 166, 1048576, 'cb669cbb844f505f736904a8b12c3d87139b0f7f106ae4c1d943c8dc616665d4', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-166', '2026-12-14 08:04:16.922284', '2026-12-14 08:04:16.922284'),
(535, 13, 167, 1048576, 'ea9326e282d215ad401a43585cd325dd746cad1346b15ea6078f74459ac52882', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-167', '2026-12-14 08:04:16.958006', '2026-12-14 08:04:16.958006'),
(536, 13, 168, 1048576, 'ad4171fda4be15aa547845ded64afedd246fc0052f1699e2abf3cd78dbfff86c', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-168', '2026-12-14 08:04:16.991701', '2026-12-14 08:04:16.991701'),
(537, 13, 169, 1048576, '1c84f73df22479fd8bd90359ba436a8b2a0e09b8ae579a69048afa3adc59e443', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-169', '2026-12-14 08:04:17.027579', '2026-12-14 08:04:17.027579'),
(538, 13, 170, 1048576, 'c06dd6a3e0b07fd48dc2931c1d7353ebea6ed62a9638929dec0ed1c37d9809e4', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-170', '2026-12-14 08:04:17.074958', '2026-12-14 08:04:17.074958'),
(539, 13, 171, 1048576, '0e8333e96cb7c79a2e82cd85a114588b972ea204ac49d556485db3dc0f15948a', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-171', '2026-12-14 08:04:17.108377', '2026-12-14 08:04:17.108377'),
(540, 13, 172, 1048576, '090f6d2edead440aa4cf83287eec95e8b5724ccf1facb751ee15c7124bd6c963', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-172', '2026-12-14 08:04:17.141317', '2026-12-14 08:04:17.141317'),
(541, 13, 173, 1048576, 'fea5bdea4073ce02104bf4bee34f742fd3dd2c8afa35b1d82a571debbf63fefd', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-173', '2026-12-14 08:04:17.190840', '2026-12-14 08:04:17.190840'),
(542, 13, 174, 1048576, 'cf48dbba155448e5206912ff84afd5afc4b5eedba4f83a8d61b5c9f3132da2d7', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-174', '2026-12-14 08:04:17.213573', '2026-12-14 08:04:17.213573'),
(543, 13, 175, 1048576, '522d9bab3ad25a128e1de8191c51819281df55c42b6105f2296ecd3f7a52661e', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-175', '2026-12-14 08:04:17.274867', '2026-12-14 08:04:17.274867'),
(544, 13, 176, 1048576, '49ef27d661c5e672939e771a30371de79ee249e3b57c40b4d87fe5562ee3be86', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-176', '2026-12-14 08:04:17.339115', '2026-12-14 08:04:17.339115'),
(545, 13, 177, 1048576, '33c0dd6a09ea2e976175f931292bb1b99bb403f0559703b4fdd6de39153c07fd', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-177', '2026-12-14 08:04:17.390328', '2026-12-14 08:04:17.390328'),
(546, 13, 178, 1048576, '53e9a19e44f6daabc3b0e4a8842110318836888a31a069aff8c29ebcc85639b0', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-178', '2026-12-14 08:04:17.425009', '2026-12-14 08:04:17.425009'),
(547, 13, 179, 1048576, 'c36feb00ed8412bf7497a5e38a0e93aaa96d2b63d0208d11953ce9e5bc391451', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-179', '2026-12-14 08:04:17.458339', '2026-12-14 08:04:17.458339'),
(548, 13, 180, 1048576, 'f9f66da9b7b21852e27e203673fbb34f8322c01e5a4216403bb0c88b91ece408', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-180', '2026-12-14 08:04:17.505692', '2026-12-14 08:04:17.505692'),
(549, 13, 181, 1048576, 'e9fb1f9fb3712ac5f8ed574dde8de23704f501bf5d47c22ace2b2d35eefda423', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-181', '2026-12-14 08:04:17.540768', '2026-12-14 08:04:17.540768'),
(550, 13, 182, 1048576, '6c1820ddd9a40b3559964811cdb1fc838034d81d04559a6c277a224b4653f026', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-182', '2026-12-14 08:04:17.574498', '2026-12-14 08:04:17.574498'),
(551, 13, 183, 1048576, '8bec03b0957078c4abed7cad757e551d48068bd48afe2bc76a227d17d5014286', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-183', '2026-12-14 08:04:17.608217', '2026-12-14 08:04:17.608217');
INSERT INTO `upload_chunks` (`id`, `upload_id`, `chunk_no`, `size_bytes`, `sha256`, `object_key`, `created_at`, `updated_at`) VALUES
(552, 13, 184, 1048576, '1dd1de37fbb1254e8faf005729ee42f85c98b18e7098439edc726436b10485fe', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-184', '2026-12-14 08:04:17.654182', '2026-12-14 08:04:17.654182'),
(553, 13, 185, 1048576, 'd9917f98d9143f80a0bb262ae7cc3b3b4305906da41197cedb8677f64e7fb2fd', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-185', '2026-12-14 08:04:17.691962', '2026-12-14 08:04:17.691962'),
(554, 13, 186, 1048576, '4f4f9f465d63bfcaf4548cd22cf048be3a6d7016253bfa7bfc906ca3c493821f', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-186', '2026-12-14 08:04:17.738882', '2026-12-14 08:04:17.738882'),
(555, 13, 187, 1048576, '5c8cfcc9f7298167d8478a0f9d697b08908d200f69b44a75b5b538f9c761560b', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-187', '2026-12-14 08:04:17.790522', '2026-12-14 08:04:17.790522'),
(556, 13, 188, 1048576, '70a1f58840e4ccd222dcaa0519a73c113bd82bc7fde51fec460a9be1ae8db4bc', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-188', '2026-12-14 08:04:17.839590', '2026-12-14 08:04:17.839590'),
(557, 13, 189, 1048576, '3342ebd9e1a00aed4c79ba7a1c739d7a30c2a1ab2b8c6793d1061ebd8a1dc291', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-189', '2026-12-14 08:04:17.874060', '2026-12-14 08:04:17.874060'),
(558, 13, 190, 1048576, '64e1cde701369c369c098a91af98abccdf7e55721859c334529cd31df872c860', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-190', '2026-12-14 08:04:17.905055', '2026-12-14 08:04:17.905055'),
(559, 13, 191, 1048576, '99350e7b67ad007d61cb5794df879b8aa1a313ae638bb7ac041ee9c0afc25554', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-191', '2026-12-14 08:04:17.956529', '2026-12-14 08:04:17.956529'),
(560, 13, 192, 1048576, '74a86cb5d8adc8617ab65237ec29dee0e4836609eef7ea2e6b0cdb0d8562b611', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-192', '2026-12-14 08:04:17.991323', '2026-12-14 08:04:17.991323'),
(561, 13, 193, 1048576, 'e447b16b2d2f88fd50e3382b43a0f0bcb231f084e6e7d470ee263894ac670693', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-193', '2026-12-14 08:04:18.041768', '2026-12-14 08:04:18.041768'),
(562, 13, 194, 1048576, '48c2f5477df12ba7ee654789b33cddf82892f4543ff28d7ac068d7babe9f4abb', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-194', '2026-12-14 08:04:18.074555', '2026-12-14 08:04:18.074555'),
(563, 13, 195, 1048576, '5891f160c631bec07ce3d5bb67b298bcc672c9a09cf4e9e00f3af777bcabefc6', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-195', '2026-12-14 08:04:18.121241', '2026-12-14 08:04:18.121241'),
(564, 13, 196, 865654, '8309a4b4a40cc211b71fcae3f8c24a610701b8ebd6bd3fe137ba3d347f20dc3a', 'e72f1895e5636a5c6cd3794e3b4dda5a/chunk-196', '2026-12-14 08:04:18.172052', '2026-12-14 08:04:18.172052'),
(565, 14, 0, 1048576, '4d60149ea859ab6652c8b274f49ad84602690674ec5f67cd25da17f5787997b2', '9cb680941fcf33033f3db739397f09f4/chunk-0', '2026-12-14 09:14:28.804854', '2026-12-14 09:14:28.804854'),
(566, 14, 1, 1048576, '07a602aaab048bdacc7888462f388e1e94421c161307d6c4af5652e119d43775', '9cb680941fcf33033f3db739397f09f4/chunk-1', '2026-12-14 09:14:28.849404', '2026-12-14 09:14:28.849404'),
(567, 14, 2, 1048576, 'd816291be03da7b6d17c273cbe3369f8d17b01101e1c0d244854bcb5a9642dbb', '9cb680941fcf33033f3db739397f09f4/chunk-2', '2026-12-14 09:14:28.896208', '2026-12-14 09:14:28.896208'),
(568, 14, 3, 1048576, 'd8aedc827d854fea06ef3bed03b569bc46e1ebf893f10c6abfa870f48a315c88', '9cb680941fcf33033f3db739397f09f4/chunk-3', '2026-12-14 09:14:28.943455', '2026-12-14 09:14:28.943455'),
(569, 14, 4, 1048576, '498241e9a1a6aa348be75db7cdc2f08f19499f0dd6234ba4dc9ae326d8355f83', '9cb680941fcf33033f3db739397f09f4/chunk-4', '2026-12-14 09:14:28.996118', '2026-12-14 09:14:28.996118'),
(570, 14, 5, 1048576, '0237cd2bf6bbf9142e2296762dcde969d2641fcff4cb15444a5f117479110e31', '9cb680941fcf33033f3db739397f09f4/chunk-5', '2026-12-14 09:14:29.070265', '2026-12-14 09:14:29.070265'),
(571, 14, 6, 1048576, 'b18dc895c69d9ee528653bee49fada03316d83c1801c1bc7e42926636bae7ff0', '9cb680941fcf33033f3db739397f09f4/chunk-6', '2026-12-14 09:14:29.112687', '2026-12-14 09:14:29.112687'),
(572, 14, 7, 1048576, 'fa09468ad1314d5fb7261c22c563b6a8494c02b581c7888ee297c517f9c9b9f8', '9cb680941fcf33033f3db739397f09f4/chunk-7', '2026-12-14 09:14:29.146062', '2026-12-14 09:14:29.146062'),
(573, 14, 8, 1048576, '7e232e104aa1549c20ae8121a968607bea6e2f53c4d7ecf5068a914ef66e23e8', '9cb680941fcf33033f3db739397f09f4/chunk-8', '2026-12-14 09:14:29.194835', '2026-12-14 09:14:29.194835'),
(574, 14, 9, 1048576, 'bc3af8c4f3b78b82a4ad44073b6caab57839e06f7e7841ae9063e7c9df160cbb', '9cb680941fcf33033f3db739397f09f4/chunk-9', '2026-12-14 09:14:29.244419', '2026-12-14 09:14:29.244419'),
(575, 14, 10, 1048576, '0859671ea5981bc612b351e63a0a0576ecbcffc21c4862f1d697120c5e80e4fb', '9cb680941fcf33033f3db739397f09f4/chunk-10', '2026-12-14 09:14:29.294726', '2026-12-14 09:14:29.294726'),
(576, 14, 11, 1048576, '1fd9b89c53ea2da7de1b56e9905cb060d34365f78d04951758cdbf75d61f3393', '9cb680941fcf33033f3db739397f09f4/chunk-11', '2026-12-14 09:14:29.330306', '2026-12-14 09:14:29.330306'),
(577, 14, 12, 1048576, 'c6277ce9573a28d150ea197076191f1f83395d6862f88dcfd5043fd405d8c73a', '9cb680941fcf33033f3db739397f09f4/chunk-12', '2026-12-14 09:14:29.364199', '2026-12-14 09:14:29.364199'),
(578, 14, 13, 1048576, '79e0890eb9a28d9671a4d18a1b64ce9cf280a60cb89f06edcf7edc023ecc92e4', '9cb680941fcf33033f3db739397f09f4/chunk-13', '2026-12-14 09:14:29.398704', '2026-12-14 09:14:29.398704'),
(579, 14, 14, 1048576, '32ec22f44c6ddf919834ff59f7b2f04767c2e880a1ef405e32230b0d899fb483', '9cb680941fcf33033f3db739397f09f4/chunk-14', '2026-12-14 09:14:29.466820', '2026-12-14 09:14:29.466820'),
(580, 14, 15, 1048576, '4e0af64d83b0a393fa7e0e754d71bbf76f422367efe5a9624c21aef8d64b1268', '9cb680941fcf33033f3db739397f09f4/chunk-15', '2026-12-14 09:14:29.513887', '2026-12-14 09:14:29.513887'),
(581, 14, 16, 1048576, '12eeb43717b7262e010ef5a6b0630aadb670c319ecc5aea5f48ebfda4a5ea701', '9cb680941fcf33033f3db739397f09f4/chunk-16', '2026-12-14 09:14:29.547405', '2026-12-14 09:14:29.547405'),
(582, 14, 17, 1048576, '509b5e3cff817e6da20874cdb79451aaa49a3a4ab0dad8324680485c16ffe57f', '9cb680941fcf33033f3db739397f09f4/chunk-17', '2026-12-14 09:14:29.580348', '2026-12-14 09:14:29.580348'),
(583, 14, 18, 1048576, 'ac9fe77e711f0de8b38058449cc8c46d615a5df511078684b894da6484dd8a17', '9cb680941fcf33033f3db739397f09f4/chunk-18', '2026-12-14 09:14:29.613630', '2026-12-14 09:14:29.613630'),
(584, 14, 19, 1048576, '2c14824b478428455241d19f8ccb7b395b143dfd767efed48ccec2c572a0e74e', '9cb680941fcf33033f3db739397f09f4/chunk-19', '2026-12-14 09:14:29.663502', '2026-12-14 09:14:29.663502'),
(585, 14, 20, 1048576, '791ea4911fedf3ac27d260354b469dcfee589378502241f73ed512a73777794a', '9cb680941fcf33033f3db739397f09f4/chunk-20', '2026-12-14 09:14:29.697227', '2026-12-14 09:14:29.697227'),
(586, 14, 21, 1048576, 'ab4f7a0a2efee7aaea3399fcdadd80703f40989d704fad3239d9d567d533398e', '9cb680941fcf33033f3db739397f09f4/chunk-21', '2026-12-14 09:14:29.731607', '2026-12-14 09:14:29.731607'),
(587, 14, 22, 1048576, 'a5e674c6f393f8ae1243aa93eaa99fd9bee63b922a7f67e514d9a37f0df4ba8c', '9cb680941fcf33033f3db739397f09f4/chunk-22', '2026-12-14 09:14:29.776794', '2026-12-14 09:14:29.776794'),
(588, 14, 23, 1048576, '7902d78d329b1782455225b4a2223c96ececc33bc366d01546121a7893407757', '9cb680941fcf33033f3db739397f09f4/chunk-23', '2026-12-14 09:14:29.812803', '2026-12-14 09:14:29.812803'),
(589, 14, 24, 1048576, '7ad98233afb33a06308801fdeffdc5441133dfa0ba94bff5aa264282586b5fda', '9cb680941fcf33033f3db739397f09f4/chunk-24', '2026-12-14 09:14:29.851880', '2026-12-14 09:14:29.851880'),
(590, 14, 25, 1048576, '636f25c15b071a37524539ae11bf6ef2c670d5f0be6402543731daf5911a57df', '9cb680941fcf33033f3db739397f09f4/chunk-25', '2026-12-14 09:14:29.897077', '2026-12-14 09:14:29.897077'),
(591, 14, 26, 1048576, 'e524fae64f0436af2838965eb692e4f3552704ab799ed58062295aca0abf9228', '9cb680941fcf33033f3db739397f09f4/chunk-26', '2026-12-14 09:14:29.946619', '2026-12-14 09:14:29.946619'),
(592, 14, 27, 1048576, '56dd6b3c86647d5b4522325860a03c2a3e7bcf9d7c509ae25a0e89f71c7de4c2', '9cb680941fcf33033f3db739397f09f4/chunk-27', '2026-12-14 09:14:29.994878', '2026-12-14 09:14:29.994878'),
(593, 14, 28, 1048576, 'e1bd261160c0e0def02b0c4268bea90ae61e9828052dfc803b56b76085d98d83', '9cb680941fcf33033f3db739397f09f4/chunk-28', '2026-12-14 09:14:30.031066', '2026-12-14 09:14:30.031066'),
(594, 14, 29, 1048576, 'dca5474d6bb1ddabd034d4587f79550b38f632dc037808889a28cecc9dc71d27', '9cb680941fcf33033f3db739397f09f4/chunk-29', '2026-12-14 09:14:30.079356', '2026-12-14 09:14:30.079356'),
(595, 14, 30, 1048576, '342a02dfc37ccb5210f9069f9847ce1d8b9e3644607ac7f41c8a2b6817d19990', '9cb680941fcf33033f3db739397f09f4/chunk-30', '2026-12-14 09:14:30.127136', '2026-12-14 09:14:30.127136'),
(596, 14, 31, 1048576, '397ae84d8f397949f3d8412777b071e9f7590af73986a15ce2881f8df47f6fb6', '9cb680941fcf33033f3db739397f09f4/chunk-31', '2026-12-14 09:14:30.162283', '2026-12-14 09:14:30.162283'),
(597, 14, 32, 1048576, 'a5ce527eae365ece31cde70ec3562d9dc8c0e5e2861b064ff25125460ec515ca', '9cb680941fcf33033f3db739397f09f4/chunk-32', '2026-12-14 09:14:30.212139', '2026-12-14 09:14:30.212139'),
(598, 14, 33, 1048576, 'a6bb56776162cc003a4d062d9b7eacec93e8cdd6566079eb03d3a15ec65c52e1', '9cb680941fcf33033f3db739397f09f4/chunk-33', '2026-12-14 09:14:30.290943', '2026-12-14 09:14:30.290943'),
(599, 14, 34, 1048576, 'f3c7bd860408fe227a1e5c6e42edea5ff235925f258c94f1b92cdeb302e2eb79', '9cb680941fcf33033f3db739397f09f4/chunk-34', '2026-12-14 09:14:30.328579', '2026-12-14 09:14:30.328579'),
(600, 14, 35, 1048576, 'cf502f350d1d7469dfdb805bca94124ff355c6bd73f105286ec8695349ee1d83', '9cb680941fcf33033f3db739397f09f4/chunk-35', '2026-12-14 09:14:30.362459', '2026-12-14 09:14:30.362459'),
(601, 14, 36, 1048576, '812daf17b33236ef05445b5e71e438c20c399eaa7b95c294dd993087f86ae0d7', '9cb680941fcf33033f3db739397f09f4/chunk-36', '2026-12-14 09:14:30.411274', '2026-12-14 09:14:30.411274'),
(602, 14, 37, 1048576, '5f8278627f3c1f31a61b7f553c4c0addb60a1c374d7f33ca432f912680fb0bce', '9cb680941fcf33033f3db739397f09f4/chunk-37', '2026-12-14 09:14:30.445166', '2026-12-14 09:14:30.445166'),
(603, 14, 38, 1048576, '1c744023b49a446963120cfbfa0a42c26859aa04a12050a24669abe226158b7e', '9cb680941fcf33033f3db739397f09f4/chunk-38', '2026-12-14 09:14:30.493958', '2026-12-14 09:14:30.493958'),
(604, 14, 39, 1048576, 'c1eac0a00185e56ecf36959ce6732f4e2018b30220b06405d7f784a59d6ee628', '9cb680941fcf33033f3db739397f09f4/chunk-39', '2026-12-14 09:14:30.580889', '2026-12-14 09:14:30.580889'),
(605, 14, 40, 1048576, '64f191af4920a28f6cff94874cf7ba312ceefe794894f0ac559e60f1a08a4ab3', '9cb680941fcf33033f3db739397f09f4/chunk-40', '2026-12-14 09:14:30.613542', '2026-12-14 09:14:30.613542'),
(606, 14, 41, 1048576, '66468e35cc78c2b09224cdd6846f03b22ab822b5fba7260150189048dae52f28', '9cb680941fcf33033f3db739397f09f4/chunk-41', '2026-12-14 09:14:30.660513', '2026-12-14 09:14:30.660513'),
(607, 14, 42, 1048576, '742a9841ab771ba75061b7e65b8a5089f3192235896ed669b4d8830f3397bf65', '9cb680941fcf33033f3db739397f09f4/chunk-42', '2026-12-14 09:14:30.695199', '2026-12-14 09:14:30.695199'),
(608, 14, 43, 1048576, '020ff718212d091cba9f378fc098af4bc068d5feff83bf704870bc1fa45ffd5b', '9cb680941fcf33033f3db739397f09f4/chunk-43', '2026-12-14 09:14:30.718773', '2026-12-14 09:14:30.718773'),
(609, 14, 44, 1048576, 'dc4053d5ad21de03c14db79c88a211f193b1926d7e6aa86852b2efb261284ae0', '9cb680941fcf33033f3db739397f09f4/chunk-44', '2026-12-14 09:14:30.761142', '2026-12-14 09:14:30.761142'),
(610, 14, 45, 1048576, 'ccbea6090869040f574c83338854aaf9aaf13bce04726c9c5235d2b6e7d0795c', '9cb680941fcf33033f3db739397f09f4/chunk-45', '2026-12-14 09:14:30.839735', '2026-12-14 09:14:30.839735'),
(611, 14, 46, 1048576, 'a6f61bba7e060b6321a89b2aedec64b32d3974ba7b43ba4dffc9704705aac5b7', '9cb680941fcf33033f3db739397f09f4/chunk-46', '2026-12-14 09:14:30.881559', '2026-12-14 09:14:30.881559'),
(612, 14, 47, 1048576, '977151862f224cebb0ccdc750087f5e1ae372e57b17ea8405ba05a69fe35d444', '9cb680941fcf33033f3db739397f09f4/chunk-47', '2026-12-14 09:14:30.914010', '2026-12-14 09:14:30.914010'),
(613, 14, 48, 1048576, '271497f8b027a7b83ea7411ca52bacb446111cb46e58a22443ca445911dc045a', '9cb680941fcf33033f3db739397f09f4/chunk-48', '2026-12-14 09:14:30.946231', '2026-12-14 09:14:30.946231'),
(614, 14, 49, 1048576, '273e8b50b0ceaafaa97ba691b4a97eee2450b0e1d71f725869da4199b5848423', '9cb680941fcf33033f3db739397f09f4/chunk-49', '2026-12-14 09:14:30.997069', '2026-12-14 09:14:30.997069'),
(615, 14, 50, 1048576, '9147c5c5b09b5e5800f2ffdd4799cfa592db0a5a362c78056c812fa3b11270db', '9cb680941fcf33033f3db739397f09f4/chunk-50', '2026-12-14 09:14:31.046008', '2026-12-14 09:14:31.046008'),
(616, 14, 51, 1048576, '2abc3f62dabb80cabece0997766bd7996ca57d707d81bed9cef284b31603e9f2', '9cb680941fcf33033f3db739397f09f4/chunk-51', '2026-12-14 09:14:31.068144', '2026-12-14 09:14:31.068144'),
(617, 14, 52, 1048576, 'e69bc4a7e1e6990243883c850e2bb7b6e1eeef647bb5c60f5abe0988da614d85', '9cb680941fcf33033f3db739397f09f4/chunk-52', '2026-12-14 09:14:31.111618', '2026-12-14 09:14:31.111618'),
(618, 14, 53, 1048576, '0727e7c9086334c43a841b71da5c32ecb872403b7a85afd634365b9ceeffd57f', '9cb680941fcf33033f3db739397f09f4/chunk-53', '2026-12-14 09:14:31.160266', '2026-12-14 09:14:31.160266'),
(619, 14, 54, 1048576, '462832153e986efd6bbe190f2fec173519c87b5b12b46e3c8ec41ad6fd2c1eb9', '9cb680941fcf33033f3db739397f09f4/chunk-54', '2026-12-14 09:14:31.194468', '2026-12-14 09:14:31.194468'),
(620, 14, 55, 1048576, '93b7fbcfb2c7c4210b8b39aef2fa77c5aa6f056901fecec2ac1a4f2419836ada', '9cb680941fcf33033f3db739397f09f4/chunk-55', '2026-12-14 09:14:31.244610', '2026-12-14 09:14:31.244610'),
(621, 14, 56, 1048576, '3b28037a0a516cc84a30f8a92d434298035d761576a6869cc299571fe22d4120', '9cb680941fcf33033f3db739397f09f4/chunk-56', '2026-12-14 09:14:31.278344', '2026-12-14 09:14:31.278344'),
(622, 14, 57, 1048576, '4a306844919cbc868b715bedc50d76e5303b76c3f462fc827af5c8a11dc79ed2', '9cb680941fcf33033f3db739397f09f4/chunk-57', '2026-12-14 09:14:31.312777', '2026-12-14 09:14:31.312777'),
(623, 14, 58, 1048576, 'd2dd099240ef7ba7d387c3442cc0270b1b97f710f04d6edfcc26bb51384fce2f', '9cb680941fcf33033f3db739397f09f4/chunk-58', '2026-12-14 09:14:31.344662', '2026-12-14 09:14:31.344662'),
(624, 14, 59, 1048576, 'df99985bc360d75e5b6b8b4e4533480d17d816b92713c01added6776317abd89', '9cb680941fcf33033f3db739397f09f4/chunk-59', '2026-12-14 09:14:31.392005', '2026-12-14 09:14:31.392005'),
(625, 14, 60, 1048576, 'd11c95d143e5c638e18facce2123e69e116b911d0913effe5cd8ec625011b9e3', '9cb680941fcf33033f3db739397f09f4/chunk-60', '2026-12-14 09:14:31.428049', '2026-12-14 09:14:31.428049'),
(626, 14, 61, 1048576, 'a273471a276b3c186b72ae71325f404c54871eb62371c13f7fdf19d47b471653', '9cb680941fcf33033f3db739397f09f4/chunk-61', '2026-12-14 09:14:31.508238', '2026-12-14 09:14:31.508238'),
(627, 14, 62, 1048576, '4affb2bafbfe24ff2cfbae2e2b31956652917134ca3e5d5c7ef5f391e01ce301', '9cb680941fcf33033f3db739397f09f4/chunk-62', '2026-12-14 09:14:31.544260', '2026-12-14 09:14:31.544260'),
(628, 14, 63, 1048576, 'f9610eb90f5f17470122c30b67026827c6ddcb1ff99124ae93820c4286985080', '9cb680941fcf33033f3db739397f09f4/chunk-63', '2026-12-14 09:14:31.577448', '2026-12-14 09:14:31.577448'),
(629, 14, 64, 1048576, 'd9c7d2e933a263a1a7b0088979014485337c2d4a8f5f58811abc0bac8e806e2a', '9cb680941fcf33033f3db739397f09f4/chunk-64', '2026-12-14 09:14:31.611293', '2026-12-14 09:14:31.611293'),
(630, 14, 65, 1048576, '610f28625b38f38bb6f7f5b9fc5ecab2060741e635e4a5a25e9048cd5a65d5a1', '9cb680941fcf33033f3db739397f09f4/chunk-65', '2026-12-14 09:14:31.660481', '2026-12-14 09:14:31.660481'),
(631, 14, 66, 1048576, '363b320bbed0a7d7a9c9745e05df2a2a05c24e1ff3816e25068f366bf6543e4c', '9cb680941fcf33033f3db739397f09f4/chunk-66', '2026-12-14 09:14:31.694758', '2026-12-14 09:14:31.694758'),
(632, 14, 67, 1048576, '435f2e6d8660e012b1a9ff44fe66fd7c077489fda87960df7c92a7090625c680', '9cb680941fcf33033f3db739397f09f4/chunk-67', '2026-12-14 09:14:31.727926', '2026-12-14 09:14:31.727926'),
(633, 14, 68, 1048576, 'fdc1e5f43c93666205a6583a9b6fd73ae51e06fd2d44f7757fe5d70c0fb6622a', '9cb680941fcf33033f3db739397f09f4/chunk-68', '2026-12-14 09:14:31.776816', '2026-12-14 09:14:31.776816'),
(634, 14, 69, 1048576, '6206232e648042b39f8c17dbb6c5a77235368cac601afe972f096cd49e015420', '9cb680941fcf33033f3db739397f09f4/chunk-69', '2026-12-14 09:14:31.811029', '2026-12-14 09:14:31.811029'),
(635, 14, 70, 1048576, '0ec7f3d09577759f3686d4bb4442a683edb18e2852fa0a30fa7d73e26d7f6482', '9cb680941fcf33033f3db739397f09f4/chunk-70', '2026-12-14 09:14:31.844261', '2026-12-14 09:14:31.844261'),
(636, 14, 71, 1048576, '3a42a9daa2cc74929c9427fbf28c8f8f8d7d1c3a833fc7f543f6cd23f6cefaa0', '9cb680941fcf33033f3db739397f09f4/chunk-71', '2026-12-14 09:14:31.919013', '2026-12-14 09:14:31.919013'),
(637, 14, 72, 1048576, '9bf1cf7c9863397009517c2e09709ac5486ea2ffd02cd84cc29a10f7ddca8b66', '9cb680941fcf33033f3db739397f09f4/chunk-72', '2026-12-14 09:14:31.951613', '2026-12-14 09:14:31.951613'),
(638, 14, 73, 1048576, 'dcd1ff147d15705caa2974c7cc9ef7f8eafbf759eaeb53c924cb721058897017', '9cb680941fcf33033f3db739397f09f4/chunk-73', '2026-12-14 09:14:31.983027', '2026-12-14 09:14:31.983027'),
(639, 14, 74, 1048576, 'b9eff2eba338ba693a0c8b406209dafd2ed712d942ea42b9ab28ddbda68c29f8', '9cb680941fcf33033f3db739397f09f4/chunk-74', '2026-12-14 09:14:32.043230', '2026-12-14 09:14:32.043230'),
(640, 14, 75, 1048576, 'c080f9dc00b33fc21070da870d74326e5f603d6cc05ac4c345d12d75253fcc19', '9cb680941fcf33033f3db739397f09f4/chunk-75', '2026-12-14 09:14:32.098847', '2026-12-14 09:14:32.098847'),
(641, 14, 76, 1048576, '6ede5c3c5eef32449da0f8353aae40097af8c96059a9b62a8f48f1edf27c4b76', '9cb680941fcf33033f3db739397f09f4/chunk-76', '2026-12-14 09:14:32.143931', '2026-12-14 09:14:32.143931'),
(642, 14, 77, 1048576, '8c1d825e495b9d49d4b61e09c676b2e1a5ef2b6d198b89c11f4847c78382acbe', '9cb680941fcf33033f3db739397f09f4/chunk-77', '2026-12-14 09:14:32.190925', '2026-12-14 09:14:32.190925'),
(643, 14, 78, 1048576, '7c3c9631e5fa77b60301526b4ff29115275c83e03fe6bbf914881a46260baf4d', '9cb680941fcf33033f3db739397f09f4/chunk-78', '2026-12-14 09:14:32.214050', '2026-12-14 09:14:32.214050'),
(644, 14, 79, 1048576, 'b6940c287431de1241174120362deb6ecf36b2fd3693fcf9e1daf1b7ea6e6586', '9cb680941fcf33033f3db739397f09f4/chunk-79', '2026-12-14 09:14:32.246774', '2026-12-14 09:14:32.246774'),
(645, 14, 80, 1048576, '50a07a97127b615aa4f34959d5aaa6c26529a7ab64b5cc573539aa161bb5a552', '9cb680941fcf33033f3db739397f09f4/chunk-80', '2026-12-14 09:14:32.293969', '2026-12-14 09:14:32.293969'),
(646, 14, 81, 1048576, '389168e914c874049611aa2222654be331467b7419b1df936f3b18395cbd4663', '9cb680941fcf33033f3db739397f09f4/chunk-81', '2026-12-14 09:14:32.327665', '2026-12-14 09:14:32.327665'),
(647, 14, 82, 1048576, '8e7bfd706676f99939335be87e252f47324ad626c6e6ac75cbd8e25aadd82703', '9cb680941fcf33033f3db739397f09f4/chunk-82', '2026-12-14 09:14:32.360903', '2026-12-14 09:14:32.360903'),
(648, 14, 83, 1048576, 'b9231eeae0e4e649d904955f898d1a39eb8e68e612a059cc93f85ed74adb4160', '9cb680941fcf33033f3db739397f09f4/chunk-83', '2026-12-14 09:14:32.394202', '2026-12-14 09:14:32.394202'),
(649, 14, 84, 1048576, '0e6d50bffc6627b3cd90ada578ddcc22911283884400b5cac936dde3f34cb3df', '9cb680941fcf33033f3db739397f09f4/chunk-84', '2026-12-14 09:14:32.427594', '2026-12-14 09:14:32.427594'),
(650, 14, 85, 1048576, 'bece92d847de169e8dc2b9a97f4bb0a8b445e07e07fbdbc50c60c95f794d3851', '9cb680941fcf33033f3db739397f09f4/chunk-85', '2026-12-14 09:14:32.460887', '2026-12-14 09:14:32.460887'),
(651, 14, 86, 1048576, '3ecb2a191d3ffad4146654caf035483d216512a48feb993f995f07362c54182d', '9cb680941fcf33033f3db739397f09f4/chunk-86', '2026-12-14 09:14:32.493769', '2026-12-14 09:14:32.493769'),
(652, 14, 87, 1048576, '45b2e35a2cf6ed73371b3a661a1a11f3f2d2e249ef4681cd904959b1d44d0bf9', '9cb680941fcf33033f3db739397f09f4/chunk-87', '2026-12-14 09:14:32.527534', '2026-12-14 09:14:32.527534'),
(653, 14, 88, 1048576, 'a84e4038abe147e684e742e98581fb0b369834ee882c6de86e9f51aa9f83c9b1', '9cb680941fcf33033f3db739397f09f4/chunk-88', '2026-12-14 09:14:32.560803', '2026-12-14 09:14:32.560803'),
(654, 14, 89, 1048576, '6373a43ad6f4bf8047cfcf4e1e69d75b349ba61660bc6f53e17bc1372b3dcc0c', '9cb680941fcf33033f3db739397f09f4/chunk-89', '2026-12-14 09:14:32.594304', '2026-12-14 09:14:32.594304'),
(655, 14, 90, 1048576, '7748ba8c6005e5d46680b977a2ad683fdf43ba9ce70ab1e9b8909e56734c17e4', '9cb680941fcf33033f3db739397f09f4/chunk-90', '2026-12-14 09:14:32.644150', '2026-12-14 09:14:32.644150'),
(656, 14, 91, 1048576, '56200ffd44d57947885d1d7e6457f0a994ef7ff1e1ba0766a419272075bd585e', '9cb680941fcf33033f3db739397f09f4/chunk-91', '2026-12-14 09:14:32.677000', '2026-12-14 09:14:32.677000'),
(657, 14, 92, 1048576, '1261ac6d4b888e6952e83e8968f3a02feecd5da8f3c7ee49e96d20be9ed77f46', '9cb680941fcf33033f3db739397f09f4/chunk-92', '2026-12-14 09:14:32.710738', '2026-12-14 09:14:32.710738'),
(658, 14, 93, 1048576, 'a40b8872064f35c661acfb5bff9710cc52487ae58e293ccfcae8766711b97018', '9cb680941fcf33033f3db739397f09f4/chunk-93', '2026-12-14 09:14:32.744044', '2026-12-14 09:14:32.744044'),
(659, 14, 94, 1048576, '00d887c62bae43a6bd9084a47a3309d98111a5f76735d3e73588eee9412c8195', '9cb680941fcf33033f3db739397f09f4/chunk-94', '2026-12-14 09:14:32.778474', '2026-12-14 09:14:32.778474'),
(660, 14, 95, 1048576, 'ef4a6d9c8c1a7d306a5ba6707cbce28c17c050e9956cfd87de0250a283564a7a', '9cb680941fcf33033f3db739397f09f4/chunk-95', '2026-12-14 09:14:32.827695', '2026-12-14 09:14:32.827695'),
(661, 14, 96, 1048576, 'bfcf85eb34413fe27fcb44b7b1a46c5c6505bd6d5fd66e5eb91341b999744276', '9cb680941fcf33033f3db739397f09f4/chunk-96', '2026-12-14 09:14:32.877345', '2026-12-14 09:14:32.877345'),
(662, 14, 97, 1048576, 'd592cd710823288cbc8ed7e90b4aec6794eaa1eaf2168db8078834ae4a5bcaf5', '9cb680941fcf33033f3db739397f09f4/chunk-97', '2026-12-14 09:14:32.911099', '2026-12-14 09:14:32.911099'),
(663, 14, 98, 1048576, 'a83cf1fedd4d7e26cbcac583681832cc8fb9abb84f8650d5e95c36cd6b63a098', '9cb680941fcf33033f3db739397f09f4/chunk-98', '2026-12-14 09:14:32.946642', '2026-12-14 09:14:32.946642'),
(664, 14, 99, 1048576, 'aa6b3341a594cfc72dfcbe1577539806369c5bb12d35da00fb7aaa546c7965d1', '9cb680941fcf33033f3db739397f09f4/chunk-99', '2026-12-14 09:14:33.013119', '2026-12-14 09:14:33.013119'),
(665, 14, 100, 1048576, '1a270bc5ae67cdf319cf82c686b63a5442c3866eca8337e3263c987c1a6ce40e', '9cb680941fcf33033f3db739397f09f4/chunk-100', '2026-12-14 09:14:33.046418', '2026-12-14 09:14:33.046418'),
(666, 14, 101, 1048576, 'dc3121e8db30f6b5b37e0e5c31d2f3455dcf0b8045dd57735f20b86f2642f294', '9cb680941fcf33033f3db739397f09f4/chunk-101', '2026-12-14 09:14:33.077272', '2026-12-14 09:14:33.077272'),
(667, 14, 102, 1048576, '82703305c9a2c9898c225d602eb68099037a3bea68bca03058768e56803653f8', '9cb680941fcf33033f3db739397f09f4/chunk-102', '2026-12-14 09:14:33.125482', '2026-12-14 09:14:33.125482'),
(668, 14, 103, 1048576, 'e023bbcc2d06a8c9a6b6ce6d1900cb37b5186e6b1ce6c6f68a54c75d9cdca672', '9cb680941fcf33033f3db739397f09f4/chunk-103', '2026-12-14 09:14:33.160306', '2026-12-14 09:14:33.160306'),
(669, 14, 104, 1048576, '39e412572e026e802ff3d598938a1ff6fc06d7fe5db9b435f00068f3348c236b', '9cb680941fcf33033f3db739397f09f4/chunk-104', '2026-12-14 09:14:33.193306', '2026-12-14 09:14:33.193306'),
(670, 14, 105, 1048576, '35dd4fbd66d24a9ee2e8c2253e43b9371282ef3a90cab105e792c1c84a5ec115', '9cb680941fcf33033f3db739397f09f4/chunk-105', '2026-12-14 09:14:33.227121', '2026-12-14 09:14:33.227121'),
(671, 14, 106, 1048576, 'd8828f0a2a21ff7ee32a3c5f9fd320cb9f2d17963e435b8a49c1f18d6106e5c4', '9cb680941fcf33033f3db739397f09f4/chunk-106', '2026-12-14 09:14:33.260494', '2026-12-14 09:14:33.260494'),
(672, 14, 107, 1048576, '93afb17676e4b9ab2347c2dbeee93739440b301871bc7d1d765d09edce56cd47', '9cb680941fcf33033f3db739397f09f4/chunk-107', '2026-12-14 09:14:33.293695', '2026-12-14 09:14:33.293695'),
(673, 14, 108, 1048576, '403d124ecab7930a6cb71c6012ba0cbbd2726f781bb95a3d9ec4d865c6ab6418', '9cb680941fcf33033f3db739397f09f4/chunk-108', '2026-12-14 09:14:33.340407', '2026-12-14 09:14:33.340407'),
(674, 14, 109, 1048576, 'f43f367efab1115131f48114370f177d2b3ca1ff2e65aac58339281680e6866b', '9cb680941fcf33033f3db739397f09f4/chunk-109', '2026-12-14 09:14:33.376952', '2026-12-14 09:14:33.376952'),
(675, 14, 110, 1048576, 'c99ddcf657b5fee071a86c814598960955f35b11ea07de8b4a5c05a94787bf1b', '9cb680941fcf33033f3db739397f09f4/chunk-110', '2026-12-14 09:14:33.410402', '2026-12-14 09:14:33.410402'),
(676, 14, 111, 1048576, 'da8e8d808f78e107844e4835e8709b315f7ac982c60964d54cf188a05225a084', '9cb680941fcf33033f3db739397f09f4/chunk-111', '2026-12-14 09:14:33.442439', '2026-12-14 09:14:33.442439'),
(677, 14, 112, 1048576, '8ad7f62defa1921e92049b79d774318e20a6a8ba8dc4a436ee4d6210037ec9ff', '9cb680941fcf33033f3db739397f09f4/chunk-112', '2026-12-14 09:14:33.477096', '2026-12-14 09:14:33.477096'),
(678, 14, 113, 1048576, 'd39b03656e09618d8fb66ac28c966975bde47da7253b9d24c121ddeca5f66505', '9cb680941fcf33033f3db739397f09f4/chunk-113', '2026-12-14 09:14:33.499667', '2026-12-14 09:14:33.499667'),
(679, 14, 114, 1048576, '09c81a0cb2f2e77f2e3f672d6fb800bc7f5e4a13fd063769528456dce78433f3', '9cb680941fcf33033f3db739397f09f4/chunk-114', '2026-12-14 09:14:33.531397', '2026-12-14 09:14:33.531397'),
(680, 14, 115, 1048576, 'b93121a30199dbfb75835ada9c42163d1afc5e83cb9a8a27b7bab8d587ccdf16', '9cb680941fcf33033f3db739397f09f4/chunk-115', '2026-12-14 09:14:33.577083', '2026-12-14 09:14:33.577083'),
(681, 14, 116, 1048576, 'a66443c24e584f0b3d26313df3a2eaa36feec96e06a41099e8c59854721bd8f3', '9cb680941fcf33033f3db739397f09f4/chunk-116', '2026-12-14 09:14:33.609933', '2026-12-14 09:14:33.609933'),
(682, 14, 117, 1048576, 'bbc92d56dac161db8b3e73290dc319f47c64a9ba8ca410befd6c5543df81a40a', '9cb680941fcf33033f3db739397f09f4/chunk-117', '2026-12-14 09:14:33.659245', '2026-12-14 09:14:33.659245'),
(683, 14, 118, 1048576, '5c40c11d7e24ad165a838a930a46147d27e0347c193f63e203202ac43b1a78b6', '9cb680941fcf33033f3db739397f09f4/chunk-118', '2026-12-14 09:14:33.693561', '2026-12-14 09:14:33.693561'),
(684, 14, 119, 1048576, 'd6d61243a5ab410cc259fc16d46412ebbffbffc18657437a45a5565bf1642fa6', '9cb680941fcf33033f3db739397f09f4/chunk-119', '2026-12-14 09:14:33.716200', '2026-12-14 09:14:33.716200'),
(685, 14, 120, 1048576, 'abe0e5c849c974802f91babfbfb6a2ccac079c5879c71f9e52304ef0f657652d', '9cb680941fcf33033f3db739397f09f4/chunk-120', '2026-12-14 09:14:33.760215', '2026-12-14 09:14:33.760215'),
(686, 14, 121, 1048576, '819881810e365030bc4e06aca08a6a74bf3429ea85e0fbfdd4796a262ff66f0f', '9cb680941fcf33033f3db739397f09f4/chunk-121', '2026-12-14 09:14:33.793375', '2026-12-14 09:14:33.793375'),
(687, 14, 122, 1048576, 'd155f3b8ce5b13c2dd0c7c50277714f869236180f2e7c1d7458a0088a38fbe59', '9cb680941fcf33033f3db739397f09f4/chunk-122', '2026-12-14 09:14:33.826908', '2026-12-14 09:14:33.826908'),
(688, 14, 123, 1048576, 'fc29da130e0ce7c858fd3e746985758f6a5e4fd105e40510c9a0cbb2a524becf', '9cb680941fcf33033f3db739397f09f4/chunk-123', '2026-12-14 09:14:33.859628', '2026-12-14 09:14:33.859628'),
(689, 14, 124, 1048576, '1057c7028d3a90f5545d0dffd713a025dd1a5a994f7c7537bdaeff1c5e6b7a3b', '9cb680941fcf33033f3db739397f09f4/chunk-124', '2026-12-14 09:14:33.925749', '2026-12-14 09:14:33.925749'),
(690, 14, 125, 1048576, '3003e953b20010fddeecc5ef3b44bde59e4c555a6df6241c06fc27e011f6d661', '9cb680941fcf33033f3db739397f09f4/chunk-125', '2026-12-14 09:14:33.977643', '2026-12-14 09:14:33.977643'),
(691, 14, 126, 1048576, '0d12192c1ce9f3015bafac29b77e87ffd5bebf2ff7e548ae813e5d495ef0b0aa', '9cb680941fcf33033f3db739397f09f4/chunk-126', '2026-12-14 09:14:34.038429', '2026-12-14 09:14:34.038429'),
(692, 14, 127, 1048576, '40e11b95b14e94b511d06dd23f7597607689a25cfff54f6877cd9098143f9086', '9cb680941fcf33033f3db739397f09f4/chunk-127', '2026-12-14 09:14:34.108847', '2026-12-14 09:14:34.108847'),
(693, 14, 128, 1048576, '50e30c7554f07eb62d4dfd55b006d813aa01dbe4f403761f817138c3dca966c3', '9cb680941fcf33033f3db739397f09f4/chunk-128', '2026-12-14 09:14:34.170172', '2026-12-14 09:14:34.170172'),
(694, 14, 129, 1048576, '18d6b0c0db38896ea2c974a924c8dbdbf9676166fabda59844ccf5130733ee30', '9cb680941fcf33033f3db739397f09f4/chunk-129', '2026-12-14 09:14:34.199812', '2026-12-14 09:14:34.199812'),
(695, 14, 130, 1048576, '61b5134173f1243974bd08635fa3211a518862edb554e75794baa8f236eca273', '9cb680941fcf33033f3db739397f09f4/chunk-130', '2026-12-14 09:14:34.243032', '2026-12-14 09:14:34.243032'),
(696, 14, 131, 691451, 'ea3189af7a2fb6a1c276e4a2040e44e1e9c07c2d677e7e95d75abd8dbbb2e4ac', '9cb680941fcf33033f3db739397f09f4/chunk-131', '2026-12-14 09:14:34.276847', '2026-12-14 09:14:34.276847');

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
  `updated_at` datetime(6) NOT NULL DEFAULT current_timestamp(6) ON UPDATE current_timestamp(6),
  `reserved_part` int(10) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `upload_sessions`
--

INSERT INTO `upload_sessions` (`id`, `batch_id`, `lecture_id`, `provider_id`, `token_hash`, `original_name`, `total_bytes`, `chunk_bytes`, `status`, `expires_at`, `video_id`, `created_at`, `updated_at`, `reserved_part`) VALUES
(1, 1, 1, 1, 'f1a64a25a639f112f9f8e41a192ec5c3394f9c2fb0f5dddd5ce2a9c53406e24d', 'd286b8a746ef5322df12dce64957e475.mp4', 2626711, 1048576, 'completed', '2026-12-06 07:00:50.000000', 1, '2026-12-05 07:00:50.623926', '2026-12-05 07:00:50.781556', NULL),
(2, 2, 1, 1, '44370605a0e587de2b7ffc040721ee11949249d840945fc0ea842cb186b47d6a', 'gemini_generated_video_5d53d139.mp4', 4098211, 1048576, 'completed', '2026-12-06 07:48:24.000000', 2, '2026-12-05 07:48:24.530776', '2026-12-05 07:48:24.709257', NULL),
(3, 3, 1, 1, '19f4c122cc76146721b25889acc453d1f4e771ec8ec946f9b7009cad5df92ccd', 'gemini_generated_video_5d53d139 (1).mp4', 4098211, 1048576, 'completed', '2026-12-06 08:25:39.000000', 3, '2026-12-05 08:25:39.357748', '2026-12-05 08:25:39.543817', NULL),
(4, 4, 1, 1, 'b6edc5c90b3695a01fd1dfa36bc51e6dd81a8b3cfea60966d8005a221ebd4188', 'ON-AIR-UNFILTERED-–-Official-Channel-Promo-Raw,-Honest-Unscripte-clip-0m00s-0m34s.mp4', 17083962, 1048576, 'completed', '2026-12-06 08:27:51.000000', 4, '2026-12-05 08:27:51.698512', '2026-12-05 08:27:52.400759', NULL),
(5, 5, 1, 1, '0f2dcb75e2fa948c589aed27cd0f52e38acf514859e1639cf1c2326c5101b198', 'vidssave.com Static King _ Bulk SMS Company India 1080P.mp4', 2100445, 1048576, 'completed', '2026-12-06 09:16:08.000000', 5, '2026-12-05 09:16:08.320517', '2026-12-05 09:16:08.476891', NULL),
(8, 8, 4, 1, 'e7a34e9f2f92ae1ff1f2e572b8350ffe604d78a35934028168e87868ae78e593', '🙃..@the_abhisek46 #fyp #explorepage #instadaily #instagram #instalike.mp4', 2866196, 1048576, 'completed', '2026-12-13 08:14:12.000000', 8, '2026-12-12 08:14:12.317710', '2026-12-12 08:14:12.484101', NULL),
(9, 9, 4, 1, '09a661e5999f18fd4a50626425d42f83219518503aa56c1e8d052dc734b5b8a2', 'DESI CAPTAIN AMERICA 🇮🇳 _ AI Video _ Part 1.mp4', 7208505, 1048576, 'completed', '2026-12-13 09:31:29.000000', 9, '2026-12-12 09:31:29.597532', '2026-12-12 09:31:29.946394', NULL),
(10, 10, 4, 1, '0bfd19ffbc4ad590a6a115cfce054dea8601352e03cfbae58186bd86bc3454c7', '2020 LG OLED l  The Black 4K HDR 60fps.mp4', 65829121, 1048576, 'completed', '2026-12-13 09:43:31.000000', 10, '2026-12-12 09:43:31.495688', '2026-12-12 09:43:34.668148', NULL),
(11, 11, 1, 1, '199389be076c73243d85fc5e519a2c3036a762b7a04510855ae4bbfa565e4451', '2020 LG OLED l  The Black 4K HDR 60fps.mp4', 65829121, 1048576, 'completed', '2026-12-15 06:19:02.000000', 11, '2026-12-14 06:19:02.418502', '2026-12-14 06:19:05.648736', 5),
(12, 12, 4, 1, '1fa2df7d939a2fba40d755f4b57b9e77ee0e7cc06b9c4ec0c76b19784d0c9a62', 'videoplayback.mp4', 165950262, 1048576, 'completed', '2026-12-15 06:56:23.000000', 12, '2026-12-14 06:56:23.976445', '2026-12-14 06:56:32.257768', 3),
(13, 13, 5, 1, 'e72f1895e5636a5c6cd3794e3b4dda5ae6a6a94eacdaddfe1e657e1ac997d08d', 'Aaj Unse Milna Hai 8K Video _Prem Ratan Dhan Payo _Salman Khan,Sonam Kapoor _Himesh Reshammiya,Shaan_2160p60.mp4', 206386550, 1048576, 'completed', '2026-12-15 08:04:10.000000', 13, '2026-12-14 08:04:10.293063', '2026-12-14 08:04:20.051123', 1),
(14, 14, 6, 1, '9cb680941fcf33033f3db739397f09f4901e0c1ed09dba39c71c0ce5510a2df7', '_Avengers Assemble_ Scenes - 8K IMAX - The Highest Quality Video on Youtube - Eng Kor Jap SubCC_2160p.mp4', 138054907, 1048576, 'completed', '2026-12-15 09:14:28.000000', 14, '2026-12-14 09:14:28.768840', '2026-12-14 09:14:35.615307', 1);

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
(1, 'Abhi', 'abhiweb.69@gmail.com', NULL, '$argon2id$v=19$m=65536,t=4,p=1$UmR6cUVvbWMuNmtsbmJidA$hVQc+UhdafM1bUXMMvFnYUgT7vcbTmiQhAP5kiyW8Ew', 'active', '2026-12-03 10:18:00.000000', NULL, 1, '2026-12-14 11:11:07.000000', '2026-12-03 10:18:00.407577', '2026-12-14 11:11:07.039492'),
(2, 'admin', 'ck8471748@gmail.com', NULL, '$argon2id$v=19$m=65536,t=4,p=1$QjhNbDR5UkxRd3BRLnZrMA$jT6djYNodeARTWUGrP3avuLFeGWPx0CoC5or+MSOsCk', 'active', NULL, NULL, 1, NULL, '2026-12-03 11:13:33.843411', '2026-12-03 11:13:33.843411'),
(3, 'admin_user', 'admin_user@gmail.com', NULL, '$argon2id$v=19$m=65536,t=4,p=1$Sk5nQ0p4RDZ6RXh6aS5yNg$Muf5NNE0cS6z6PLGxr0M+jcrTtpy07qmNf5dRoUeLWU', 'active', NULL, NULL, 1, '2026-12-14 11:14:12.000000', '2026-12-10 09:40:23.458045', '2026-12-14 11:14:12.257916'),
(8, 'pihu__kumari', 'pihu1234@gmail.com', '+917894561230', '$argon2id$v=19$m=65536,t=4,p=1$RFhoZUJ4blFWWVNUZ3draw$DleC1zLJvydUamiryAawF0rSYzlStaZKksuUxwcDeVg', 'active', NULL, NULL, 5, '2026-12-14 11:40:23.000000', '2026-12-10 10:41:34.526090', '2026-12-14 11:40:23.038668');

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
(1, 8, 'be7af4a09719ea2f740f8731905726dd5950cf3154c6d21c9183281e704a092a', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-14 11:40:37.000000', NULL, '2026-12-12 10:12:08.212188', '2026-12-14 11:40:37.414745'),
(9, 8, '131a4151478bd002aeeac41e2318684f186d664628129eb7a10bc07743b2767a', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', '2026-12-14 11:08:03.000000', NULL, '2026-12-14 11:07:02.573773', '2026-12-14 11:08:03.275264'),
(10, 8, '9fbf8efbb2bb248597e21ae73d818a13112877344093e2b263d5fcbb16cc7ff7', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:161.0) Gecko/20100101 Firefox/161.0', '2026-12-14 11:13:05.000000', '2026-12-14 11:40:23.000000', '2026-12-14 11:11:02.668155', '2026-12-14 11:40:23.035276'),
(11, 8, '31ce619cbd030dc916c62713c54cad682a2e017d97e36b17cb3db82b695bc599', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36 Edg/159.0.0.0', '2026-12-14 11:40:23.000000', NULL, '2026-12-14 11:40:23.037453', '2026-12-14 11:40:23.037453');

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
(1, 1, 'System Owner', NULL, NULL, 'Asia/Kolkata', 'day', '2026-12-03 10:18:00.451211', '2026-12-14 05:34:06.179085'),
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
(47, 1, NULL, 'bc81f81063b636d51d183ec6cd1133afcb35b025657742a2c27f5b8db97c9aff', '2026-12-12 22:20:36.000000', '2026-12-12 13:09:38.000000', NULL, 0x7f000001, '2026-12-12 10:20:36.438672', '2026-12-12 13:09:38.794093'),
(48, 3, NULL, 'e6522d48da61f7720a0d70ca7d5aec44ca1c2ca9fc01900fe882cc86dc81c3a4', '2026-12-12 22:21:32.000000', '2026-12-12 10:21:48.000000', NULL, 0x7f000001, '2026-12-12 10:21:32.236003', '2026-12-12 10:21:48.509539'),
(49, 3, NULL, '9aef5ea70a858184ce3abaecc25d5148b2de6ed8cb7001b41fbfaf39e350e84f', '2026-12-12 22:22:14.000000', '2026-12-12 10:31:53.000000', NULL, 0x7f000001, '2026-12-12 10:22:14.634584', '2026-12-12 10:31:53.779731'),
(50, 8, 1, '7411d82894bbc4ed44bc35c4191e05a6ff00774d5bb29e2c916163e73a04a3d3', '2026-12-12 23:01:59.000000', '2026-12-12 11:01:59.000000', NULL, 0x7f000001, '2026-12-12 11:01:59.853778', '2026-12-12 11:01:59.853778'),
(51, 3, NULL, '95a617a01438077b666d6229a95d4e2abf31849e3748c5837913e3cb374e2bdb', '2026-12-12 23:02:17.000000', '2026-12-12 11:04:59.000000', NULL, 0x7f000001, '2026-12-12 11:02:17.540933', '2026-12-12 11:04:59.946270'),
(52, 3, NULL, '7cd0eb415518d9d35e61c6a10968611e21e8e013a35aa3d708ef77be48f6a1be', '2026-12-12 23:51:11.000000', '2026-12-12 11:55:13.000000', NULL, 0x7f000001, '2026-12-12 11:51:11.451545', '2026-12-12 11:55:13.534831'),
(53, 8, 1, '729794a9351ed36c13d9b5bb2cadadc1a42ce55e1833e5a86ddc621c3db7b76c', '2026-12-13 00:13:24.000000', '2026-12-12 12:50:36.000000', NULL, 0x7f000001, '2026-12-12 12:13:24.072146', '2026-12-12 12:50:36.521939'),
(54, 8, 1, 'c16b0472f4c67eb7b35a40ea994dfc6e2de2b9ee265f09aad02223c68ee4b9d1', '2026-12-14 17:01:28.000000', '2026-12-14 05:01:29.000000', NULL, 0x7f000001, '2026-12-14 05:01:28.855783', '2026-12-14 05:01:29.111313'),
(55, 8, 1, '917cba71f59839843e8ec29802f35805518aa79ec7aa322b87de87dd8a60e5fa', '2026-12-14 17:32:48.000000', '2026-12-14 05:35:33.000000', NULL, 0x7f000001, '2026-12-14 05:32:48.871822', '2026-12-14 05:35:33.382834'),
(56, 1, NULL, 'a3d88a0d2bed8ac62ec423f3cdd35cb7350d4625f2e6a8a0b44b1e192f16e583', '2026-12-14 17:33:54.000000', '2026-12-14 06:11:25.000000', NULL, 0x7f000001, '2026-12-14 05:33:54.454875', '2026-12-14 06:11:25.029876'),
(57, 3, NULL, '2f2c9267d350987a3cc5d33e8d026251a1738c1ee9f2071158d9b5098dd12fd6', '2026-12-14 17:35:54.000000', '2026-12-14 07:02:04.000000', NULL, 0x7f000001, '2026-12-14 05:35:54.248162', '2026-12-14 07:02:04.735151'),
(58, 8, 1, '1c33d5ffc36f591751ec65349058f99d10ec0b60eb805699badf70acc9959b93', '2026-12-14 18:17:49.000000', '2026-12-14 06:49:14.000000', NULL, 0x7f000001, '2026-12-14 06:17:49.423081', '2026-12-14 06:49:14.087091'),
(59, 3, NULL, '2b5ddb7b507ef4d5329822cb1e51912827104aef237455a5beb6cd50572e28a1', '2026-12-14 19:51:01.000000', '2026-12-14 09:03:09.000000', '2026-12-14 09:03:10.000000', 0x7f000001, '2026-12-14 07:51:01.886328', '2026-12-14 09:03:10.940257'),
(60, 3, NULL, '0e62bc9274cf6220658ea6756683b750cddaaf9ca75858de60cb6211e39677d1', '2026-12-14 21:03:24.000000', '2026-12-14 10:13:46.000000', NULL, 0x7f000001, '2026-12-14 09:03:24.591090', '2026-12-14 10:13:46.176302'),
(61, 8, 1, '71be95ca72f77dbb0ded6c2d8fba9ea0acbdea625f6dc8f9f443771a06d80647', '2026-12-14 21:58:52.000000', '2026-12-14 09:59:24.000000', NULL, 0x7f000001, '2026-12-14 09:58:52.659995', '2026-12-14 09:59:24.311832'),
(62, 1, NULL, '650dfc73554265692d1266f1408358ef52ace9f96e7e2d83261d1dddbbd69570', '2026-12-14 22:56:54.000000', '2026-12-14 11:06:58.000000', '2026-12-14 11:07:00.000000', 0x7f000001, '2026-12-14 10:56:54.353522', '2026-12-14 11:07:00.220835'),
(63, 8, 1, '1b162d95a58c5134eb6c2524aeb8314f4a036c98c1df159db0c74aa387ff4072', '2026-12-14 23:06:42.000000', '2026-12-14 11:40:43.000000', NULL, 0x7f000001, '2026-12-14 11:06:42.110860', '2026-12-14 11:40:43.032211'),
(64, 8, 9, 'b125824b8110cad928a581c75e7299bc1adbbb1f101afe108bcb0d20ea4ade8f', '2026-12-14 23:07:02.000000', '2026-12-14 11:08:04.000000', '2026-12-14 11:08:06.000000', 0x7f000001, '2026-12-14 11:07:02.574450', '2026-12-14 11:08:06.427505'),
(65, 1, NULL, '477fdf761ada291da38b076059e632888298d66176b8bfd4bf6fe58fadf9491f', '2026-12-14 23:08:08.000000', '2026-12-14 11:10:38.000000', '2026-12-14 11:10:39.000000', 0x7f000001, '2026-12-14 11:08:08.966014', '2026-12-14 11:10:39.998059'),
(66, 8, 10, '1a08169ce88dd811e0cac59cddf500ffaae0dc4fdf9ef618b21875c5b7d8ccab', '2026-12-14 23:11:02.000000', '2026-12-14 11:13:25.000000', '2026-12-14 11:40:23.000000', 0x7f000001, '2026-12-14 11:11:02.668874', '2026-12-14 11:40:23.036012'),
(67, 1, NULL, 'a614ab06006e6808cd567ca32089beebd3d191cf2becf3c43dae4482ca6e89c6', '2026-12-14 23:11:07.000000', '2026-12-14 11:11:07.000000', NULL, 0x7f000001, '2026-12-14 11:11:07.039124', '2026-12-14 11:11:07.039124'),
(68, 3, NULL, '99bed4b6970c08b26f0310fa9dd10a2ca63d9bcd74c83cdeef33da2d087f38de', '2026-12-14 23:14:12.000000', '2026-12-14 11:37:42.000000', NULL, 0x7f000001, '2026-12-14 11:14:12.257444', '2026-12-14 11:37:42.557122'),
(69, 8, 11, 'c9044dfd4eecdd5b003e14033ea5ccfe975d289747ce6bff3b561e017208a1d4', '2026-12-14 23:40:23.000000', '2026-12-14 11:40:46.000000', NULL, 0x7f000001, '2026-12-14 11:40:23.038077', '2026-12-14 11:40:46.771595');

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
(1, 1, 'f1a64a25a639f112f9f8e41a192ec5c3/original', 'f8e9f6390d5d64a263aade701bf9356c577087b9fd504fb8f5ac344128f95ebd', 'd286b8a746ef5322df12dce64957e475.mp4', 2626711, 32000, '1b111cd614e6195842e03074fdd099ef4f01e41d046e5f334bbdf7e41e8e4c43', NULL, 'ready', 1, '2026-12-05 07:00:50.776619', '2026-12-14 06:18:46.604849', 1, 'part 1', 0, 0),
(2, 1, '44370605a0e587de2b7ffc040721ee11/original', 'e0d8742b60847973d6ca5fe3acc16150c2f84c3878c81b26fd142514828d522b', 'gemini_generated_video_5d53d139.mp4', 4098211, NULL, '1253534cbcb23656281be36645af8a5b27514776ae7e6cb726b2391aadd84a6d', NULL, 'archived', 1, '2026-12-05 07:48:24.706991', '2026-12-11 10:13:37.674945', 2, '', 0, 0),
(3, 1, '19f4c122cc76146721b25889acc453d1/original', '901fd0f38d3e8023975cd97bdfb316f25f78fcd535710663432650d4a5c31ae0', 'gemini_generated_video_5d53d139 (1).mp4', 4098211, 10000, '1253534cbcb23656281be36645af8a5b27514776ae7e6cb726b2391aadd84a6d', NULL, 'ready', 1, '2026-12-05 08:25:39.543205', '2026-12-14 06:18:42.728732', 2, 'part 2', 0, 0),
(4, 1, 'b6edc5c90b3695a01fd1dfa36bc51e6d/original', '48664cf2fd42daa940eb26968950decf8f9f18b586253f7b0f702a490ba76f4a', 'ON-AIR-UNFILTERED-–-Official-Channel-Promo-Raw,-Honest-Unscripte-clip-0m00s-0m34s.mp4', 17083962, 34533, '0d013481b6b6586e02997f2a50459f1bc74d2d74c29f812e9a58ea39d9a820b4', NULL, 'ready', 1, '2026-12-05 08:27:52.399128', '2026-12-14 06:18:38.839632', 3, 'part 3', 0, 0),
(5, 1, '0f2dcb75e2fa948c589aed27cd0f52e3/original', 'b592f45afd48ac6931a8d3f1478ed64a456e81a196021beb0e4689435fcf4b37', 'vidssave.com Static King _ Bulk SMS Company India 1080P.mp4', 2100445, 24733, '53b0da1e0e631acb3969761bc56bbd9342aa987de7880f5b8231c5ec124c6f3d', NULL, 'ready', 1, '2026-12-05 09:16:08.476280', '2026-12-14 06:18:33.080036', 4, 'part 4', 0, 0),
(6, 1, 'e92460ae8016989244c54eddf341df4b/original', '61a833aa4a52eb208f38eb6eedfc2ba71dd6c498506d9cd4cdcc8c0f53632094', '2176ba1ef89e12c95fdfcf99e615f302.mp4', 18586427, 21067, 'c2f0d379ec846df2be1745ad8713651ca120180ab615b1b560590c84274c14e1', NULL, 'ready', 3, '2026-12-11 06:19:03.209220', '2026-12-11 11:47:42.169188', 1, NULL, 1, 0),
(7, 1, '52ee26d14dace237175677c04f433528/original', '864eecb480e987c55e6bb7d9e19a492ca7afc91462d6e77b3a455900416ac82d', 'gabimaru-hollow-flame.3840x2160.mp4', 23782424, 12667, '7a28eb70088182683ee9deff5d48002a637b64bef4bad91e4fe0735f056c14f0', NULL, 'ready', 3, '2026-12-11 07:16:19.178425', '2026-12-11 11:47:42.172862', 1, NULL, 1, 0),
(8, 1, 'e7a34e9f2f92ae1ff1f2e572b8350ffe/original', 'c83c31ef1612873cbf153da4af4a2fab3abc916b4e68b0ce1b32979b4b89d44c', '🙃..@the_abhisek46 #fyp #explorepage #instadaily #instagram #instalike.mp4', 2866196, 14418, '9439e23fd5c3c5b53605a9087bf2ef8a80cdb05eba9cb6ae6a4baaace70151e3', NULL, 'ready', 3, '2026-12-12 08:14:12.482312', '2026-12-14 06:18:27.041093', 1, NULL, 0, 0),
(9, 1, '09a661e5999f18fd4a50626425d42f83/original', 'fc1aef17119be31bca29c21c330c1b56c410457677ae81505766bd10eaa3f0dc', 'DESI CAPTAIN AMERICA 🇮🇳 _ AI Video _ Part 1.mp4', 7208505, 61497, '8e1c5d70daa794bdcce7f2e0cc253b796b204205c36eb2aa37d9a764f4f2e6b0', NULL, 'ready', 3, '2026-12-12 09:31:29.942734', '2026-12-14 06:18:05.050009', 2, '', 0, 0),
(10, 1, '0bfd19ffbc4ad590a6a115cfce054dea/original', '4ccf5faa902d08d6f15464efd137bf0f678f143cf58c9ec70519051f49dfe6e3', '2020 LG OLED l  The Black 4K HDR 60fps.mp4', 65829121, 126595, '452a7fb505f23fed20b08832328ea7238fd10b5f998d65c49c88b322ea911f72', NULL, 'ready', 3, '2026-12-12 09:43:34.452153', '2026-12-14 06:18:21.978193', 1, 'part 2', 0, 0),
(11, 1, '199389be076c73243d85fc5e519a2c30/original', '07334c8607735e263b7c0d7769663cd3350fdd9dc6c7ea2fa09c8cff84fe093f', '2020 LG OLED l  The Black 4K HDR 60fps.mp4', 65829121, 126595, '452a7fb505f23fed20b08832328ea7238fd10b5f998d65c49c88b322ea911f72', NULL, 'ready', 3, '2026-12-14 06:19:05.645182', '2026-12-14 06:23:17.578486', 1, 'intro', 1, 0),
(12, 1, '1fa2df7d939a2fba40d755f4b57b9e77/original', 'a84e6c4bd628b1c3cd3956ae499a76085b22b96a6870770b303f3cceeba7121f', 'videoplayback.mp4', 165950262, 313780, 'aed304ea5827c5caad470428689ee5fe80e1557a60ff25d6fb567cf0d796f5a4', NULL, 'ready', 3, '2026-12-14 06:56:32.254184', '2026-12-14 07:53:30.200422', 3, NULL, 1, 0),
(13, 1, 'e72f1895e5636a5c6cd3794e3b4dda5a/original', 'fdd10f9bf85b070ff9d4d54232dd25be43e99d2f80259e94620892ba0a4c0f15', 'Aaj Unse Milna Hai 8K Video _Prem Ratan Dhan Payo _Salman Khan,Sonam Kapoor _Himesh Reshammiya,Shaan_2160p60.mp4', 206386550, 125527, 'd256d3c0fa2b350801d3cf49300456b0c2b6ffa911338f65dad19268cdf33f02', NULL, 'ready', 3, '2026-12-14 08:04:20.004629', '2026-12-14 08:12:16.761309', 1, NULL, 1, 0),
(14, 1, '9cb680941fcf33033f3db739397f09f4/original', '1c5cfd712d50b572ee07ddc46a675c5a3099107b46d67e2693a8af59b836eef8', '_Avengers Assemble_ Scenes - 8K IMAX - The Highest Quality Video on Youtube - Eng Kor Jap SubCC_2160p.mp4', 138054907, 164885, '2810a860867fd5db20b155f2e3efa7c90cae9b20da666cfdc4888828e5c3bd31', NULL, 'ready', 3, '2026-12-14 09:14:35.614570', '2026-12-14 09:15:41.976750', 1, NULL, 1, 0);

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
(8, 11, 3004, 61497, '2026-12-12 09:38:33.315228', '2026-12-14 06:17:53.214340'),
(8, 12, 20061, 126595, '2026-12-12 09:58:36.638069', '2026-12-14 05:34:58.874302'),
(8, 13, 0, 0, NULL, '2026-12-14 06:17:55.224143'),
(8, 14, 75337, 75268, NULL, '2026-12-14 09:58:56.322278'),
(8, 16, 125527, 1996, NULL, '2026-12-14 11:13:52.671273'),
(8, 17, 13509, 46828, NULL, '2026-12-14 11:40:41.835845');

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
(10, 10, 'hls', 'completed', 1, '2026-12-12 09:43:34.000000', NULL, NULL, NULL, '2026-12-12 09:43:34.475502', '2026-12-12 09:44:21.946809'),
(11, 11, 'hls', 'completed', 1, '2026-12-14 06:19:05.000000', NULL, NULL, NULL, '2026-12-14 06:19:05.647571', '2026-12-14 06:22:16.976654'),
(12, 12, 'hls', 'completed', 1, '2026-12-14 06:56:32.000000', NULL, NULL, NULL, '2026-12-14 06:56:32.256826', '2026-12-14 07:53:30.200742'),
(13, 13, 'hls', 'completed', 1, '2026-12-14 08:04:20.000000', NULL, NULL, NULL, '2026-12-14 08:04:20.049697', '2026-12-14 08:12:16.761728'),
(14, 14, 'hls', 'completed', 1, '2026-12-14 09:14:35.000000', NULL, NULL, NULL, '2026-12-14 09:14:35.615014', '2026-12-14 09:15:41.977029');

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
(28, 10, 1, '1080p', '0bfd19ffbc4ad590a6a115cfce054dea/q-32956fe2668befaa/1080p/index.m3u8', 5128000, 1920, 1080, 78531172, '2026-12-12 09:48:43.047126', '2026-12-12 09:48:43.047126'),
(29, 11, 1, 'master', '199389be076c73243d85fc5e519a2c30/index.m3u8', NULL, NULL, NULL, NULL, '2026-12-14 06:22:16.974784', '2026-12-14 06:22:16.974784'),
(30, 11, 1, '360p', '199389be076c73243d85fc5e519a2c30/q-7c4f81d84e8c3360/360p/index.m3u8', 928000, 640, 360, 15422204, '2026-12-14 06:44:03.104666', '2026-12-14 06:44:03.104666'),
(31, 11, 1, '480p', '199389be076c73243d85fc5e519a2c30/q-7c4f81d84e8c3360/480p/index.m3u8', 1528000, 854, 480, 24533248, '2026-12-14 06:44:03.105186', '2026-12-14 06:44:03.105186'),
(32, 11, 1, '720p', '199389be076c73243d85fc5e519a2c30/q-7c4f81d84e8c3360/720p/index.m3u8', 2928000, 1280, 720, 45743220, '2026-12-14 06:44:03.105451', '2026-12-14 06:44:03.105451'),
(33, 11, 1, '1080p', '199389be076c73243d85fc5e519a2c30/q-7c4f81d84e8c3360/1080p/index.m3u8', 5128000, 1920, 1080, 78530044, '2026-12-14 06:44:03.105755', '2026-12-14 06:44:03.105755'),
(34, 12, 1, 'master', '1fa2df7d939a2fba40d755f4b57b9e77/index.m3u8', NULL, NULL, NULL, NULL, '2026-12-14 07:53:30.199198', '2026-12-14 07:53:30.199198'),
(35, 12, 1, '360p', '1fa2df7d939a2fba40d755f4b57b9e77/q-611c6d2c88f1862f/360p/index.m3u8', 928000, 640, 360, 34503264, '2026-12-14 08:02:55.505047', '2026-12-14 08:02:55.505047'),
(36, 12, 1, '480p', '1fa2df7d939a2fba40d755f4b57b9e77/q-611c6d2c88f1862f/480p/index.m3u8', 1528000, 854, 480, 58255748, '2026-12-14 08:02:55.505617', '2026-12-14 08:02:55.505617'),
(37, 12, 1, '720p', '1fa2df7d939a2fba40d755f4b57b9e77/q-611c6d2c88f1862f/720p/index.m3u8', 2928000, 1280, 720, 112806768, '2026-12-14 08:02:55.505992', '2026-12-14 08:02:55.505992'),
(38, 12, 1, '1080p', '1fa2df7d939a2fba40d755f4b57b9e77/q-611c6d2c88f1862f/1080p/index.m3u8', 5128000, 1920, 1080, 199311208, '2026-12-14 08:02:55.506291', '2026-12-14 08:02:55.506291'),
(39, 13, 1, 'master', 'e72f1895e5636a5c6cd3794e3b4dda5a/index.m3u8', NULL, NULL, NULL, NULL, '2026-12-14 08:12:16.760814', '2026-12-14 08:12:16.760814'),
(40, 13, 1, '360p', 'e72f1895e5636a5c6cd3794e3b4dda5a/q-f01a241065003e7c/360p/index.m3u8', 928000, 640, 360, 15952176, '2026-12-14 09:11:33.201757', '2026-12-14 09:11:33.201757'),
(41, 13, 1, '480p', 'e72f1895e5636a5c6cd3794e3b4dda5a/q-f01a241065003e7c/480p/index.m3u8', 1528000, 854, 480, 25572512, '2026-12-14 09:11:33.202444', '2026-12-14 09:11:33.202444'),
(42, 13, 1, '720p', 'e72f1895e5636a5c6cd3794e3b4dda5a/q-f01a241065003e7c/720p/index.m3u8', 2928000, 1280, 720, 47961808, '2026-12-14 09:11:33.202639', '2026-12-14 09:11:33.202639'),
(43, 13, 1, '1080p', 'e72f1895e5636a5c6cd3794e3b4dda5a/q-f01a241065003e7c/1080p/index.m3u8', 5128000, 1920, 1080, 83026064, '2026-12-14 09:11:33.202841', '2026-12-14 09:11:33.202841'),
(44, 14, 1, 'master', '9cb680941fcf33033f3db739397f09f4/index.m3u8', NULL, NULL, NULL, NULL, '2026-12-14 09:15:41.976400', '2026-12-14 09:15:41.976400'),
(45, 14, 1, '360p', '9cb680941fcf33033f3db739397f09f4/q-5995e0aba04184fe/360p/index.m3u8', 928000, 640, 360, 19949056, '2026-12-14 09:20:56.180839', '2026-12-14 09:20:56.180839'),
(46, 14, 1, '480p', '9cb680941fcf33033f3db739397f09f4/q-5995e0aba04184fe/480p/index.m3u8', 1528000, 854, 480, 32315320, '2026-12-14 09:20:56.181848', '2026-12-14 09:20:56.181848'),
(47, 14, 1, '720p', '9cb680941fcf33033f3db739397f09f4/q-5995e0aba04184fe/720p/index.m3u8', 2928000, 1280, 720, 61127072, '2026-12-14 09:20:56.182037', '2026-12-14 09:20:56.182037'),
(48, 14, 1, '1080p', '9cb680941fcf33033f3db739397f09f4/q-5995e0aba04184fe/1080p/index.m3u8', 5128000, 1920, 1080, 106228460, '2026-12-14 09:20:56.182226', '2026-12-14 09:20:56.182226');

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
-- Indexes for table `student_playback_locks`
--
ALTER TABLE `student_playback_locks`
  ADD PRIMARY KEY (`user_id`);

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=219;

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `course_modules`
--
ALTER TABLE `course_modules`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `course_progress`
--
ALTER TABLE `course_progress`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=426;

--
-- AUTO_INCREMENT for table `crm_recycle_bin`
--
ALTER TABLE `crm_recycle_bin`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=426;

--
-- AUTO_INCREMENT for table `lecture_resources`
--
ALTER TABLE `lecture_resources`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `lecture_videos`
--
ALTER TABLE `lecture_videos`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `login_logs`
--
ALTER TABLE `login_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=105;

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=191;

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=664;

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1191;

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `upload_chunks`
--
ALTER TABLE `upload_chunks`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=697;

--
-- AUTO_INCREMENT for table `upload_sessions`
--
ALTER TABLE `upload_sessions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `user_devices`
--
ALTER TABLE `user_devices`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=70;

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `video_processing_jobs`
--
ALTER TABLE `video_processing_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `video_processing_logs`
--
ALTER TABLE `video_processing_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `video_qualities`
--
ALTER TABLE `video_qualities`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=49;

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
