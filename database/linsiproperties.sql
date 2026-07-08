-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jul 08, 2026 at 04:46 AM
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
-- Database: `linsiproperties`
--

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `su_agent_profiles`
--

CREATE TABLE `su_agent_profiles` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `display_name` varchar(150) NOT NULL,
  `slug` varchar(180) NOT NULL,
  `profile_photo` varchar(500) DEFAULT NULL,
  `banner_image` varchar(500) DEFAULT NULL,
  `bio` text DEFAULT NULL,
  `license_number` varchar(80) DEFAULT NULL,
  `years_experience` tinyint(3) UNSIGNED DEFAULT NULL,
  `phone_public` varchar(30) DEFAULT NULL,
  `email_public` varchar(200) DEFAULT NULL,
  `whatsapp` varchar(30) DEFAULT NULL,
  `website` varchar(300) DEFAULT NULL,
  `facebook` varchar(300) DEFAULT NULL,
  `instagram` varchar(300) DEFAULT NULL,
  `verified_at` timestamp NULL DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `su_agent_profiles`
--

INSERT INTO `su_agent_profiles` (`id`, `user_id`, `display_name`, `slug`, `profile_photo`, `banner_image`, `bio`, `license_number`, `years_experience`, `phone_public`, `email_public`, `whatsapp`, `website`, `facebook`, `instagram`, `verified_at`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 1, 'Sifuna Godfrey', 'sifuna-godfrey', NULL, NULL, 'Administrator and lead agent.', NULL, NULL, '0792829872', 'sifuna.godfreyw@gmail.com', NULL, NULL, NULL, NULL, NULL, 1, '2026-06-17 01:47:37', '2026-06-17 01:47:37'),
(2, 144, 'Dana Katisya', 'dana-katisya', NULL, NULL, 'Property consultant.', NULL, NULL, '0758926969', 'danakatisya@gmail.com', NULL, NULL, NULL, NULL, NULL, 1, '2026-06-17 01:47:37', '2026-06-17 01:47:37'),
(3, 146, 'Mohamed Gange', 'mohamed-gange', NULL, NULL, 'Experienced property agent.', NULL, NULL, '0111675793', 'hopesifuna@gmail.com', NULL, NULL, NULL, NULL, NULL, 1, '2026-06-17 01:47:37', '2026-06-17 01:47:37');

-- --------------------------------------------------------

--
-- Table structure for table `su_areas`
--

CREATE TABLE `su_areas` (
  `id` int(11) NOT NULL,
  `town_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `slug` varchar(120) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `su_availability_blocked_dates`
--

CREATE TABLE `su_availability_blocked_dates` (
  `id` int(11) NOT NULL,
  `agent_id` int(11) NOT NULL,
  `blocked_date` date NOT NULL,
  `reason` varchar(200) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `su_availability_rules`
--

CREATE TABLE `su_availability_rules` (
  `id` int(11) NOT NULL,
  `agent_id` int(11) NOT NULL,
  `day_of_week` tinyint(1) NOT NULL COMMENT '0=Sunday, 1=Monday ... 6=Saturday',
  `open_time` time NOT NULL DEFAULT '07:00:00',
  `close_time` time NOT NULL DEFAULT '18:00:00',
  `is_available` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `su_availability_rules`
--

INSERT INTO `su_availability_rules` (`id`, `agent_id`, `day_of_week`, `open_time`, `close_time`, `is_available`) VALUES
(1, 1, 0, '07:00:00', '18:00:00', 0),
(2, 1, 1, '07:00:00', '18:00:00', 1),
(3, 1, 2, '07:00:00', '18:00:00', 1),
(4, 1, 3, '07:00:00', '18:00:00', 1),
(5, 1, 4, '07:00:00', '18:00:00', 1),
(6, 1, 5, '07:00:00', '18:00:00', 1),
(7, 1, 6, '07:00:00', '13:00:00', 1);

-- --------------------------------------------------------

--
-- Table structure for table `su_backups`
--

CREATE TABLE `su_backups` (
  `id` int(11) NOT NULL,
  `filename` varchar(255) NOT NULL,
  `type` varchar(50) DEFAULT 'Full',
  `size_mb` decimal(10,2) DEFAULT NULL,
  `path` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `su_banners`
--

CREATE TABLE `su_banners` (
  `id` int(11) NOT NULL,
  `title` varchar(150) DEFAULT NULL,
  `image` varchar(255) NOT NULL,
  `link_url` varchar(255) DEFAULT NULL,
  `position` int(11) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `su_blog_categories`
--

CREATE TABLE `su_blog_categories` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `slug` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `banner` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `su_blog_categories`
--

INSERT INTO `su_blog_categories` (`id`, `name`, `slug`, `description`, `banner`, `created_at`) VALUES
(1, 'Market News', 'market-news', 'Real estate market updates and trends', NULL, '2026-06-17 01:47:37'),
(2, 'Buying Tips', 'buying-tips', 'Guides for property buyers', NULL, '2026-06-17 01:47:37'),
(3, 'Renting Tips', 'renting-tips', 'Guides for property renters', NULL, '2026-06-17 01:47:37'),
(4, 'Investment', 'investment', 'Property investment advice and insights', NULL, '2026-06-17 01:47:37');

-- --------------------------------------------------------

--
-- Table structure for table `su_blog_posts`
--

CREATE TABLE `su_blog_posts` (
  `id` int(11) NOT NULL,
  `author_id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `content` longtext NOT NULL,
  `excerpt` text DEFAULT NULL,
  `category_id` int(11) DEFAULT NULL,
  `thumbnail` varchar(255) DEFAULT NULL,
  `banner` varchar(255) DEFAULT NULL,
  `is_published` tinyint(1) DEFAULT 0,
  `published_at` datetime DEFAULT NULL,
  `views` int(11) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `su_blog_tags`
--

CREATE TABLE `su_blog_tags` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `slug` varchar(100) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `su_brevo_settings`
--

CREATE TABLE `su_brevo_settings` (
  `id` int(11) NOT NULL,
  `sender_name` varchar(100) NOT NULL,
  `sender_email` varchar(150) NOT NULL,
  `api_key` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `su_brevo_settings`
--

INSERT INTO `su_brevo_settings` (`id`, `sender_name`, `sender_email`, `api_key`, `created_at`) VALUES
(1, 'Lins Properties', 'noreply@linsiproperties.co.ke', 'Linetsifuna@2050', '2026-06-17 01:47:37');

-- --------------------------------------------------------

--
-- Table structure for table `su_counties`
--

CREATE TABLE `su_counties` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `slug` varchar(120) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `su_counties`
--

INSERT INTO `su_counties` (`id`, `name`, `slug`, `is_active`) VALUES
(1, 'Mombasa', 'mombasa', 1),
(2, 'Kwale', 'kwale', 1),
(3, 'Kilifi', 'kilifi', 1),
(4, 'Tana River', 'tana-river', 1),
(5, 'Lamu', 'lamu', 1),
(6, 'Taita Taveta', 'taita-taveta', 1),
(7, 'Garissa', 'garissa', 1),
(8, 'Wajir', 'wajir', 1),
(9, 'Mandera', 'mandera', 1),
(10, 'Marsabit', 'marsabit', 1),
(11, 'Isiolo', 'isiolo', 1),
(12, 'Meru', 'meru', 1),
(13, 'Tharaka Nithi', 'tharaka-nithi', 1),
(14, 'Embu', 'embu', 1),
(15, 'Kitui', 'kitui', 1),
(16, 'Machakos', 'machakos', 1),
(17, 'Makueni', 'makueni', 1),
(18, 'Nyandarua', 'nyandarua', 1),
(19, 'Nyeri', 'nyeri', 1),
(20, 'Kirinyaga', 'kirinyaga', 1),
(21, 'Murang\'a', 'muranga', 1),
(22, 'Kiambu', 'kiambu', 1),
(23, 'Turkana', 'turkana', 1),
(24, 'West Pokot', 'west-pokot', 1),
(25, 'Samburu', 'samburu', 1),
(26, 'Trans Nzoia', 'trans-nzoia', 1),
(27, 'Uasin Gishu', 'uasin-gishu', 1),
(28, 'Elgeyo Marakwet', 'elgeyo-marakwet', 1),
(29, 'Nandi', 'nandi', 1),
(30, 'Baringo', 'baringo', 1),
(31, 'Laikipia', 'laikipia', 1),
(32, 'Nakuru', 'nakuru', 1),
(33, 'Narok', 'narok', 1),
(34, 'Kajiado', 'kajiado', 1),
(35, 'Kericho', 'kericho', 1),
(36, 'Bomet', 'bomet', 1),
(37, 'Kakamega', 'kakamega', 1),
(38, 'Vihiga', 'vihiga', 1),
(39, 'Bungoma', 'bungoma', 1),
(40, 'Busia', 'busia', 1),
(41, 'Siaya', 'siaya', 1),
(42, 'Kisumu', 'kisumu', 1),
(43, 'Homa Bay', 'homa-bay', 1),
(44, 'Migori', 'migori', 1),
(45, 'Kisii', 'kisii', 1),
(46, 'Nyamira', 'nyamira', 1),
(47, 'Nairobi', 'nairobi', 1);

-- --------------------------------------------------------

--
-- Table structure for table `su_email_settings`
--

CREATE TABLE `su_email_settings` (
  `id` int(11) NOT NULL,
  `mail_driver` varchar(50) DEFAULT 'smtp',
  `mail_host` varchar(150) DEFAULT NULL,
  `mail_port` int(11) DEFAULT NULL,
  `mail_username` varchar(150) DEFAULT NULL,
  `mail_password` varchar(255) DEFAULT NULL,
  `mail_encryption` varchar(10) DEFAULT NULL,
  `mail_from_address` varchar(150) DEFAULT NULL,
  `mail_from_name` varchar(150) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `su_email_settings`
--

INSERT INTO `su_email_settings` (`id`, `mail_driver`, `mail_host`, `mail_port`, `mail_username`, `mail_password`, `mail_encryption`, `mail_from_address`, `mail_from_name`, `updated_at`) VALUES
(1, 'smtp', 'smtp-relay.brevo.com', 465, 'REPLACE_ME', NULL, 'tls', 'noreply@linsoproperties.com', 'Linsi Properties', '2026-06-18 09:15:01');

-- --------------------------------------------------------

--
-- Table structure for table `su_faqs`
--

CREATE TABLE `su_faqs` (
  `id` int(11) NOT NULL,
  `question` varchar(255) NOT NULL,
  `answer` text NOT NULL,
  `position` int(11) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `su_faqs`
--

INSERT INTO `su_faqs` (`id`, `question`, `answer`, `position`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'How do I list a property?', 'Register as an agent and submit your property listing through the agent dashboard. Our team will review and publish it.', 1, 1, '2026-06-17 01:47:37', NULL),
(2, 'How do I schedule a property visit?', 'On any property page, click \"Schedule a Visit\", select your preferred date and time, and complete the contact form.', 2, 1, '2026-06-17 01:47:37', NULL),
(3, 'What is the difference between For Sale and For Rent?', 'Properties for Sale are available for purchase. Properties for Rent are available for monthly or periodic tenancy.', 3, 1, '2026-06-17 01:47:37', NULL),
(4, 'How is the property status determined?', 'Each property is labeled Open (available), Occupied (currently tenanted or under offer), or Sold (sale completed).', 4, 1, '2026-06-17 01:47:37', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `su_homepage_sliders`
--

CREATE TABLE `su_homepage_sliders` (
  `id` int(11) NOT NULL,
  `title` varchar(150) DEFAULT NULL,
  `sub_title` varchar(255) DEFAULT NULL,
  `image` varchar(255) NOT NULL,
  `button_text` varchar(100) DEFAULT NULL,
  `button_link` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `position` int(11) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `su_inquiry_replies`
--

CREATE TABLE `su_inquiry_replies` (
  `id` int(11) NOT NULL,
  `inquiry_id` int(11) NOT NULL,
  `sender_id` int(11) NOT NULL COMMENT 'FK to su_users.id (admin or agent)',
  `message` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `su_mortgage_presets`
--

CREATE TABLE `su_mortgage_presets` (
  `id` int(11) NOT NULL,
  `label` varchar(100) NOT NULL,
  `interest_rate_pct` decimal(5,2) NOT NULL,
  `term_years` tinyint(3) UNSIGNED NOT NULL,
  `down_payment_pct` decimal(5,2) NOT NULL DEFAULT 20.00,
  `is_default` tinyint(1) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `su_mortgage_presets`
--

INSERT INTO `su_mortgage_presets` (`id`, `label`, `interest_rate_pct`, `term_years`, `down_payment_pct`, `is_default`, `is_active`) VALUES
(1, 'Standard (20 yrs @ 13%)', 13.00, 20, 20.00, 1, 1),
(2, 'Short Term (10 yrs @ 12%)', 12.00, 10, 20.00, 0, 1),
(3, 'Long Term (25 yrs @ 13.5%)', 13.50, 25, 10.00, 0, 1);

-- --------------------------------------------------------

--
-- Table structure for table `su_pages`
--

CREATE TABLE `su_pages` (
  `id` int(11) NOT NULL,
  `title` varchar(150) NOT NULL,
  `slug` varchar(160) NOT NULL,
  `content` longtext DEFAULT NULL,
  `meta_title` varchar(160) DEFAULT NULL,
  `meta_description` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `su_pages`
--

INSERT INTO `su_pages` (`id`, `title`, `slug`, `content`, `meta_title`, `meta_description`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'About Us', 'about-us', '<p>Welcome to Linso Properties. Replace this content from the admin panel.</p>', 'About Us', 'Learn more about Linso Properties.', 1, '2026-06-17 01:47:37', NULL),
(2, 'Terms and Conditions', 'terms-and-conditions', '<p>Our terms and conditions. Replace this content from the admin panel.</p>', 'Terms and Conditions', 'Read our terms and conditions.', 1, '2026-06-17 01:47:37', NULL),
(3, 'Privacy Policy', 'privacy-policy', '<p>Our privacy policy. Replace this content from the admin panel.</p>', 'Privacy Policy', 'Read our privacy policy.', 1, '2026-06-17 01:47:37', NULL),
(4, 'Cookie Policy', 'cookie-policy', '<p>Our cookie policy. Replace this content from the admin panel.</p>', 'Cookie Policy', 'Read our cookie policy.', 1, '2026-06-17 01:47:37', NULL),
(5, 'Mortgage Calculator', 'mortgage-calculator', '<p>Use our mortgage calculator to estimate your monthly repayments.</p>', 'Mortgage Calculator', 'Calculate your mortgage repayments with Linso Properties.', 1, '2026-06-17 01:47:37', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `su_pending_users`
--

CREATE TABLE `su_pending_users` (
  `id` int(11) NOT NULL,
  `first_name` varchar(100) DEFAULT NULL,
  `last_name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `password_hash` varchar(255) DEFAULT NULL,
  `verification_code` varchar(6) DEFAULT NULL,
  `expires_at` datetime DEFAULT NULL,
  `resend_available_at` datetime DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `su_permissions`
--

CREATE TABLE `su_permissions` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `slug` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `su_permissions`
--

INSERT INTO `su_permissions` (`id`, `name`, `slug`, `description`, `created_at`, `updated_at`) VALUES
(1, 'View Users', 'view_users', 'View user list and details', '2026-06-17 01:47:37', '2026-06-17 01:47:37'),
(2, 'Create Users', 'create_users', 'Create new user accounts', '2026-06-17 01:47:37', '2026-06-17 01:47:37'),
(3, 'Edit Users', 'edit_users', 'Edit existing user accounts', '2026-06-17 01:47:37', '2026-06-17 01:47:37'),
(4, 'Delete Users', 'delete_users', 'Delete user accounts', '2026-06-17 01:47:37', '2026-06-17 01:47:37'),
(5, 'View Roles', 'view_roles', 'View roles and permissions', '2026-06-17 01:47:37', '2026-06-17 01:47:37'),
(6, 'Edit Roles', 'edit_roles', 'Edit roles and assign permissions', '2026-06-17 01:47:37', '2026-06-17 01:47:37'),
(7, 'View Properties', 'view_properties', 'View all property listings', '2026-06-17 01:47:37', '2026-06-17 01:47:37'),
(8, 'Create Properties', 'create_properties', 'Create new property listings', '2026-06-17 01:47:37', '2026-06-17 01:47:37'),
(9, 'Edit Properties', 'edit_properties', 'Edit property listings', '2026-06-17 01:47:37', '2026-06-17 01:47:37'),
(10, 'Delete Properties', 'delete_properties', 'Delete property listings', '2026-06-17 01:47:37', '2026-06-17 01:47:37'),
(11, 'Manage Categories', 'manage_categories', 'Create, edit, and delete property categories', '2026-06-17 01:47:37', '2026-06-17 01:47:37'),
(12, 'View Inquiries', 'view_inquiries', 'View property inquiries from visitors', '2026-06-17 01:47:37', '2026-06-17 01:47:37'),
(13, 'Manage Inquiries', 'manage_inquiries', 'Reply to and manage property inquiries', '2026-06-17 01:47:37', '2026-06-17 01:47:37'),
(14, 'View Visit Bookings', 'view_bookings', 'View scheduled property visits', '2026-06-17 01:47:37', '2026-06-17 01:47:37'),
(15, 'Manage Visit Bookings', 'manage_bookings', 'Confirm or reject visit bookings', '2026-06-17 01:47:37', '2026-06-17 01:47:37'),
(16, 'Manage Agents', 'manage_agents', 'Approve and manage agent profiles', '2026-06-17 01:47:37', '2026-06-17 01:47:37'),
(17, 'Manage Settings', 'manage_settings', 'Change platform settings', '2026-06-17 01:47:37', '2026-06-17 01:47:37'),
(18, 'View System Logs', 'view_system_logs', 'Access backend activity logs', '2026-06-17 01:47:37', '2026-06-17 01:47:37'),
(19, 'Send Notifications', 'send_notifications', 'Send announcements or emails', '2026-06-17 01:47:37', '2026-06-17 01:47:37'),
(20, 'Manage Blog', 'manage_blog', 'Create and manage blog posts', '2026-06-17 01:47:37', '2026-06-17 01:47:37'),
(21, 'Manage Banners', 'manage_banners', 'Manage homepage banners and sliders', '2026-06-17 01:47:37', '2026-06-17 01:47:37'),
(22, 'Manage Pages', 'manage_pages', 'Edit static pages', '2026-06-17 01:47:37', '2026-06-17 01:47:37'),
(23, 'View Reports', 'view_reports', 'Access analytics and reports', '2026-06-17 01:47:37', '2026-06-17 01:47:37'),
(24, 'Backup and Tools', 'backup_and_tools', 'Access system backups and tools', '2026-06-17 01:47:37', '2026-06-17 01:47:37'),
(25, 'Contact Messages', 'contact_messages', 'View website contact messages', '2026-06-17 01:47:37', '2026-06-17 01:47:37'),
(26, 'User Permissions', 'user_permissions', 'Manage user permissions and roles', '2026-06-17 01:47:37', '2026-06-17 01:47:37'),
(27, 'Manage Labels', 'manage_labels', 'Create and manage property labels', '2026-06-17 01:47:37', '2026-06-17 01:47:37'),
(28, 'Manage Features', 'manage_features', 'Create and manage property amenity features', '2026-06-17 01:47:37', '2026-06-17 01:47:37'),
(29, 'Manage Watermark', 'manage_watermark', 'Configure image watermark settings', '2026-06-17 01:47:37', '2026-06-17 01:47:37'),
(30, 'Manage Locations', 'manage_locations', 'Manage counties, towns, and areas', '2026-06-17 01:47:37', '2026-06-17 01:47:37');

-- --------------------------------------------------------

--
-- Table structure for table `su_post_tag`
--

CREATE TABLE `su_post_tag` (
  `id` int(11) NOT NULL,
  `post_id` int(11) NOT NULL,
  `tag_id` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `su_properties`
--

CREATE TABLE `su_properties` (
  `id` int(11) NOT NULL,
  `agent_id` int(11) NOT NULL COMMENT 'FK to su_users.id',
  `category_id` int(11) NOT NULL COMMENT 'FK to su_property_categories.id',
  `subcategory_id` int(11) DEFAULT NULL COMMENT 'FK to su_property_subcategories.id',
  `label_id` int(11) DEFAULT NULL COMMENT 'FK to su_property_labels.id',
  `listing_type` enum('sale','rent') NOT NULL DEFAULT 'sale' COMMENT 'Properties for Sale or Properties for Rent',
  `title` varchar(200) NOT NULL,
  `slug` varchar(220) NOT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(15,2) DEFAULT NULL COMMENT 'Asking or base price',
  `price_min` decimal(15,2) DEFAULT NULL COMMENT 'Minimum negotiation price (optional)',
  `price_max` decimal(15,2) DEFAULT NULL COMMENT 'Maximum listed price, for projects or ranges',
  `is_negotiable` tinyint(1) NOT NULL DEFAULT 0,
  `area_sqft` decimal(10,2) DEFAULT NULL COMMENT 'Property size in square feet',
  `area_sqm` decimal(10,2) DEFAULT NULL COMMENT 'Property size in square metres',
  `land_size` varchar(50) DEFAULT NULL COMMENT 'Land size description e.g. 0.25 acres, 50x100',
  `bedrooms` tinyint(3) UNSIGNED DEFAULT NULL,
  `bathrooms` tinyint(3) UNSIGNED DEFAULT NULL,
  `toilets` tinyint(3) UNSIGNED DEFAULT NULL,
  `parking_spaces` tinyint(3) UNSIGNED DEFAULT NULL,
  `floors` tinyint(3) UNSIGNED DEFAULT NULL COMMENT 'Total floors in the building',
  `floor_number` tinyint(3) UNSIGNED DEFAULT NULL COMMENT 'Floor the unit is on',
  `year_built` year(4) DEFAULT NULL,
  `youtube_url` varchar(500) DEFAULT NULL COMMENT 'YouTube video URL for property tour',
  `property_status` enum('open','occupied','sold') NOT NULL DEFAULT 'open' COMMENT 'Open = available, Occupied = tenanted or under offer, Sold = completed',
  `status` enum('active','draft','archived','pending_review') NOT NULL DEFAULT 'draft',
  `is_featured` tinyint(1) NOT NULL DEFAULT 0,
  `featured_until` timestamp NULL DEFAULT NULL,
  `views_count` int(11) NOT NULL DEFAULT 0,
  `published_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `su_properties`
--

INSERT INTO `su_properties` (`id`, `agent_id`, `category_id`, `subcategory_id`, `label_id`, `listing_type`, `title`, `slug`, `description`, `price`, `price_min`, `price_max`, `is_negotiable`, `area_sqft`, `area_sqm`, `land_size`, `bedrooms`, `bathrooms`, `toilets`, `parking_spaces`, `floors`, `floor_number`, `year_built`, `youtube_url`, `property_status`, `status`, `is_featured`, `featured_until`, `views_count`, `published_at`, `created_at`, `updated_at`) VALUES
(1, 147, 2, NULL, NULL, 'sale', '4 Bedroom House for Sale – Rimpa kwa Muthaura', '4-bedroom-house-for-sale-rimpa-kwa-muthaura', 'Spacious 4 bedroom house available for sale in Rimpa kwa Muthaura. Contact us for more details and to arrange a viewing.', NULL, NULL, NULL, 0, NULL, NULL, NULL, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'open', 'active', 0, NULL, 13, '2026-06-10 15:03:00', '2026-06-10 15:03:00', '2026-07-06 20:25:27'),
(2, 1, 1, 1, 3, 'sale', 'Land for Sale in Ongata Rongai Behind Former Barclays Bank', 'land-for-sale-ongata-rongai-behind-former-barclays-bank', 'Prime land for sale in Ongata Rongai, strategically located behind the former Barclays Bank. Ideal for residential or commercial development. Title deed available.', 16000000.00, NULL, NULL, 0, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'open', 'active', 0, NULL, 16, '2026-05-07 05:34:00', '2026-05-07 05:34:00', '2026-07-06 03:07:16'),
(4, 1, 3, 8, NULL, 'sale', '4-Bedroom Bungalow for Sale in Ngong (Gated Community, 1/8 Acre Plot)', '4-bedroom-bungalow-for-sale-ngong-gated-community', 'Stunning 4 bedroom bungalow for sale in Ngong, situated within a secure gated community on an 1/8 acre plot. The property offers ample space, privacy and modern finishes. Perfect for a growing family.', NULL, NULL, NULL, 1, NULL, NULL, '1/8 Acre', 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'open', 'active', 0, NULL, 3, '2026-05-05 10:21:00', '2026-05-05 10:21:00', '2026-07-06 03:07:16'),
(5, 147, 1, NULL, NULL, 'sale', 'Land for Sale in Ongata Rongai Near Kingdom Hall Road', 'land-for-sale-in-ongata-rongai-near-kingdom-hall-road', 'Land for Sale in Ongata Rongai Near Kingdom Hall Road', 1800000.00, NULL, NULL, 0, NULL, NULL, '1/8 Acre', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'open', 'active', 0, NULL, 6, '2026-06-18 10:30:39', '2026-06-18 10:28:02', '2026-07-04 19:10:25'),
(6, 147, 1, NULL, NULL, 'sale', 'Land for Sale in Ongata Ringai Near SGR behind Ongata Royal Academy', 'land-for-sale-in-ongata-ringai-near-sgr-behind-ongata-royal-academy', 'Land for Sale in Ongata Ringai Near SGR behind Ongata Royal Academy', 3300000.00, NULL, NULL, 0, NULL, NULL, '1/4 Acre', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'open', 'active', 0, NULL, 10, '2026-06-18 10:35:22', '2026-06-18 10:35:22', '2026-07-06 20:27:58'),
(7, 147, 3, NULL, NULL, 'sale', '4 Bedroom 3 Ensuite Bungalow for Sale in Ngong', '4-bedroom-3-ensuite-bungalow-for-sale-in-ngong', '– It\'s in a gated community of  5 houses\r\n– its just 900m off the tarmac.\r\n– good access road etc\r\n– Spacious lounge with a separate dining area\r\n– Kitchen fitted with ceramic tiles and Mdf cabinets.\r\n– The house is developed on a full 1/8th of an acre\r\n– Have the highest standards of finishing\r\n– All the bedrooms are fitted with wardrobes\r\n– Well landscaped garden and a clean environment\r\n– Developed neighbourhood\r\n– price ksh 9m negotiable \r\n- Cash and mortgage payment acceptable.', 9000000.00, NULL, NULL, 1, NULL, NULL, NULL, 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'open', 'active', 0, NULL, 5, '2026-06-18 11:08:10', '2026-06-18 11:08:10', '2026-07-06 03:07:35'),
(8, 147, 2, NULL, NULL, 'rent', 'Newly Built Apartment for Sale in Kiringiti Kiambu', 'newly-built-apartment-for-sale-in-kiringiti-kiambu', 'It consists of:\r\n8 Units 2 bedrooms @30k=240k \r\n12 units 1 bedrooms @23k=276k\r\n4 units bedsitters @14k.   =56k\r\nTOTAL RENTAL INCOME=572k\r\nParking space available for 10 cars\r\nSELLING PRICE 65m negotiable. Currently fully rented.', NULL, 140000.00, 30000.00, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'open', 'active', 0, NULL, 6, '2026-06-18 11:13:14', '2026-06-18 11:13:14', '2026-07-07 08:43:54'),
(9, 147, 3, NULL, NULL, 'sale', '4 Bedroom 3 Ensuite Bungalow for Sale in Ngong, Kibiko area', '4-bedroom-3-ensuite-bungalow-for-sale-in-ngong-kibiko-area', '4 Bedroom 3 ensuite bungalow for sale in Ngong, kibiko area\r\n– It\'s on own compound \r\n– its just 800m off the tarmac.\r\n– good access road etc\r\n– Spacious lounge with a separate dining area\r\n– Kitchen fitted with ceramic tiles and Mdf cabinets.\r\n– The house is developed on a full 1/8th of an acre\r\n– Have the highest standards of finishing\r\n– All the bedrooms are fitted with wardrobes\r\n– Well landscaped garden and a clean environment\r\n– Developed neighbourhood\r\n– price ksh 8.8m\r\n- Cash and mortgage payment acceptable.', 8800000.00, NULL, NULL, 0, NULL, NULL, '1/8 acre', 4, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'open', 'active', 0, NULL, 12, '2026-06-18 11:17:24', '2026-06-18 11:17:24', '2026-07-06 03:07:35'),
(10, 147, 1, NULL, NULL, 'sale', 'Land for Sale in Rangau (Ongata Rongai) - Near Kwa Chief', 'land-for-sale-in-rangau-ongata-rongai-near-kwa-chief', NULL, 900000.00, NULL, NULL, 1, NULL, NULL, '1/8 Acre', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'open', 'active', 0, NULL, 10, '2026-06-18 11:30:28', '2026-06-18 11:30:28', '2026-07-07 09:59:41'),
(11, 147, 3, NULL, NULL, 'sale', 'Elegant 4-Bedroom All-Ensuite Home for Sale – Rimpa, Ongata Rongai', 'elegant-4-bedroom-all-ensuite-home-for-sale-rimpa-ongata-rongai', 'Looking for a spacious, modern home in a prime location? This beautiful 4-bedroom all-ensuite bungalow in Rimpa, Ongata Rongai offers the perfect blend of comfort, style, and convenience.\r\n\r\n✨ Property Features:\r\n\r\n🛏️ 4 spacious bedrooms – all ensuite\r\n\r\n🏠 Modern, thoughtfully designed bungalow\r\n\r\n🌿 Sitting on a 50x100 ft plot\r\n\r\n🚗 Ample parking space\r\n\r\n🌞 Bright and well-ventilated rooms with large windows\r\n\r\n🍽️ Spacious living and dining area\r\n\r\n📍 Located in the serene and fast-growing neighborhood of Rimpa, Ongata Rongai\r\n\r\n\r\n💰 Price: KSh 9.8 Million (Negotiable)\r\n\r\n📞 Contact us today to schedule a viewing and make this beautiful home yours!\r\n\r\n#OngataRongai #Rimpa #HouseForSale #KenyaHomes #DreamHome #PropertyForSale #RealEstateKenya #AllEnsuite #ModernLiving #HomeInvestment #NairobiHomes #BungalowForSale #HomeBuyers #LuxuryLiving #OwnYourHome', 9800000.00, NULL, NULL, 0, NULL, NULL, NULL, 14, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'open', 'active', 0, NULL, 22, '2026-07-03 15:39:33', '2026-07-03 15:39:24', '2026-07-07 08:45:51'),
(12, 147, 1, NULL, 2, 'sale', 'Prime 1/4 Acre Plot for Sale – Asyana Gardens, Ongata Rongai', 'prime-14-acre-plot-for-sale-asyana-gardens-ongata-rongai', 'Prime 1/4 Acre Plot for Sale – Asyana Gardens, Ongata Rongai\r\n\r\nOwn a valuable quarter-acre property in the fast-growing and highly sought-after Asyana Gardens area, Ongata Rongai.&nbsp;<div><br></div><div>This <b>prime plot</b> is ideal for residential development, apartments, holiday homes, or investment purposes.\r\n\r\nStrategically located in a serene and well-developed neighborhood, the property enjoys close proximity to major roads, schools, shopping centers, recreational facilities, and essential amenities.&nbsp;</div><div><br></div><div>The area is known for its peaceful environment, accessibility, and rapid growth, making it a perfect choice for both homeowners and investors.</div>', 13000000.00, NULL, NULL, 1, NULL, NULL, '1/4 Acre', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://youtube.com/shorts/FyemuNQ5jqE', 'open', 'active', 0, NULL, 4, '2026-07-06 20:47:01', '2026-07-06 20:47:01', '2026-07-07 09:03:29');

-- --------------------------------------------------------

--
-- Table structure for table `su_property_attributes`
--

CREATE TABLE `su_property_attributes` (
  `id` int(11) NOT NULL,
  `property_id` int(11) NOT NULL,
  `attribute_key` varchar(100) NOT NULL COMMENT 'e.g. title_deed, tenure, furnishing',
  `attribute_value` varchar(300) NOT NULL,
  `display_order` tinyint(3) UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `su_property_attributes`
--

INSERT INTO `su_property_attributes` (`id`, `property_id`, `attribute_key`, `attribute_value`, `display_order`) VALUES
(1, 2, 'title_deed', 'Available', 1),
(2, 4, 'community_type', 'Gated Community', 1),
(3, 4, 'plot_size', '1/8 Acre', 2);

-- --------------------------------------------------------

--
-- Table structure for table `su_property_categories`
--

CREATE TABLE `su_property_categories` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `slug` varchar(120) NOT NULL,
  `description` text DEFAULT NULL,
  `icon` varchar(100) DEFAULT NULL,
  `display_order` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `su_property_categories`
--

INSERT INTO `su_property_categories` (`id`, `name`, `slug`, `description`, `icon`, `display_order`, `is_active`, `created_at`) VALUES
(1, 'Land', 'land', 'Plots and parcels of land for sale or development', 'fas fa-map', 1, 1, '2026-06-17 01:47:37'),
(2, 'Apartment', 'apartment', 'Apartments and flats', 'fas fa-building', 2, 1, '2026-06-17 01:47:37'),
(3, 'House', 'house', 'Standalone residential houses', 'fas fa-home', 3, 1, '2026-06-17 01:47:37'),
(4, 'Townhouse', 'townhouse', 'Multi-storey townhouses and maisonettes', 'fas fa-city', 4, 1, '2026-06-17 01:47:37'),
(5, 'Commercial', 'commercial', 'Offices, shops, and commercial spaces', 'fas fa-briefcase', 5, 1, '2026-06-17 01:47:37'),
(6, 'Warehouse', 'warehouse', 'Industrial and warehouse spaces', 'fas fa-warehouse', 6, 1, '2026-06-17 01:47:37'),
(7, 'Project', 'project', 'Off-plan and development projects', 'fas fa-drafting-compass', 7, 1, '2026-06-17 01:47:37');

-- --------------------------------------------------------

--
-- Table structure for table `su_property_features`
--

CREATE TABLE `su_property_features` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `icon` varchar(100) DEFAULT NULL,
  `display_order` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `su_property_features`
--

INSERT INTO `su_property_features` (`id`, `name`, `icon`, `display_order`, `is_active`) VALUES
(1, 'Air Conditioning', 'fas fa-wind', 1, 1),
(2, 'Swimming Pool', 'fas fa-swimming-pool', 2, 1),
(3, 'Parking', 'fas fa-parking', 3, 1),
(4, 'Security / CCTV', 'fas fa-shield-alt', 4, 1),
(5, 'Borehole / Water', 'fas fa-tint', 5, 1),
(6, 'Solar Power', 'fas fa-solar-panel', 6, 1),
(7, 'Generator Backup', 'fas fa-bolt', 7, 1),
(8, 'Gym', 'fas fa-dumbbell', 8, 1),
(9, 'Lift / Elevator', 'fas fa-elevator', 9, 1),
(10, 'Garden', 'fas fa-leaf', 10, 1),
(11, 'Servant Quarter', 'fas fa-door-open', 11, 1),
(12, 'TV Cable / DSTV', 'fas fa-tv', 12, 1),
(13, 'Internet / Fibre', 'fas fa-wifi', 13, 1),
(14, 'Washing Machine', 'fas fa-tshirt', 14, 1),
(15, 'Balcony', 'fas fa-building', 15, 1),
(16, 'Store Room', 'fas fa-box', 16, 1),
(17, 'Gated Community', 'fas fa-lock', 17, 1),
(18, 'Kids Play Area', 'fas fa-child', 18, 1);

-- --------------------------------------------------------

--
-- Table structure for table `su_property_feature_map`
--

CREATE TABLE `su_property_feature_map` (
  `property_id` int(11) NOT NULL,
  `feature_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `su_property_feature_map`
--

INSERT INTO `su_property_feature_map` (`property_id`, `feature_id`) VALUES
(4, 17);

-- --------------------------------------------------------

--
-- Table structure for table `su_property_images`
--

CREATE TABLE `su_property_images` (
  `id` int(11) NOT NULL,
  `property_id` int(11) NOT NULL,
  `filename` varchar(300) NOT NULL,
  `original_filename` varchar(300) DEFAULT NULL,
  `file_path` varchar(500) NOT NULL COMMENT 'Path to original uploaded image',
  `watermarked_path` varchar(500) DEFAULT NULL COMMENT 'Path to watermarked version served publicly',
  `mime_type` varchar(80) DEFAULT NULL,
  `file_size_bytes` int(11) DEFAULT NULL,
  `width` smallint(5) UNSIGNED DEFAULT NULL,
  `height` smallint(5) UNSIGNED DEFAULT NULL,
  `is_cover` tinyint(1) NOT NULL DEFAULT 0,
  `display_order` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `alt_text` varchar(200) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `su_property_images`
--

INSERT INTO `su_property_images` (`id`, `property_id`, `filename`, `original_filename`, `file_path`, `watermarked_path`, `mime_type`, `file_size_bytes`, `width`, `height`, `is_cover`, `display_order`, `alt_text`, `created_at`) VALUES
(2, 1, '1781760897_kY6OTAdr.jpg', '4 Bedroom House for Sale – Rimpa kwa Muthaura 1.jpg', 'uploads/properties/1781760897_kY6OTAdr.jpg', NULL, 'image/jpeg', NULL, NULL, NULL, 0, 2, '4 Bedroom House for Sale – Rimpa kwa Muthaura', '2026-06-18 08:34:57'),
(3, 1, '1781761047_Zi1TC3c0.jpg', '4 Bedroom House for Sale – Rimpa kwa Muthaura 5.jpg', 'uploads/properties/1781761047_Zi1TC3c0.jpg', NULL, 'image/jpeg', NULL, NULL, NULL, 1, 3, '4 Bedroom House for Sale – Rimpa kwa Muthaura', '2026-06-18 08:37:27'),
(4, 1, '1781761047_CCCigrER.jpg', '4 Bedroom House for Sale – Rimpa kwa Muthaura 4.jpg', 'uploads/properties/1781761047_CCCigrER.jpg', NULL, 'image/jpeg', NULL, NULL, NULL, 0, 4, '4 Bedroom House for Sale – Rimpa kwa Muthaura', '2026-06-18 08:37:27'),
(5, 1, '1781761047_kLoLCplS.jpg', '4 Bedroom House for Sale – Rimpa kwa Muthaura 3.jpg', 'uploads/properties/1781761047_kLoLCplS.jpg', NULL, 'image/jpeg', NULL, NULL, NULL, 0, 5, '4 Bedroom House for Sale – Rimpa kwa Muthaura', '2026-06-18 08:37:27'),
(6, 5, '1781767682_8dNwBRIX.jpg', 'Land for Sale in Ongata Rongai Near Kingdom Hall Road 3.jpg', 'uploads/properties/1781767682_8dNwBRIX.jpg', NULL, 'image/jpeg', NULL, NULL, NULL, 1, 1, 'Land for Sale in Ongata Rongai Near Kingdom Hall Road', '2026-06-18 10:28:02'),
(7, 5, '1781767682_HYtofyPw.jpg', 'Land for Sale in Ongata Rongai Near Kingdom Hall Road 2.jpg', 'uploads/properties/1781767682_HYtofyPw.jpg', NULL, 'image/jpeg', NULL, NULL, NULL, 0, 2, 'Land for Sale in Ongata Rongai Near Kingdom Hall Road', '2026-06-18 10:28:02'),
(8, 5, '1781767682_WZQePYty.jpg', 'Land for Sale in Ongata Rongai Near Kingdom Hall Road.jpg', 'uploads/properties/1781767682_WZQePYty.jpg', NULL, 'image/jpeg', NULL, NULL, NULL, 0, 3, 'Land for Sale in Ongata Rongai Near Kingdom Hall Road', '2026-06-18 10:28:02'),
(9, 6, '1781768123_ajN3aWkY.jpg', 'Land for Sale in Ongata Ringai Near SGR behind Ongata Royal Academy.jpg', 'uploads/properties/1781768123_ajN3aWkY.jpg', NULL, 'image/jpeg', NULL, NULL, NULL, 1, 1, 'Land for Sale in Ongata Ringai Near SGR behind Ongata Royal Academy', '2026-06-18 10:35:23'),
(10, 7, '1781770090_j06JI39Y.jpg', '4 Bedroom 3 Ensuite Bungalow for Sale in Ngong 9.jpg', 'uploads/properties/1781770090_j06JI39Y.jpg', NULL, 'image/jpeg', NULL, NULL, NULL, 1, 1, '4 Bedroom 3 Ensuite Bungalow for Sale in Ngong', '2026-06-18 11:08:10'),
(11, 7, '1781770125_fINv3sWs.jpg', '4 Bedroom 3 Ensuite Bungalow for Sale in Ngong 10.jpg', 'uploads/properties/1781770125_fINv3sWs.jpg', NULL, 'image/jpeg', NULL, NULL, NULL, 0, 2, '4 Bedroom 3 Ensuite Bungalow for Sale in Ngong', '2026-06-18 11:08:45'),
(12, 7, '1781770125_W6ywUSxh.jpg', '4 Bedroom 3 Ensuite Bungalow for Sale in Ngong 9.jpg', 'uploads/properties/1781770125_W6ywUSxh.jpg', NULL, 'image/jpeg', NULL, NULL, NULL, 0, 3, '4 Bedroom 3 Ensuite Bungalow for Sale in Ngong', '2026-06-18 11:08:45'),
(13, 7, '1781770125_CWhBFXEw.jpg', '4 Bedroom 3 Ensuite Bungalow for Sale in Ngong 8.jpg', 'uploads/properties/1781770125_CWhBFXEw.jpg', NULL, 'image/jpeg', NULL, NULL, NULL, 0, 4, '4 Bedroom 3 Ensuite Bungalow for Sale in Ngong', '2026-06-18 11:08:45'),
(14, 7, '1781770125_V9OF4KNZ.jpg', '4 Bedroom 3 Ensuite Bungalow for Sale in Ngong 7.jpg', 'uploads/properties/1781770125_V9OF4KNZ.jpg', NULL, 'image/jpeg', NULL, NULL, NULL, 0, 5, '4 Bedroom 3 Ensuite Bungalow for Sale in Ngong', '2026-06-18 11:08:45'),
(15, 7, '1781770125_fU1FgyoO.jpg', '4 Bedroom 3 Ensuite Bungalow for Sale in Ngong 6.jpg', 'uploads/properties/1781770125_fU1FgyoO.jpg', NULL, 'image/jpeg', NULL, NULL, NULL, 0, 6, '4 Bedroom 3 Ensuite Bungalow for Sale in Ngong', '2026-06-18 11:08:45'),
(16, 7, '1781770125_BOvA3tIj.jpg', '4 Bedroom 3 Ensuite Bungalow for Sale in Ngong 5.jpg', 'uploads/properties/1781770125_BOvA3tIj.jpg', NULL, 'image/jpeg', NULL, NULL, NULL, 0, 7, '4 Bedroom 3 Ensuite Bungalow for Sale in Ngong', '2026-06-18 11:08:45'),
(17, 7, '1781770125_4znPYxQU.jpg', '4 Bedroom 3 Ensuite Bungalow for Sale in Ngong 3.jpg', 'uploads/properties/1781770125_4znPYxQU.jpg', NULL, 'image/jpeg', NULL, NULL, NULL, 0, 8, '4 Bedroom 3 Ensuite Bungalow for Sale in Ngong', '2026-06-18 11:08:45'),
(18, 7, '1781770125_3QOYt419.jpg', '4 Bedroom 3 Ensuite Bungalow for Sale in Ngong 2.jpg', 'uploads/properties/1781770125_3QOYt419.jpg', NULL, 'image/jpeg', NULL, NULL, NULL, 0, 9, '4 Bedroom 3 Ensuite Bungalow for Sale in Ngong', '2026-06-18 11:08:45'),
(19, 7, '1781770125_w7ETWXQT.jpg', '4 Bedroom 3 Ensuite Bungalow for Sale in Ngong.jpg', 'uploads/properties/1781770125_w7ETWXQT.jpg', NULL, 'image/jpeg', NULL, NULL, NULL, 0, 10, '4 Bedroom 3 Ensuite Bungalow for Sale in Ngong', '2026-06-18 11:08:45'),
(20, 9, '1781770855_SUeJmiuF.jpg', '4 Bedroom 3 Ensuite Bungalow for Sale in Ngong, Kibiko area 7.jpg', 'uploads/properties/1781770855_SUeJmiuF.jpg', NULL, 'image/jpeg', NULL, NULL, NULL, 1, 1, '4 Bedroom 3 Ensuite Bungalow for Sale in Ngong, Kibiko area', '2026-06-18 11:20:55'),
(21, 9, '1781770855_7r8VLiAm.jpg', '4 Bedroom 3 Ensuite Bungalow for Sale in Ngong, Kibiko area 6.jpg', 'uploads/properties/1781770855_7r8VLiAm.jpg', NULL, 'image/jpeg', NULL, NULL, NULL, 0, 2, '4 Bedroom 3 Ensuite Bungalow for Sale in Ngong, Kibiko area', '2026-06-18 11:20:55'),
(22, 9, '1781770855_m6WznzSI.jpg', '4 Bedroom 3 Ensuite Bungalow for Sale in Ngong, Kibiko area 5.jpg', 'uploads/properties/1781770855_m6WznzSI.jpg', NULL, 'image/jpeg', NULL, NULL, NULL, 0, 3, '4 Bedroom 3 Ensuite Bungalow for Sale in Ngong, Kibiko area', '2026-06-18 11:20:55'),
(23, 9, '1781770855_KYalyHf9.jpg', '4 Bedroom 3 Ensuite Bungalow for Sale in Ngong, Kibiko area 4.jpg', 'uploads/properties/1781770855_KYalyHf9.jpg', NULL, 'image/jpeg', NULL, NULL, NULL, 0, 4, '4 Bedroom 3 Ensuite Bungalow for Sale in Ngong, Kibiko area', '2026-06-18 11:20:55'),
(24, 9, '1781770855_PtOeYUkr.jpg', '4 Bedroom 3 Ensuite Bungalow for Sale in Ngong, Kibiko area 3.jpg', 'uploads/properties/1781770855_PtOeYUkr.jpg', NULL, 'image/jpeg', NULL, NULL, NULL, 0, 5, '4 Bedroom 3 Ensuite Bungalow for Sale in Ngong, Kibiko area', '2026-06-18 11:20:55'),
(25, 9, '1781770855_jHosDFKa.jpg', '4 Bedroom 3 Ensuite Bungalow for Sale in Ngong, Kibiko area 2.jpg', 'uploads/properties/1781770855_jHosDFKa.jpg', NULL, 'image/jpeg', NULL, NULL, NULL, 0, 6, '4 Bedroom 3 Ensuite Bungalow for Sale in Ngong, Kibiko area', '2026-06-18 11:20:55'),
(26, 9, '1781770855_kznJniGu.jpg', '4 Bedroom 3 Ensuite Bungalow for Sale in Ngong, Kibiko area 1.jpg', 'uploads/properties/1781770855_kznJniGu.jpg', NULL, 'image/jpeg', NULL, NULL, NULL, 0, 7, '4 Bedroom 3 Ensuite Bungalow for Sale in Ngong, Kibiko area', '2026-06-18 11:20:55'),
(27, 9, '1781770855_F1afEM7G.jpg', '4 Bedroom 3 Ensuite Bungalow for Sale in Ngong, Kibiko area.jpg', 'uploads/properties/1781770855_F1afEM7G.jpg', NULL, 'image/jpeg', NULL, NULL, NULL, 0, 8, '4 Bedroom 3 Ensuite Bungalow for Sale in Ngong, Kibiko area', '2026-06-18 11:20:55'),
(28, 10, '1781771530_OI0pZK1C.jpg', 'Land for Sale in Rangau Ongata Rongai - Near Kwa Chief 2.jpg', 'uploads/properties/1781771530_OI0pZK1C.jpg', NULL, 'image/jpeg', NULL, NULL, NULL, 1, 1, 'Land for Sale in Rangau (Ongata Rongai) - Near Kwa Chief', '2026-06-18 11:32:10'),
(29, 10, '1781771530_ccIKP1pQ.jpg', 'Land for Sale in Rangau Ongata Rongai - Near Kwa Chief.jpg', 'uploads/properties/1781771530_ccIKP1pQ.jpg', NULL, 'image/jpeg', NULL, NULL, NULL, 0, 2, 'Land for Sale in Rangau (Ongata Rongai) - Near Kwa Chief', '2026-06-18 11:32:10'),
(30, 11, '1783082364_yL6i1n77.jpg', 'eb0387f9-88b5-49de-8f12-3765dd5c7735.jpg', 'uploads/properties/1783082364_yL6i1n77.jpg', NULL, 'image/jpeg', NULL, NULL, NULL, 1, 1, 'Elegant 4-Bedroom All-Ensuite Home for Sale – Rimpa, Ongata Rongai', '2026-07-03 15:39:24'),
(31, 11, '1783083735_bd6SNdlW.jpeg', 'WhatsApp Image 2026-07-03 at 12.51.50.jpeg', 'uploads/properties/1783083735_bd6SNdlW.jpeg', NULL, 'image/jpeg', NULL, NULL, NULL, 0, 2, 'Elegant 4-Bedroom All-Ensuite Home for Sale – Rimpa, Ongata Rongai', '2026-07-03 16:02:15'),
(32, 11, '1783083735_nSNgeeU3.jpeg', 'WhatsApp Image 2026-07-03 at 12.51.51 (1).jpeg', 'uploads/properties/1783083735_nSNgeeU3.jpeg', NULL, 'image/jpeg', NULL, NULL, NULL, 0, 3, 'Elegant 4-Bedroom All-Ensuite Home for Sale – Rimpa, Ongata Rongai', '2026-07-03 16:02:15'),
(33, 11, '1783083735_7j4YCN5b.jpeg', 'WhatsApp Image 2026-07-03 at 12.51.51.jpeg', 'uploads/properties/1783083735_7j4YCN5b.jpeg', NULL, 'image/jpeg', NULL, NULL, NULL, 0, 4, 'Elegant 4-Bedroom All-Ensuite Home for Sale – Rimpa, Ongata Rongai', '2026-07-03 16:02:15'),
(34, 11, '1783083735_8xyRk81v.jpg', 'e6c04b1c-a303-4473-bca4-65606c32580a.jpg', 'uploads/properties/1783083735_8xyRk81v.jpg', NULL, 'image/jpeg', NULL, NULL, NULL, 0, 5, 'Elegant 4-Bedroom All-Ensuite Home for Sale – Rimpa, Ongata Rongai', '2026-07-03 16:02:15'),
(35, 12, '1783360021_R2up9mIp.jpeg', 'WhatsApp Image 2026-07-06 at 10.25.44.jpeg', 'uploads/properties/1783360021_R2up9mIp.jpeg', NULL, 'image/jpeg', NULL, NULL, NULL, 1, 1, 'Prime 1/4 Acre Plot for Sale – Asyana Gardens, Ongata Rongai', '2026-07-06 20:47:01'),
(36, 12, '1783360021_JOuB9dMg.jpg', '3603d11d-3cc5-4028-8ae7-cdb4df990d34.jpg', 'uploads/properties/1783360021_JOuB9dMg.jpg', NULL, 'image/jpeg', NULL, NULL, NULL, 0, 2, 'Prime 1/4 Acre Plot for Sale – Asyana Gardens, Ongata Rongai', '2026-07-06 20:47:01');

-- --------------------------------------------------------

--
-- Table structure for table `su_property_inquiries`
--

CREATE TABLE `su_property_inquiries` (
  `id` int(11) NOT NULL,
  `property_id` int(11) NOT NULL,
  `agent_id` int(11) NOT NULL COMMENT 'The agent who listed the property',
  `sender_name` varchar(150) NOT NULL,
  `sender_email` varchar(200) NOT NULL,
  `sender_phone` varchar(30) DEFAULT NULL,
  `message` text DEFAULT NULL,
  `inquiry_type` enum('general','schedule_visit') NOT NULL DEFAULT 'general',
  `status` enum('new','read','replied','closed') NOT NULL DEFAULT 'new',
  `is_read` tinyint(1) NOT NULL DEFAULT 0,
  `user_id` int(11) DEFAULT NULL COMMENT 'If sender was logged in',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `su_property_inquiries`
--

INSERT INTO `su_property_inquiries` (`id`, `property_id`, `agent_id`, `sender_name`, `sender_email`, `sender_phone`, `message`, `inquiry_type`, `status`, `is_read`, `user_id`, `created_at`) VALUES
(1, 2, 1, 'Godfrey Sifuna', 'sifuna.godfreyw@gmail.com', '0706006230', 'hi', 'general', 'read', 1, NULL, '2026-06-17 07:03:12'),
(2, 2, 1, 'Godfrey Sifuna', 'sifuna.godfreyw@gmail.com', '0706006230', 'I want a visit.', 'schedule_visit', 'new', 0, NULL, '2026-06-17 07:04:04');

-- --------------------------------------------------------

--
-- Table structure for table `su_property_labels`
--

CREATE TABLE `su_property_labels` (
  `id` int(11) NOT NULL,
  `name` varchar(60) NOT NULL,
  `color_hex` varchar(7) NOT NULL DEFAULT '#000000',
  `text_color_hex` varchar(7) NOT NULL DEFAULT '#ffffff',
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `su_property_labels`
--

INSERT INTO `su_property_labels` (`id`, `name`, `color_hex`, `text_color_hex`, `is_active`, `created_at`) VALUES
(1, 'Featured', '#f59e0b', '#ffffff', 1, '2026-06-17 01:47:37'),
(2, 'Hot Offer', '#ef4444', '#ffffff', 1, '2026-06-17 01:47:37'),
(3, 'New Listing', '#10b981', '#ffffff', 1, '2026-06-17 01:47:37'),
(4, 'Price Reduced', '#8b5cf6', '#ffffff', 1, '2026-06-17 01:47:37'),
(5, 'Just Sold', '#6b7280', '#ffffff', 1, '2026-06-17 01:47:37');

-- --------------------------------------------------------

--
-- Table structure for table `su_property_locations`
--

CREATE TABLE `su_property_locations` (
  `id` int(11) NOT NULL,
  `property_id` int(11) NOT NULL,
  `county_id` int(11) NOT NULL,
  `town_id` int(11) DEFAULT NULL,
  `area_id` int(11) DEFAULT NULL,
  `address_line` varchar(300) DEFAULT NULL COMMENT 'Street address or estate name',
  `latitude` decimal(10,7) DEFAULT NULL,
  `longitude` decimal(10,7) DEFAULT NULL,
  `map_zoom` tinyint(3) UNSIGNED DEFAULT 15,
  `hide_exact_location` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `su_property_locations`
--

INSERT INTO `su_property_locations` (`id`, `property_id`, `county_id`, `town_id`, `area_id`, `address_line`, `latitude`, `longitude`, `map_zoom`, `hide_exact_location`) VALUES
(1, 1, 34, 13, NULL, 'Rimpa kwa Muthaura, Ngong', NULL, NULL, 15, 0),
(2, 2, 34, 12, NULL, 'Behind Former Barclays Bank, Ongata Rongai', NULL, NULL, 15, 0),
(4, 4, 34, 13, NULL, 'Ngong, Kajiado', NULL, NULL, 15, 0),
(5, 5, 34, 12, NULL, NULL, NULL, NULL, 15, 0),
(6, 6, 34, 12, NULL, NULL, NULL, NULL, 15, 0),
(7, 7, 34, 13, NULL, 'Oloika, Ngong', NULL, NULL, 15, 0),
(8, 8, 34, NULL, NULL, NULL, NULL, NULL, 15, 0),
(9, 9, 34, 13, NULL, NULL, NULL, NULL, 15, 0),
(10, 10, 34, NULL, NULL, NULL, NULL, NULL, 15, 0),
(11, 11, 34, NULL, NULL, NULL, NULL, NULL, 15, 0),
(12, 12, 34, NULL, NULL, NULL, NULL, NULL, 15, 1);

-- --------------------------------------------------------

--
-- Table structure for table `su_property_subcategories`
--

CREATE TABLE `su_property_subcategories` (
  `id` int(11) NOT NULL,
  `category_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `slug` varchar(120) NOT NULL,
  `display_order` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `su_property_subcategories`
--

INSERT INTO `su_property_subcategories` (`id`, `category_id`, `name`, `slug`, `display_order`, `is_active`) VALUES
(1, 1, 'Residential Plot', 'residential-plot', 1, 1),
(2, 1, 'Agricultural Land', 'agricultural-land', 2, 1),
(3, 1, 'Commercial Plot', 'commercial-plot', 3, 1),
(4, 2, 'Studio Apartment', 'studio-apartment', 1, 1),
(5, 2, '1 Bedroom Apartment', '1-bedroom-apartment', 2, 1),
(6, 2, '2 Bedroom Apartment', '2-bedroom-apartment', 3, 1),
(7, 2, '3 Bedroom Apartment', '3-bedroom-apartment', 4, 1),
(8, 3, 'Bungalow', 'bungalow', 1, 1),
(9, 3, 'Maisonette', 'maisonette', 2, 1),
(10, 3, 'Villa', 'villa', 3, 1),
(11, 4, '2 Bedroom Townhouse', '2-bedroom-townhouse', 1, 1),
(12, 4, '3 Bedroom Townhouse', '3-bedroom-townhouse', 2, 1),
(13, 5, 'Office Space', 'office-space', 1, 1),
(14, 5, 'Retail Shop', 'retail-shop', 2, 1),
(15, 5, 'Restaurant Space', 'restaurant-space', 3, 1),
(16, 6, 'Mini Warehouse', 'mini-warehouse', 1, 1),
(17, 6, 'Full Warehouse', 'full-warehouse', 2, 1),
(18, 7, 'Off-plan Apartment', 'off-plan-apartment', 1, 1),
(19, 7, 'Off-plan House', 'off-plan-house', 2, 1);

-- --------------------------------------------------------

--
-- Table structure for table `su_roles`
--

CREATE TABLE `su_roles` (
  `id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `slug` varchar(50) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `su_roles`
--

INSERT INTO `su_roles` (`id`, `name`, `slug`, `description`, `created_at`, `updated_at`) VALUES
(1, 'Super Administrator', 'super_admin', 'System-level administrator with full access', '2025-07-08 07:58:29', '2025-07-08 07:58:29'),
(2, 'Administrator', 'admin', 'Platform admin responsible for managing listings and settings', '2025-07-08 07:58:29', '2025-07-08 07:58:29'),
(3, 'Agent', 'agent', 'Licensed property agent who can list and manage properties', '2025-07-08 07:58:29', '2025-07-08 07:58:29');

-- --------------------------------------------------------

--
-- Table structure for table `su_role_permissions`
--

CREATE TABLE `su_role_permissions` (
  `role_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `su_role_permissions`
--

INSERT INTO `su_role_permissions` (`role_id`, `permission_id`) VALUES
(1, 1),
(1, 2),
(1, 3),
(1, 4),
(1, 5),
(1, 6),
(1, 7),
(1, 8),
(1, 9),
(1, 10),
(1, 11),
(1, 12),
(1, 13),
(1, 14),
(1, 15),
(1, 16),
(1, 17),
(1, 18),
(1, 19),
(1, 20),
(1, 21),
(1, 22),
(1, 23),
(1, 24),
(1, 25),
(1, 26),
(1, 27),
(1, 28),
(1, 29),
(1, 30),
(2, 3),
(2, 5),
(2, 7),
(2, 8),
(2, 9),
(2, 10),
(2, 11),
(2, 12),
(2, 13),
(2, 14),
(2, 15),
(2, 16),
(2, 17),
(2, 19),
(2, 20),
(2, 21),
(2, 22),
(2, 23),
(2, 25),
(2, 27),
(2, 28),
(2, 29),
(2, 30),
(3, 7),
(3, 8),
(3, 9),
(3, 12),
(3, 13),
(3, 14),
(3, 15);

-- --------------------------------------------------------

--
-- Table structure for table `su_sessions`
--

CREATE TABLE `su_sessions` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `login_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `logout_at` timestamp NULL DEFAULT NULL,
  `status` enum('active','expired','terminated') DEFAULT 'active'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `su_settings`
--

CREATE TABLE `su_settings` (
  `id` int(11) NOT NULL,
  `setting_key` varchar(100) NOT NULL,
  `setting_value` text NOT NULL,
  `description` text DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `su_settings`
--

INSERT INTO `su_settings` (`id`, `setting_key`, `setting_value`, `description`, `updated_at`) VALUES
(1, 'site_name', 'Linsi Properties', 'Website name shown in the header and browser title', '2026-06-18 06:16:00'),
(2, 'contact_email', 'info@linsiproperties.co.ke', 'Public support email shown in the header, footer and contact page', '2026-06-18 06:16:18'),
(3, 'contact_phone', '+254 716 062325', 'Public phone number shown in the header, footer and contact page', '2026-06-18 06:16:01'),
(4, 'contact_whatsapp', '254716062325', 'WhatsApp number in international format without plus', '2026-06-18 06:16:01'),
(5, 'contact_address', 'Tyme Arcade, Magadi Road, Ongata Rongai', 'Physical location or address shown in the footer and contact page', '2026-06-18 06:16:01'),
(6, 'social_facebook', 'https://facebook.com/', 'Facebook page URL (leave blank to hide)', '2026-06-17 01:47:37'),
(7, 'social_instagram', 'https://instagram.com/', 'Instagram profile URL (leave blank to hide)', '2026-06-17 01:47:37'),
(8, 'social_twitter', 'https://twitter.com/', 'X (Twitter) profile URL (leave blank to hide)', '2026-06-17 01:47:37'),
(9, 'social_tiktok', '', 'TikTok profile URL (leave blank to hide)', '2026-06-17 01:47:37'),
(10, 'social_youtube', '', 'YouTube channel URL (leave blank to hide)', '2026-06-17 01:47:37'),
(11, 'social_linkedin', '', 'LinkedIn page URL (leave blank to hide)', '2026-06-17 01:47:37'),
(12, 'mortgage_default_rate', '13.00', 'Default interest rate (%) for mortgage calculator', '2026-06-17 01:47:37'),
(13, 'mortgage_default_term', '20', 'Default loan term in years for mortgage calculator', '2026-06-17 01:47:37'),
(14, 'mortgage_default_down_payment', '20.00', 'Default down payment percentage for mortgage calculator', '2026-06-17 01:47:37'),
(15, 'currency_symbol', 'KES', 'Currency symbol used across the website', '2026-06-17 01:47:37'),
(16, 'login_2fa_method', 'none', 'Admin login 2FA method: none, email, or sms', '2026-06-17 01:47:37'),
(17, 'visitors_log_last_viewed_at', '', 'Last time admin viewed visitor logs', '2026-06-17 01:47:37');

-- --------------------------------------------------------

--
-- Table structure for table `su_sms_settings`
--

CREATE TABLE `su_sms_settings` (
  `id` int(11) NOT NULL,
  `provider` varchar(50) NOT NULL DEFAULT 'africastalking',
  `username` varchar(100) DEFAULT NULL,
  `api_key` varchar(255) DEFAULT NULL,
  `sender_id` varchar(20) DEFAULT NULL,
  `environment` enum('sandbox','production') NOT NULL DEFAULT 'sandbox',
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `su_sms_settings`
--

INSERT INTO `su_sms_settings` (`id`, `provider`, `username`, `api_key`, `sender_id`, `environment`, `is_active`, `updated_at`) VALUES
(1, 'africastalking', 'REPLACE_ME', 'REPLACE_ME', 'REPLACE_ME', 'sandbox', 1, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `su_system_logs`
--

CREATE TABLE `su_system_logs` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `description` text NOT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `is_read` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `su_towns`
--

CREATE TABLE `su_towns` (
  `id` int(11) NOT NULL,
  `county_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `slug` varchar(120) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `su_towns`
--

INSERT INTO `su_towns` (`id`, `county_id`, `name`, `slug`, `is_active`) VALUES
(1, 47, 'Westlands', 'westlands', 1),
(2, 47, 'Karen', 'karen', 1),
(3, 47, 'Kilimani', 'kilimani', 1),
(4, 47, 'Langata', 'langata', 1),
(5, 47, 'Eastleigh', 'eastleigh', 1),
(6, 47, 'South B / South C', 'south-b-south-c', 1),
(7, 47, 'Ruaraka', 'ruaraka', 1),
(8, 47, 'Kasarani', 'kasarani', 1),
(9, 47, 'Embakasi', 'embakasi', 1),
(10, 47, 'Makadara', 'makadara', 1),
(11, 47, 'CBD', 'cbd', 1),
(12, 34, 'Ongata Rongai', 'ongata-rongai', 1),
(13, 34, 'Ngong', 'ngong', 1),
(14, 34, 'Kiserian', 'kiserian', 1),
(15, 34, 'Kitengela', 'kitengela', 1),
(16, 22, 'Thika', 'thika', 1),
(17, 22, 'Ruiru', 'ruiru', 1),
(18, 22, 'Kiambu Town', 'kiambu-town', 1),
(19, 22, 'Limuru', 'limuru', 1),
(20, 22, 'Githunguri', 'githunguri', 1),
(21, 32, 'Nakuru Town', 'nakuru-town', 1),
(22, 32, 'Naivasha', 'naivasha', 1),
(23, 32, 'Gilgil', 'gilgil', 1),
(24, 1, 'Mombasa Island', 'mombasa-island', 1),
(25, 1, 'Nyali', 'nyali', 1),
(26, 1, 'Bamburi', 'bamburi', 1),
(27, 1, 'Likoni', 'likoni', 1),
(28, 1, 'Diani', 'diani', 1),
(29, 42, 'Kisumu CBD', 'kisumu-cbd', 1),
(30, 42, 'Milimani', 'milimani', 1),
(31, 42, 'Mamboleo', 'mamboleo', 1);

-- --------------------------------------------------------

--
-- Table structure for table `su_two_factor_authentications`
--

CREATE TABLE `su_two_factor_authentications` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `method` enum('email','sms','app') DEFAULT 'email',
  `secret_key` varchar(255) DEFAULT NULL,
  `is_enabled` tinyint(1) DEFAULT 0,
  `verified_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `su_users`
--

CREATE TABLE `su_users` (
  `id` int(11) NOT NULL,
  `first_name` varchar(100) NOT NULL,
  `last_name` varchar(100) DEFAULT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `status` enum('active','suspended','pending') DEFAULT 'active',
  `last_login_at` timestamp NULL DEFAULT NULL,
  `last_activity_at` timestamp NULL DEFAULT NULL,
  `login_ip` varchar(45) DEFAULT NULL,
  `device_name` varchar(100) DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` timestamp NULL DEFAULT NULL,
  `password_reset_code` varchar(6) DEFAULT NULL,
  `password_reset_expires_at` datetime DEFAULT NULL,
  `twofa_code` varchar(6) DEFAULT NULL,
  `twofa_expires_at` datetime DEFAULT NULL,
  `app_login_code` varchar(100) DEFAULT NULL,
  `app_login_expires_at` datetime DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `su_users`
--

INSERT INTO `su_users` (`id`, `first_name`, `last_name`, `email`, `phone`, `password`, `email_verified_at`, `status`, `last_login_at`, `last_activity_at`, `login_ip`, `device_name`, `remember_token`, `created_at`, `updated_at`, `deleted_at`, `password_reset_code`, `password_reset_expires_at`, `twofa_code`, `twofa_expires_at`, `app_login_code`, `app_login_expires_at`, `is_active`) VALUES
(1, 'Sifuna', 'Godfrey', 'sifuna.godfreyw@gmail.com', '0792829872', '$2y$12$dCVzgf74fK.EFnrVGX8ALOQBZ89MsYiBjST/045C9jkB.inbzrEZO', '2025-07-08 08:02:18', 'active', NULL, NULL, NULL, NULL, 'h5Be3E4lOPpp0iB9y5PYAAuvu1CMydHoP3WTbeTC9zmPk6tq2L3v0UosxE8F', '2025-07-08 08:02:18', '2026-06-17 10:00:39', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1),
(144, 'Dana', 'Katisya', 'danakatisya@gmail.com', '0758926969', '$2y$12$lzaS6i4HXNRxwtOQZaanQ.KAm8gUYvktocy7LvnlIUyv9yHGp56qK', NULL, 'active', NULL, NULL, NULL, NULL, '8zfZ2hoRn0wf059ysks6DPXaNIiQpk6wGeaJIiaJjRFDyOr8E1Dei3ALGpnw', '2026-05-19 12:45:16', '2026-05-19 10:56:10', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1),
(146, 'Mohamed', 'Gange', 'hopesifuna@gmail.com', '+254111675793', '$2y$12$856TmLp2uSY.Ut90BhJHrOZXT.FINO2nZYEyb2Ny3YEYn6PByaeO.', NULL, 'active', NULL, NULL, NULL, NULL, NULL, '2026-06-13 07:28:20', '2026-06-13 07:28:20', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1),
(147, 'Linsi', 'Properties', 'linsiproperties@gmail.com', NULL, '$2y$12$w5vOK9kyLmnH.ZnTPwQVTOnKbC2qRgxpSMvddj3nn4ICFKpnu668G', '2026-06-17 09:59:10', 'active', NULL, NULL, NULL, NULL, NULL, '2026-06-17 09:59:10', '2026-06-17 09:59:10', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1);

-- --------------------------------------------------------

--
-- Table structure for table `su_user_logs`
--

CREATE TABLE `su_user_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `type` varchar(255) NOT NULL,
  `title` varchar(255) NOT NULL,
  `message` text DEFAULT NULL,
  `meta` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`meta`)),
  `ip_address` varchar(255) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `status` enum('success','failed','pending') NOT NULL DEFAULT 'success',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `su_user_roles`
--

CREATE TABLE `su_user_roles` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `role_id` int(11) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `su_user_roles`
--

INSERT INTO `su_user_roles` (`id`, `user_id`, `role_id`, `created_at`) VALUES
(1, 1, 1, '2026-06-12 05:20:27'),
(2, 144, 1, '2026-06-12 05:20:27'),
(3, 146, 3, '2026-06-13 07:28:20'),
(4, 147, 1, '2026-06-17 11:59:10');

-- --------------------------------------------------------

--
-- Table structure for table `su_visitors_logs`
--

CREATE TABLE `su_visitors_logs` (
  `id` int(11) NOT NULL,
  `ip_address` varchar(45) NOT NULL,
  `user_agent` text DEFAULT NULL,
  `visited_url` text NOT NULL,
  `referrer_url` text DEFAULT NULL,
  `session_id` varchar(128) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `visit_time` timestamp NOT NULL DEFAULT current_timestamp(),
  `country` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `su_visitors_logs`
--

INSERT INTO `su_visitors_logs` (`id`, `ip_address`, `user_agent`, `visited_url`, `referrer_url`, `session_id`, `user_id`, `visit_time`, `country`) VALUES
(1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties', NULL, 'tNMlGnPyl0uoMPQFa97kEIhurrOvkl7aRQGbfxjj', NULL, '2026-06-17 06:57:59', NULL),
(2, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties/search?q=rimpa', 'http://localhost/linsi-properties/', 'tNMlGnPyl0uoMPQFa97kEIhurrOvkl7aRQGbfxjj', NULL, '2026-06-17 06:59:35', NULL),
(3, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties', NULL, 'tNMlGnPyl0uoMPQFa97kEIhurrOvkl7aRQGbfxjj', NULL, '2026-06-17 07:01:03', NULL),
(4, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties/for-sale', 'http://localhost/linsi-properties/', 'tNMlGnPyl0uoMPQFa97kEIhurrOvkl7aRQGbfxjj', NULL, '2026-06-17 07:01:34', NULL),
(5, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties/properties/land-for-sale-ongata-rongai-behind-former-barclays-bank', 'http://localhost/linsi-properties/for-sale', 'tNMlGnPyl0uoMPQFa97kEIhurrOvkl7aRQGbfxjj', NULL, '2026-06-17 07:02:10', NULL),
(6, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties/properties/land-for-sale-ongata-rongai-behind-former-barclays-bank', 'http://localhost/linsi-properties/properties/land-for-sale-ongata-rongai-behind-former-barclays-bank', 'tNMlGnPyl0uoMPQFa97kEIhurrOvkl7aRQGbfxjj', NULL, '2026-06-17 07:03:14', NULL),
(7, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties/properties/land-for-sale-ongata-rongai-behind-former-barclays-bank', 'http://localhost/linsi-properties/properties/land-for-sale-ongata-rongai-behind-former-barclays-bank', 'tNMlGnPyl0uoMPQFa97kEIhurrOvkl7aRQGbfxjj', NULL, '2026-06-17 07:04:08', NULL),
(8, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties/properties/land-for-sale-ongata-rongai-behind-former-barclays-bank', 'http://localhost/linsi-properties/properties/land-for-sale-ongata-rongai-behind-former-barclays-bank', 'tNMlGnPyl0uoMPQFa97kEIhurrOvkl7aRQGbfxjj', NULL, '2026-06-17 07:05:10', NULL),
(9, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties', 'http://localhost/linsi-properties/properties/land-for-sale-ongata-rongai-behind-former-barclays-bank', 'tNMlGnPyl0uoMPQFa97kEIhurrOvkl7aRQGbfxjj', NULL, '2026-06-17 07:05:14', NULL),
(10, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties/for-sale', 'http://localhost/linsi-properties/', 'tNMlGnPyl0uoMPQFa97kEIhurrOvkl7aRQGbfxjj', NULL, '2026-06-17 07:06:04', NULL),
(11, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties/properties/land-for-sale-ongata-rongai-behind-former-barclays-bank', 'http://localhost/linsi-properties/for-sale', 'tNMlGnPyl0uoMPQFa97kEIhurrOvkl7aRQGbfxjj', NULL, '2026-06-17 07:06:11', NULL),
(12, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties', 'http://localhost/linsi-properties/properties/land-for-sale-ongata-rongai-behind-former-barclays-bank', 'tNMlGnPyl0uoMPQFa97kEIhurrOvkl7aRQGbfxjj', NULL, '2026-06-17 07:07:01', NULL),
(13, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties/locations', 'http://localhost/linsi-properties/', 'tNMlGnPyl0uoMPQFa97kEIhurrOvkl7aRQGbfxjj', NULL, '2026-06-17 07:07:27', NULL),
(14, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties/locations/ngong', 'http://localhost/linsi-properties/locations', 'tNMlGnPyl0uoMPQFa97kEIhurrOvkl7aRQGbfxjj', NULL, '2026-06-17 07:07:34', NULL),
(15, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties/locations/ongata-rongai', 'http://localhost/linsi-properties/locations', 'tNMlGnPyl0uoMPQFa97kEIhurrOvkl7aRQGbfxjj', NULL, '2026-06-17 07:07:38', NULL),
(16, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties/locations', 'http://localhost/linsi-properties/', 'tNMlGnPyl0uoMPQFa97kEIhurrOvkl7aRQGbfxjj', NULL, '2026-06-17 07:08:51', NULL),
(17, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties/locations', 'http://localhost/linsi-properties/', 'tNMlGnPyl0uoMPQFa97kEIhurrOvkl7aRQGbfxjj', NULL, '2026-06-17 07:08:54', NULL),
(18, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties/locations/ongata-rongai', 'http://localhost/linsi-properties/locations', 'tNMlGnPyl0uoMPQFa97kEIhurrOvkl7aRQGbfxjj', NULL, '2026-06-17 07:09:09', NULL),
(19, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties/properties/4-bedroom-bungalow-for-sale-ngong-gated-community', 'http://localhost/linsi-properties/locations/ongata-rongai', 'tNMlGnPyl0uoMPQFa97kEIhurrOvkl7aRQGbfxjj', NULL, '2026-06-17 07:09:41', NULL),
(20, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties/locations', 'http://localhost/linsi-properties/properties/4-bedroom-bungalow-for-sale-ngong-gated-community', 'tNMlGnPyl0uoMPQFa97kEIhurrOvkl7aRQGbfxjj', NULL, '2026-06-17 07:10:47', NULL),
(21, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties/search', 'http://localhost/linsi-properties/locations', 'tNMlGnPyl0uoMPQFa97kEIhurrOvkl7aRQGbfxjj', NULL, '2026-06-17 07:10:49', NULL),
(22, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties/properties', 'http://localhost/linsi-properties/search', 'tNMlGnPyl0uoMPQFa97kEIhurrOvkl7aRQGbfxjj', NULL, '2026-06-17 07:10:51', NULL),
(23, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties', 'http://localhost/linsi-properties/properties', 'tNMlGnPyl0uoMPQFa97kEIhurrOvkl7aRQGbfxjj', NULL, '2026-06-17 07:10:53', NULL),
(24, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties/about', 'http://localhost/linsi-properties/', 'tNMlGnPyl0uoMPQFa97kEIhurrOvkl7aRQGbfxjj', NULL, '2026-06-17 07:11:34', NULL),
(25, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties/mortgage-calculator', 'http://localhost/linsi-properties/about', 'tNMlGnPyl0uoMPQFa97kEIhurrOvkl7aRQGbfxjj', NULL, '2026-06-17 07:13:58', NULL),
(26, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties', 'http://localhost/linsi-properties/mortgage-calculator', 'tNMlGnPyl0uoMPQFa97kEIhurrOvkl7aRQGbfxjj', NULL, '2026-06-17 07:15:28', NULL),
(27, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties', 'http://localhost/linsi-properties/', 'tNMlGnPyl0uoMPQFa97kEIhurrOvkl7aRQGbfxjj', NULL, '2026-06-17 07:15:30', NULL),
(28, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties/for-sale', 'http://localhost/linsi-properties/', 'tNMlGnPyl0uoMPQFa97kEIhurrOvkl7aRQGbfxjj', NULL, '2026-06-17 07:16:41', NULL),
(29, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties/for-rent', 'http://localhost/linsi-properties/for-sale', 'tNMlGnPyl0uoMPQFa97kEIhurrOvkl7aRQGbfxjj', NULL, '2026-06-17 07:16:47', NULL),
(30, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties/properties?town=mamboleo', 'http://localhost/linsi-properties/for-rent', 'tNMlGnPyl0uoMPQFa97kEIhurrOvkl7aRQGbfxjj', NULL, '2026-06-17 07:16:57', NULL),
(31, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties/properties?category=apartment&town=mamboleo', 'http://localhost/linsi-properties/properties?town=mamboleo', 'tNMlGnPyl0uoMPQFa97kEIhurrOvkl7aRQGbfxjj', NULL, '2026-06-17 07:17:01', NULL),
(32, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties/properties?category=apartment&q=bung&sort=latest&town=mamboleo', 'http://localhost/linsi-properties/properties?town=mamboleo&category=apartment', 'tNMlGnPyl0uoMPQFa97kEIhurrOvkl7aRQGbfxjj', NULL, '2026-06-17 07:17:13', NULL),
(33, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties', 'http://localhost/linsi-properties/properties?town=mamboleo&category=apartment&q=bung&sort=latest', 'tNMlGnPyl0uoMPQFa97kEIhurrOvkl7aRQGbfxjj', NULL, '2026-06-17 07:17:31', NULL),
(34, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties/properties?category=&town=ongata-rongai&type=', 'http://localhost/linsi-properties/', 'tNMlGnPyl0uoMPQFa97kEIhurrOvkl7aRQGbfxjj', NULL, '2026-06-17 07:17:42', NULL),
(35, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties/properties/land-for-sale-ongata-rongai-behind-former-barclays-bank', 'http://localhost/linsi-properties/properties?type=&category=&town=ongata-rongai', 'tNMlGnPyl0uoMPQFa97kEIhurrOvkl7aRQGbfxjj', NULL, '2026-06-17 07:18:00', NULL),
(36, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties', 'http://localhost/linsi-properties/properties/land-for-sale-ongata-rongai-behind-former-barclays-bank', 'tNMlGnPyl0uoMPQFa97kEIhurrOvkl7aRQGbfxjj', NULL, '2026-06-17 07:18:05', NULL),
(37, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties/about', 'http://localhost/linsi-properties/', 'tNMlGnPyl0uoMPQFa97kEIhurrOvkl7aRQGbfxjj', NULL, '2026-06-17 07:22:57', NULL),
(38, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties/contact', 'http://localhost/linsi-properties/about', 'tNMlGnPyl0uoMPQFa97kEIhurrOvkl7aRQGbfxjj', NULL, '2026-06-17 07:22:59', NULL),
(39, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties/mortgage-calculator', 'http://localhost/linsi-properties/contact', 'tNMlGnPyl0uoMPQFa97kEIhurrOvkl7aRQGbfxjj', NULL, '2026-06-17 07:23:01', NULL),
(40, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties', 'http://localhost/linsi-properties/mortgage-calculator', 'tNMlGnPyl0uoMPQFa97kEIhurrOvkl7aRQGbfxjj', NULL, '2026-06-17 07:24:51', NULL),
(41, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties/properties/land-for-sale-ongata-rongai-behind-former-barclays-bank', 'http://localhost/linsi-properties/', 'tNMlGnPyl0uoMPQFa97kEIhurrOvkl7aRQGbfxjj', NULL, '2026-06-17 07:26:47', NULL),
(42, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties/for-sale', 'http://localhost/linsi-properties/properties/land-for-sale-ongata-rongai-behind-former-barclays-bank', 'tNMlGnPyl0uoMPQFa97kEIhurrOvkl7aRQGbfxjj', NULL, '2026-06-17 07:28:08', NULL),
(43, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties/properties?category=land', 'http://localhost/linsi-properties/for-sale', 'tNMlGnPyl0uoMPQFa97kEIhurrOvkl7aRQGbfxjj', NULL, '2026-06-17 07:28:21', NULL),
(44, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties/properties?category=house', 'http://localhost/linsi-properties/properties?category=land', 'tNMlGnPyl0uoMPQFa97kEIhurrOvkl7aRQGbfxjj', NULL, '2026-06-17 07:28:25', NULL),
(45, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties/properties?category=commercial', 'http://localhost/linsi-properties/properties?category=house', 'tNMlGnPyl0uoMPQFa97kEIhurrOvkl7aRQGbfxjj', NULL, '2026-06-17 07:28:28', NULL),
(46, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties/properties?category=land', 'http://localhost/linsi-properties/properties?category=commercial', 'tNMlGnPyl0uoMPQFa97kEIhurrOvkl7aRQGbfxjj', NULL, '2026-06-17 07:28:31', NULL),
(47, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties/properties/land-for-sale-ongata-rongai-behind-former-barclays-bank', 'http://localhost/linsi-properties/properties?category=land', 'tNMlGnPyl0uoMPQFa97kEIhurrOvkl7aRQGbfxjj', NULL, '2026-06-17 07:41:51', NULL),
(48, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties', 'http://localhost/linsi-properties/', 'erpVBIvLmOpqzOel9D0157a6IPKju6xpatqhNKDO', NULL, '2026-06-17 11:13:23', NULL),
(49, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties', 'http://localhost/linsi-properties/', 'erpVBIvLmOpqzOel9D0157a6IPKju6xpatqhNKDO', NULL, '2026-06-17 11:13:35', NULL),
(50, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties/locations', 'http://localhost/linsi-properties/', 'erpVBIvLmOpqzOel9D0157a6IPKju6xpatqhNKDO', NULL, '2026-06-17 11:13:37', NULL),
(51, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties', 'http://localhost/linsi-properties/locations', 'erpVBIvLmOpqzOel9D0157a6IPKju6xpatqhNKDO', NULL, '2026-06-17 11:14:43', NULL),
(52, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties/for-sale', 'http://localhost/linsi-properties/', 'erpVBIvLmOpqzOel9D0157a6IPKju6xpatqhNKDO', NULL, '2026-06-17 11:14:45', NULL),
(53, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties/for-rent', 'http://localhost/linsi-properties/for-sale', 'erpVBIvLmOpqzOel9D0157a6IPKju6xpatqhNKDO', NULL, '2026-06-17 11:14:47', NULL),
(54, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties/agents', 'http://localhost/linsi-properties/for-rent', 'erpVBIvLmOpqzOel9D0157a6IPKju6xpatqhNKDO', NULL, '2026-06-17 11:14:49', NULL),
(55, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties', 'http://localhost/linsi-properties/agents', 'erpVBIvLmOpqzOel9D0157a6IPKju6xpatqhNKDO', NULL, '2026-06-17 11:14:53', NULL),
(56, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties', 'http://localhost/linsi-properties/', 'erpVBIvLmOpqzOel9D0157a6IPKju6xpatqhNKDO', NULL, '2026-06-17 11:16:31', NULL),
(57, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties', 'http://localhost/linsi-properties/', 'erpVBIvLmOpqzOel9D0157a6IPKju6xpatqhNKDO', NULL, '2026-06-17 11:20:13', NULL),
(58, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties', NULL, 'A8aEQqQbteAD46RXaMFcZmGYdpy17G0Sr5tbLn0e', 1, '2026-06-17 11:30:14', NULL),
(59, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties', 'http://localhost/linsi-properties/', 'A8aEQqQbteAD46RXaMFcZmGYdpy17G0Sr5tbLn0e', 1, '2026-06-17 11:32:12', NULL),
(60, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties/agents', 'http://localhost/linsi-properties/', 'A8aEQqQbteAD46RXaMFcZmGYdpy17G0Sr5tbLn0e', 1, '2026-06-17 11:32:25', NULL),
(61, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties/locations', 'http://localhost/linsi-properties/agents', 'A8aEQqQbteAD46RXaMFcZmGYdpy17G0Sr5tbLn0e', 1, '2026-06-17 11:32:30', NULL),
(62, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties/for-rent', 'http://localhost/linsi-properties/locations', 'A8aEQqQbteAD46RXaMFcZmGYdpy17G0Sr5tbLn0e', 1, '2026-06-17 11:32:32', NULL),
(63, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties/for-sale', 'http://localhost/linsi-properties/for-rent', 'A8aEQqQbteAD46RXaMFcZmGYdpy17G0Sr5tbLn0e', 1, '2026-06-17 11:32:33', NULL),
(64, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties/agents', 'http://localhost/linsi-properties/for-sale', 'A8aEQqQbteAD46RXaMFcZmGYdpy17G0Sr5tbLn0e', 1, '2026-06-17 11:32:35', NULL),
(65, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties', 'http://localhost/linsi-properties/agents', 'A8aEQqQbteAD46RXaMFcZmGYdpy17G0Sr5tbLn0e', 1, '2026-06-17 11:32:39', NULL),
(66, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties/for-sale', 'http://localhost/linsi-properties/', 'A8aEQqQbteAD46RXaMFcZmGYdpy17G0Sr5tbLn0e', 1, '2026-06-17 11:33:20', NULL),
(67, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties/properties/4-bedroom-house-for-sale-rimpa-kwa-muthaura', 'http://localhost/linsi-properties/for-sale', 'A8aEQqQbteAD46RXaMFcZmGYdpy17G0Sr5tbLn0e', 1, '2026-06-17 11:33:23', NULL),
(68, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties', 'http://localhost/linsi-properties/properties/4-bedroom-house-for-sale-rimpa-kwa-muthaura', 'A8aEQqQbteAD46RXaMFcZmGYdpy17G0Sr5tbLn0e', 1, '2026-06-17 11:33:33', NULL),
(69, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'http://localhost/linsi-properties', 'http://localhost/linsi-properties/', 'A8aEQqQbteAD46RXaMFcZmGYdpy17G0Sr5tbLn0e', 1, '2026-06-17 11:34:42', NULL),
(70, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke', NULL, 'kjTlzR8f9b3oo1k8bB8Z4DoYU7PTaZc8JjnPJvSm', NULL, '2026-06-17 12:38:53', NULL),
(71, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke', NULL, 'kjTlzR8f9b3oo1k8bB8Z4DoYU7PTaZc8JjnPJvSm', NULL, '2026-06-17 12:39:08', NULL),
(72, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke', NULL, 'jFvE5AQzsGhzsSglCBPPpI8rZDT07rIgD4bBfY8H', 1, '2026-06-17 12:56:23', NULL),
(73, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke', NULL, 'jFvE5AQzsGhzsSglCBPPpI8rZDT07rIgD4bBfY8H', 1, '2026-06-17 12:59:24', NULL),
(74, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke', NULL, 'jFvE5AQzsGhzsSglCBPPpI8rZDT07rIgD4bBfY8H', 1, '2026-06-17 12:59:31', NULL),
(75, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke', NULL, 'jFvE5AQzsGhzsSglCBPPpI8rZDT07rIgD4bBfY8H', 1, '2026-06-17 12:59:48', NULL),
(76, '102.218.124.134', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:152.0) Gecko/20100101 Firefox/152.0', 'http://linsiproperties.co.ke', NULL, '3T04C68KJNivQGTVftCVCersGplGl9dwO1rGuIXF', NULL, '2026-06-17 13:05:29', NULL),
(77, '102.218.124.134', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:152.0) Gecko/20100101 Firefox/152.0', 'http://linsiproperties.co.ke', 'http://linsiproperties.co.ke/', 'xVhVSp3k6NybAG6QTHTnNLx2aWpIwQmwmeEF5c7K', NULL, '2026-06-17 13:07:06', NULL),
(78, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke/property-types/land', 'https://linsiproperties.co.ke/', 'u0WXw8nSxC5WqR9ZaiDF4dHtw5O5ZPSV9HwxgsWf', 147, '2026-06-17 13:19:06', NULL),
(79, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke', 'https://linsiproperties.co.ke/property-types/land', 'u0WXw8nSxC5WqR9ZaiDF4dHtw5O5ZPSV9HwxgsWf', 147, '2026-06-17 13:31:18', NULL),
(80, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke/properties/4-bedroom-house-for-sale-rimpa-kwa-muthaura', 'https://linsiproperties.co.ke/', 'u0WXw8nSxC5WqR9ZaiDF4dHtw5O5ZPSV9HwxgsWf', 147, '2026-06-17 13:34:40', NULL),
(81, '102.218.124.134', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:152.0) Gecko/20100101 Firefox/152.0', 'https://linsiproperties.co.ke', 'https://linsiproperties.co.ke/manage/properties/listings/2/edit', 'ud0AhY1XlfZCDY0fq9mq3O2tzpfRPnLrpMh0EL2K', 147, '2026-06-17 14:03:58', NULL),
(82, '102.218.124.134', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:152.0) Gecko/20100101 Firefox/152.0', 'https://linsiproperties.co.ke/locations/ongata-rongai', 'https://linsiproperties.co.ke/', 'ud0AhY1XlfZCDY0fq9mq3O2tzpfRPnLrpMh0EL2K', 147, '2026-06-17 14:04:41', NULL),
(83, '102.218.124.134', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:152.0) Gecko/20100101 Firefox/152.0', 'https://linsiproperties.co.ke/properties/land-for-sale-ongata-rongai-behind-former-barclays-bank', 'https://linsiproperties.co.ke/locations/ongata-rongai', 'ud0AhY1XlfZCDY0fq9mq3O2tzpfRPnLrpMh0EL2K', 147, '2026-06-17 14:04:51', NULL),
(84, '102.218.124.134', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:152.0) Gecko/20100101 Firefox/152.0', 'https://linsiproperties.co.ke/about', 'https://linsiproperties.co.ke/properties/land-for-sale-ongata-rongai-behind-former-barclays-bank', 'ud0AhY1XlfZCDY0fq9mq3O2tzpfRPnLrpMh0EL2K', 147, '2026-06-17 14:07:24', NULL),
(85, '102.218.124.134', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:152.0) Gecko/20100101 Firefox/152.0', 'https://linsiproperties.co.ke/about', 'https://linsiproperties.co.ke/about', 'ud0AhY1XlfZCDY0fq9mq3O2tzpfRPnLrpMh0EL2K', 147, '2026-06-17 14:09:49', NULL),
(86, '102.218.124.134', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:152.0) Gecko/20100101 Firefox/152.0', 'https://linsiproperties.co.ke/contact', 'https://linsiproperties.co.ke/about', 'ud0AhY1XlfZCDY0fq9mq3O2tzpfRPnLrpMh0EL2K', 147, '2026-06-17 14:09:56', NULL),
(87, '102.218.124.134', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:152.0) Gecko/20100101 Firefox/152.0', 'https://linsiproperties.co.ke/contact', 'https://linsiproperties.co.ke/contact', 'ud0AhY1XlfZCDY0fq9mq3O2tzpfRPnLrpMh0EL2K', 147, '2026-06-17 14:10:41', NULL),
(88, '102.218.124.134', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:152.0) Gecko/20100101 Firefox/152.0', 'https://linsiproperties.co.ke/mortgage-calculator', 'https://linsiproperties.co.ke/contact', 'ud0AhY1XlfZCDY0fq9mq3O2tzpfRPnLrpMh0EL2K', 147, '2026-06-17 14:10:45', NULL),
(89, '102.218.124.134', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:152.0) Gecko/20100101 Firefox/152.0', 'https://linsiproperties.co.ke/mortgage-calculator', NULL, 'ud0AhY1XlfZCDY0fq9mq3O2tzpfRPnLrpMh0EL2K', 147, '2026-06-17 14:11:28', NULL),
(90, '102.218.124.134', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:152.0) Gecko/20100101 Firefox/152.0', 'https://linsiproperties.co.ke', NULL, 'ud0AhY1XlfZCDY0fq9mq3O2tzpfRPnLrpMh0EL2K', 147, '2026-06-17 14:12:16', NULL),
(91, '102.218.124.134', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:152.0) Gecko/20100101 Firefox/152.0', 'https://linsiproperties.co.ke/for-sale', 'https://linsiproperties.co.ke/', 'ud0AhY1XlfZCDY0fq9mq3O2tzpfRPnLrpMh0EL2K', 147, '2026-06-17 14:12:53', NULL),
(92, '102.218.124.134', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:152.0) Gecko/20100101 Firefox/152.0', 'https://linsiproperties.co.ke/for-sale', 'https://linsiproperties.co.ke/', 'ud0AhY1XlfZCDY0fq9mq3O2tzpfRPnLrpMh0EL2K', 147, '2026-06-17 14:13:29', NULL),
(93, '102.218.124.134', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:152.0) Gecko/20100101 Firefox/152.0', 'https://linsiproperties.co.ke/for-sale', 'https://linsiproperties.co.ke/', 'ud0AhY1XlfZCDY0fq9mq3O2tzpfRPnLrpMh0EL2K', 147, '2026-06-17 14:13:43', NULL),
(94, '162.216.148.0', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36', 'http://linsiproperties.co.ke', NULL, 'FDnFgj2zhorZzKK6fJ7RsVFkeyLgA20iG3uT2RNS', NULL, '2026-06-17 15:42:17', NULL),
(95, '162.216.148.0', 'Mozilla/5.0 (X11; Linux x86_64; rv:131.0) Gecko/20100101 Firefox/131.0', 'http://linsiproperties.co.ke', NULL, '1DGYwfvJqa4bA35WOGNmaZAJbLZhMpncNNOvZ6tM', NULL, '2026-06-17 15:42:19', NULL),
(96, '142.93.44.129', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke', NULL, 'gZ66SlGvuMpxS2TQk6IUsIp7afCkLbnJgB9FeovQ', NULL, '2026-06-17 18:01:24', NULL),
(97, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke', NULL, 'MTplGZgweWuPLBP4xnqfWytBPQtPktKy21BaqeA5', NULL, '2026-06-18 08:28:28', NULL),
(98, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke/properties/4-bedroom-house-for-sale-rimpa-kwa-muthaura', 'https://linsiproperties.co.ke/', 'MTplGZgweWuPLBP4xnqfWytBPQtPktKy21BaqeA5', NULL, '2026-06-18 08:31:50', NULL),
(99, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke', NULL, 'ULy7Px7v3HTzOMUMaOmktiCq6Qr9040koZ3w1hb9', 147, '2026-06-18 08:35:08', NULL),
(100, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke', NULL, 'ULy7Px7v3HTzOMUMaOmktiCq6Qr9040koZ3w1hb9', 147, '2026-06-18 08:35:14', NULL),
(101, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke/properties/4-bedroom-house-for-sale-rimpa-kwa-muthaura', 'https://linsiproperties.co.ke/', 'ULy7Px7v3HTzOMUMaOmktiCq6Qr9040koZ3w1hb9', 147, '2026-06-18 08:35:19', NULL),
(102, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke/properties/4-bedroom-house-for-sale-rimpa-kwa-muthaura', 'https://linsiproperties.co.ke/', 'ULy7Px7v3HTzOMUMaOmktiCq6Qr9040koZ3w1hb9', 147, '2026-06-18 08:35:47', NULL),
(103, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke', 'https://linsiproperties.co.ke/properties/4-bedroom-house-for-sale-rimpa-kwa-muthaura', 'ULy7Px7v3HTzOMUMaOmktiCq6Qr9040koZ3w1hb9', 147, '2026-06-18 08:35:51', NULL),
(104, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke/properties/4-bedroom-house-for-sale-rimpa-kwa-muthaura', 'https://linsiproperties.co.ke/manage/properties/listings/1/edit', 'ULy7Px7v3HTzOMUMaOmktiCq6Qr9040koZ3w1hb9', 147, '2026-06-18 08:37:37', NULL),
(105, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke', 'https://linsiproperties.co.ke/properties/4-bedroom-house-for-sale-rimpa-kwa-muthaura', 'ULy7Px7v3HTzOMUMaOmktiCq6Qr9040koZ3w1hb9', 147, '2026-06-18 08:38:16', NULL),
(106, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke/properties/land-for-sale-ongata-rongai-behind-former-barclays-bank', 'https://linsiproperties.co.ke/', 'ULy7Px7v3HTzOMUMaOmktiCq6Qr9040koZ3w1hb9', 147, '2026-06-18 08:38:27', NULL),
(107, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke', 'https://linsiproperties.co.ke/properties/land-for-sale-ongata-rongai-behind-former-barclays-bank', 'ULy7Px7v3HTzOMUMaOmktiCq6Qr9040koZ3w1hb9', 147, '2026-06-18 09:00:02', NULL),
(108, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke', 'https://linsiproperties.co.ke/properties/land-for-sale-ongata-rongai-behind-former-barclays-bank', 'ULy7Px7v3HTzOMUMaOmktiCq6Qr9040koZ3w1hb9', 147, '2026-06-18 09:16:21', NULL),
(109, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke', 'https://linsiproperties.co.ke/', 'ULy7Px7v3HTzOMUMaOmktiCq6Qr9040koZ3w1hb9', 147, '2026-06-18 09:44:49', NULL),
(110, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke', NULL, 'ULy7Px7v3HTzOMUMaOmktiCq6Qr9040koZ3w1hb9', 147, '2026-06-18 10:08:24', NULL),
(111, '102.204.12.166', 'WhatsApp/2.23.20.0', 'https://linsiproperties.co.ke', NULL, 'YKBXbp7cBPAjg5rHyZN9fQExfXuFozMzq5jUDeXy', NULL, '2026-06-18 10:08:32', NULL),
(112, '102.204.12.166', 'WhatsApp/2.23.20.0', 'https://linsiproperties.co.ke', NULL, 'E9FFsgKC9iz11EkP45BdHG1iAo0CfoMOViE3wfr3', NULL, '2026-06-18 10:08:34', NULL),
(113, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke', NULL, 'ULy7Px7v3HTzOMUMaOmktiCq6Qr9040koZ3w1hb9', 147, '2026-06-18 10:12:00', NULL),
(114, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke', 'https://linsiproperties.co.ke/properties/land-for-sale-in-ongata-rongai-near-kingdom-hall-road', 'W2CkvBzWs5JphbPGNUUo2Z7Lb1RmPZy5BVpnCR3x', 147, '2026-06-18 10:28:26', NULL),
(115, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke', 'https://linsiproperties.co.ke/properties/land-for-sale-in-ongata-rongai-near-kingdom-hall-road', 'W2CkvBzWs5JphbPGNUUo2Z7Lb1RmPZy5BVpnCR3x', 147, '2026-06-18 10:30:47', NULL),
(116, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke/properties/land-for-sale-in-ongata-rongai-near-kingdom-hall-road', 'https://linsiproperties.co.ke/', 'W2CkvBzWs5JphbPGNUUo2Z7Lb1RmPZy5BVpnCR3x', 147, '2026-06-18 10:30:56', NULL),
(117, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke/properties/land-for-sale-in-ongata-ringai-near-sgr-behind-ongata-royal-academy', 'https://linsiproperties.co.ke/manage/properties/listings/6/edit', 'W2CkvBzWs5JphbPGNUUo2Z7Lb1RmPZy5BVpnCR3x', 147, '2026-06-18 10:35:31', NULL),
(118, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke/property-types/land', 'https://linsiproperties.co.ke/properties/land-for-sale-in-ongata-rongai-near-kingdom-hall-road', 'W2CkvBzWs5JphbPGNUUo2Z7Lb1RmPZy5BVpnCR3x', 147, '2026-06-18 10:37:18', NULL),
(119, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke/property-types', 'https://linsiproperties.co.ke/property-types/land', 'W2CkvBzWs5JphbPGNUUo2Z7Lb1RmPZy5BVpnCR3x', 147, '2026-06-18 10:38:10', NULL),
(120, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke/property-types/land', 'https://linsiproperties.co.ke/property-types', 'W2CkvBzWs5JphbPGNUUo2Z7Lb1RmPZy5BVpnCR3x', 147, '2026-06-18 10:38:12', NULL),
(121, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke/properties/land-for-sale-in-ongata-ringai-near-sgr-behind-ongata-royal-academy', 'https://linsiproperties.co.ke/property-types/land', 'W2CkvBzWs5JphbPGNUUo2Z7Lb1RmPZy5BVpnCR3x', 147, '2026-06-18 10:38:18', NULL),
(122, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke/properties/land-for-sale-in-ongata-ringai-near-sgr-behind-ongata-royal-academy', 'https://linsiproperties.co.ke/property-types/land', 'W2CkvBzWs5JphbPGNUUo2Z7Lb1RmPZy5BVpnCR3x', 147, '2026-06-18 10:38:18', NULL),
(123, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke/property-types/land', 'https://linsiproperties.co.ke/properties/land-for-sale-in-ongata-ringai-near-sgr-behind-ongata-royal-academy', 'W2CkvBzWs5JphbPGNUUo2Z7Lb1RmPZy5BVpnCR3x', 147, '2026-06-18 10:39:15', NULL),
(124, '102.218.124.134', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:152.0) Gecko/20100101 Firefox/152.0', 'http://linsiproperties.co.ke/properties', 'http://linsiproperties.co.ke/manage/listing/login', 'SOser0Soe1SwEAw9vLkI1Iyw5MTdKddwKtssTOUx', NULL, '2026-06-18 10:48:48', NULL),
(125, '102.218.124.134', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:152.0) Gecko/20100101 Firefox/152.0', 'http://linsiproperties.co.ke/properties/land-for-sale-in-ongata-ringai-near-sgr-behind-ongata-royal-academy', 'http://linsiproperties.co.ke/properties', 'z6HXzAnQzt87jJkCqVBsBeVdc9DWXe4OnbPyUOAo', NULL, '2026-06-18 10:49:17', NULL),
(126, '102.218.124.134', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:152.0) Gecko/20100101 Firefox/152.0', 'http://linsiproperties.co.ke/properties', 'http://linsiproperties.co.ke/manage/listing/login', 'Q72fRk7yCPMq2dAgqeXrWgtV1TTJWnzz7zvpUaIj', NULL, '2026-06-18 10:51:13', NULL),
(127, '102.218.124.134', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:152.0) Gecko/20100101 Firefox/152.0', 'http://linsiproperties.co.ke/contact', 'http://linsiproperties.co.ke/properties', 'owoEW8YGbUIo5YjEWTDelvUPCHAS2Qcy5gQXabte', NULL, '2026-06-18 10:53:35', NULL),
(128, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke', 'https://linsiproperties.co.ke/property-types/land', 'W2CkvBzWs5JphbPGNUUo2Z7Lb1RmPZy5BVpnCR3x', 147, '2026-06-18 10:54:42', NULL),
(129, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke/properties/4-bedroom-3-ensuite-bungalow-for-sale-in-ngong', 'https://linsiproperties.co.ke/manage/properties/listings/7/edit', 'W2CkvBzWs5JphbPGNUUo2Z7Lb1RmPZy5BVpnCR3x', 147, '2026-06-18 11:08:57', NULL),
(130, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke/properties/newly-built-apartment-for-sale-in-kiringiti-kiambu', 'https://linsiproperties.co.ke/manage/properties/listings/8/edit', 'W2CkvBzWs5JphbPGNUUo2Z7Lb1RmPZy5BVpnCR3x', 147, '2026-06-18 11:13:19', NULL),
(131, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke/properties/4-bedroom-3-ensuite-bungalow-for-sale-in-ngong-kibiko-area', 'https://linsiproperties.co.ke/manage/properties/listings/9/edit', 'W2CkvBzWs5JphbPGNUUo2Z7Lb1RmPZy5BVpnCR3x', 147, '2026-06-18 11:17:29', NULL),
(132, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke/properties/4-bedroom-3-ensuite-bungalow-for-sale-in-ngong-kibiko-area', 'https://linsiproperties.co.ke/manage/properties/listings/9/edit', 'W2CkvBzWs5JphbPGNUUo2Z7Lb1RmPZy5BVpnCR3x', 147, '2026-06-18 11:21:07', NULL),
(133, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke/properties/4-bedroom-3-ensuite-bungalow-for-sale-in-ngong-kibiko-area', 'https://linsiproperties.co.ke/manage/properties/listings/9/edit', 'W2CkvBzWs5JphbPGNUUo2Z7Lb1RmPZy5BVpnCR3x', 147, '2026-06-18 11:21:31', NULL),
(134, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke/properties/4-bedroom-3-ensuite-bungalow-for-sale-in-ngong-kibiko-area', 'https://linsiproperties.co.ke/manage/properties/listings/9/edit', 'W2CkvBzWs5JphbPGNUUo2Z7Lb1RmPZy5BVpnCR3x', 147, '2026-06-18 11:22:09', NULL),
(135, '102.218.124.134', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:152.0) Gecko/20100101 Firefox/152.0', 'http://linsiproperties.co.ke/properties', NULL, 'hoN5xQkMq8gEXrXxjVwFySxQs1ZAjOKKe8mDE4q3', NULL, '2026-06-18 11:28:59', NULL),
(136, '102.218.124.134', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:152.0) Gecko/20100101 Firefox/152.0', 'http://linsiproperties.co.ke/properties/4-bedroom-3-ensuite-bungalow-for-sale-in-ngong-kibiko-area', 'http://linsiproperties.co.ke/properties', 'hq7jQpZn1BrlBbT9q29vmyk0XQFvfjq4ef257vWD', NULL, '2026-06-18 11:29:41', NULL),
(137, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke/properties/land-for-sale-in-rangau-ongata-rongai-near-kwa-chief', 'https://linsiproperties.co.ke/manage/properties/listings/10/edit', 'W2CkvBzWs5JphbPGNUUo2Z7Lb1RmPZy5BVpnCR3x', 147, '2026-06-18 11:30:39', NULL),
(138, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke/properties/land-for-sale-in-rangau-ongata-rongai-near-kwa-chief', 'https://linsiproperties.co.ke/manage/properties/listings/10/edit', 'W2CkvBzWs5JphbPGNUUo2Z7Lb1RmPZy5BVpnCR3x', 147, '2026-06-18 11:32:25', NULL),
(139, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke', 'https://linsiproperties.co.ke/properties/land-for-sale-in-rangau-ongata-rongai-near-kwa-chief', 'W2CkvBzWs5JphbPGNUUo2Z7Lb1RmPZy5BVpnCR3x', 147, '2026-06-18 11:32:43', NULL),
(140, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke', 'https://linsiproperties.co.ke/', 'W2CkvBzWs5JphbPGNUUo2Z7Lb1RmPZy5BVpnCR3x', 147, '2026-06-18 11:34:46', NULL),
(141, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke', 'https://linsiproperties.co.ke/', 'W2CkvBzWs5JphbPGNUUo2Z7Lb1RmPZy5BVpnCR3x', 147, '2026-06-18 11:35:51', NULL),
(142, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke', NULL, 'W2CkvBzWs5JphbPGNUUo2Z7Lb1RmPZy5BVpnCR3x', 147, '2026-06-18 11:40:16', NULL),
(143, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke', NULL, 'W2CkvBzWs5JphbPGNUUo2Z7Lb1RmPZy5BVpnCR3x', 147, '2026-06-18 11:40:23', NULL),
(144, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke', NULL, 'W2CkvBzWs5JphbPGNUUo2Z7Lb1RmPZy5BVpnCR3x', 147, '2026-06-18 11:41:05', NULL),
(145, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke', NULL, 'W2CkvBzWs5JphbPGNUUo2Z7Lb1RmPZy5BVpnCR3x', 147, '2026-06-18 11:41:10', NULL),
(146, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke/properties/land-for-sale-in-ongata-rongai-near-kingdom-hall-road', 'https://linsiproperties.co.ke/', 'W2CkvBzWs5JphbPGNUUo2Z7Lb1RmPZy5BVpnCR3x', 147, '2026-06-18 11:41:55', NULL),
(147, '102.218.124.134', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:152.0) Gecko/20100101 Firefox/152.0', 'http://linsiproperties.co.ke', NULL, 'xwkI0NdaQoTC0fAfnjyYlxL3NogyU0WO6bjK78zF', NULL, '2026-06-18 11:51:00', NULL),
(148, '143.244.57.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/78.0.3904.108 Safari/537.36', 'http://linsiproperties.co.ke', NULL, 'DBebixp77rHKGItaq5qtF0IZedXbz0qrWUuVqrvG', NULL, '2026-06-18 11:54:54', NULL),
(149, '143.244.57.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/78.0.3904.108 Safari/537.36', 'http://linsiproperties.co.ke', NULL, 'DBebixp77rHKGItaq5qtF0IZedXbz0qrWUuVqrvG', NULL, '2026-06-18 11:54:59', NULL),
(150, '143.244.57.92', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/78.0.3904.108 Safari/537.36', 'http://linsiproperties.co.ke', NULL, 'DBebixp77rHKGItaq5qtF0IZedXbz0qrWUuVqrvG', NULL, '2026-06-18 11:55:11', NULL),
(151, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke', 'https://linsiproperties.co.ke/properties/land-for-sale-in-ongata-ringai-near-sgr-behind-ongata-royal-academy', 'W2CkvBzWs5JphbPGNUUo2Z7Lb1RmPZy5BVpnCR3x', 147, '2026-06-18 11:57:17', NULL),
(152, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke', 'https://linsiproperties.co.ke/', 'W2CkvBzWs5JphbPGNUUo2Z7Lb1RmPZy5BVpnCR3x', 147, '2026-06-18 12:04:15', NULL),
(153, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke', 'https://linsiproperties.co.ke/', 'W2CkvBzWs5JphbPGNUUo2Z7Lb1RmPZy5BVpnCR3x', 147, '2026-06-18 12:04:22', NULL),
(154, '102.218.124.134', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:152.0) Gecko/20100101 Firefox/152.0', 'http://linsiproperties.co.ke/properties/4-bedroom-house-for-sale-rimpa-kwa-muthaura', 'http://linsiproperties.co.ke/', 'NTBHU3RxLBR5bPQsdDEuWCId6xbDzRBAVEkub28Q', NULL, '2026-06-18 12:28:15', NULL),
(155, '180.153.236.137', 'User-Agent:Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 Edg/140.0.0.0; 360Spider', 'http://linsiproperties.co.ke', 'http://linsiproperties.co.ke/', 'd5nAuGgCtYcSjFhF2vIfyexuQ5YVrf5aF9kStIpZ', NULL, '2026-06-18 12:30:22', NULL),
(156, '180.153.236.66', 'User-Agent:Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 Edg/140.0.0.0; 360Spider', 'https://linsiproperties.co.ke', 'https://linsiproperties.co.ke/', 'ibLK20x8RArr0XTdmiGU46xLD7tAVhErVttYPdWm', NULL, '2026-06-18 12:31:11', NULL),
(157, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke', 'https://linsiproperties.co.ke/', '2488nLV24kDriK3BM6yvL2lEpFGq1nu3aQf64ZgT', NULL, '2026-06-18 14:17:10', NULL),
(158, '198.244.226.93', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke', NULL, 'FxhSZUX7MlvV2lHMaOV8wEMpkFEu8LfjH3VB37ah', NULL, '2026-06-18 17:25:09', NULL),
(159, '51.195.183.89', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke', NULL, 'PO1M69gROB1vvWjdSbfPobGan2rD22wQtmSqocnm', NULL, '2026-06-18 17:26:34', NULL),
(160, '66.17.192.71', 'Mozilla/5.0 (iPhone; CPU iPhone OS 26_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) CriOS/144.0.7559.95 Mobile/15E148 Safari/604.1', 'https://linsiproperties.co.ke', NULL, '5ekaqG3j0wiIrkDXqi9GOEtp2uHwSO86J6OTPofD', NULL, '2026-06-18 21:32:41', NULL),
(161, '168.158.74.179', 'Mozilla/5.0 (iPhone; CPU iPhone OS 26_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) CriOS/144.0.7559.95 Mobile/15E148 Safari/604.1', 'https://www.linsiproperties.co.ke', NULL, '144O5vrjFGinJWcYaEj1GtKrIkkH6ZxHZfYGAFAx', NULL, '2026-06-18 21:33:06', NULL),
(162, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke', NULL, 'Fz6t6CJP8udWmNQwLcW1BZK6zRTKQm0Wu6jDCkP6', NULL, '2026-06-19 04:54:21', NULL),
(163, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke', NULL, 'sVahXRjBpWZWIN4e6LKJDf5Qz75t6BvVJVCXOgdY', NULL, '2026-06-19 04:58:29', NULL),
(164, '147.185.132.132', 'Hello from Palo Alto Networks, find out more about our scans in https://docs-cortex.paloaltonetworks.com/r/1/Cortex-Xpanse/Scanning-activity', 'https://linsiproperties.co.ke', NULL, 'u58qDkkSXQmge5hUbVadIy1yeLuJl0Ba9BcfgBzq', NULL, '2026-06-19 12:46:04', NULL);
INSERT INTO `su_visitors_logs` (`id`, `ip_address`, `user_agent`, `visited_url`, `referrer_url`, `session_id`, `user_id`, `visit_time`, `country`) VALUES
(165, '67.171.143.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0 Safari/537.36', 'https://linsiproperties.co.ke', NULL, 'CPWrjkVwUFG5XfcfpYUzW2iVRq4PuJ1KIqcMUDYb', NULL, '2026-06-20 06:33:30', NULL),
(166, '51.195.183.29', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/property-types', NULL, '2hKxDaq4UhGb5T0MO2G8mMgI0uYaKZ5EVrMDhrAH', NULL, '2026-06-20 06:56:15', NULL),
(167, '51.195.244.163', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/property-types', NULL, 'nQIr50h38rIRLg3gcls9vNsHfgQiWABiPrUOAGli', NULL, '2026-06-20 06:58:57', NULL),
(168, '51.89.129.98', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/properties', NULL, 'AdnLS4uGAp1Tmi0UlhVZgLRpKJW9kvFSx8AGUp4i', NULL, '2026-06-20 08:26:18', NULL),
(169, '51.89.129.187', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/properties', NULL, 'E4JYrSMWErMcSozEPyi3munn5PcCGJn9p2wsYXaS', NULL, '2026-06-20 08:27:32', NULL),
(170, '54.38.147.198', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/contact', NULL, 'tftvLTnxrOajSbXhVy2P2VCPzWy59K2rGOfEn1r2', NULL, '2026-06-20 09:58:11', NULL),
(171, '51.195.244.175', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/contact', NULL, 'FgfSggPwmG92iFNsO7dhVA5WXUKZ1laprpR0N4g4', NULL, '2026-06-20 10:01:22', NULL),
(172, '198.244.168.66', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/for-sale', NULL, 'RbkOQtOzQyFp5rQteiyu8R669l0ocEGrHQtPLs9S', NULL, '2026-06-20 11:26:40', NULL),
(173, '198.244.183.52', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/for-sale', NULL, 'VGkqYEKbtceJfOFyIGany4AjLT7LuvvQniyQkymo', NULL, '2026-06-20 11:31:41', NULL),
(174, '198.244.168.156', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/about', NULL, 'p8OlPmRThrcgg0Qoi7xRS5We6CzaYJovtuE3r9CK', NULL, '2026-06-20 12:21:15', NULL),
(175, '51.195.183.111', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/about', NULL, 'V0xApxoE9PG76asXyGWZBMt9zmC8VxvilkkTTTIg', NULL, '2026-06-20 12:24:09', NULL),
(176, '212.227.187.197', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke', 'https://linsiproperties.co.ke/', 'z5QwXpoypSZ2AToF4cCDNJlUKa2OeoBXTISeouxT', NULL, '2026-06-20 14:07:56', NULL),
(177, '54.38.147.99', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/property-types/townhouse', NULL, 'Mqny4DhbL5YhSnxNs0BKXns6MDi04HZdU2gtswQa', NULL, '2026-06-20 14:58:15', NULL),
(178, '54.38.147.75', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/property-types/townhouse', NULL, 'j7qvnzPFQu2SzbcsW3vB6EKnHoCkyaLhGH66nuL8', NULL, '2026-06-20 14:58:44', NULL),
(179, '198.244.226.236', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/properties/land-for-sale-in-ongata-ringai-near-sgr-behind-ongata-royal-academy', NULL, 'PpaOFsQx32lBre8a2S4U7aiMnjymFkrR0vcJFrWe', NULL, '2026-06-20 15:06:08', NULL),
(180, '51.89.129.87', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/properties/land-for-sale-in-ongata-ringai-near-sgr-behind-ongata-royal-academy', NULL, '2C0GukUTc6dFWb71N0YwbIfUJeQNPPVB696ATuPG', NULL, '2026-06-20 15:06:29', NULL),
(181, '51.89.129.94', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/mortgage-calculator', NULL, '7Kaa61HfhQbv4H9v8RxKW7MClji37raMCDo1IXoB', NULL, '2026-06-20 15:11:25', NULL),
(182, '51.195.215.189', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/mortgage-calculator', NULL, 'TZ0rIF0zJIoKxxrQathR0XlLUZmhttwpxCXAavKX', NULL, '2026-06-20 15:13:54', NULL),
(183, '54.38.147.226', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/properties/4-bedroom-house-for-sale-rimpa-kwa-muthaura', NULL, 'AuCbJbgu7bhjhMLEWLBQ5T2ANAlAo0RY8KzZ7hAI', NULL, '2026-06-20 15:29:13', NULL),
(184, '51.195.244.62', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/properties/4-bedroom-house-for-sale-rimpa-kwa-muthaura', NULL, 'DUxpY1z7jqy0SEvvT7qS79XYA6KtTsvoVRohWmWH', NULL, '2026-06-20 15:31:34', NULL),
(185, '198.244.242.253', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/locations', NULL, 'Xp4cxX6PIEjmBOKodoqv47QdvcG2IovW98z4DbgG', NULL, '2026-06-20 16:57:06', NULL),
(186, '198.244.183.233', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/locations', NULL, 'RUQ6HwDrbFMXmPvo4adYdu373sRPRymig25eS0dp', NULL, '2026-06-20 16:58:56', NULL),
(187, '51.195.215.235', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/property-types/house', NULL, 'bKdc62Uf5AWVVWGGFoV5b0HWLUmcPLruI2rko4HV', NULL, '2026-06-20 17:14:11', NULL),
(188, '198.244.183.146', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/property-types/house', NULL, '5jzNzwVPAKURSCcgpipi9sWPMvpd6kZS8CKvdGwr', NULL, '2026-06-20 17:16:33', NULL),
(189, '198.244.240.147', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/agents', NULL, 'fpGKqkaDtFj5jbvEjlkdJ8OKKJojcJtZ1mzNDytF', NULL, '2026-06-20 17:34:09', NULL),
(190, '51.195.215.155', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/agents', NULL, '04t3Tk3TQSWZ9Sv5H6czkzYUk9EOg1a3CuENeijg', NULL, '2026-06-20 17:39:05', NULL),
(191, '198.244.168.150', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/properties/land-for-sale-in-ongata-rongai-near-kingdom-hall-road', NULL, '3sqA6wQRtdQZGX9w9FNE4RcEGuQXrXx6QzABsVCI', NULL, '2026-06-20 18:26:44', NULL),
(192, '51.195.183.174', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/properties/land-for-sale-in-ongata-rongai-near-kingdom-hall-road', NULL, 'knVbKoKz2VK2KdXACjda6XCDHMZfvRPJEWnquzDO', NULL, '2026-06-20 18:28:46', NULL),
(193, '198.244.240.223', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/properties/4-bedroom-3-ensuite-bungalow-for-sale-in-ngong-kibiko-area', NULL, '7lUyM45Lc2ySfzZSRLyFognQAtORzX1XmhVnrVUe', NULL, '2026-06-20 19:13:20', NULL),
(194, '51.195.183.186', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/properties/4-bedroom-3-ensuite-bungalow-for-sale-in-ngong-kibiko-area', NULL, 'ps6Rv5zIdKnb9P1XzrWiIjrAUY2EFvmo4sEEqHH7', NULL, '2026-06-20 19:14:41', NULL),
(195, '54.38.147.39', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/locations/ngong', NULL, '6xjZ5rSfiiYjVMP0duir3vE9kVavIb1x2KvjJiM4', NULL, '2026-06-20 20:57:32', NULL),
(196, '51.195.244.7', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/locations/ngong', NULL, 'y40QeCp1dq6LhEGrQs4hiH7ZIjwqff1vaCeKnVxH', NULL, '2026-06-20 21:01:56', NULL),
(197, '198.244.226.71', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/properties/land-for-sale-ongata-rongai-behind-former-barclays-bank', NULL, 'qA70LMq6zEcZ38zzgzAnkHCvo2pzW7XkhenmIxzT', NULL, '2026-06-20 21:04:23', NULL),
(198, '198.244.242.78', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/properties/land-for-sale-ongata-rongai-behind-former-barclays-bank', NULL, 'AKBvOGeuHeeimoEg5zH7nXPnpn0Xbq7FgfvhNBtw', NULL, '2026-06-20 21:06:39', NULL),
(199, '54.38.147.176', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/properties/land-for-sale-in-rangau-ongata-rongai-near-kwa-chief', NULL, 'dRs5TIbXU2mrysHXtubBkkrEI5KmvZn70HPo8LuT', NULL, '2026-06-20 21:07:18', NULL),
(200, '198.244.168.155', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/properties/land-for-sale-in-rangau-ongata-rongai-near-kwa-chief', NULL, 'gp3bikuEqIskOggJYbsAP23lqU4M0bmv3rgR5UNZ', NULL, '2026-06-20 21:09:37', NULL),
(201, '51.195.244.254', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/property-types/apartment', NULL, 'uuefjqLjxm8cvKSB4XomFx5Mj1eXKLdXpoCSpRB7', NULL, '2026-06-20 22:29:25', NULL),
(202, '198.244.240.178', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/property-types/apartment', NULL, '25oKGtIA6Y6geUG30vkD0KvzQy7j3DSp8TIA04Xl', NULL, '2026-06-20 22:31:26', NULL),
(203, '198.244.242.134', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/property-types/project', NULL, 'qLHKHa8mMTXkHr4PUoCAFFvv1g3cZ2PgVD55iEg6', NULL, '2026-06-20 23:37:33', NULL),
(204, '198.244.226.218', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/property-types/project', NULL, 'XdyF3VlNNhVvwTMnqkwJoIENb9t2xriTMU8ZSYWf', NULL, '2026-06-20 23:41:31', NULL),
(205, '198.244.168.149', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/locations/langata', NULL, 'YUYDcmeRTwyOJsGvyeUl8LyoTTI4YxbsKaYMgQmN', NULL, '2026-06-21 00:33:02', NULL),
(206, '198.244.242.200', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/property-types/land', NULL, 'qtbIQVRIlQf0eZpDjzG0DoZ3t3bZ7LTwoq5lxVX7', NULL, '2026-06-21 01:32:01', NULL),
(207, '198.244.168.50', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/property-types/land', NULL, 'tGRRSQ1CbkEmNsgjb5z1pF6hN7MMGklbHv7TtrIH', NULL, '2026-06-21 01:34:47', NULL),
(208, '198.244.242.125', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/locations/ongata-rongai', NULL, 'oBPNS6adRD1uT0DXySKSL2xvdGsbyIZSQpJ9f9tu', NULL, '2026-06-21 02:35:15', NULL),
(209, '198.244.226.59', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/locations/ongata-rongai', NULL, 'xWeboVc49h7QbQbgWLwRx2iKh0twxFaT8aWWC2mK', NULL, '2026-06-21 02:39:06', NULL),
(210, '54.38.147.217', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/property-types/warehouse', NULL, 'XJ8XAnfdiAeooRICys3gc7ASlmOoxZej689HfhOQ', NULL, '2026-06-21 03:07:06', NULL),
(211, '198.244.183.7', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/property-types/warehouse', NULL, 'GaOVfqVPLph0u7jGTYc5rkxV5hZyN43XksQZg3G5', NULL, '2026-06-21 03:11:27', NULL),
(212, '198.244.240.7', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/locations/kiserian', NULL, 's7L4QKpTtvAGkgrc0w2ukPv5VhZbBuVHVr2fSYw9', NULL, '2026-06-21 07:03:28', NULL),
(213, '51.195.183.22', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/locations/kiserian', NULL, '12tx68ysk3tbGsgLK9nEhRZLeCeQpvJpNXT6MBhL', NULL, '2026-06-21 07:06:45', NULL),
(214, '198.244.168.180', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/property-types/commercial', NULL, 'wMJaRgh7u67YmPSAZwZld76rZSTKXJoUQvD2ZNwR', NULL, '2026-06-21 08:00:10', NULL),
(215, '54.38.147.165', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/property-types/commercial', NULL, 'UXEhktdElLZYQF0HFXDhvC66gCQU1NxauwVJekty', NULL, '2026-06-21 08:05:14', NULL),
(216, '198.244.226.104', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/locations/kitengela', NULL, 'eOfSd3H82Hqc63WWhdnvsP6Vsibd8Ir18CHu9zMR', NULL, '2026-06-21 08:36:03', NULL),
(217, '51.195.183.31', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/locations/kitengela', NULL, 'VZLHMJJTGhy0o2IAmAEWpcBxMv7TFrEajeKXDFOW', NULL, '2026-06-21 08:36:50', NULL),
(218, '198.244.183.249', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/properties/newly-built-apartment-for-sale-in-kiringiti-kiambu', NULL, '3lQErOhAkkSdXaGIOZnIJyLV8jSUB7WOTvoq3bG9', NULL, '2026-06-21 10:32:17', NULL),
(219, '198.244.168.9', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/properties/newly-built-apartment-for-sale-in-kiringiti-kiambu', NULL, 'XBqu49ZQEF637TKVtuRsdsMqse4UoDvX0BnHBjaP', NULL, '2026-06-21 10:34:01', NULL),
(220, '180.153.236.5', 'User-Agent:Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 Edg/140.0.0.0; 360Spider', 'https://linsiproperties.co.ke', 'https://linsiproperties.co.ke/', '9A0h15DCSPnCi4QGdqfzQnMVFWNCLOZt9eKScSMk', NULL, '2026-06-21 11:53:57', NULL),
(221, '180.153.236.92', 'User-Agent:Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 Edg/140.0.0.0; 360Spider', 'http://linsiproperties.co.ke', 'http://linsiproperties.co.ke/', 'pO1BvrfPkDeLsK8n6cDErkGcw1LI3EVxWmlViEXy', NULL, '2026-06-21 11:54:02', NULL),
(222, '51.195.183.69', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/properties/4-bedroom-3-ensuite-bungalow-for-sale-in-ngong', NULL, 'rzjdSBMXvG79kja7lVGRETDLKBTyfQkmj8cecIg0', NULL, '2026-06-21 13:03:34', NULL),
(223, '198.244.242.63', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/properties/4-bedroom-3-ensuite-bungalow-for-sale-in-ngong', NULL, 'MdMddHeIny04aurzcpmkfZfkJRREAa1AiPlcEXGJ', NULL, '2026-06-21 13:06:25', NULL),
(224, '205.210.31.3', 'Hello from Palo Alto Networks, find out more about our scans in https://docs-cortex.paloaltonetworks.com/r/1/Cortex-Xpanse/Scanning-activity', 'https://linsiproperties.co.ke', NULL, 'hdgo6UbEt7gvlVPz7wddWAu9rwgua1kKTh32rAjE', NULL, '2026-06-21 14:54:04', NULL),
(225, '45.148.10.64', 'Mozilla/5.0 (Fedora; Linux i686) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'http://linsiproperties.co.ke', NULL, 'Dn5PjkLS30S8qYU88XJ1v3wvfS3Uya9GTF1oVNPR', NULL, '2026-06-21 14:58:40', NULL),
(226, '45.148.10.64', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/118.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke', NULL, 'sZHw9zT4Bef6hPvvrL3Xmys3ZqYIbzIBesHQVlPe', NULL, '2026-06-21 14:58:40', NULL),
(227, '198.244.240.116', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke', NULL, 'Yvus2wnHswt4YarAKAw5kfOoJJTRsrbAJJGUCHn9', NULL, '2026-06-21 17:03:00', NULL),
(228, '54.39.89.4', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/agents/sifuna-godfrey', NULL, '57konuF87Y9PMgD7a9ZeAdWSzfAeDgma3PKK4UGU', NULL, '2026-06-22 08:30:23', NULL),
(229, '51.222.95.220', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/agents/sifuna-godfrey', NULL, 'xw2DUkJRJZUyyfYIPgpDNOXduRLRa7RhCv5lBZls', NULL, '2026-06-22 08:31:55', NULL),
(230, '102.218.124.134', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke', NULL, 'aHvPisNttZstHkB4OwIerAfkmB9zuwqMdwI8zTxO', NULL, '2026-06-22 16:20:50', NULL),
(231, '102.218.124.134', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke/about', 'https://linsiproperties.co.ke/', 'aHvPisNttZstHkB4OwIerAfkmB9zuwqMdwI8zTxO', NULL, '2026-06-22 16:22:07', NULL),
(232, '102.218.124.134', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke/contact', 'https://linsiproperties.co.ke/about', 'aHvPisNttZstHkB4OwIerAfkmB9zuwqMdwI8zTxO', NULL, '2026-06-22 16:23:24', NULL),
(233, '102.218.124.134', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke/properties/land-for-sale-in-rangau-ongata-rongai-near-kwa-chief', 'https://linsiproperties.co.ke/', 'aHvPisNttZstHkB4OwIerAfkmB9zuwqMdwI8zTxO', NULL, '2026-06-22 16:24:26', NULL),
(234, '54.39.136.140', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/properties/4-bedroom-bungalow-for-sale-ngong-gated-community', NULL, '7eBAB6sq7Bnj3HetEtdA1Suy5K4pSVDWPJeM6FLc', NULL, '2026-06-22 16:41:38', NULL),
(235, '142.44.225.129', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/locations/kasarani', NULL, '7uTWall8m9uMbfkw2Y3dsE9xT3NNXQZL4gAlJIfT', NULL, '2026-06-22 18:05:05', NULL),
(236, '167.114.139.70', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/locations/kasarani', NULL, 'KSTOtZn6AG0v1WATEOw18ZMSvusI9EJJ3wQ3CWDS', NULL, '2026-06-22 18:06:17', NULL),
(237, '54.39.6.83', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/locations/kilimani', NULL, 'qrlUvhrNWC4g1Txfp1ntMkTYFLfNLYzlITD9KT7f', NULL, '2026-06-22 19:59:30', NULL),
(238, '148.113.130.196', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/locations/kilimani', NULL, '8Fls8j6KK6WW2wdsTeTdKGmBPHCm30DFVlVLrHlF', NULL, '2026-06-22 20:01:52', NULL),
(239, '3.252.152.26', 'Pandalytics/2.0 (https://domainsbot.com/pandalytics/)', 'http://linsiproperties.co.ke', NULL, 'YRzyeS9a1iIQK6Bi52asufTTXyriz7VkpsHRzYYQ', NULL, '2026-06-23 03:47:55', NULL),
(240, '92.222.104.203', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/agents/mohamed-gange', NULL, 'O5OU5q1FVuUC9u5sEGIpXBPUugZmEYggd8wLLxM8', NULL, '2026-06-23 04:06:19', NULL),
(241, '176.31.139.6', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/agents/mohamed-gange', NULL, 'NRjPoqU5lBUeNSsqYPp4A2bK6TyjjhPuWr9piL8H', NULL, '2026-06-23 04:07:13', NULL),
(242, '5.39.1.254', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/locations/embakasi', NULL, '9mQpv9DKqWV6WX0PXLjMKxjd0cNtPufwXIAVQrKS', NULL, '2026-06-23 09:01:33', NULL),
(243, '54.37.118.79', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/locations/embakasi', NULL, 'HkqMETYgq55Bsbth6WbHClhY3TG8kt4R7vEDgytk', NULL, '2026-06-23 09:02:15', NULL),
(244, '54.37.118.88', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/agents/dana-katisya', NULL, '8ZFm6TrBdM3ZbhqCSKdpqr8FA4l5I2xvbylgSkSN', NULL, '2026-06-23 09:07:16', NULL),
(245, '176.31.139.11', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/agents/dana-katisya', NULL, 'IZY0duBelnwagwhRoRdPug02JL5p9etMyy0HlXXx', NULL, '2026-06-23 09:08:16', NULL),
(246, '51.68.247.213', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/locations/eastleigh', NULL, 'NmkkjKpIArjviSNLqtZCUTPqXdpiIMBA59EO4QN8', NULL, '2026-06-23 09:35:37', NULL),
(247, '159.89.119.191', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'http://www.linsiproperties.co.ke', NULL, 'OL2CUqtxSbiLegzOONpnlMJdRk93oyU0Zngn404V', NULL, '2026-06-23 09:36:57', NULL),
(248, '159.89.119.191', 'Mozilla/5.0 (X11; Linux x86_64; rv:142.0) Gecko/20100101 Firefox/142.0', 'https://www.linsiproperties.co.ke', NULL, 'nmS1j857bMhq84ACvtvmdTT5cmTgx6JzKvJymZIN', NULL, '2026-06-23 09:37:02', NULL),
(249, '51.68.247.221', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/locations/eastleigh', NULL, '5i3zWcbvW4Oo3cwsWuKDQhTZ7VrpZyRE7g2E9RR0', NULL, '2026-06-23 09:40:16', NULL),
(250, '41.90.172.95', 'Mozilla/5.0 (iPhone; CPU iPhone OS 26_0_1 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) CriOS/149.0.7827.137 Mobile/15E148 Safari/604.1', 'https://www.linsiproperties.co.ke', NULL, 'qsnljcJgrarJPdc6J6JBgpLuJsyfzW33VQozRowB', NULL, '2026-06-23 10:50:59', NULL),
(251, '92.222.104.211', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/locations/cbd', NULL, 'Bdi9lbeAqV1Bqmtf2cqkPt593cHIa4RlgVB5fb4s', NULL, '2026-06-23 11:06:57', NULL),
(252, '94.23.188.195', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/locations/cbd', NULL, 'HBA0byYwK9z8Nw1wnK3By0XJsOLc9JBfJRoMofzs', NULL, '2026-06-23 11:09:38', NULL),
(253, '94.23.188.213', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/locations/karen', NULL, 'jcFaOMv3yjOKdQeXxh6TQVK3i0FLijDwSEYVEjh0', NULL, '2026-06-23 15:33:52', NULL),
(254, '94.23.188.201', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/locations/karen', NULL, '4yF1kYGqTJVRAimiDzgHZ48QX8CwEEoU1OAVAOr6', NULL, '2026-06-23 15:37:17', NULL),
(255, '192.36.109.70', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.3', 'http://linsiproperties.co.ke', NULL, 'YU3GNbB9vSamtd7ssnkamw5ZwkSY9BsOgKKYnBvF', NULL, '2026-06-24 09:43:22', NULL),
(256, '185.12.148.78', 'Mozilla/5.0 (Linux; Android 14; SM-S901B) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.6099.280 Mobile Safari/537.36 OPR/80.4.4244.7786', 'http://linsiproperties.co.ke', NULL, 'QWYlyk4HsRicialsoHzP7Q6HesiWEw8wSWCK6EI3', NULL, '2026-06-24 14:53:28', NULL),
(257, '15.235.27.90', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke', NULL, 'BJMmZkq3mdETT0VkgWh9yth5a1pDpcTGBqr1cfJc', NULL, '2026-06-24 17:00:11', NULL),
(258, '54.144.190.193', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/136.0.0.0 Safari/537.36', 'https://www.linsiproperties.co.ke', NULL, '4B33h5xzp1JmGEkFOQ0c8r3idf8VGZcIqVoioO5h', NULL, '2026-06-25 07:46:29', NULL),
(259, '180.153.236.217', 'User-Agent:Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 Edg/140.0.0.0; 360Spider', 'http://linsiproperties.co.ke', 'http://linsiproperties.co.ke/', 'W0oplo1tVr5q5olpdxkJIdUaU08LMAu5DDubjd2N', NULL, '2026-06-25 09:44:36', NULL),
(260, '89.22.101.69', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/61.0.3163.100 Safari/537.36', 'http://linsiproperties.co.ke', NULL, 'RFxlEoMW88atCDmiWYLKoB6U3vvbslrKW651jnQq', NULL, '2026-06-25 15:44:27', NULL),
(261, '40.77.167.51', 'Mozilla/5.0 AppleWebKit/537.36 (KHTML, like Gecko; compatible; bingbot/2.0; +http://www.bing.com/bingbot.htm) Chrome/116.0.1938.76 Safari/537.36', 'https://linsiproperties.co.ke', NULL, '4ft9u9UUbTA560AkbNZS3pR3npw11mtatK1PDSs8', NULL, '2026-06-26 13:02:41', NULL),
(262, '68.233.37.50', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/135.0.0.0 Safari/537.36', 'http://linsiproperties.co.ke', NULL, '46MEZ0RwcV1kkBe1j6iWzy82BgdqDifOt4rNMCad', NULL, '2026-06-26 15:34:19', NULL),
(263, '68.233.37.50', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/135.0.0.0 Safari/537.36', 'http://linsiproperties.co.ke/about', 'http://linsiproperties.co.ke', '46MEZ0RwcV1kkBe1j6iWzy82BgdqDifOt4rNMCad', NULL, '2026-06-26 15:34:21', NULL),
(264, '68.233.37.50', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/135.0.0.0 Safari/537.36', 'http://linsiproperties.co.ke/locations', 'http://linsiproperties.co.ke/blog', '46MEZ0RwcV1kkBe1j6iWzy82BgdqDifOt4rNMCad', NULL, '2026-06-26 15:34:29', NULL),
(265, '68.233.37.50', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/135.0.0.0 Safari/537.36', 'http://linsiproperties.co.ke/contact', 'http://linsiproperties.co.ke/locations', '46MEZ0RwcV1kkBe1j6iWzy82BgdqDifOt4rNMCad', NULL, '2026-06-26 15:34:30', NULL),
(266, '52.167.144.181', 'Mozilla/5.0 AppleWebKit/537.36 (KHTML, like Gecko; compatible; bingbot/2.0; +http://www.bing.com/bingbot.htm) Chrome/116.0.1938.76 Safari/537.36', 'https://linsiproperties.co.ke/contact', NULL, 'giEvfhXZdK89TLvh97FaTUCBW8sxpXGFb1ZwQMvK', NULL, '2026-06-27 10:44:20', NULL),
(267, '94.23.188.204', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke', NULL, 'l2W9xNv3INAcH251gLH6u8YyuncfcP5Dlr2N8W7K', NULL, '2026-06-27 16:35:17', NULL),
(268, '34.224.5.136', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/109.0.0.0 Safari/537.36', 'https://www.linsiproperties.co.ke', NULL, 'gwcH0CF8DcWeX5g1iznD3pl9732G87B089F24jkn', NULL, '2026-06-27 21:37:50', NULL),
(269, '111.57.87.6', 'User-Agent:Mozilla/5.0 (Windows NT 6.1; WOW64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/50.0.2661.102 Safari/537.36', 'https://linsiproperties.co.ke', 'https://linsiproperties.co.ke/', 'bmXnjtiQsPTj8Z7PDq0KqlluI7QNkAFoPu1tVgGq', NULL, '2026-06-27 22:16:56', NULL),
(270, '106.117.154.49', 'User-Agent:Mozilla/5.0 (Windows NT 6.1; WOW64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/50.0.2661.102 Safari/537.36', 'https://linsiproperties.co.ke', 'https://linsiproperties.co.ke/', 'rTeeoqjyYfWiOnA3lLNDSPVPwFddurspkfyx5OBR', NULL, '2026-06-29 02:45:42', NULL),
(271, '180.153.236.5', 'User-Agent:Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 Edg/140.0.0.0; 360Spider', 'http://linsiproperties.co.ke', 'http://linsiproperties.co.ke/', 'ynEyv14oYgFwtPuYpi5fw1hHfHTFDvTPumfp8TYs', NULL, '2026-06-29 14:35:01', NULL),
(272, '180.153.236.85', 'User-Agent:Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 Edg/140.0.0.0; 360Spider', 'https://linsiproperties.co.ke', 'https://linsiproperties.co.ke/', 'Ep0TOicOHyFa02yHKY4Nzxgws8ddqv25hkQ2Q3fX', NULL, '2026-06-29 14:36:09', NULL),
(273, '180.153.236.132', 'User-Agent:Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 Edg/140.0.0.0; 360Spider', 'https://linsiproperties.co.ke', 'https://linsiproperties.co.ke/', 'PlkRkUkmZGsVlUJ1095nW7z5xSG7FJ0peZgWAT5r', NULL, '2026-06-29 15:18:33', NULL),
(274, '34.45.102.154', 'Mozilla/5.0 (compatible; CMS-Checker/1.0; +https://example.com)', 'http://linsiproperties.co.ke', NULL, 'h9KaSizSLn4ftCn6fgpxFiYyWy48gDdnvuc6vRYa', NULL, '2026-06-29 15:56:18', NULL),
(275, '102.218.124.134', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:152.0) Gecko/20100101 Firefox/152.0', 'http://linsiproperties.co.ke', NULL, 'kQoDD4No1EZH1yj37s46E1KT8KYCVPgOOC2IRs3i', NULL, '2026-06-29 16:01:01', NULL),
(276, '102.218.124.134', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:152.0) Gecko/20100101 Firefox/152.0', 'https://linsiproperties.co.ke', 'https://linsiproperties.co.ke/manage/properties/listings', 'JxkVs48quDmpKz58hdluBvAazPpaordmhiIjAdR9', 147, '2026-06-29 16:17:01', NULL),
(277, '102.218.124.134', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:152.0) Gecko/20100101 Firefox/152.0', 'https://linsiproperties.co.ke/properties/land-for-sale-ongata-rongai-behind-former-barclays-bank', 'https://linsiproperties.co.ke/', 'JxkVs48quDmpKz58hdluBvAazPpaordmhiIjAdR9', 147, '2026-06-29 16:17:12', NULL),
(278, '102.218.124.134', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:152.0) Gecko/20100101 Firefox/152.0', 'https://linsiproperties.co.ke/properties/land-for-sale-in-ongata-ringai-near-sgr-behind-ongata-royal-academy', 'https://linsiproperties.co.ke/', 'JxkVs48quDmpKz58hdluBvAazPpaordmhiIjAdR9', 147, '2026-06-29 16:19:10', NULL),
(279, '112.38.48.29', 'User-Agent:Mozilla/5.0 (Windows NT 6.1; WOW64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/50.0.2661.102 Safari/537.36', 'https://linsiproperties.co.ke', 'https://linsiproperties.co.ke/', 'VVXe6IPGqiIanvNEGeHJEGwj60cYTC0ICQ2e4Fil', NULL, '2026-06-30 09:36:48', NULL),
(280, '37.59.204.154', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke', NULL, 'GrNXImeavArmVcl7zyeErL0hZZg70QfHWusGsN11', NULL, '2026-06-30 16:12:30', NULL),
(281, '34.195.125.215', 'Mozilla/5.0 (X11; Linux x86_64; rv:130.0) Gecko/20100101 Firefox/130.0', 'http://linsiproperties.co.ke', NULL, 'DI7Nzqey06bzt1wAO6vN5sA385Y9tlzFAc9N2tg1', NULL, '2026-07-01 04:19:56', NULL),
(282, '149.56.150.240', 'Mozilla/5.0 (compatible; Dataprovider.com)', 'http://www.linsiproperties.co.ke', NULL, 'NKhhN5fM9Y3WhfyhBraDhulLfa61xIv6nCLTMXjq', NULL, '2026-07-01 04:30:03', NULL),
(283, '149.56.150.240', 'Mozilla/5.0 (compatible; Dataprovider.com)', 'https://www.linsiproperties.co.ke', NULL, 'Ae6vDkbPiHt8l0n9cJxB056uJVOwh4yDIO8uzZxU', NULL, '2026-07-01 04:30:20', NULL),
(284, '149.56.150.240', 'Mozilla/5.0 (compatible; Dataprovider.com)', 'http://www.linsiproperties.co.ke/contact', NULL, 'NKhhN5fM9Y3WhfyhBraDhulLfa61xIv6nCLTMXjq', NULL, '2026-07-01 04:30:23', NULL),
(285, '149.56.150.240', 'Mozilla/5.0 (compatible; Dataprovider.com)', 'http://www.linsiproperties.co.ke/about', NULL, 'NKhhN5fM9Y3WhfyhBraDhulLfa61xIv6nCLTMXjq', NULL, '2026-07-01 04:30:32', NULL),
(286, '149.56.150.240', 'Mozilla/5.0 (compatible; Dataprovider.com)', 'http://www.linsiproperties.co.ke/mortgage-calculator', NULL, 'NKhhN5fM9Y3WhfyhBraDhulLfa61xIv6nCLTMXjq', NULL, '2026-07-01 04:30:38', NULL),
(287, '149.56.150.240', 'Mozilla/5.0 (compatible; Dataprovider.com)', 'http://www.linsiproperties.co.ke', NULL, 'NKhhN5fM9Y3WhfyhBraDhulLfa61xIv6nCLTMXjq', NULL, '2026-07-01 04:30:40', NULL),
(288, '149.56.150.240', 'Mozilla/5.0 (compatible; Dataprovider.com)', 'http://www.linsiproperties.co.ke/for-sale', NULL, 'NKhhN5fM9Y3WhfyhBraDhulLfa61xIv6nCLTMXjq', NULL, '2026-07-01 04:30:43', NULL),
(289, '149.56.150.240', 'Mozilla/5.0 (compatible; Dataprovider.com)', 'http://www.linsiproperties.co.ke/for-rent', NULL, 'NKhhN5fM9Y3WhfyhBraDhulLfa61xIv6nCLTMXjq', NULL, '2026-07-01 04:30:45', NULL),
(290, '149.56.150.240', 'Mozilla/5.0 (Linux; Android 10; SM-G981B) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/80.0.3987.162 Mobile Safari/537.36', 'http://www.linsiproperties.co.ke', NULL, 'NKhhN5fM9Y3WhfyhBraDhulLfa61xIv6nCLTMXjq', NULL, '2026-07-01 04:30:49', NULL),
(291, '144.217.135.189', 'Mozilla/5.0 (compatible; Dataprovider.com)', 'https://www.linsiproperties.co.ke', NULL, 'WxIVPuK7zG009rNU0uwIsR3nXjDdbHhnIlHRwKqg', NULL, '2026-07-01 04:32:16', NULL),
(292, '51.75.162.18', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/102.0.0.0 Safari/537.36', 'http://linsiproperties.co.ke', NULL, 'UaQkAlLw2nsCxCbN2wuBu2B3SKAzfGVkVhAKybYn', NULL, '2026-07-01 06:21:27', NULL),
(293, '51.38.135.19', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/102.0.0.0 Safari/537.36', 'http://linsiproperties.co.ke/properties/4-bedroom-3-ensuite-bungalow-for-sale-in-ngong', 'http://linsiproperties.co.ke/', 'gdsJ6HYTvXryns7oyfczzbDohFqkBA2ODsaM2Dfu', NULL, '2026-07-01 06:21:33', NULL),
(294, '51.75.162.18', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/102.0.0.0 Safari/537.36', 'http://linsiproperties.co.ke/for-rent', 'http://linsiproperties.co.ke/', 'mSwOMBqWZV951CzS9ApGJkMGwckylWylONymJtbs', NULL, '2026-07-01 06:21:38', NULL),
(295, '54.37.10.247', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/102.0.0.0 Safari/537.36', 'http://linsiproperties.co.ke/properties/land-for-sale-in-ongata-ringai-near-sgr-behind-ongata-royal-academy', 'http://linsiproperties.co.ke/', '2X1LdfrCjUZ9b39Ub6efhfLpuKULJJd3LVOxootR', NULL, '2026-07-01 06:22:04', NULL),
(296, '117.182.131.144', 'User-Agent:Mozilla/5.0 (Windows NT 6.1; WOW64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/50.0.2661.102 Safari/537.36', 'https://linsiproperties.co.ke', 'https://linsiproperties.co.ke/', 'XW3IZO1HFYLUQ7Ys52uuB4Ja3s6s3zKCQcbPL23Y', NULL, '2026-07-01 06:41:33', NULL),
(297, '146.190.136.119', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'http://linsiproperties.co.ke', NULL, 'uosXSepOlE4qZerNKYEBHAjD1cDoya99w3QoIpr8', NULL, '2026-07-01 16:51:51', NULL),
(298, '146.190.136.119', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke', NULL, 'orAjJzC4oQMrLXGAonLpITc0ZA62oVjTEdF6VDez', NULL, '2026-07-01 16:51:55', NULL),
(299, '180.253.190.151', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36', 'https://linsiproperties.co.ke', NULL, 'nRVhZoF7bixG0RPFO11g0XwJsQuX668NoLjd2ao0', NULL, '2026-07-01 17:09:52', NULL),
(300, '120.239.54.142', 'User-Agent:Mozilla/5.0 (Windows NT 6.1; WOW64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/50.0.2661.102 Safari/537.36', 'https://linsiproperties.co.ke', 'https://linsiproperties.co.ke/', '0XvRjW9SfMMo1NtBI8F4zrZZeTbPboS0Fv8A0w9l', NULL, '2026-07-02 06:05:51', NULL),
(301, '180.153.236.207', 'User-Agent:Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 Edg/140.0.0.0; 360Spider', 'https://linsiproperties.co.ke', 'https://linsiproperties.co.ke/', 'wtlObaSqKLRYkTivJf8AUAgq3uAuDl6EfItUmJ33', NULL, '2026-07-02 10:50:22', NULL),
(302, '180.153.236.253', 'User-Agent:Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 Edg/140.0.0.0; 360Spider', 'http://linsiproperties.co.ke', 'http://linsiproperties.co.ke/', 'AcmBjNHTXyzG9XJZM5lfppfFDc8EaB3uHeJ3NEE2', NULL, '2026-07-02 10:52:01', NULL),
(303, '44.243.116.214', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/134.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke', NULL, 'hP1BOhDaXD8tFjLO2D4c078A1VoymgUZJKEjUh9V', NULL, '2026-07-02 12:44:22', NULL),
(304, '58.22.0.95', 'User-Agent:Mozilla/5.0 (Windows NT 6.1; WOW64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/50.0.2661.102 Safari/537.36', 'http://linsiproperties.co.ke', 'http://linsiproperties.co.ke/', 'GO5ttDaJyaq4y4THL8zOeaebrWD6Txp5E4ooRxXa', NULL, '2026-07-02 14:00:15', NULL),
(305, '34.145.175.174', 'Mozilla/5.0 (compatible; CMS-Checker/1.0; +https://example.com)', 'http://linsiproperties.co.ke', NULL, 'YGk08ZSImk0yuc9I78rz7JtXtPJAhoKbFWlhlENJ', NULL, '2026-07-02 15:20:51', NULL),
(306, '185.6.9.148', 'Mozilla/5.0 (Linux; U; Android 13; sk-sk; Xiaomi 11T Pro Build/TKQ1.220829.002) AppleWebKit/537.36 (KHTML, like Gecko) Version/4.0 Chrome/112.0.5615.136 Mobile Safari/537.36 XiaoMi/MiuiBrowser/14.4.0-g', 'http://linsiproperties.co.ke', NULL, 'jzeKz8OdoO24tHVAfgk9sCvTGxkqNOkq74MOhmLI', NULL, '2026-07-02 18:22:53', NULL),
(307, '192.121.135.39', 'Mozilla/5.0 (Linux; U; Android 13; sk-sk; Xiaomi 11T Pro Build/TKQ1.220829.002) AppleWebKit/537.36 (KHTML, like Gecko) Version/4.0 Chrome/112.0.5615.136 Mobile Safari/537.36 XiaoMi/MiuiBrowser/14.4.0-g', 'http://linsiproperties.co.ke/properties/4-bedroom-3-ensuite-bungalow-for-sale-in-ngong-kibiko-area', NULL, 'mslclFZikBva1UylmUb8NlMQUsa3XeUPw2JicUAr', NULL, '2026-07-02 18:23:05', NULL),
(308, '204.76.203.56', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/147.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke', NULL, 'dLIcvf8avze6iMHHxs8WAKrKkYhwALFmJBGgpqkf', NULL, '2026-07-03 07:57:15', NULL),
(309, '36.43.87.98', 'User-Agent:Mozilla/5.0 (Windows NT 6.1; WOW64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/50.0.2661.102 Safari/537.36', 'http://linsiproperties.co.ke', 'http://linsiproperties.co.ke/', 'p8o8ETIsI23ydRbIyAjTT4WIG93nkmzDFuqZqNr1', NULL, '2026-07-03 08:34:01', NULL),
(310, '157.122.172.92', 'User-Agent:Mozilla/5.0 (Windows NT 6.1; WOW64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/50.0.2661.102 Safari/537.36', 'https://linsiproperties.co.ke', 'https://linsiproperties.co.ke/', 'bwFf6ApkHOScPEjGiQvoXpVupHtNwj71PmaoYvCz', NULL, '2026-07-03 08:34:01', NULL),
(311, '41.90.172.208', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke', NULL, 'C9TcefkpGgig9QOxwGPwLmwh1lDjyf2HhvU7I95o', NULL, '2026-07-03 15:34:33', NULL),
(312, '41.90.172.208', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke', NULL, 'Gh96O2S4AIG66WSbGOvBITLFy79tWLiMDlWX0sAx', 147, '2026-07-03 15:39:42', NULL),
(313, '41.90.172.208', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke', 'https://linsiproperties.co.ke/', 'Gh96O2S4AIG66WSbGOvBITLFy79tWLiMDlWX0sAx', 147, '2026-07-03 15:39:44', NULL),
(314, '41.90.172.208', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke/properties/elegant-4-bedroom-all-ensuite-home-for-sale-rimpa-ongata-rongai', 'https://linsiproperties.co.ke/', 'Gh96O2S4AIG66WSbGOvBITLFy79tWLiMDlWX0sAx', 147, '2026-07-03 15:39:49', NULL),
(315, '41.90.172.208', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke', NULL, 'Gh96O2S4AIG66WSbGOvBITLFy79tWLiMDlWX0sAx', 147, '2026-07-03 15:51:02', NULL),
(316, '41.90.172.208', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke/properties/elegant-4-bedroom-all-ensuite-home-for-sale-rimpa-ongata-rongai', 'https://linsiproperties.co.ke/', 'Gh96O2S4AIG66WSbGOvBITLFy79tWLiMDlWX0sAx', 147, '2026-07-03 15:59:25', NULL),
(317, '41.90.172.208', 'WhatsApp/2.23.20.0', 'https://linsiproperties.co.ke/properties/elegant-4-bedroom-all-ensuite-home-for-sale-rimpa-ongata-rongai', NULL, 'qhmiJAWGz9UgvRYO5hHhvKPncgA7o3t01paWaBwg', NULL, '2026-07-03 15:59:36', NULL),
(318, '41.90.172.208', 'WhatsApp/2.23.20.0', 'https://linsiproperties.co.ke/properties/elegant-4-bedroom-all-ensuite-home-for-sale-rimpa-ongata-rongai', NULL, '63qVBIpKixC6pNhA3LjZRN7aAz7gaRsG9krCnpFG', NULL, '2026-07-03 15:59:37', NULL),
(319, '41.90.172.208', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Mobile Safari/537.36', 'https://linsiproperties.co.ke/properties/elegant-4-bedroom-all-ensuite-home-for-sale-rimpa-ongata-rongai', NULL, 'lr4CNWniTxDImpVLkB9AW4jSdQdUwSYOt0gcYCjO', NULL, '2026-07-03 16:07:48', NULL),
(320, '54.37.118.84', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke', NULL, '5YBdn8o3MpkSturSKIUJGM4Vw7hASzJwg4hMeeEC', NULL, '2026-07-03 16:12:44', NULL),
(321, '41.90.172.208', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Mobile Safari/537.36', 'https://linsiproperties.co.ke/properties/elegant-4-bedroom-all-ensuite-home-for-sale-rimpa-ongata-rongai', NULL, 'lr4CNWniTxDImpVLkB9AW4jSdQdUwSYOt0gcYCjO', NULL, '2026-07-03 16:23:09', NULL),
(322, '41.90.172.208', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Mobile Safari/537.36', 'https://linsiproperties.co.ke', 'https://linsiproperties.co.ke/properties/elegant-4-bedroom-all-ensuite-home-for-sale-rimpa-ongata-rongai', 'lr4CNWniTxDImpVLkB9AW4jSdQdUwSYOt0gcYCjO', NULL, '2026-07-03 16:23:18', NULL),
(323, '41.90.172.208', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Mobile Safari/537.36', 'https://linsiproperties.co.ke/for-sale', 'https://linsiproperties.co.ke/', 'lr4CNWniTxDImpVLkB9AW4jSdQdUwSYOt0gcYCjO', NULL, '2026-07-03 16:26:39', NULL),
(324, '41.90.172.208', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Mobile Safari/537.36', 'https://linsiproperties.co.ke/properties/elegant-4-bedroom-all-ensuite-home-for-sale-rimpa-ongata-rongai', 'https://linsiproperties.co.ke/for-sale', 'lr4CNWniTxDImpVLkB9AW4jSdQdUwSYOt0gcYCjO', NULL, '2026-07-03 16:26:46', NULL),
(325, '105.164.40.12', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Mobile Safari/537.36', 'https://linsiproperties.co.ke/properties/elegant-4-bedroom-all-ensuite-home-for-sale-rimpa-ongata-rongai', NULL, 'sUpNBJn9dAK8UKjXQ4rSLA75P42IDZ8uD3cBR90u', NULL, '2026-07-03 17:06:35', NULL),
(326, '105.164.40.12', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Mobile Safari/537.36', 'https://linsiproperties.co.ke/properties/elegant-4-bedroom-all-ensuite-home-for-sale-rimpa-ongata-rongai', NULL, 'AlhRfbTRKG6FczFf9uuPf1Mxp46Pz2Jk3aGMSUbK', NULL, '2026-07-03 17:06:35', NULL),
(327, '105.164.40.12', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Mobile Safari/537.36', 'https://linsiproperties.co.ke/properties/elegant-4-bedroom-all-ensuite-home-for-sale-rimpa-ongata-rongai', NULL, 'ZWzCKYLsfkVKCUpOwQxFTqXPOln9EzgoPyqrjF1g', NULL, '2026-07-03 19:49:17', NULL),
(328, '105.164.40.12', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Mobile Safari/537.36', 'https://linsiproperties.co.ke/properties/4-bedroom-3-ensuite-bungalow-for-sale-in-ngong-kibiko-area', 'https://linsiproperties.co.ke/properties/elegant-4-bedroom-all-ensuite-home-for-sale-rimpa-ongata-rongai', 'ZWzCKYLsfkVKCUpOwQxFTqXPOln9EzgoPyqrjF1g', NULL, '2026-07-03 19:50:05', NULL),
(329, '105.164.40.12', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Mobile Safari/537.36', 'https://linsiproperties.co.ke/properties/elegant-4-bedroom-all-ensuite-home-for-sale-rimpa-ongata-rongai', 'https://linsiproperties.co.ke/properties/4-bedroom-3-ensuite-bungalow-for-sale-in-ngong-kibiko-area', 'ZWzCKYLsfkVKCUpOwQxFTqXPOln9EzgoPyqrjF1g', NULL, '2026-07-03 19:50:13', NULL),
(330, '105.164.40.12', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Mobile Safari/537.36', 'https://linsiproperties.co.ke/properties/elegant-4-bedroom-all-ensuite-home-for-sale-rimpa-ongata-rongai', NULL, 'gjPqUMcA4K0pMqHf0kuwRspgZkEXFGVanYigKnmm', NULL, '2026-07-03 22:17:54', NULL),
(331, '223.74.126.121', 'User-Agent:Mozilla/5.0 (Windows NT 6.1; WOW64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/50.0.2661.102 Safari/537.36', 'http://linsiproperties.co.ke', 'http://linsiproperties.co.ke/', 'h0tlitc8uyoiItr94ggKeRrzzbhArTdt3f8rwmox', NULL, '2026-07-03 23:22:54', NULL),
(332, '102.204.12.166', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Mobile Safari/537.36', 'https://linsiproperties.co.ke/for-sale', NULL, 'V1g6Ej8J1pCpqkdNkMLSK4cvMjdOFfb4NhqKbjNl', NULL, '2026-07-04 05:23:13', NULL),
(333, '102.204.12.166', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Mobile Safari/537.36', 'https://linsiproperties.co.ke/properties/elegant-4-bedroom-all-ensuite-home-for-sale-rimpa-ongata-rongai', 'https://linsiproperties.co.ke/for-sale', 'V1g6Ej8J1pCpqkdNkMLSK4cvMjdOFfb4NhqKbjNl', NULL, '2026-07-04 05:25:11', NULL),
(334, '102.204.12.166', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Mobile Safari/537.36', 'https://linsiproperties.co.ke/properties/elegant-4-bedroom-all-ensuite-home-for-sale-rimpa-ongata-rongai', NULL, 'V1g6Ej8J1pCpqkdNkMLSK4cvMjdOFfb4NhqKbjNl', NULL, '2026-07-04 05:33:50', NULL),
(335, '102.204.12.166', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Mobile Safari/537.36', 'https://linsiproperties.co.ke', 'https://linsiproperties.co.ke/properties/elegant-4-bedroom-all-ensuite-home-for-sale-rimpa-ongata-rongai', 'V1g6Ej8J1pCpqkdNkMLSK4cvMjdOFfb4NhqKbjNl', NULL, '2026-07-04 05:36:06', NULL),
(336, '102.204.12.166', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Mobile Safari/537.36', 'https://linsiproperties.co.ke', 'https://linsiproperties.co.ke/', 'V1g6Ej8J1pCpqkdNkMLSK4cvMjdOFfb4NhqKbjNl', NULL, '2026-07-04 05:36:18', NULL),
(337, '102.204.12.166', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Mobile Safari/537.36', 'https://linsiproperties.co.ke/contact', 'https://linsiproperties.co.ke/', 'V1g6Ej8J1pCpqkdNkMLSK4cvMjdOFfb4NhqKbjNl', NULL, '2026-07-04 05:36:33', NULL),
(338, '102.204.12.166', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Mobile Safari/537.36', 'https://linsiproperties.co.ke/agents', 'https://linsiproperties.co.ke/contact', 'V1g6Ej8J1pCpqkdNkMLSK4cvMjdOFfb4NhqKbjNl', NULL, '2026-07-04 05:36:47', NULL),
(339, '102.204.12.166', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Mobile Safari/537.36', 'https://linsiproperties.co.ke/mortgage-calculator', 'https://linsiproperties.co.ke/agents', 'V1g6Ej8J1pCpqkdNkMLSK4cvMjdOFfb4NhqKbjNl', NULL, '2026-07-04 05:37:28', NULL),
(340, '102.204.12.166', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Mobile Safari/537.36', 'https://linsiproperties.co.ke/for-sale', 'https://linsiproperties.co.ke/mortgage-calculator', 'V1g6Ej8J1pCpqkdNkMLSK4cvMjdOFfb4NhqKbjNl', NULL, '2026-07-04 05:37:37', NULL),
(341, '102.204.12.166', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Mobile Safari/537.36', 'https://linsiproperties.co.ke', 'https://linsiproperties.co.ke/for-sale', 'V1g6Ej8J1pCpqkdNkMLSK4cvMjdOFfb4NhqKbjNl', NULL, '2026-07-04 05:37:44', NULL),
(342, '102.204.12.166', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Mobile Safari/537.36', 'https://linsiproperties.co.ke/about', NULL, 'V1g6Ej8J1pCpqkdNkMLSK4cvMjdOFfb4NhqKbjNl', NULL, '2026-07-04 05:37:56', NULL),
(343, '102.204.12.166', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Mobile Safari/537.36', 'https://linsiproperties.co.ke', 'https://linsiproperties.co.ke/about', 'V1g6Ej8J1pCpqkdNkMLSK4cvMjdOFfb4NhqKbjNl', NULL, '2026-07-04 05:38:15', NULL),
(344, '102.204.12.166', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Mobile Safari/537.36', 'https://linsiproperties.co.ke', 'https://linsiproperties.co.ke/', 'V1g6Ej8J1pCpqkdNkMLSK4cvMjdOFfb4NhqKbjNl', NULL, '2026-07-04 05:38:19', NULL),
(345, '102.204.12.166', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Mobile Safari/537.36', 'https://linsiproperties.co.ke/property-types', 'https://linsiproperties.co.ke/', 'V1g6Ej8J1pCpqkdNkMLSK4cvMjdOFfb4NhqKbjNl', NULL, '2026-07-04 05:38:21', NULL),
(346, '102.204.12.166', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Mobile Safari/537.36', 'https://linsiproperties.co.ke', 'https://linsiproperties.co.ke/property-types', 'V1g6Ej8J1pCpqkdNkMLSK4cvMjdOFfb4NhqKbjNl', NULL, '2026-07-04 05:38:23', NULL),
(347, '102.204.12.166', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Mobile Safari/537.36', 'https://linsiproperties.co.ke', 'https://linsiproperties.co.ke/property-types', 'V1g6Ej8J1pCpqkdNkMLSK4cvMjdOFfb4NhqKbjNl', NULL, '2026-07-04 05:42:12', NULL),
(348, '102.204.12.166', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Mobile Safari/537.36', 'https://linsiproperties.co.ke/properties/elegant-4-bedroom-all-ensuite-home-for-sale-rimpa-ongata-rongai', 'https://linsiproperties.co.ke/', 'V1g6Ej8J1pCpqkdNkMLSK4cvMjdOFfb4NhqKbjNl', NULL, '2026-07-04 05:42:22', NULL),
(349, '193.219.141.30', 'Go-http-client/1.1', 'http://linsiproperties.co.ke', NULL, 'HQv5VfXu8IKPDsRfZ2Kzn5uDkDQvHsFWKX4kYB3b', NULL, '2026-07-04 05:44:15', NULL),
(350, '198.244.242.209', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/property-types', NULL, 'PGIC08aXRnNUhgOHaTK2SVRqjRAWRwHJevMxZkDm', NULL, '2026-07-04 06:44:28', NULL),
(351, '198.244.226.17', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/properties', NULL, '7CSAiyAo3FUOGXNbU3KORld95ffRCLpFZamNX5vP', NULL, '2026-07-04 08:14:24', NULL),
(352, '51.195.215.93', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/contact', NULL, 'tPbp0WWdAzOPlgU9TyNRjejoK2tw2cs1B5OAKXbs', NULL, '2026-07-04 09:42:15', NULL),
(353, '198.244.168.141', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/for-sale', NULL, 'fjwq2JzFhQO3OyEqv2npru2CD0t4jvIxvj6cj9ml', NULL, '2026-07-04 11:14:04', NULL);
INSERT INTO `su_visitors_logs` (`id`, `ip_address`, `user_agent`, `visited_url`, `referrer_url`, `session_id`, `user_id`, `visit_time`, `country`) VALUES
(354, '198.244.168.27', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/about', NULL, 'hdFJZyZ6rPia6gL2rn41vzUh3IQ86KLnzBQosYnU', NULL, '2026-07-04 12:15:34', NULL),
(355, '51.195.215.212', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/mortgage-calculator', NULL, 'gwsWEP3NHZ7gw86y4fhxnluwk9REvxVfTb7SHe4d', NULL, '2026-07-04 15:12:23', NULL),
(356, '34.60.131.171', 'Mozilla/5.0 AppleWebKit/537.36 (KHTML, like Gecko); compatible; ShapBot/0.1.0', 'https://linsiproperties.co.ke/property-types/land', NULL, 'Wd8Zn2NGnrbwKM0IygOxiqhRbSZScV09QowyVt2L', NULL, '2026-07-04 16:01:17', NULL),
(357, '198.244.226.70', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/locations', NULL, 'kVMIVuG0MEk6H02maU9Qts3aPqv3fvZSdehOWUVF', NULL, '2026-07-04 16:40:43', NULL),
(358, '34.173.239.49', 'Mozilla/5.0 AppleWebKit/537.36 (KHTML, like Gecko); compatible; ShapBot/0.1.0', 'https://linsiproperties.co.ke/properties/4-bedroom-house-for-sale-rimpa-kwa-muthaura', NULL, '4e1mLvk9KPotXsF7czMHJiBC7qmc6HnHq1x7Y52n', NULL, '2026-07-04 16:49:41', NULL),
(359, '51.195.183.196', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/agents', NULL, '2gfqBN2f510l7f7PMXKCJtrHktVZATgJSdNvkFBw', NULL, '2026-07-04 17:10:09', NULL),
(360, '34.173.239.49', 'Mozilla/5.0 AppleWebKit/537.36 (KHTML, like Gecko); compatible; ShapBot/0.1.0', 'https://linsiproperties.co.ke/properties/4-bedroom-3-ensuite-bungalow-for-sale-in-ngong-kibiko-area', NULL, 'tNIu8tGZ31AtMKFZofux9FHG0rJMgud2DFrTXYZw', NULL, '2026-07-04 18:12:39', NULL),
(361, '34.56.168.230', 'Mozilla/5.0 AppleWebKit/537.36 (KHTML, like Gecko); compatible; ShapBot/0.1.0', 'https://linsiproperties.co.ke/contact', NULL, 'vyy0WBpge0iU93GOYvmbefBr9IjOQnFuUOnb9nYg', NULL, '2026-07-04 18:43:50', NULL),
(362, '34.60.131.171', 'Mozilla/5.0 AppleWebKit/537.36 (KHTML, like Gecko); compatible; ShapBot/0.1.0', 'https://linsiproperties.co.ke/properties/land-for-sale-in-ongata-rongai-near-kingdom-hall-road', NULL, 'uM1laohGjkdW0AUVb5xdz8p0beIKT83AUfcoQVCC', NULL, '2026-07-04 19:10:26', NULL),
(363, '34.60.131.171', 'Mozilla/5.0 AppleWebKit/537.36 (KHTML, like Gecko); compatible; ShapBot/0.1.0', 'https://linsiproperties.co.ke/properties/land-for-sale-ongata-rongai-behind-former-barclays-bank', NULL, 'ifhwliS3lZV0cPynTTkx7PGggO7mY9KLuwU6KeTK', NULL, '2026-07-04 19:42:03', NULL),
(364, '158.173.3.52', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', 'http://www.linsiproperties.co.ke', NULL, 'TpHoG0mP6f7vb8QqlMxKFle38wB6opMaouOFzmCp', NULL, '2026-07-05 01:10:44', NULL),
(365, '175.175.254.185', 'User-Agent:Mozilla/5.0 (Windows NT 6.1; WOW64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/50.0.2661.102 Safari/537.36', 'http://linsiproperties.co.ke', 'http://linsiproperties.co.ke/', 'ysNFvRggNUFXvYjlZcFM4kZ0gJV1mvy7oh7UjPZn', NULL, '2026-07-05 03:12:21', NULL),
(366, '180.153.236.5', 'User-Agent:Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36 Edg/140.0.0.0; 360Spider', 'http://linsiproperties.co.ke', 'http://linsiproperties.co.ke/', 'CdlkDhDLVf9ybyvqMhZnFJnG6cWyfzK1ZeRpKbpp', NULL, '2026-07-05 12:47:05', NULL),
(367, '34.68.88.27', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke/properties/land-for-sale-in-ongata-ringai-near-sgr-behind-ongata-royal-academy', NULL, 'sMNW618Mj1AXtyj1g2MTZ02932sxUZYUgoSANzsA', NULL, '2026-07-05 13:29:44', NULL),
(368, '34.173.239.49', 'Mozilla/5.0 AppleWebKit/537.36 (KHTML, like Gecko); compatible; ShapBot/0.1.0', 'https://linsiproperties.co.ke/properties/land-for-sale-in-rangau-ongata-rongai-near-kwa-chief', NULL, 'KgXW6FZAr1odiXNgpFQIVuftiPKnMo1rKOhE8cz9', NULL, '2026-07-05 18:13:43', NULL),
(369, '223.150.143.70', 'User-Agent:Mozilla/5.0 (Windows NT 6.1; WOW64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/50.0.2661.102 Safari/537.36', 'http://linsiproperties.co.ke', 'http://linsiproperties.co.ke/', 'hy3W11cfNtq6LxePpf38LN9PXn4FxY3Rq5ryLHzT', NULL, '2026-07-05 23:35:07', NULL),
(370, '93.123.109.105', '', 'https://linsiproperties.co.ke', NULL, 'qg59BuXePegwbgmUOqeoR1uKFLJu8Lu3YAMDuV2q', NULL, '2026-07-06 03:05:09', NULL),
(371, '93.123.109.105', '', 'http://linsiproperties.co.ke', NULL, '51mIe8fQ3E3QjodTSnRk1UhME00aeE7fZPKTc3gJ', NULL, '2026-07-06 03:05:23', NULL),
(372, '93.123.109.105', '', 'http://linsiproperties.co.ke', NULL, 'nE3UqyqB4RG9QcNRog0HcREFSrt0NrEh8wwq9Z5F', NULL, '2026-07-06 03:05:30', NULL),
(373, '93.123.109.105', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', 'http://linsiproperties.co.ke', NULL, 'byjEYAIy03MKpoe8UZPWKWiDNrxUAnPdoULCoqqj', NULL, '2026-07-06 03:05:48', NULL),
(374, '93.123.109.105', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36', 'http://linsiproperties.co.ke/?param=test%3Fcmd%3DCihmdW5jdGlvbigpewoJdHJ5IHsKCQl2YXIgY21kID0gImVjaG8gVlVMTl9URVNUIjsKCQl2YXIgcmVzdWx0ID0gcmVxdWlyZSgnY2hpbGRfcHJvY2VzcycpLmV4ZWNTeW5jKGNtZCwge2VuY29kaW5nOiAndXRmOCd9KTsKCQlyZXR1cm4gYnRvYShyZXN1bHQpOwoJfSBjYXRjaChlKSB7CgkJcmV0dXJuIGJ0b2EoZS50b1N0cmluZygpKTsKCX0KfSkoKQo%3D', NULL, 'tuazpTXn9lIjWyt6ltMe1nQ1qSayf9e9721VBgv2', NULL, '2026-07-06 03:06:49', NULL),
(375, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke', NULL, 'vGJqvEPE0zjMEOXGKN8rSRqfxqZcXPssJnB5uDiy', NULL, '2026-07-06 03:06:56', NULL),
(376, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/contact', NULL, 'jpiI2BBvzERakN8vYxv1m3G1s1u85tAYOuCk2vkf', NULL, '2026-07-06 03:07:13', NULL),
(377, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/property-types', NULL, 'BXeAaDcyjinTrtAAjkpZzXG2gZUK9fHdJvlqXwiX', NULL, '2026-07-06 03:07:13', NULL),
(378, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/locations', NULL, 'B7eHoIekbYWrvvEYXjYBi6H2RBF2x34MDvvm8BMB', NULL, '2026-07-06 03:07:13', NULL),
(379, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/mortgage-calculator', NULL, 'n8pZsvsJziJzBfEugOJQcZojdwnkOkdVyPDzd6d9', NULL, '2026-07-06 03:07:13', NULL),
(380, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/about', NULL, 'Ir0kfmjFxJSlvUxyHGWTxG6LWAiQ8P4KU49Fc8KJ', NULL, '2026-07-06 03:07:13', NULL),
(381, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/agents', NULL, '9uBnP9RG2d3Egf6K31xkPox9YuFwwQWtgmvG7pnF', NULL, '2026-07-06 03:07:13', NULL),
(382, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/search', NULL, 'WYaJPNUBRlhCTE5MmWacMqFurFftKoVb9DNJ5HRF', NULL, '2026-07-06 03:07:13', NULL),
(383, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/for-sale', NULL, '7RQ6aH8AELN6CgZKJq6VBXraeHzG5wvpPbBGtIvQ', NULL, '2026-07-06 03:07:13', NULL),
(384, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/for-rent', NULL, 'j6JW7S6WdJyXe9I4iC6rGGzZPG43MPAEFC4l45ig', NULL, '2026-07-06 03:07:13', NULL),
(385, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke', NULL, 'w6mK4xAHZa9wJqFdaG4VeHQzUQEr0cZ6I6JvuLUw', NULL, '2026-07-06 03:07:13', NULL),
(386, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties/land-for-sale-ongata-rongai-behind-former-barclays-bank', NULL, 'V7fqVa5rvptgVggDdlDoECyomK3i9aSNIoo4jgV2', NULL, '2026-07-06 03:07:16', NULL),
(387, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties/4-bedroom-bungalow-for-sale-ngong-gated-community', NULL, 'yIM4GhkCSewL5CHdjFr0fbFhSDtNL0nXXF61JzVD', NULL, '2026-07-06 03:07:16', NULL),
(388, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties/4-bedroom-house-for-sale-rimpa-kwa-muthaura', NULL, 'kY2gAeFwAAILPJnrzdoJGrzPiFC6s3Xc5Sr7vMMQ', NULL, '2026-07-06 03:07:16', NULL),
(389, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=kiserian', NULL, 'Owm678aoTv64GPSOY7hjELUQ2ficyT9GawXIKtYF', NULL, '2026-07-06 03:07:17', NULL),
(390, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=kitengela', NULL, 'RpkPqrtXtrMEpwNbvKfEze5WsP6tc2KmqDMjj86V', NULL, '2026-07-06 03:07:21', NULL),
(391, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=warehouse&town=kiserian', NULL, 'tg0CAigZoLVEZxx9LeyaMLo3RZ1Zqk2tm3Nn8T8B', NULL, '2026-07-06 03:07:21', NULL),
(392, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=house&town=kiserian', NULL, 'NXsFKxmkpTv6Ozi5wrt3nQhq5e2AyjbBcqYEhpNV', NULL, '2026-07-06 03:07:21', NULL),
(393, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=land&town=kiserian', NULL, 'k2lcCY9febwHcxawk7mUJNs2hYuA5osO7CCAnRs8', NULL, '2026-07-06 03:07:21', NULL),
(394, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=commercial&town=kiserian', NULL, 'GQQc0Q8QAQCgyWQ69DcSek8MjlMusdldytSMDFf3', NULL, '2026-07-06 03:07:22', NULL),
(395, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=kiserian&type=rent', NULL, 'uawR0V46aHpBJhbZloqhdSXrlgLhrfqChHLdEuGS', NULL, '2026-07-06 03:07:22', NULL),
(396, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/property-types/project', NULL, 'D7CTovUfG2c40vp9Pqj8k13h7NCC1uIp5Axx8KmO', NULL, '2026-07-06 03:07:23', NULL),
(397, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=townhouse&town=kiserian', NULL, 'GvAmlwWM564IUK3qPa8l5xVY2ZJ4JlkB1vkbpmKm', NULL, '2026-07-06 03:07:22', NULL),
(398, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=project&town=kiserian', NULL, 'REKnLdlJ155xbZzO5zHbnhWOE8iW35z1AfJgcOtC', NULL, '2026-07-06 03:07:23', NULL),
(399, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/property-types/commercial', NULL, 'IjQYProtd9Pg9cTJfS2FNXxGOseIVMFlhCJ8ZDVn', NULL, '2026-07-06 03:07:23', NULL),
(400, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=commercial', NULL, '9PG0teLlBEbGdTfdJa5FZ3Lr8POwuTuIsJie0m0P', NULL, '2026-07-06 03:07:24', NULL),
(401, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/property-types/townhouse', NULL, 'MyzfERcIadZkriTIASQLo5ggu68ERmIbxohXtV9x', NULL, '2026-07-06 03:07:24', NULL),
(402, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/locations/kitengela', NULL, 'MJYVhZrbCavgeimaltfKzHYJZcgcMrlemoSUx85p', NULL, '2026-07-06 03:07:24', NULL),
(403, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/property-types/house', NULL, '08Cc6stkoAMeTA56SO4LdIbmtAw1ImO2UmBySGME', NULL, '2026-07-06 03:07:24', NULL),
(404, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/property-types/warehouse', NULL, 'imRYT2tZI0GuwoWfABPEzY3l8oIIMmoGmQZY2ZuW', NULL, '2026-07-06 03:07:24', NULL),
(405, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/property-types/land', NULL, 'YvSs7jnW4rGjYU1icHxiRWu7Khl9qTL3UYpDzBp5', NULL, '2026-07-06 03:07:24', NULL),
(406, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties', NULL, 'NqSG0XksJXw4TZddUyGzxfUFwObYrhwRcMKu9LpO', NULL, '2026-07-06 03:07:24', NULL),
(407, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/about', NULL, 'ulZnoPldBRK6GrFRoEW8Bs83dBKFwDAmBTPxxvLy', NULL, '2026-07-06 03:07:24', NULL),
(408, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/locations/ongata-rongai', NULL, 'bJe6QsmOZ2dgVniOk2HceRTCazwfhiXIhd7dzRvd', NULL, '2026-07-06 03:07:25', NULL),
(409, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties/newly-built-apartment-for-sale-in-kiringiti-kiambu', NULL, 'JVsv47CDzEFXg58dyYraKXEAJYZe5nbnDWPUzIRU', NULL, '2026-07-06 03:07:25', NULL),
(410, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties/land-for-sale-in-rangau-ongata-rongai-near-kwa-chief', NULL, 'gzsgXg74gsXFptduXRiUwWlEOrTWMqwSyvbu4urN', NULL, '2026-07-06 03:07:25', NULL),
(411, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/property-types/apartment', NULL, 'SAZAPK21WXbO7T4PGsUPl2nvORXPBJwrNNvZ0ruA', NULL, '2026-07-06 03:07:25', NULL),
(412, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/agents', NULL, 'JGbAFJDwYVK2XtuGPbaQMemaZP8aeXbAsAhpmmO8', NULL, '2026-07-06 03:07:26', NULL),
(413, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/locations/langata', NULL, 'gphFzqQ0p3PStwO7q5c2T4RyfZ4yfRvp7VK4Ouyj', NULL, '2026-07-06 03:07:26', NULL),
(414, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=kitengela&type=rent', NULL, '5Y3holAiDPDIRGEIcR7TksarWIaole4QoT4TGFc6', NULL, '2026-07-06 03:07:26', NULL),
(415, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=project&town=kiserian', NULL, 'kdBX2nB9KF9756De6ZVLc2LwoJjnLkC8z9mKvw2V', NULL, '2026-07-06 03:07:26', NULL),
(416, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=land&town=kiserian', NULL, 'tsbWw2fnPbESNfH1CUsCGHMrruxPQGlii144GZtO', NULL, '2026-07-06 03:07:26', NULL),
(417, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=kiserian&type=rent', NULL, 'FSJIq8BygugEyKVy9ZwL0Msu7clZiqHji9H9v3Mu', NULL, '2026-07-06 03:07:26', NULL),
(418, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=commercial', NULL, 'po9wZMWc8FOPoe13tsPAUaN58d7dAazZhYp1TNgz', NULL, '2026-07-06 03:07:26', NULL),
(419, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=kilimani', NULL, 'yUpXzv5mLaSbyKHSSyQhGY5onEnMFD9ktSNTDvdO', NULL, '2026-07-06 03:07:27', NULL),
(420, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=commercial&town=kitengela', NULL, 'zEXNC6SIlnvZKRXRrSfqnGFeZBM6ktE06p3Zrr69', NULL, '2026-07-06 03:07:27', NULL),
(421, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=apartment&town=kiserian', NULL, '5u4flxU2hWwvoAX5APWNs1HzfgtyRgW2DExHbYXs', NULL, '2026-07-06 03:07:27', NULL),
(422, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=likoni', NULL, 'QSIj6fEgAW4i1EQSPnnNhrJG05gtW69s0kep1rxL', NULL, '2026-07-06 03:07:27', NULL),
(423, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=warehouse&town=kitengela', NULL, 'xUAm6sRBbBUcuTAh6NIAFgQhC7Wc5s5AgG3MfPxP', NULL, '2026-07-06 03:07:27', NULL),
(424, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=kitengela&type=sale', NULL, 'pEvmMhzYfC7MxYC4pwwmTxn9JSEDRBSLt6N858io', NULL, '2026-07-06 03:07:27', NULL),
(425, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=warehouse&town=kiserian', NULL, '3dJvBW011djtUC4anwZ7N6If8TJzaQwPkDV40edW', NULL, '2026-07-06 03:07:27', NULL),
(426, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=gilgil', NULL, 'A8LlKntS6Rf8mkjs8AWzrbjoxFU4YJi204j9PM3Q', NULL, '2026-07-06 03:07:28', NULL),
(427, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=kilimani', NULL, 're7vtWZjKsqHn9YetHRNunmIqeuij5g4nLLqylI5', NULL, '2026-07-06 03:07:28', NULL),
(428, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=gilgil', NULL, 'HobX7DjSHv8U4tdmTCZCdnlSLIPkafEhHEGK0Rmd', NULL, '2026-07-06 03:07:28', NULL),
(429, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/property-types/land', NULL, 'oa8VJwFM6lGO8TuJNJkEYrDiiwEXvnXsaEaphFhZ', NULL, '2026-07-06 03:07:32', NULL),
(430, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties', NULL, 'BT75GxAyltUzRaTkqXN6DEYbThM5VaBSUIO386oo', NULL, '2026-07-06 03:07:33', NULL),
(431, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=house&town=kiserian', NULL, 'yE4YTSg2nQrOFUiBg2xMHa2HOQyeyzjOu1A5q04Z', NULL, '2026-07-06 03:07:33', NULL),
(432, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=commercial&town=karen', NULL, 'HItpMOTeGVdoG3TDRUFBU3wFu8xCl11Piidpt9Ae', NULL, '2026-07-06 03:07:34', NULL),
(433, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=commercial&type=rent', NULL, 'mesTAnY6vffIRpeihkzgcwnoES9SkdnVvKrwxmca', NULL, '2026-07-06 03:07:34', NULL),
(434, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=townhouse&town=kiserian', NULL, 'qum4MmrNInwFgEOkMMwCGKRvEaebXkiuRL2y7Lgd', NULL, '2026-07-06 03:07:34', NULL),
(435, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=commercial&town=diani', NULL, 'y3DZ5sw2jqIQfybexrUfMfBONwr8IpiLl4bIgntc', NULL, '2026-07-06 03:07:34', NULL),
(436, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/locations/ongata-rongai', NULL, 'SX74AhyD3PKHYTGbO2oXBLWGA7olNXbwmhFuO8mh', NULL, '2026-07-06 03:07:34', NULL),
(437, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=commercial&type=sale', NULL, 'FwkkPzpubd1FsfwQcUR3zqKHtfrCMpz5lLA8s5KW', NULL, '2026-07-06 03:07:34', NULL),
(438, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=commercial&town=gilgil', NULL, 'ZpHXH836bIK6g45Wck55F6fyqi9QpTY9U01JPm8D', NULL, '2026-07-06 03:07:34', NULL),
(439, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=commercial&town=kiserian', NULL, 'pA9WIFx01xZh9lZeLwBOGL4RmUshdpHUTY0cU2dZ', NULL, '2026-07-06 03:07:34', NULL),
(440, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=kiserian&type=sale', NULL, 'kASfnDBxdK2bFEqoDFRrVb7gY7JgkTQrOeaj5SSM', NULL, '2026-07-06 03:07:34', NULL),
(441, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=commercial&town=githunguri', NULL, '3EEikOyz28gcUe374iSjttayVQbAPolVYCem9Ixd', NULL, '2026-07-06 03:07:35', NULL),
(442, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=commercial&town=eastleigh', NULL, 'auett9P58JJxMufI5V9MbmCr5gYqdDTLKXh1gacL', NULL, '2026-07-06 03:07:35', NULL),
(443, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=commercial&town=embakasi', NULL, 'Q6YQ7qAV9MWpxpI59f4bc9bjnzxHPv7hLMcbJKzb', NULL, '2026-07-06 03:07:35', NULL),
(444, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=commercial&town=bamburi', NULL, 'G94C3J1yA1bqcU9twbCa9Y6IMCtHaFv88Nm7okm3', NULL, '2026-07-06 03:07:35', NULL),
(445, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/property-types/apartment', NULL, 'pL7WxSL88bLqQEzITi0H3Rq9Djnrg1gUg9y6LDRW', NULL, '2026-07-06 03:07:35', NULL),
(446, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties/4-bedroom-3-ensuite-bungalow-for-sale-in-ngong-kibiko-area', NULL, 'rEcXh70bUB5RbqKUA7hYZGiuam8xB6sV9TakrSIy', NULL, '2026-07-06 03:07:35', NULL),
(447, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties/4-bedroom-3-ensuite-bungalow-for-sale-in-ngong', NULL, 'RKS0veJHJ5ZAhM9odLPSfaTG0K8CJXCq93XKjdpD', NULL, '2026-07-06 03:07:35', NULL),
(448, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=commercial&town=cbd', NULL, 'Y5ChSLX1LbuIlLYOzHNDagkl3gvjBZiT1ir6IrZG', NULL, '2026-07-06 03:07:35', NULL),
(449, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=apartment', NULL, 'YexyFxU9ghMBLthMaHTCOr0iQgt0BNDytY6uQrLI', NULL, '2026-07-06 03:07:35', NULL),
(450, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=warehouse&town=kiserian', NULL, 'EuF1MsUUtxGMgsefuFjm28ADD9zWxRKhJr3t8odD', NULL, '2026-07-06 03:07:35', NULL),
(451, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=kiserian&type=rent', NULL, 'FZXLY45S5NLI7q2ybfTrpxIh8VFK5tLJm9QkJwXk', NULL, '2026-07-06 03:07:36', NULL),
(452, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=project&town=kitengela&type=rent', NULL, 'CMWRjpH1CSSSmb3B4wYJMQxqCl06JnEhZhq8TvJq', NULL, '2026-07-06 03:07:38', NULL),
(453, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=bamburi&type=rent', NULL, 'wbRsEC3BUVIMdqd6uQAeHJ0pswn001S00ynoTx3a', NULL, '2026-07-06 03:07:38', NULL),
(454, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=milimani', NULL, 'WmsO0PvCii1fMNw2THP1kJwnAXE6bVtKge4xsV82', NULL, '2026-07-06 03:07:41', NULL),
(455, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=project&town=gilgil', NULL, 'YE9LPuUBD6cuv4DPuI4TWKatF2Ts1X28h3qrGsVB', NULL, '2026-07-06 03:07:41', NULL),
(456, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=warehouse&town=gilgil', NULL, 'PHjVKzieWT7OSqpdgDCMPfLgA0HDZv7yac35z0lz', NULL, '2026-07-06 03:07:41', NULL),
(457, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=likoni', NULL, '9fjVbsFYJfG4oFGwLFlmgwNfMjAOA7d5Tyk1MEzd', NULL, '2026-07-06 03:07:41', NULL),
(458, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=land&town=gilgil', NULL, '2Me5VWpygOjHtW0njfaApr6pxoVm7o3ix01OKzqE', NULL, '2026-07-06 03:07:41', NULL),
(459, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=apartment&town=gilgil', NULL, 'Y3GxMXBRUHzhaJBHfDt2iaW95ecWPPSmKsMTHhWd', NULL, '2026-07-06 03:07:41', NULL),
(460, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=townhouse&town=gilgil', NULL, '5KD7HZuRUNsLP2sF0or3fa9kwJsKlbElwpKQsPsa', NULL, '2026-07-06 03:07:41', NULL),
(461, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=commercial&town=gilgil', NULL, 'LymDkm7ybm0xEhroEGU5ZzI1UU5drM0oqvyJTYA4', NULL, '2026-07-06 03:07:42', NULL),
(462, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=warehouse&town=kitengela', NULL, '5X2iFjAaxfY8f1zPPQGcP1qviZA74OYvImg47ELJ', NULL, '2026-07-06 03:07:42', NULL),
(463, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=house&town=gilgil', NULL, 'kafdU1oS9Zb3goTTcKfAvI8ZFlZOptd3HFQ2Me6q', NULL, '2026-07-06 03:07:42', NULL),
(464, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=gilgil&type=sale', NULL, 'H2pAS7jGkf0jkIPvlRrO7XsXQ3Kckm8HvmuZaU0L', NULL, '2026-07-06 03:07:42', NULL),
(465, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=gilgil&type=rent', NULL, '90dBdKfDPEUgnxz6bf7cYbVe5KJQVNUEmptT9tUh', NULL, '2026-07-06 03:07:42', NULL),
(466, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=kitengela&type=sale', NULL, 'VjVEnWhbj8lnwjcdtyXzM4zIy0ejBwwlyoV4wEIY', NULL, '2026-07-06 03:07:42', NULL),
(467, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=commercial&town=kitengela', NULL, 'dK4YalvKBf8VViuVOqDLZgw6dhDrlfpQPyYSqsd1', NULL, '2026-07-06 03:07:42', NULL),
(468, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=warehouse&town=kiserian', NULL, 'DBasnx2u72UhQZNLA4EWI0lRhRAdAHLQaxJHemZH', NULL, '2026-07-06 03:07:42', NULL),
(469, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=kiserian&type=rent', NULL, 't6tweT1xWpWQQI0rzSNpIO9RgxAw3ObdGd355Ll8', NULL, '2026-07-06 03:07:43', NULL),
(470, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=townhouse&town=kiserian', NULL, 'JoREZenT6t4MDe8UbfcyJhCshteUMxEjj0g596Pg', NULL, '2026-07-06 03:07:43', NULL),
(471, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=apartment&town=kilimani', NULL, 'M2XUFMigv1wMw3ivtYZC2xnu2J2gm1jr9gRnxR1a', NULL, '2026-07-06 03:07:45', NULL),
(472, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=land&town=kilimani', NULL, 'D2ucPyaa5vok4Pzftk1lLCtKmVSdZxFEx83rknPQ', NULL, '2026-07-06 03:07:45', NULL),
(473, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=kilimani&type=rent', NULL, 'EX5hmw3vShBr6rrxTiHCQYqx4leGClCTpJVwc8U4', NULL, '2026-07-06 03:07:45', NULL),
(474, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=house&town=kilimani', NULL, 'X9vtOrlXeTGAEf5Uxm8LmIxarQKAdIkrtckoVlAF', NULL, '2026-07-06 03:07:45', NULL),
(475, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=makadara', NULL, 'W5p5RV9EjEXAPkFALiC66FuGb47FHkBZsmu8b1sp', NULL, '2026-07-06 03:07:46', NULL),
(476, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=townhouse&town=kilimani', NULL, '5aeAKxWAjni3Zqpa2iGG3lOOjjeakIbWSiUvmcFg', NULL, '2026-07-06 03:07:46', NULL),
(477, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=kisumu-cbd', NULL, 'eqMrV443xAsnbQdU4Ezyjeekk1NTf8b4XwP00QzY', NULL, '2026-07-06 03:07:46', NULL),
(478, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=cbd', NULL, 'nLyX9ZY0IrITHglQNabNAhLOKzTFmpS0xGpHIyit', NULL, '2026-07-06 03:07:46', NULL),
(479, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=limuru', NULL, '4HR30CxpfnEFgdwZY6kADDeoY7SOXuwsmmZG2AHC', NULL, '2026-07-06 03:07:46', NULL),
(480, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=kilimani&type=sale', NULL, 'gI4GtBihvDlzv4I9yy2sC5sr607l1HKuEXQMkPSQ', NULL, '2026-07-06 03:07:47', NULL),
(481, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=naivasha', NULL, 'WEbyqUJh3q4FBqKo4bWxqbjB7MZcaEi0jYm17nAA', NULL, '2026-07-06 03:07:47', NULL),
(482, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=thika', NULL, 'g5dolIo19Ui7gdRZAaOPBzYpVe8JINq3TCTA84KY', NULL, '2026-07-06 03:07:47', NULL),
(483, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=ruaraka', NULL, 'Uf7bx4I79DZZCpyrffV8OospKkhFuEsikwx9kVP9', NULL, '2026-07-06 03:07:47', NULL),
(484, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=nyali', NULL, 'h4uOks3f3AB8poUFiUxclDbW4b1qKsM4piLtXUEW', NULL, '2026-07-06 03:07:47', NULL),
(485, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=commercial&town=kilimani', NULL, 'Wqi0MnnPZOTYQ0brkBbhOxuxuDihPPbYloahjPVq', NULL, '2026-07-06 03:07:47', NULL),
(486, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=warehouse&town=kilimani', NULL, '66ycua7v0MmFXNPCsLsqLPku9bMHoK5HpxAlmthD', NULL, '2026-07-06 03:07:48', NULL),
(487, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=nakuru-town', NULL, 'Vy2zQ3BEWdz3TEPIokFfHEnk06W1az6oU2NDuPzT', NULL, '2026-07-06 03:07:48', NULL),
(488, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=cbd&type=rent', NULL, 'zr7hjRTcmAgibtx3jemjMtLPB9stGrRXDESHdk0P', NULL, '2026-07-06 03:07:48', NULL),
(489, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=langata', NULL, 'whtbaO9osvxkLCyovE6NE37VrlIBDyl4vwdbyGa9', NULL, '2026-07-06 03:07:48', NULL),
(490, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=ongata-rongai', NULL, 'ZcszZiVLg9CrzZ7BMzYKiEtiAIaaS2GhPWN0LaBr', NULL, '2026-07-06 03:07:48', NULL),
(491, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=commercial&type=rent', NULL, '2nxztxhTuIGGd4gJYgahdTAKXOUPb4h3TJmXoZQ4', NULL, '2026-07-06 03:07:48', NULL),
(492, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=diani&type=rent', NULL, 'Q6biFMNnHN5bRFcpBBTRuq70Qy8NFE0nmKmY3tX9', NULL, '2026-07-06 03:07:49', NULL),
(493, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=ngong', NULL, 'L6Qe6yOLlDXHvF8S6L4wACH5tyuu8t7i6GzXdaTM', NULL, '2026-07-06 03:07:49', NULL),
(494, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=commercial&town=eastleigh', NULL, '1HClxD9jksrwWBp2TmOqmZJH73vYl8CTxZ8hDBcP', NULL, '2026-07-06 03:07:49', NULL),
(495, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=house&town=gilgil', NULL, 'fzfYpMGUZ0V3CDY4qATOT3FOdf5jyoFoV3kX6oZH', NULL, '2026-07-06 03:07:49', NULL),
(496, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=house&town=kitengela&type=rent', NULL, 'vdqWaK3nt7kuKhAadzUjbn7k9W7YjVPRaS9V7cnY', NULL, '2026-07-06 03:07:50', NULL),
(497, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=commercial&town=gilgil', NULL, 'hqeEoQBwWFzyzZsAxC74TkfpSEdpMzN7G2KyJurj', NULL, '2026-07-06 03:07:50', NULL),
(498, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=gilgil&type=sale', NULL, '4XAxxGJVoH3H95OTefVNK18C5jYZwe92Y8yGjblc', NULL, '2026-07-06 03:07:50', NULL),
(499, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=limuru', NULL, 'ze9JMoxKHFykv3SEs6tVevPfM8ue30bh5TOhj6zt', NULL, '2026-07-06 03:07:50', NULL),
(500, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=bamburi&type=rent', NULL, 'SrxW8NMTqDty4kLFmPp9UBxcSqHsb0pAkYO9Jno3', NULL, '2026-07-06 03:07:51', NULL),
(501, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=langata', NULL, 'CaTdGD5r8GYm6lgExHAiIm0bKQMjWdsPwzeAMEWV', NULL, '2026-07-06 03:07:51', NULL),
(502, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=thika', NULL, 'ZWYxIka3EbChtMPzWlW1FEeZIevNkJxtpc3KtXYZ', NULL, '2026-07-06 03:07:51', NULL),
(503, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=project&town=kitengela&type=rent', NULL, 'sMoYUcEMgZO10o1zh8FxdGi353hMtd4a0hpvbHeb', NULL, '2026-07-06 03:07:51', NULL),
(504, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=commercial&town=bamburi', NULL, 'eWSic3wejDBaOdbr91V78JEQHB8GRQ1WE0nNRdp6', NULL, '2026-07-06 03:07:51', NULL),
(505, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=cbd&type=rent', NULL, 'wlZJ2lttvb82hYDndcfn1V7Q2DuupE9cJoZhWLzT', NULL, '2026-07-06 03:07:51', NULL),
(506, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=commercial&type=rent', NULL, 'mqYMnwTYnfLxNdJZTr07eWwdnaWU611YLWy1IeCb', NULL, '2026-07-06 03:07:51', NULL),
(507, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=nakuru-town', NULL, 'lbMNW7khybmoDAvGNyVkiR5hb5lAU3ezdLq1O77P', NULL, '2026-07-06 03:07:51', NULL),
(508, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=nyali', NULL, 'oXSSSyRMKXymWaEKUcHENGk8vIcaORgsrU5yQpma', NULL, '2026-07-06 03:07:51', NULL),
(509, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=apartment&town=gilgil', NULL, 'D05l6RaFi57GAT9saksvy06IriFjbB5eUIUG0vn5', NULL, '2026-07-06 03:07:52', NULL),
(510, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=commercial&town=embakasi', NULL, 'mCl74Usbzf4Q3gqI6uhlgfWltAgQBduPFjcZWG1B', NULL, '2026-07-06 03:07:52', NULL),
(511, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=land&town=gilgil', NULL, 'QZvc8E9jkaNIX0fbg49Vb4E6pUTA7OB0Owmyt1yL', NULL, '2026-07-06 03:07:52', NULL),
(512, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=nakuru-town', NULL, 'Fm4dShJZEt5qYyh3DPmrGWtL8RXN1soQ8T7C0lwi', NULL, '2026-07-06 03:07:52', NULL),
(513, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=diani&type=rent', NULL, 'swUm6YBtJiyDYdEdJUHFhcA0iJRXGb9aEzGCNnHh', NULL, '2026-07-06 03:07:52', NULL),
(514, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=westlands', NULL, 'u7eqjBK5BdxkPL4dPcWWj6Hjzmr4R2P2PgVyNCMw', NULL, '2026-07-06 03:07:52', NULL),
(515, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=project&town=kilimani', NULL, 'Lo7UOY2Gxge51yXcbbOnfmlJgQE3C8PVWsgqr5ck', NULL, '2026-07-06 03:07:53', NULL),
(516, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=house&town=kitengela&type=rent', NULL, 'P39gXaKsz5VKdR7ZCwz6egu9BazeiLcLxeiuyUOp', NULL, '2026-07-06 03:07:53', NULL),
(517, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=warehouse&town=kitengela&type=rent', NULL, '4UUIkpYhMbj7X4J7hcDMiQJnq3Z8grZVB05fTuL3', NULL, '2026-07-06 03:07:54', NULL),
(518, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=mombasa-island', NULL, 'WCyO5ty1csKvJwe1wcQtNbSlh0wcXEpLj581jrPZ', NULL, '2026-07-06 03:07:54', NULL),
(519, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=house&town=kitengela&type=rent', NULL, 'Tl8KkMyf91iWdrwcr2dB4DbJaXf5IMVBEAmwvbbX', NULL, '2026-07-06 03:07:54', NULL),
(520, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=commercial&type=sale', NULL, 'ljKIMo6440oPChp6LL94WAyy6uTNJ3k7i07Oh74c', NULL, '2026-07-06 03:07:55', NULL),
(521, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=apartment&town=kitengela&type=rent', NULL, 'UfRSGrMtyqmGyt7O9DQ4iKL9AqoHQJIKw2hS1y2E', NULL, '2026-07-06 03:07:54', NULL),
(522, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=nakuru-town', NULL, 'Bn5Y85racB2fn1UsybHwchWP3iKBd5EpFNYrsats', NULL, '2026-07-06 03:07:55', NULL),
(523, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=cbd', NULL, 'ifChbPXkQxDBUWmV2Sa1fcYmYJcrGAjH31ztB6sd', NULL, '2026-07-06 03:07:55', NULL),
(524, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=commercial&town=bamburi', NULL, '3O4iS8kq60MO4fBPcvUhUV5cTE7LpqXjJhD1uJPu', NULL, '2026-07-06 03:07:55', NULL),
(525, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=commercial&town=embakasi', NULL, 'n8ZRLb2sAg6dhhgBGUkrrFCVDnXoUVoplK6jkkUx', NULL, '2026-07-06 03:07:55', NULL),
(526, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=nyali', NULL, 'Y9EiAg3WE4VzuqOyqIAmmvzOq2MMsNlgrGh9VSCs', NULL, '2026-07-06 03:07:55', NULL),
(527, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=langata', NULL, 'MrKaa9g2X4G4b1BWpZtyNYU3gFtzbeAvEC2atbzs', NULL, '2026-07-06 03:07:55', NULL),
(528, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=project&town=kitengela&type=rent', NULL, 'pF9XLGpcmyxh1TVa7p0sIJDBemPNOfTOCOpP1atx', NULL, '2026-07-06 03:07:55', NULL),
(529, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=eastleigh&type=rent', NULL, 'BnbGR3jO1aSz1DhudLcm1F9rCiSklI8ZOoYuacAs', NULL, '2026-07-06 03:07:55', NULL),
(530, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=embakasi&type=rent', NULL, 'Az7Xju3gVwNfc2CAsQJUfuTLJARmFrx9TZMkkqWy', NULL, '2026-07-06 03:07:55', NULL),
(531, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=diani&type=rent', NULL, 'BXt8KjB9WXBTNwv5keAYfV4LKrYRPQuI1WWdQuTp', NULL, '2026-07-06 03:07:55', NULL),
(532, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=commercial&town=kiambu-town', NULL, '0hUHrp4iodvD1j4chbEdPZixWXWGmVzCzdPNlfvF', NULL, '2026-07-06 03:07:56', NULL),
(533, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=westlands', NULL, '7BeFOMY4nTse8TIEUWKjtXg9Jl2jSEbPQSLvmYaH', NULL, '2026-07-06 03:07:56', NULL),
(534, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=commercial&town=langata', NULL, 'A7WGDiSj3hsp9W53uYAf42CVXi5ZNkDXTmhjVQSP', NULL, '2026-07-06 03:07:57', NULL),
(535, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=commercial&town=kasarani', NULL, 'hKojbuBeIryLUEiYW5YFUMWxxLVvOK0eVIpbwvNA', NULL, '2026-07-06 03:07:58', NULL),
(536, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=githunguri&type=rent', NULL, 'UEcUVXEB8IviCDYlwu4vrFeG474lTAlru7B9KTFL', NULL, '2026-07-06 03:07:58', NULL),
(537, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=commercial&town=limuru', NULL, 'vxHI4EUEyT1mm56Ux5NiZ3FYjLJ5SUahLE2qEDa0', NULL, '2026-07-06 03:07:58', NULL),
(538, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=mombasa-island', NULL, 'UVmQyph20OA92Zl7IVKlrF7fPNB3qIsnzlI2uT4s', NULL, '2026-07-06 03:07:58', NULL),
(539, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=commercial&town=kilimani', NULL, 'b0C6c5cIpPYd5AV3W91swBhFtuPiLAWCDXaivAZb', NULL, '2026-07-06 03:07:58', NULL),
(540, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=commercial&town=kitengela', NULL, '6eAKP4JGCvMZeNcw5nfMgNL1pUfJ49Drgu70xmLB', NULL, '2026-07-06 03:07:58', NULL),
(541, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=project&town=kilimani', NULL, 'Ge5BnOYlVPIrIFyvb6rIopr9I5DxsEgAzpvLOEC7', NULL, '2026-07-06 03:07:58', NULL),
(542, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=kisumu-cbd&type=rent', NULL, '1fHHBZ6whTVYsfxOcIQzDR8h6TqaKqCZY280qSxV', NULL, '2026-07-06 03:07:59', NULL),
(543, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=commercial&town=likoni', NULL, 'cPNA75hKrL2UCmznrmXMbzZw7Ub8GHc7pEZAEPbP', NULL, '2026-07-06 03:07:59', NULL),
(544, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=commercial&town=kiserian&type=rent', NULL, 'azY97HlSzGZ4hwOiDe9aYlhidFNo5ItqZ9Fdnebf', NULL, '2026-07-06 03:07:59', NULL),
(545, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=kiserian&type=rent', NULL, 'vucB9B2iYS5oSbXprmq5Nh75byzlV5ekuejW2M7c', NULL, '2026-07-06 03:07:59', NULL),
(546, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=apartment&town=kiserian&type=rent', NULL, 'TPtyYTsh26Jca5JQzWkBROistdUmEFQQ1w2Fv8iu', NULL, '2026-07-06 03:07:59', NULL),
(547, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=townhouse&town=kiserian&type=rent', NULL, '4jvuZTMn7GccnEJwKFGtOawWoB8cHrOBw3i16kZL', NULL, '2026-07-06 03:07:59', NULL);
INSERT INTO `su_visitors_logs` (`id`, `ip_address`, `user_agent`, `visited_url`, `referrer_url`, `session_id`, `user_id`, `visit_time`, `country`) VALUES
(548, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=cbd', NULL, 'krhaz0GpQcWkgYv8SwTMJ7aWnjC6itEaC0giuQ6V', NULL, '2026-07-06 03:08:00', NULL),
(549, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=commercial&town=kisumu-cbd', NULL, 'jAdCzvdepV3urDAH6X73to6gScIgFS5riu1gYs07', NULL, '2026-07-06 03:08:00', NULL),
(550, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=commercial&town=kiserian', NULL, 'XnSUC8nDPCdrLAOJsBG241U0CRcTqSRDqF59k2BX', NULL, '2026-07-06 03:08:00', NULL),
(551, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=langata&type=rent', NULL, 'MDrG0X77Rnj7UNfDeLchARkdycq9Ggbr5jmyYt5A', NULL, '2026-07-06 03:08:00', NULL),
(552, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=kiambu-town&type=rent', NULL, '9xnYdMaEyRpzNdqFD0HS32jSZa6MlUbOm8kGR28k', NULL, '2026-07-06 03:08:01', NULL),
(553, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=commercial&town=kiambu-town', NULL, 'YNTpCphpaLDOunTCyNKmAZhSvED5tNagGoujMmSn', NULL, '2026-07-06 03:08:01', NULL),
(554, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=warehouse&town=kitengela&type=rent', NULL, 'w091nntSRk2ZatAhUX8vyEMue5eQOpTkJliYvPaE', NULL, '2026-07-06 03:08:01', NULL),
(555, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=mamboleo', NULL, 'fvyDH6HUyVA0Fi6M7DKYLKCeZ9jPtLx3OP9RJ4D9', NULL, '2026-07-06 03:08:01', NULL),
(556, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=limuru&type=rent', NULL, 'DXtjYWxXhMHsTp545fkCvWy0e5F1uHNEyacHee3y', NULL, '2026-07-06 03:08:01', NULL),
(557, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=townhouse&town=kiserian&type=sale', NULL, 'GzHTrB3UaPH11NZJMyrdOTF07EtirnaTtdXYunSh', NULL, '2026-07-06 03:08:02', NULL),
(558, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=likoni&type=rent', NULL, 'ENVvinxac1x0zI1jVxmk3HMCyAIiElxCi6faNkQT', NULL, '2026-07-06 03:08:02', NULL),
(559, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=house&town=kiserian&type=rent', NULL, '9jyhoCoSmm8M3h1n64rI0GQ68HYrpIE6wXOTOuqQ', NULL, '2026-07-06 03:08:02', NULL),
(560, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=kiserian&type=rent', NULL, 'PYfP1hSRt89TheNSrhfrRqGVaMlS2HcByvFeEVea', NULL, '2026-07-06 03:08:02', NULL),
(561, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=townhouse&town=bamburi', NULL, 'G7JnB2VcHXJ3aYYaya8uuQJgWnkg5pVHMc30jL1F', NULL, '2026-07-06 03:08:02', NULL),
(562, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=kasarani&type=rent', NULL, 'MzDavw8mW1DlRIyo6HIvHDb57HAFw5QWEjBQco3d', NULL, '2026-07-06 03:08:02', NULL),
(563, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=gilgil&type=rent', NULL, 'jsd8WzuuHZoXLY7mHtI75iTbqhdwcNKS0l0hQMne', NULL, '2026-07-06 03:08:02', NULL),
(564, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=townhouse&town=kiserian&type=rent', NULL, 'CWqIGFxxSGuX1gtr0GbCeLqB1wYYgshgJUQYekOL', NULL, '2026-07-06 03:08:02', NULL),
(565, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=commercial&town=limuru', NULL, 'xREGzMremKnP2PHiOT8ZcFMaognGCl3AKXyiHClA', NULL, '2026-07-06 03:08:03', NULL),
(566, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=langata&type=rent', NULL, 'imwQP4WSfInSCJfhFnlNP48zrZbw6KQDRadDk1d1', NULL, '2026-07-06 03:08:03', NULL),
(567, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=apartment&town=kiserian&type=rent', NULL, 'SAbNTEqBT9Hyy8JzownU5S1oSLhewtOwQ26RFr5F', NULL, '2026-07-06 03:08:03', NULL),
(568, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=townhouse&town=kiserian&type=rent', NULL, 'he3TOkn1Sd8fPLkLfxUO2AmPiAfN7BpnAn1BCw6t', NULL, '2026-07-06 03:08:04', NULL),
(569, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=makadara&type=rent', NULL, 'T09kcG1nE8b4ifjraRylNFa4JGRfE6YCxi6BVA6u', NULL, '2026-07-06 03:08:04', NULL),
(570, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=kisumu-cbd&type=rent', NULL, '5ELTzqhIceIePLRfg0cro3K1gtUQpfUOe3kGxvE9', NULL, '2026-07-06 03:08:04', NULL),
(571, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=commercial&town=kisumu-cbd', NULL, '2mMC1BWTKGnwLNtCaL9VCWyAbYGg3WsWzWmsceR3', NULL, '2026-07-06 03:08:04', NULL),
(572, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=townhouse&town=cbd', NULL, 'A3JlCKG2CrKOKCbeXFql1zfnYkcTQ80Sd9GkYB16', NULL, '2026-07-06 03:08:04', NULL),
(573, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=townhouse&town=diani', NULL, 'EB7hK2jH3vRjpKxFzmxRkhpreCIOHOLRYVwUKmTv', NULL, '2026-07-06 03:08:04', NULL),
(574, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=langata&type=rent', NULL, 'PiwNuWecFMS0CCwRmbpuHEJV3v7DjpbylrElEWYH', NULL, '2026-07-06 03:08:04', NULL),
(575, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=townhouse&town=kiserian&type=rent', NULL, '50Q8jtLJLxmxhuS2JEDPHO2YBJYcFGKVVrFGUttK', NULL, '2026-07-06 03:08:05', NULL),
(576, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=commercial&town=kilimani', NULL, 'QqG8gCNaOWQeLx7i2P7UIKtJ7119gHmH21MhqFPp', NULL, '2026-07-06 03:08:05', NULL),
(577, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=commercial&town=kitengela', NULL, 'A0nMqpcdUiDKVIOCrRnzNIO1uvxnZvv5qS0X1ey3', NULL, '2026-07-06 03:08:05', NULL),
(578, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=kiserian&type=rent', NULL, '8fH7VSgtTEu54tdOSUY7syxdlHEbdeypTZO8UBJQ', NULL, '2026-07-06 03:08:06', NULL),
(579, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=townhouse&town=eastleigh', NULL, 'VHBQuThNSSEJkYr1WeCAuf1ilpFVj8F0f09tbapp', NULL, '2026-07-06 03:08:06', NULL),
(580, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=house&town=kiserian&type=rent', NULL, 'jpjtx95VsHo9muMyYEtZHtRoCQSovhKFCh0Vu6Uk', NULL, '2026-07-06 03:08:06', NULL),
(581, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=mamboleo', NULL, 'HXV7QDUtikTFMvurf4dJYWVCjW60pa1jjqXy8Gnc', NULL, '2026-07-06 03:08:06', NULL),
(582, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=eastleigh&type=rent', NULL, 'lfaJOMMs104aPFbDqBKQ9rLein2IyjE8qEAFgvYg', NULL, '2026-07-06 03:08:06', NULL),
(583, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=milimani&type=rent', NULL, 'wvzzesKucLxp9bpr3P4MFjw9VML6eAxF41oxXHQZ', NULL, '2026-07-06 03:08:06', NULL),
(584, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=townhouse&town=karen', NULL, 'IA0OyFtDwS0IGstYj8084LTf1WnkWeAUz4zOLPGk', NULL, '2026-07-06 03:08:06', NULL),
(585, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=kasarani&type=rent', NULL, 'b2IGrEk0LctgzQX62XluBtVTHQdTNqEiGk9mrhrQ', NULL, '2026-07-06 03:08:06', NULL),
(586, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=commercial&town=mamboleo', NULL, 'xbueQrRzo4pHB9ov7UIVrAu59FhtFbYGNlwLqRw4', NULL, '2026-07-06 03:08:06', NULL),
(587, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=commercial&town=limuru', NULL, 'AGG48SXr7xS8FJGgEPpcRu0fDAut7UgQS0C6opku', NULL, '2026-07-06 03:08:07', NULL),
(588, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=commercial&town=kiserian', NULL, 'eGbIZaCuNlOsKjqSTetdX2CfUoLgDLnMSi9rAqVD', NULL, '2026-07-06 03:08:07', NULL),
(589, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=commercial&town=kasarani', NULL, 'mFXdW9O5B57YtLc2pDOWiRByzz95rzUOWIgpvi0r', NULL, '2026-07-06 03:08:07', NULL),
(590, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=kitengela&type=rent', NULL, 'xFTSictwVwbuD2TXDFmzyP0MQ8dsNIrmQlnXhogM', NULL, '2026-07-06 03:08:07', NULL),
(591, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=townhouse&town=bamburi', NULL, '8DUB03C1SgkvUiMVd8lwkOe8UoTlm0x7ULciyg9N', NULL, '2026-07-06 03:08:08', NULL),
(592, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=kisumu-cbd&type=rent', NULL, '301JaVGvkbT87sGMsTB9dWGnXG4X9CzJ8ACFJHVi', NULL, '2026-07-06 03:08:08', NULL),
(593, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=ngong&type=rent', NULL, 'qzf6sOrI1BIis4cxAK5zqNPaKj57NU608YxjuQKp', NULL, '2026-07-06 03:08:08', NULL),
(594, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=nyali&type=rent', NULL, 'yuryFe6s08es4C4IQhz5R4KmzRB9G9WUdkzKTq3s', NULL, '2026-07-06 03:08:09', NULL),
(595, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=commercial&town=nyali', NULL, 'TRKZAWdaPGr8CaXsZRhJyf5c3dJEhg7BHMSx7DWS', NULL, '2026-07-06 03:08:09', NULL),
(596, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=townhouse&town=kilimani', NULL, 'TywIIc8NzEBSNOzNvBLRqXKt8ZxMqjIAefv07eev', NULL, '2026-07-06 03:08:09', NULL),
(597, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=commercial&town=ngong', NULL, 'R3XaJzaSLiCNKbM2kwz0WQwjRzeVd5lfvf8X5Fm5', NULL, '2026-07-06 03:08:09', NULL),
(598, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=commercial&town=ongata-rongai', NULL, 'UqkS5wyIK7PbXj5cV8M5CpNHs2JDB9cvmaYhXHNq', NULL, '2026-07-06 03:08:09', NULL),
(599, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=nakuru-town&type=rent', NULL, 'H7DgiQIBcnBbMdI0yoM6KmnOuizTv3YjexCxbW2d', NULL, '2026-07-06 03:08:09', NULL),
(600, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=ongata-rongai&type=rent', NULL, 'hIMnnc0GXD8Z0xOoKFyMplW6QLL7FkprdV3lNCFp', NULL, '2026-07-06 03:08:09', NULL),
(601, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=townhouse&town=langata', NULL, 'i1a8FAXAsyml8ejzEtDmHICd3nFC4TDpQEFSEdB7', NULL, '2026-07-06 03:08:10', NULL),
(602, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=townhouse&town=kisumu-cbd', NULL, '99kinDG5SAjuFpMg71yvfJCCTZKCm5Ia2RPchgjD', NULL, '2026-07-06 03:08:10', NULL),
(603, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?town=south-b-south-c&type=rent', NULL, 'c6SgkIRDhs8PdCVJeoXyMVHvvw5RxRMVUFywRx5j', NULL, '2026-07-06 03:08:10', NULL),
(604, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=commercial&town=south-b-south-c', NULL, '644ONzvKl30esRIbW3m6oG1Xx1Q5tO0gkJQeDze9', NULL, '2026-07-06 03:08:22', NULL),
(605, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=project&town=nyali&type=rent', NULL, 'MmPuTpn2yV73La5kb8U19CeJyhXxX3lXk8Big2fT', NULL, '2026-07-06 03:08:22', NULL),
(606, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=project&town=ngong&type=rent', NULL, 'I2Wb6wFZyDACiqlHDTQorqjQuJ0XQ5KsCwmSqc0m', NULL, '2026-07-06 03:08:23', NULL),
(607, '93.123.109.105', 'Mozilla/5.0 (Windows NT 6.1; Win64; x64; rv:47.0) Gecko/20100101 Firefox/47.0', 'http://linsiproperties.co.ke/properties?category=project&town=nyali', NULL, 'lF1OIoVjBMUzvVfZ765tLanwiywLbg5UfkS4rpFn', NULL, '2026-07-06 03:08:24', NULL),
(608, '192.71.38.71', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/121.0.0.0 Safari/537.3', 'http://linsiproperties.co.ke', NULL, 'IE9TlCquxUvArNkV0Tjj66Vkq9XKLNt6NjuGdxGm', NULL, '2026-07-06 05:36:56', NULL),
(609, '51.195.215.214', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke/properties/elegant-4-bedroom-all-ensuite-home-for-sale-rimpa-ongata-rongai', NULL, 'y11HR4bgEjAgLFoikwjjf3wj3KSOOF8Av2cTftDz', NULL, '2026-07-06 06:33:05', NULL),
(610, '102.218.124.134', 'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Mobile Safari/537.36', 'https://linsiproperties.co.ke/properties/elegant-4-bedroom-all-ensuite-home-for-sale-rimpa-ongata-rongai', NULL, 'aWrv0pdrTMdX9pIgxCc0Uj7pcY3VWwORBO4qXWPl', NULL, '2026-07-06 10:19:30', NULL),
(611, '198.244.242.171', 'Mozilla/5.0 (compatible; AhrefsBot/7.0; +http://ahrefs.com/robot/)', 'https://linsiproperties.co.ke', NULL, 'ReJS3jP7Uza48OkERKKIpDBPtjnVXqsglit8VY8y', NULL, '2026-07-06 16:08:18', NULL),
(612, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke', NULL, 'Cb38vVcxdJfM0MSNfMrda9rKdP9dwJFPvSVcGxPV', NULL, '2026-07-06 20:24:45', NULL),
(613, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke', 'https://linsiproperties.co.ke/', 'Cb38vVcxdJfM0MSNfMrda9rKdP9dwJFPvSVcGxPV', NULL, '2026-07-06 20:25:08', NULL),
(614, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke/properties/4-bedroom-house-for-sale-rimpa-kwa-muthaura', 'https://linsiproperties.co.ke/', 'Cb38vVcxdJfM0MSNfMrda9rKdP9dwJFPvSVcGxPV', NULL, '2026-07-06 20:25:27', NULL),
(615, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke', 'https://linsiproperties.co.ke/properties/4-bedroom-house-for-sale-rimpa-kwa-muthaura', 'Cb38vVcxdJfM0MSNfMrda9rKdP9dwJFPvSVcGxPV', NULL, '2026-07-06 20:25:49', NULL),
(616, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke', 'https://linsiproperties.co.ke/', 'Cb38vVcxdJfM0MSNfMrda9rKdP9dwJFPvSVcGxPV', NULL, '2026-07-06 20:25:57', NULL),
(617, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke/properties/elegant-4-bedroom-all-ensuite-home-for-sale-rimpa-ongata-rongai', 'https://linsiproperties.co.ke/', 'Cb38vVcxdJfM0MSNfMrda9rKdP9dwJFPvSVcGxPV', NULL, '2026-07-06 20:26:18', NULL),
(618, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke', 'https://linsiproperties.co.ke/properties/elegant-4-bedroom-all-ensuite-home-for-sale-rimpa-ongata-rongai', 'Cb38vVcxdJfM0MSNfMrda9rKdP9dwJFPvSVcGxPV', NULL, '2026-07-06 20:26:24', NULL),
(619, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke/for-rent', 'https://linsiproperties.co.ke/', 'Cb38vVcxdJfM0MSNfMrda9rKdP9dwJFPvSVcGxPV', NULL, '2026-07-06 20:26:27', NULL),
(620, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke/properties/newly-built-apartment-for-sale-in-kiringiti-kiambu', 'https://linsiproperties.co.ke/for-rent', 'Cb38vVcxdJfM0MSNfMrda9rKdP9dwJFPvSVcGxPV', NULL, '2026-07-06 20:26:29', NULL),
(621, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke', 'https://linsiproperties.co.ke/properties/newly-built-apartment-for-sale-in-kiringiti-kiambu', 'Cb38vVcxdJfM0MSNfMrda9rKdP9dwJFPvSVcGxPV', NULL, '2026-07-06 20:27:05', NULL),
(622, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke/properties/land-for-sale-in-ongata-ringai-near-sgr-behind-ongata-royal-academy', 'https://linsiproperties.co.ke/', 'Cb38vVcxdJfM0MSNfMrda9rKdP9dwJFPvSVcGxPV', NULL, '2026-07-06 20:27:58', NULL),
(623, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke', 'https://linsiproperties.co.ke/properties/land-for-sale-in-ongata-ringai-near-sgr-behind-ongata-royal-academy', 'Cb38vVcxdJfM0MSNfMrda9rKdP9dwJFPvSVcGxPV', NULL, '2026-07-06 20:32:15', NULL),
(624, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke/properties/prime-14-acre-plot-for-sale-asyana-gardens-ongata-rongai', 'https://linsiproperties.co.ke/manage/properties/listings/12/edit', 'aIw3lhyc0631kCNYfuOEGEtynzdpD4FmlpGn3JyG', 147, '2026-07-06 20:47:06', NULL),
(625, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke/properties/prime-14-acre-plot-for-sale-asyana-gardens-ongata-rongai', 'https://linsiproperties.co.ke/manage/properties/listings/12/edit', 'aIw3lhyc0631kCNYfuOEGEtynzdpD4FmlpGn3JyG', 147, '2026-07-06 20:47:17', NULL),
(626, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke', 'https://linsiproperties.co.ke/properties/prime-14-acre-plot-for-sale-asyana-gardens-ongata-rongai', 'aIw3lhyc0631kCNYfuOEGEtynzdpD4FmlpGn3JyG', 147, '2026-07-06 20:47:39', NULL),
(627, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke/property-types/land', 'https://linsiproperties.co.ke/', 'aIw3lhyc0631kCNYfuOEGEtynzdpD4FmlpGn3JyG', 147, '2026-07-06 20:47:51', NULL),
(628, '102.204.12.166', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'https://linsiproperties.co.ke', 'https://linsiproperties.co.ke/property-types/land', 'aIw3lhyc0631kCNYfuOEGEtynzdpD4FmlpGn3JyG', 147, '2026-07-06 20:48:09', NULL),
(629, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'http://localhost/linsiproperties', NULL, 't0gKpKDuzQAuWRIeoKFiBYOS7mTmbanD90pgzNva', NULL, '2026-07-06 21:58:14', NULL),
(630, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'http://localhost/linsiproperties', NULL, 't0gKpKDuzQAuWRIeoKFiBYOS7mTmbanD90pgzNva', NULL, '2026-07-06 21:59:08', NULL),
(631, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'http://localhost/linsiproperties/property-types/commercial', 'http://localhost/linsiproperties/', 't0gKpKDuzQAuWRIeoKFiBYOS7mTmbanD90pgzNva', NULL, '2026-07-06 21:59:53', NULL),
(632, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'http://localhost/linsiproperties', 'http://localhost/linsiproperties/property-types/commercial', 't0gKpKDuzQAuWRIeoKFiBYOS7mTmbanD90pgzNva', NULL, '2026-07-06 21:59:56', NULL),
(633, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'http://localhost/linsiproperties/for-rent', 'http://localhost/linsiproperties/', 't0gKpKDuzQAuWRIeoKFiBYOS7mTmbanD90pgzNva', NULL, '2026-07-06 21:59:58', NULL),
(634, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'http://localhost/linsiproperties', 'http://localhost/linsiproperties/for-rent', 't0gKpKDuzQAuWRIeoKFiBYOS7mTmbanD90pgzNva', NULL, '2026-07-06 22:00:02', NULL),
(635, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'http://localhost/linsiproperties/properties/elegant-4-bedroom-all-ensuite-home-for-sale-rimpa-ongata-rongai', 'http://localhost/linsiproperties/', 't0gKpKDuzQAuWRIeoKFiBYOS7mTmbanD90pgzNva', NULL, '2026-07-06 22:00:07', NULL),
(636, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'http://localhost/linsiproperties', 'http://localhost/linsiproperties/properties/elegant-4-bedroom-all-ensuite-home-for-sale-rimpa-ongata-rongai', 't0gKpKDuzQAuWRIeoKFiBYOS7mTmbanD90pgzNva', NULL, '2026-07-06 22:01:42', NULL),
(637, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'http://localhost/linsiproperties', 'http://localhost/linsiproperties/', 't0gKpKDuzQAuWRIeoKFiBYOS7mTmbanD90pgzNva', NULL, '2026-07-06 22:04:37', NULL),
(638, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'http://localhost/linsiproperties/for-sale', 'http://localhost/linsiproperties/', 't0gKpKDuzQAuWRIeoKFiBYOS7mTmbanD90pgzNva', NULL, '2026-07-06 22:04:40', NULL),
(639, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'http://localhost/linsiproperties/properties/elegant-4-bedroom-all-ensuite-home-for-sale-rimpa-ongata-rongai', 'http://localhost/linsiproperties/for-sale', 't0gKpKDuzQAuWRIeoKFiBYOS7mTmbanD90pgzNva', NULL, '2026-07-06 22:04:48', NULL),
(640, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'http://localhost/linsiproperties', 'http://localhost/linsiproperties/properties/elegant-4-bedroom-all-ensuite-home-for-sale-rimpa-ongata-rongai', 't0gKpKDuzQAuWRIeoKFiBYOS7mTmbanD90pgzNva', NULL, '2026-07-06 22:04:50', NULL),
(641, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'http://localhost/linsiproperties/property-types/warehouse', 'http://localhost/linsiproperties/', 't0gKpKDuzQAuWRIeoKFiBYOS7mTmbanD90pgzNva', NULL, '2026-07-06 22:05:25', NULL),
(642, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'http://localhost/linsiproperties', 'http://localhost/linsiproperties/property-types/warehouse', 't0gKpKDuzQAuWRIeoKFiBYOS7mTmbanD90pgzNva', NULL, '2026-07-06 22:05:28', NULL),
(643, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'http://localhost/linsiproperties/properties?category=&town=&type=', 'http://localhost/linsiproperties/', 't0gKpKDuzQAuWRIeoKFiBYOS7mTmbanD90pgzNva', NULL, '2026-07-06 22:06:19', NULL),
(644, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'http://localhost/linsiproperties/properties/elegant-4-bedroom-all-ensuite-home-for-sale-rimpa-ongata-rongai', 'http://localhost/linsiproperties/properties?type=&category=&town=', 't0gKpKDuzQAuWRIeoKFiBYOS7mTmbanD90pgzNva', NULL, '2026-07-06 22:06:49', NULL),
(645, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'http://localhost/linsiproperties', NULL, 'YsVpqUr54Laknst1Zxu55HZEue2VpMZ8OTQtaqqD', NULL, '2026-07-07 08:34:18', NULL),
(646, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'http://localhost/linsiproperties/for-rent', 'http://localhost/linsiproperties/', 'YsVpqUr54Laknst1Zxu55HZEue2VpMZ8OTQtaqqD', NULL, '2026-07-07 08:40:36', NULL),
(647, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'http://localhost/linsiproperties/for-rent', 'http://localhost/linsiproperties/', 'YsVpqUr54Laknst1Zxu55HZEue2VpMZ8OTQtaqqD', NULL, '2026-07-07 08:43:51', NULL),
(648, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'http://localhost/linsiproperties/properties/newly-built-apartment-for-sale-in-kiringiti-kiambu', 'http://localhost/linsiproperties/for-rent', 'YsVpqUr54Laknst1Zxu55HZEue2VpMZ8OTQtaqqD', NULL, '2026-07-07 08:43:54', NULL),
(649, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'http://localhost/linsiproperties', 'http://localhost/linsiproperties/properties/newly-built-apartment-for-sale-in-kiringiti-kiambu', 'YsVpqUr54Laknst1Zxu55HZEue2VpMZ8OTQtaqqD', NULL, '2026-07-07 08:44:10', NULL),
(650, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'http://localhost/linsiproperties/properties/elegant-4-bedroom-all-ensuite-home-for-sale-rimpa-ongata-rongai', 'http://localhost/linsiproperties/', 'YsVpqUr54Laknst1Zxu55HZEue2VpMZ8OTQtaqqD', NULL, '2026-07-07 08:45:51', NULL),
(651, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'http://localhost/linsiproperties', 'http://localhost/linsiproperties/', 'YsVpqUr54Laknst1Zxu55HZEue2VpMZ8OTQtaqqD', NULL, '2026-07-07 08:48:07', NULL),
(652, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'http://localhost/linsiproperties', NULL, 'QCHajEOWXNhFST9OIC6krhrbG0PDcI6E5uQtAjCu', 1, '2026-07-07 08:56:22', NULL),
(653, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'http://localhost/linsiproperties/properties/prime-14-acre-plot-for-sale-asyana-gardens-ongata-rongai', 'http://localhost/linsiproperties/manage/properties/listings/12/edit', 'QCHajEOWXNhFST9OIC6krhrbG0PDcI6E5uQtAjCu', 1, '2026-07-07 08:57:16', NULL),
(654, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'http://localhost/linsiproperties/properties/prime-14-acre-plot-for-sale-asyana-gardens-ongata-rongai', 'http://localhost/linsiproperties/manage/properties/listings/12/edit', 'QCHajEOWXNhFST9OIC6krhrbG0PDcI6E5uQtAjCu', 1, '2026-07-07 09:03:29', NULL),
(655, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'http://localhost/linsiproperties', NULL, 'QCHajEOWXNhFST9OIC6krhrbG0PDcI6E5uQtAjCu', 1, '2026-07-07 09:04:20', NULL),
(656, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'http://localhost/linsiproperties', 'http://localhost/linsiproperties/properties/prime-14-acre-plot-for-sale-asyana-gardens-ongata-rongai', 'QCHajEOWXNhFST9OIC6krhrbG0PDcI6E5uQtAjCu', 1, '2026-07-07 09:06:28', NULL),
(657, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'http://localhost/linsiproperties', 'http://localhost/linsiproperties/properties/prime-14-acre-plot-for-sale-asyana-gardens-ongata-rongai', 'QCHajEOWXNhFST9OIC6krhrbG0PDcI6E5uQtAjCu', 1, '2026-07-07 09:07:20', NULL),
(658, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'http://localhost/linsiproperties', NULL, 'QCHajEOWXNhFST9OIC6krhrbG0PDcI6E5uQtAjCu', 1, '2026-07-07 09:27:01', NULL),
(659, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'http://localhost/linsiproperties', NULL, 'QCHajEOWXNhFST9OIC6krhrbG0PDcI6E5uQtAjCu', 1, '2026-07-07 09:27:47', NULL),
(660, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'http://localhost/linsiproperties', NULL, 'QCHajEOWXNhFST9OIC6krhrbG0PDcI6E5uQtAjCu', 1, '2026-07-07 09:29:30', NULL),
(661, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'http://localhost/linsiproperties', NULL, 'QCHajEOWXNhFST9OIC6krhrbG0PDcI6E5uQtAjCu', 1, '2026-07-07 09:29:36', NULL),
(662, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'http://localhost/linsiproperties', NULL, 'QCHajEOWXNhFST9OIC6krhrbG0PDcI6E5uQtAjCu', 1, '2026-07-07 09:29:40', NULL),
(663, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'http://localhost/linsiproperties', NULL, 'QCHajEOWXNhFST9OIC6krhrbG0PDcI6E5uQtAjCu', 1, '2026-07-07 09:29:57', NULL),
(664, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'http://localhost/linsiproperties/for-rent', 'http://localhost/linsiproperties/', 'QCHajEOWXNhFST9OIC6krhrbG0PDcI6E5uQtAjCu', 1, '2026-07-07 09:32:11', NULL),
(665, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'http://localhost/linsiproperties', 'http://localhost/linsiproperties/for-rent', 'QCHajEOWXNhFST9OIC6krhrbG0PDcI6E5uQtAjCu', 1, '2026-07-07 09:32:14', NULL),
(666, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'http://localhost/linsiproperties/locations', 'http://localhost/linsiproperties/', 'QCHajEOWXNhFST9OIC6krhrbG0PDcI6E5uQtAjCu', 1, '2026-07-07 09:33:39', NULL),
(667, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'http://localhost/linsiproperties', 'http://localhost/linsiproperties/locations', 'QCHajEOWXNhFST9OIC6krhrbG0PDcI6E5uQtAjCu', 1, '2026-07-07 09:33:50', NULL),
(668, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'http://localhost/linsiproperties/for-sale', 'http://localhost/linsiproperties/', 'QCHajEOWXNhFST9OIC6krhrbG0PDcI6E5uQtAjCu', 1, '2026-07-07 09:34:13', NULL),
(669, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'http://localhost/linsiproperties', 'http://localhost/linsiproperties/for-sale', 'QCHajEOWXNhFST9OIC6krhrbG0PDcI6E5uQtAjCu', 1, '2026-07-07 09:34:15', NULL),
(670, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'http://localhost/linsiproperties', 'http://localhost/linsiproperties/', 'QCHajEOWXNhFST9OIC6krhrbG0PDcI6E5uQtAjCu', 1, '2026-07-07 09:34:51', NULL),
(671, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'http://localhost/linsiproperties/agents', 'http://localhost/linsiproperties/', 'QCHajEOWXNhFST9OIC6krhrbG0PDcI6E5uQtAjCu', 1, '2026-07-07 09:35:05', NULL),
(672, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'http://localhost/linsiproperties/locations', 'http://localhost/linsiproperties/agents', 'QCHajEOWXNhFST9OIC6krhrbG0PDcI6E5uQtAjCu', 1, '2026-07-07 09:35:07', NULL),
(673, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'http://localhost/linsiproperties/agents', 'http://localhost/linsiproperties/locations', 'QCHajEOWXNhFST9OIC6krhrbG0PDcI6E5uQtAjCu', 1, '2026-07-07 09:35:09', NULL),
(674, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'http://localhost/linsiproperties/properties', 'http://localhost/linsiproperties/agents', 'QCHajEOWXNhFST9OIC6krhrbG0PDcI6E5uQtAjCu', 1, '2026-07-07 09:35:15', NULL),
(675, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'http://localhost/linsiproperties', 'http://localhost/linsiproperties/properties', 'QCHajEOWXNhFST9OIC6krhrbG0PDcI6E5uQtAjCu', 1, '2026-07-07 09:35:17', NULL),
(676, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'http://localhost/linsiproperties/properties/land-for-sale-in-rangau-ongata-rongai-near-kwa-chief', 'http://localhost/linsiproperties/', 'QCHajEOWXNhFST9OIC6krhrbG0PDcI6E5uQtAjCu', 1, '2026-07-07 09:35:21', NULL),
(677, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'http://localhost/linsiproperties', 'http://localhost/linsiproperties/properties/land-for-sale-in-rangau-ongata-rongai-near-kwa-chief', 'QCHajEOWXNhFST9OIC6krhrbG0PDcI6E5uQtAjCu', 1, '2026-07-07 09:35:31', NULL),
(678, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'http://localhost/linsiproperties', 'http://localhost/linsiproperties/', 'QCHajEOWXNhFST9OIC6krhrbG0PDcI6E5uQtAjCu', 1, '2026-07-07 09:38:06', NULL),
(679, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'http://localhost/linsiproperties/about', 'http://localhost/linsiproperties/', 'QCHajEOWXNhFST9OIC6krhrbG0PDcI6E5uQtAjCu', 1, '2026-07-07 09:38:43', NULL),
(680, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'http://localhost/linsiproperties/contact', 'http://localhost/linsiproperties/about', 'QCHajEOWXNhFST9OIC6krhrbG0PDcI6E5uQtAjCu', 1, '2026-07-07 09:38:50', NULL),
(681, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'http://localhost/linsiproperties', 'http://localhost/linsiproperties/contact', 'QCHajEOWXNhFST9OIC6krhrbG0PDcI6E5uQtAjCu', 1, '2026-07-07 09:38:52', NULL),
(682, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'http://localhost/linsiproperties/properties/land-for-sale-in-rangau-ongata-rongai-near-kwa-chief', 'http://localhost/linsiproperties/', 'QCHajEOWXNhFST9OIC6krhrbG0PDcI6E5uQtAjCu', 1, '2026-07-07 09:59:41', NULL),
(683, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'http://localhost/linsiproperties', 'http://localhost/linsiproperties/properties/land-for-sale-in-rangau-ongata-rongai-near-kwa-chief', 'QCHajEOWXNhFST9OIC6krhrbG0PDcI6E5uQtAjCu', 1, '2026-07-07 09:59:48', NULL),
(684, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'http://localhost/linsiproperties', 'http://localhost/linsiproperties/', 'QCHajEOWXNhFST9OIC6krhrbG0PDcI6E5uQtAjCu', 1, '2026-07-07 10:14:52', NULL),
(685, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'http://localhost/linsiproperties', NULL, 'B5P9jNCqFnCgeBVfAby5VsUV19DRyN8w9dQ7NL6B', NULL, '2026-07-08 05:34:01', NULL),
(686, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'http://localhost/linsiproperties', 'http://localhost/linsiproperties/', 'B5P9jNCqFnCgeBVfAby5VsUV19DRyN8w9dQ7NL6B', NULL, '2026-07-08 05:34:34', NULL),
(687, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'http://localhost/linsiproperties/properties?category=&town=&type=', 'http://localhost/linsiproperties/', 'B5P9jNCqFnCgeBVfAby5VsUV19DRyN8w9dQ7NL6B', NULL, '2026-07-08 05:34:55', NULL),
(688, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'http://localhost/linsiproperties', NULL, 'B5P9jNCqFnCgeBVfAby5VsUV19DRyN8w9dQ7NL6B', NULL, '2026-07-08 05:36:32', NULL),
(689, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'http://localhost/linsiproperties', NULL, 'B5P9jNCqFnCgeBVfAby5VsUV19DRyN8w9dQ7NL6B', NULL, '2026-07-08 05:37:58', NULL),
(690, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'http://localhost/linsiproperties', 'http://localhost/linsiproperties/', 'B5P9jNCqFnCgeBVfAby5VsUV19DRyN8w9dQ7NL6B', NULL, '2026-07-08 05:38:19', NULL),
(691, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'http://localhost/linsiproperties/for-sale', 'http://localhost/linsiproperties/', 'B5P9jNCqFnCgeBVfAby5VsUV19DRyN8w9dQ7NL6B', NULL, '2026-07-08 05:38:21', NULL),
(692, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'http://localhost/linsiproperties', 'http://localhost/linsiproperties/for-sale', 'B5P9jNCqFnCgeBVfAby5VsUV19DRyN8w9dQ7NL6B', NULL, '2026-07-08 05:38:26', NULL),
(693, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'http://localhost/linsiproperties/properties?category=&town=&type=', 'http://localhost/linsiproperties/', 'B5P9jNCqFnCgeBVfAby5VsUV19DRyN8w9dQ7NL6B', NULL, '2026-07-08 05:38:29', NULL),
(694, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'http://localhost/linsiproperties/properties?category=&town=&type=', 'http://localhost/linsiproperties/', 'B5P9jNCqFnCgeBVfAby5VsUV19DRyN8w9dQ7NL6B', NULL, '2026-07-08 05:39:08', NULL),
(695, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'http://localhost/linsiproperties', 'http://localhost/linsiproperties/properties?type=&category=&town=', 'B5P9jNCqFnCgeBVfAby5VsUV19DRyN8w9dQ7NL6B', NULL, '2026-07-08 05:39:36', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `su_visit_bookings`
--

CREATE TABLE `su_visit_bookings` (
  `id` int(11) NOT NULL,
  `inquiry_id` int(11) NOT NULL,
  `property_id` int(11) NOT NULL,
  `agent_id` int(11) NOT NULL,
  `visitor_name` varchar(150) NOT NULL,
  `visitor_email` varchar(200) NOT NULL,
  `visitor_phone` varchar(30) DEFAULT NULL,
  `visit_date` date NOT NULL,
  `visit_time` time NOT NULL,
  `status` enum('pending','confirmed','rejected','cancelled','completed') NOT NULL DEFAULT 'pending',
  `notes` text DEFAULT NULL,
  `rejection_reason` varchar(300) DEFAULT NULL,
  `confirmed_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `su_visit_bookings`
--

INSERT INTO `su_visit_bookings` (`id`, `inquiry_id`, `property_id`, `agent_id`, `visitor_name`, `visitor_email`, `visitor_phone`, `visit_date`, `visit_time`, `status`, `notes`, `rejection_reason`, `confirmed_at`, `created_at`, `updated_at`) VALUES
(1, 2, 2, 1, 'Godfrey Sifuna', 'sifuna.godfreyw@gmail.com', '0706006230', '2026-06-18', '17:03:00', 'pending', NULL, NULL, NULL, '2026-06-17 07:04:07', '2026-06-17 07:04:07');

-- --------------------------------------------------------

--
-- Table structure for table `su_watermark_settings`
--

CREATE TABLE `su_watermark_settings` (
  `id` int(11) NOT NULL,
  `logo_path` varchar(500) DEFAULT NULL,
  `text` varchar(100) DEFAULT NULL,
  `position` enum('bottom_right','bottom_left','center','top_right','top_left') NOT NULL DEFAULT 'bottom_right',
  `opacity` decimal(3,2) NOT NULL DEFAULT 0.50,
  `scale_pct` tinyint(3) UNSIGNED NOT NULL DEFAULT 20,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `su_watermark_settings`
--

INSERT INTO `su_watermark_settings` (`id`, `logo_path`, `text`, `position`, `opacity`, `scale_pct`, `is_active`, `updated_at`) VALUES
(1, NULL, 'Linso Properties', 'bottom_right', 0.60, 20, 1, '2026-06-17 01:47:37');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `su_agent_profiles`
--
ALTER TABLE `su_agent_profiles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD UNIQUE KEY `user_id` (`user_id`);

--
-- Indexes for table `su_areas`
--
ALTER TABLE `su_areas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `town_id` (`town_id`);

--
-- Indexes for table `su_availability_blocked_dates`
--
ALTER TABLE `su_availability_blocked_dates`
  ADD PRIMARY KEY (`id`),
  ADD KEY `agent_id` (`agent_id`);

--
-- Indexes for table `su_availability_rules`
--
ALTER TABLE `su_availability_rules`
  ADD PRIMARY KEY (`id`),
  ADD KEY `agent_id` (`agent_id`);

--
-- Indexes for table `su_backups`
--
ALTER TABLE `su_backups`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `su_banners`
--
ALTER TABLE `su_banners`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `su_blog_categories`
--
ALTER TABLE `su_blog_categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indexes for table `su_blog_posts`
--
ALTER TABLE `su_blog_posts`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD KEY `author_id` (`author_id`),
  ADD KEY `category_id` (`category_id`);

--
-- Indexes for table `su_blog_tags`
--
ALTER TABLE `su_blog_tags`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indexes for table `su_brevo_settings`
--
ALTER TABLE `su_brevo_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `su_counties`
--
ALTER TABLE `su_counties`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indexes for table `su_email_settings`
--
ALTER TABLE `su_email_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `su_faqs`
--
ALTER TABLE `su_faqs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `su_homepage_sliders`
--
ALTER TABLE `su_homepage_sliders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `su_inquiry_replies`
--
ALTER TABLE `su_inquiry_replies`
  ADD PRIMARY KEY (`id`),
  ADD KEY `inquiry_id` (`inquiry_id`),
  ADD KEY `sender_id` (`sender_id`);

--
-- Indexes for table `su_mortgage_presets`
--
ALTER TABLE `su_mortgage_presets`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `su_pages`
--
ALTER TABLE `su_pages`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indexes for table `su_pending_users`
--
ALTER TABLE `su_pending_users`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `su_permissions`
--
ALTER TABLE `su_permissions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `su_post_tag`
--
ALTER TABLE `su_post_tag`
  ADD PRIMARY KEY (`id`),
  ADD KEY `post_id` (`post_id`),
  ADD KEY `tag_id` (`tag_id`);

--
-- Indexes for table `su_properties`
--
ALTER TABLE `su_properties`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD KEY `agent_id` (`agent_id`),
  ADD KEY `category_id` (`category_id`),
  ADD KEY `subcategory_id` (`subcategory_id`),
  ADD KEY `label_id` (`label_id`),
  ADD KEY `listing_type` (`listing_type`),
  ADD KEY `property_status` (`property_status`);

--
-- Indexes for table `su_property_attributes`
--
ALTER TABLE `su_property_attributes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `property_id` (`property_id`);

--
-- Indexes for table `su_property_categories`
--
ALTER TABLE `su_property_categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`);

--
-- Indexes for table `su_property_features`
--
ALTER TABLE `su_property_features`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `su_property_feature_map`
--
ALTER TABLE `su_property_feature_map`
  ADD PRIMARY KEY (`property_id`,`feature_id`),
  ADD KEY `feature_id` (`feature_id`);

--
-- Indexes for table `su_property_images`
--
ALTER TABLE `su_property_images`
  ADD PRIMARY KEY (`id`),
  ADD KEY `property_id` (`property_id`);

--
-- Indexes for table `su_property_inquiries`
--
ALTER TABLE `su_property_inquiries`
  ADD PRIMARY KEY (`id`),
  ADD KEY `property_id` (`property_id`),
  ADD KEY `agent_id` (`agent_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `su_property_labels`
--
ALTER TABLE `su_property_labels`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `su_property_locations`
--
ALTER TABLE `su_property_locations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `property_id` (`property_id`),
  ADD KEY `county_id` (`county_id`),
  ADD KEY `town_id` (`town_id`),
  ADD KEY `area_id` (`area_id`);

--
-- Indexes for table `su_property_subcategories`
--
ALTER TABLE `su_property_subcategories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slug` (`slug`),
  ADD KEY `category_id` (`category_id`);

--
-- Indexes for table `su_roles`
--
ALTER TABLE `su_roles`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `su_role_permissions`
--
ALTER TABLE `su_role_permissions`
  ADD PRIMARY KEY (`role_id`,`permission_id`),
  ADD KEY `permission_id` (`permission_id`);

--
-- Indexes for table `su_sessions`
--
ALTER TABLE `su_sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `su_settings`
--
ALTER TABLE `su_settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `setting_key` (`setting_key`);

--
-- Indexes for table `su_sms_settings`
--
ALTER TABLE `su_sms_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `su_system_logs`
--
ALTER TABLE `su_system_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `su_towns`
--
ALTER TABLE `su_towns`
  ADD PRIMARY KEY (`id`),
  ADD KEY `county_id` (`county_id`);

--
-- Indexes for table `su_two_factor_authentications`
--
ALTER TABLE `su_two_factor_authentications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `su_users`
--
ALTER TABLE `su_users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `su_user_logs`
--
ALTER TABLE `su_user_logs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `su_user_roles`
--
ALTER TABLE `su_user_roles`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `role_id` (`role_id`);

--
-- Indexes for table `su_visitors_logs`
--
ALTER TABLE `su_visitors_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `su_visit_bookings`
--
ALTER TABLE `su_visit_bookings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `inquiry_id` (`inquiry_id`),
  ADD KEY `property_id` (`property_id`),
  ADD KEY `agent_id` (`agent_id`);

--
-- Indexes for table `su_watermark_settings`
--
ALTER TABLE `su_watermark_settings`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `su_agent_profiles`
--
ALTER TABLE `su_agent_profiles`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `su_areas`
--
ALTER TABLE `su_areas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `su_availability_blocked_dates`
--
ALTER TABLE `su_availability_blocked_dates`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `su_availability_rules`
--
ALTER TABLE `su_availability_rules`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `su_backups`
--
ALTER TABLE `su_backups`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `su_banners`
--
ALTER TABLE `su_banners`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `su_blog_categories`
--
ALTER TABLE `su_blog_categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `su_blog_posts`
--
ALTER TABLE `su_blog_posts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `su_blog_tags`
--
ALTER TABLE `su_blog_tags`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `su_brevo_settings`
--
ALTER TABLE `su_brevo_settings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `su_counties`
--
ALTER TABLE `su_counties`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=48;

--
-- AUTO_INCREMENT for table `su_email_settings`
--
ALTER TABLE `su_email_settings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `su_faqs`
--
ALTER TABLE `su_faqs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `su_homepage_sliders`
--
ALTER TABLE `su_homepage_sliders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `su_inquiry_replies`
--
ALTER TABLE `su_inquiry_replies`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `su_mortgage_presets`
--
ALTER TABLE `su_mortgage_presets`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `su_pages`
--
ALTER TABLE `su_pages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `su_pending_users`
--
ALTER TABLE `su_pending_users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `su_permissions`
--
ALTER TABLE `su_permissions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `su_post_tag`
--
ALTER TABLE `su_post_tag`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `su_properties`
--
ALTER TABLE `su_properties`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `su_property_attributes`
--
ALTER TABLE `su_property_attributes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `su_property_categories`
--
ALTER TABLE `su_property_categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `su_property_features`
--
ALTER TABLE `su_property_features`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `su_property_images`
--
ALTER TABLE `su_property_images`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT for table `su_property_inquiries`
--
ALTER TABLE `su_property_inquiries`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `su_property_labels`
--
ALTER TABLE `su_property_labels`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `su_property_locations`
--
ALTER TABLE `su_property_locations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `su_property_subcategories`
--
ALTER TABLE `su_property_subcategories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `su_roles`
--
ALTER TABLE `su_roles`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `su_sessions`
--
ALTER TABLE `su_sessions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `su_settings`
--
ALTER TABLE `su_settings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `su_sms_settings`
--
ALTER TABLE `su_sms_settings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `su_system_logs`
--
ALTER TABLE `su_system_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `su_towns`
--
ALTER TABLE `su_towns`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT for table `su_two_factor_authentications`
--
ALTER TABLE `su_two_factor_authentications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `su_users`
--
ALTER TABLE `su_users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=148;

--
-- AUTO_INCREMENT for table `su_user_logs`
--
ALTER TABLE `su_user_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `su_user_roles`
--
ALTER TABLE `su_user_roles`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `su_visitors_logs`
--
ALTER TABLE `su_visitors_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=696;

--
-- AUTO_INCREMENT for table `su_visit_bookings`
--
ALTER TABLE `su_visit_bookings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `su_watermark_settings`
--
ALTER TABLE `su_watermark_settings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `su_agent_profiles`
--
ALTER TABLE `su_agent_profiles`
  ADD CONSTRAINT `fk_agent_user` FOREIGN KEY (`user_id`) REFERENCES `su_users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `su_areas`
--
ALTER TABLE `su_areas`
  ADD CONSTRAINT `fk_area_town` FOREIGN KEY (`town_id`) REFERENCES `su_towns` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `su_availability_blocked_dates`
--
ALTER TABLE `su_availability_blocked_dates`
  ADD CONSTRAINT `fk_blocked_agent` FOREIGN KEY (`agent_id`) REFERENCES `su_users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `su_availability_rules`
--
ALTER TABLE `su_availability_rules`
  ADD CONSTRAINT `fk_avail_agent` FOREIGN KEY (`agent_id`) REFERENCES `su_users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `su_blog_posts`
--
ALTER TABLE `su_blog_posts`
  ADD CONSTRAINT `fk_post_author` FOREIGN KEY (`author_id`) REFERENCES `su_users` (`id`),
  ADD CONSTRAINT `fk_post_category` FOREIGN KEY (`category_id`) REFERENCES `su_blog_categories` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `su_inquiry_replies`
--
ALTER TABLE `su_inquiry_replies`
  ADD CONSTRAINT `fk_reply_inq` FOREIGN KEY (`inquiry_id`) REFERENCES `su_property_inquiries` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_reply_sender` FOREIGN KEY (`sender_id`) REFERENCES `su_users` (`id`);

--
-- Constraints for table `su_post_tag`
--
ALTER TABLE `su_post_tag`
  ADD CONSTRAINT `fk_pt_post` FOREIGN KEY (`post_id`) REFERENCES `su_blog_posts` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_pt_tag` FOREIGN KEY (`tag_id`) REFERENCES `su_blog_tags` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `su_properties`
--
ALTER TABLE `su_properties`
  ADD CONSTRAINT `fk_prop_agent` FOREIGN KEY (`agent_id`) REFERENCES `su_users` (`id`),
  ADD CONSTRAINT `fk_prop_category` FOREIGN KEY (`category_id`) REFERENCES `su_property_categories` (`id`),
  ADD CONSTRAINT `fk_prop_label` FOREIGN KEY (`label_id`) REFERENCES `su_property_labels` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_prop_subcategory` FOREIGN KEY (`subcategory_id`) REFERENCES `su_property_subcategories` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `su_property_attributes`
--
ALTER TABLE `su_property_attributes`
  ADD CONSTRAINT `fk_attr_prop` FOREIGN KEY (`property_id`) REFERENCES `su_properties` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `su_property_feature_map`
--
ALTER TABLE `su_property_feature_map`
  ADD CONSTRAINT `fk_pfm_feat` FOREIGN KEY (`feature_id`) REFERENCES `su_property_features` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_pfm_prop` FOREIGN KEY (`property_id`) REFERENCES `su_properties` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `su_property_images`
--
ALTER TABLE `su_property_images`
  ADD CONSTRAINT `fk_img_prop` FOREIGN KEY (`property_id`) REFERENCES `su_properties` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `su_property_inquiries`
--
ALTER TABLE `su_property_inquiries`
  ADD CONSTRAINT `fk_inq_agent` FOREIGN KEY (`agent_id`) REFERENCES `su_users` (`id`),
  ADD CONSTRAINT `fk_inq_prop` FOREIGN KEY (`property_id`) REFERENCES `su_properties` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_inq_user` FOREIGN KEY (`user_id`) REFERENCES `su_users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `su_property_locations`
--
ALTER TABLE `su_property_locations`
  ADD CONSTRAINT `fk_ploc_area` FOREIGN KEY (`area_id`) REFERENCES `su_areas` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_ploc_county` FOREIGN KEY (`county_id`) REFERENCES `su_counties` (`id`),
  ADD CONSTRAINT `fk_ploc_prop` FOREIGN KEY (`property_id`) REFERENCES `su_properties` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_ploc_town` FOREIGN KEY (`town_id`) REFERENCES `su_towns` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `su_property_subcategories`
--
ALTER TABLE `su_property_subcategories`
  ADD CONSTRAINT `fk_subcat_cat` FOREIGN KEY (`category_id`) REFERENCES `su_property_categories` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `su_role_permissions`
--
ALTER TABLE `su_role_permissions`
  ADD CONSTRAINT `fk_rp_permission` FOREIGN KEY (`permission_id`) REFERENCES `su_permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_rp_role` FOREIGN KEY (`role_id`) REFERENCES `su_roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `su_sessions`
--
ALTER TABLE `su_sessions`
  ADD CONSTRAINT `fk_sess_user` FOREIGN KEY (`user_id`) REFERENCES `su_users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `su_towns`
--
ALTER TABLE `su_towns`
  ADD CONSTRAINT `fk_town_county` FOREIGN KEY (`county_id`) REFERENCES `su_counties` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `su_two_factor_authentications`
--
ALTER TABLE `su_two_factor_authentications`
  ADD CONSTRAINT `fk_2fa_user` FOREIGN KEY (`user_id`) REFERENCES `su_users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `su_user_roles`
--
ALTER TABLE `su_user_roles`
  ADD CONSTRAINT `fk_ur_role` FOREIGN KEY (`role_id`) REFERENCES `su_roles` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_ur_user` FOREIGN KEY (`user_id`) REFERENCES `su_users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `su_visit_bookings`
--
ALTER TABLE `su_visit_bookings`
  ADD CONSTRAINT `fk_visit_agent` FOREIGN KEY (`agent_id`) REFERENCES `su_users` (`id`),
  ADD CONSTRAINT `fk_visit_inq` FOREIGN KEY (`inquiry_id`) REFERENCES `su_property_inquiries` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_visit_prop` FOREIGN KEY (`property_id`) REFERENCES `su_properties` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
