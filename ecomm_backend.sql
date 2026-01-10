-- phpMyAdmin SQL Dump
-- version 5.1.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Jan 10, 2026 at 01:43 PM
-- Server version: 8.0.27
-- PHP Version: 8.3.9

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `ecomm_backend`
--

-- --------------------------------------------------------

--
-- Table structure for table `brands`
--

DROP TABLE IF EXISTS `brands`;
CREATE TABLE IF NOT EXISTS `brands` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` int NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `brands`
--

INSERT INTO `brands` (`id`, `name`, `status`, `created_at`, `updated_at`) VALUES
(1, 'UrbanMode', 1, '2025-12-19 10:09:17', '2025-12-19 10:09:17'),
(2, 'FashionFiesta', 1, '2025-12-19 10:09:35', '2025-12-19 10:09:35'),
(3, 'LuxeWear', 1, '2025-12-19 10:09:49', '2025-12-19 10:09:49'),
(4, 'EliteWear', 1, '2025-12-19 10:10:07', '2025-12-19 10:10:07'),
(5, 'PowerFit', 1, '2025-12-19 10:10:45', '2025-12-19 10:10:45'),
(6, 'MotionWear', 1, '2025-12-19 10:10:57', '2025-12-19 10:10:57'),
(7, 'StreetVibe', 1, '2025-12-19 10:11:35', '2025-12-19 10:11:35'),
(8, 'WearX', 1, '2025-12-19 10:11:54', '2025-12-19 10:11:54');

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

DROP TABLE IF EXISTS `cache`;
CREATE TABLE IF NOT EXISTS `cache` (
  `key` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

DROP TABLE IF EXISTS `cache_locks`;
CREATE TABLE IF NOT EXISTS `cache_locks` (
  `key` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
CREATE TABLE IF NOT EXISTS `categories` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` int NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `status`, `created_at`, `updated_at`) VALUES
(1, 'Men', 1, '2025-12-19 10:03:39', '2025-12-19 10:03:39'),
(2, 'Women', 1, '2025-12-19 10:03:57', '2025-12-19 10:03:57'),
(3, 'Kids', 1, '2025-12-19 10:04:16', '2025-12-19 10:04:16'),
(4, 'Unisex Hoodies', 0, '2025-12-19 10:04:31', '2025-12-23 00:50:38'),
(5, 'Unisex Jackets', 1, '2025-12-19 10:06:59', '2025-12-23 00:51:20'),
(6, 'Unisex Sweatshirts', 0, '2025-12-19 10:07:20', '2025-12-23 00:50:56'),
(7, 'Unisex Loungewear', 1, '2025-12-19 10:07:38', '2025-12-19 10:07:38'),
(8, 'Unisex Nightwear', 0, '2025-12-19 10:08:03', '2025-12-23 00:51:05');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
CREATE TABLE IF NOT EXISTS `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

DROP TABLE IF EXISTS `jobs`;
CREATE TABLE IF NOT EXISTS `jobs` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `queue` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint UNSIGNED NOT NULL,
  `reserved_at` int UNSIGNED DEFAULT NULL,
  `available_at` int UNSIGNED NOT NULL,
  `created_at` int UNSIGNED NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

DROP TABLE IF EXISTS `job_batches`;
CREATE TABLE IF NOT EXISTS `job_batches` (
  `id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
CREATE TABLE IF NOT EXISTS `migrations` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `migration` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2025_11_30_065714_create_personal_access_tokens_table', 2),
(5, '2025_12_04_062251_create_categories_table', 3),
(6, '2025_12_04_062438_create_brands_table', 3),
(15, '2025_12_06_062543_create_product_sizes_table', 9),
(8, '2025_12_06_062116_create_sizes_table', 5),
(14, '2025_12_06_062255_create_product_images_table', 9),
(13, '2025_12_06_060655_create_products_table', 9),
(11, '2025_12_06_062833_create_temp_images_table', 8),
(16, '2026_01_03_081658_create_orders_table', 10),
(17, '2026_01_03_082544_create_order_items_table', 11),
(18, '2026_01_06_102251_alter_users_table', 12),
(19, '2026_01_06_184301_create_shipping_charges_table', 13),
(20, '2026_01_10_091556_alter_orders_table', 14);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
CREATE TABLE IF NOT EXISTS `orders` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` bigint UNSIGNED NOT NULL,
  `subtotal` double NOT NULL,
  `grand_total` double NOT NULL,
  `shipping` double NOT NULL,
  `discount` double DEFAULT NULL,
  `payment_status` enum('paid','not paid') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'not paid',
  `payment_method` enum('cod','stripe') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'cod',
  `status` enum('pending','shipped','delivered','cancelled') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mobile` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `address` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `city` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `state` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `zip` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `orders_user_id_foreign` (`user_id`)
) ENGINE=MyISAM AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `user_id`, `subtotal`, `grand_total`, `shipping`, `discount`, `payment_status`, `payment_method`, `status`, `name`, `email`, `mobile`, `address`, `city`, `state`, `zip`, `created_at`, `updated_at`) VALUES
(1, 4, 170, 170, 0, 0, 'not paid', 'cod', 'shipped', 'Priyesh Tiwari', 'Priyesht5152@gmail.com', '8788107606', 'Flat no A-101, bldg no 181, sri prastha nilemore', 'Nalasopra west', 'Maharashtra', '401203', '2026-01-05 03:38:20', '2026-01-05 07:50:24'),
(2, 4, 170, 170, 0, 0, 'not paid', 'cod', 'shipped', 'Priyesh Tiwari', 'Priyesht5152@gmail.com', '8788107606', 'Flat no A-101, bldg no 181, sri prastha nilemore', 'Nalasopra west', 'Maharashtra', '401203', '2026-01-05 03:52:26', '2026-01-06 04:47:01'),
(3, 3, 75, 75, 0, 0, 'paid', 'cod', 'delivered', 'Lokesh Tiwari', 'lokesht@gmail.com', '8788107263', 'Flat no A-102, bldg no 181, sri prastha nilemore', 'Nalasopra west', 'Maharashtra', '401203', '2026-01-05 08:05:00', '2026-01-05 09:01:17'),
(4, 4, 189, 204, 15, 0, 'not paid', 'cod', 'pending', 'Priyesh Tiwari (updated)', 'priyesht5152@gmail.com', '8788107606', 'Flat no A-101, bldg no 181, sri prastha', 'Nalasopara west', 'Mahashatra', '401203', '2026-01-06 14:22:10', '2026-01-06 14:22:10'),
(5, 4, 123, 128, 5, 0, 'paid', 'stripe', 'pending', 'Priyesh Tiwari (updated)', 'priyesht5152@gmail.com', '8788107606', 'Flat no A-101, bldg no 181, sri prastha', 'Nalasopara west', 'Mahashatra', '401203', '2026-01-10 03:39:31', '2026-01-10 03:39:31'),
(6, 4, 89, 94, 5, 0, 'paid', 'stripe', 'pending', 'Priyesh Tiwari (updated)', 'priyesht5152@gmail.com', '8788107606', 'Flat no A-101, bldg no 181, sri prastha', 'Nalasopara west', 'Mahashatra', '401203', '2026-01-10 04:02:04', '2026-01-10 04:02:04');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

DROP TABLE IF EXISTS `order_items`;
CREATE TABLE IF NOT EXISTS `order_items` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `product_id` bigint UNSIGNED NOT NULL,
  `order_id` bigint UNSIGNED NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `size` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `price` double NOT NULL,
  `unit_price` double NOT NULL,
  `qty` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `order_items_product_id_foreign` (`product_id`),
  KEY `order_items_order_id_foreign` (`order_id`)
) ENGINE=MyISAM AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`id`, `product_id`, `order_id`, `name`, `size`, `price`, `unit_price`, `qty`, `created_at`, `updated_at`) VALUES
(1, 9, 1, 'White Shirt & T-Shirt', 'L', 120, 120, 1, '2026-01-05 03:38:20', '2026-01-05 03:38:20'),
(2, 10, 1, 'Green Tshirt', 'M', 50, 50, 1, '2026-01-05 03:38:20', '2026-01-05 03:38:20'),
(3, 9, 2, 'White Shirt & T-Shirt', 'L', 120, 120, 1, '2026-01-05 03:52:26', '2026-01-05 03:52:26'),
(4, 10, 2, 'Green Tshirt', 'M', 50, 50, 1, '2026-01-05 03:52:26', '2026-01-05 03:52:26'),
(5, 7, 3, 'Red Tshirt', 'S', 25, 25, 1, '2026-01-05 08:05:00', '2026-01-05 08:05:00'),
(6, 10, 3, 'Green Tshirt', 'M', 50, 50, 1, '2026-01-05 08:05:00', '2026-01-05 08:05:00'),
(7, 10, 4, 'Green Tshirt', 'S', 100, 50, 2, '2026-01-06 14:22:10', '2026-01-06 14:22:10'),
(8, 6, 4, 'Blue Shirt', 'XL', 89, 89, 1, '2026-01-06 14:22:10', '2026-01-06 14:22:10'),
(9, 8, 5, 'Black Jacket', 'L', 123, 123, 1, '2026-01-10 03:39:31', '2026-01-10 03:39:31'),
(10, 6, 6, 'Blue Shirt', 'XL', 89, 89, 1, '2026-01-10 04:02:04', '2026-01-10 04:02:04');

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
CREATE TABLE IF NOT EXISTS `password_reset_tokens` (
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

DROP TABLE IF EXISTS `personal_access_tokens`;
CREATE TABLE IF NOT EXISTS `personal_access_tokens` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `tokenable_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint UNSIGNED NOT NULL,
  `name` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  KEY `personal_access_tokens_expires_at_index` (`expires_at`)
) ENGINE=MyISAM AUTO_INCREMENT=44 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `personal_access_tokens`
--

INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES
(1, 'App\\Models\\User', 1, 'token', 'ecf0be3e5f089f8ea2efd869d716ed05fa9aca46c82920b9bf3ec603f9c5371a', '[\"*\"]', NULL, NULL, '2025-11-30 01:31:01', '2025-11-30 01:31:01'),
(2, 'App\\Models\\User', 1, 'token', '1908b304e144ce5a25af98cfc6811c9888573b9fc03de27300e4374d9649ff64', '[\"*\"]', NULL, NULL, '2025-11-30 02:10:47', '2025-11-30 02:10:47'),
(3, 'App\\Models\\User', 1, 'token', '41c59320b50589a4136ca5c18da33abfc22fe4103485a1c2a30304e56c215379', '[\"*\"]', NULL, NULL, '2025-11-30 02:11:58', '2025-11-30 02:11:58'),
(4, 'App\\Models\\User', 1, 'token', '92973f5716009c099a2e0b5842d0569dfd02e2973efceccedf4cb56ecb415f6c', '[\"*\"]', NULL, NULL, '2025-11-30 02:16:28', '2025-11-30 02:16:28'),
(5, 'App\\Models\\User', 1, 'token', '133a932f90ef57a0db3251c03c50852180945f4628a83bd72a7973f12c97cd0d', '[\"*\"]', NULL, NULL, '2025-11-30 02:17:54', '2025-11-30 02:17:54'),
(6, 'App\\Models\\User', 1, 'token', 'd0f1c95fafa18c08271ed3e4cd6192867a26e29756d22826f5c673f8250bbd1f', '[\"*\"]', NULL, NULL, '2025-11-30 02:19:25', '2025-11-30 02:19:25'),
(7, 'App\\Models\\User', 1, 'token', '6ce55b048bbfee1a806f81d931d8bd7e93c4bef306b026838c7f0ccc6441fcf5', '[\"*\"]', NULL, NULL, '2025-11-30 02:48:37', '2025-11-30 02:48:37'),
(8, 'App\\Models\\User', 1, 'token', '4766466e21a6584f2f086fcb5355f2b31389e581da0e8ce4c9289a1738f26e06', '[\"*\"]', NULL, NULL, '2025-11-30 02:49:01', '2025-11-30 02:49:01'),
(9, 'App\\Models\\User', 1, 'token', '808159824abd5add3233e310504d3099b6cc72e82cec78f83ee4de9a4de3f7f6', '[\"*\"]', NULL, NULL, '2025-11-30 03:05:26', '2025-11-30 03:05:26'),
(10, 'App\\Models\\User', 1, 'token', 'd5e0849dc7963914928e13f616ff0db90b84363c04492a6ec208acf97bd2937d', '[\"*\"]', NULL, NULL, '2025-11-30 03:05:47', '2025-11-30 03:05:47'),
(11, 'App\\Models\\User', 1, 'token', '445c864dd8db276c6f74f4a01ad369987d1e39349d056e3a67e6dd2cb730679d', '[\"*\"]', NULL, NULL, '2025-11-30 03:09:18', '2025-11-30 03:09:18'),
(12, 'App\\Models\\User', 1, 'token', '76ae487250d6b3ab3096008896d13c3a13ec23b29bd0cdedc0f4bc2427c43c96', '[\"*\"]', NULL, NULL, '2025-11-30 03:15:45', '2025-11-30 03:15:45'),
(13, 'App\\Models\\User', 1, 'token', 'e8cde33d98d6a1dad622085833d8d115527283245246eac59709334eb28c257a', '[\"*\"]', NULL, NULL, '2025-12-04 00:14:16', '2025-12-04 00:14:16'),
(14, 'App\\Models\\User', 1, 'token', '3076cb857fa0b9a26c7bdc5d05daa0939cb5a2f4df3df744e8cdcc13ada0c466', '[\"*\"]', '2025-12-04 03:55:42', NULL, '2025-12-04 00:37:40', '2025-12-04 03:55:42'),
(15, 'App\\Models\\User', 1, 'token', 'f25af3a7baf8ff9656432666d0701306e1496ce65f5a3a85c68a5ff2d0c2e55b', '[\"*\"]', '2025-12-19 07:36:33', NULL, '2025-12-04 01:14:11', '2025-12-19 07:36:33'),
(16, 'App\\Models\\User', 1, 'token', 'a219eb9e860c5eebe95b96476fdd0cd6b2d08482392dad8ec528390515f81bf5', '[\"*\"]', '2025-12-04 08:32:25', NULL, '2025-12-04 07:23:20', '2025-12-04 08:32:25'),
(17, 'App\\Models\\User', 1, 'token', 'de8ca975ef968c247e9465e4a25f9acd8e7b50adad6e4e45123a7996a0c7c001', '[\"*\"]', '2025-12-11 04:46:58', NULL, '2025-12-05 23:48:07', '2025-12-11 04:46:58'),
(18, 'App\\Models\\User', 1, 'token', '42679648fa0ea567f707fca6ddb0e592dd543be3f8fb5f4595bc53e5da21cbad', '[\"*\"]', '2025-12-09 12:38:57', NULL, '2025-12-07 03:52:00', '2025-12-09 12:38:57'),
(19, 'App\\Models\\User', 1, 'token', 'cad2fd5e0a4a44cce6932499adf1412b0ad0de230cd9445e315c664875fcb98a', '[\"*\"]', '2025-12-11 05:12:06', NULL, '2025-12-10 01:06:13', '2025-12-11 05:12:06'),
(20, 'App\\Models\\User', 1, 'token', '548eaa65f3f3e6e99903b93f94165f944798eddab1e530b3cbf823146f12c842', '[\"*\"]', '2025-12-20 07:48:39', NULL, '2025-12-11 05:12:21', '2025-12-20 07:48:39'),
(21, 'App\\Models\\User', 1, 'token', '91a0137a8c3fe7a99f01578365429589101587064e585ba9477ddfa3b4a4290e', '[\"*\"]', '2026-01-06 13:33:48', NULL, '2025-12-20 08:19:30', '2026-01-06 13:33:48'),
(22, 'App\\Models\\User', 2, 'token', '845e9de5a88d9bc5132a488b6132fdce9ba81e8530b318e16bdd5b532425cbab', '[\"*\"]', NULL, NULL, '2025-12-24 03:28:37', '2025-12-24 03:28:37'),
(23, 'App\\Models\\User', 3, 'token', 'd7e933f842d89eaa8be4c7fcc8caa04e105d6bfc0857dcecb8b2f67f6feaaadc', '[\"*\"]', NULL, NULL, '2026-01-03 00:54:47', '2026-01-03 00:54:47'),
(24, 'App\\Models\\User', 3, 'token', '2be7b929360c3cc4e541588246c2a99f44ff4d58b73efb93b70951c185a7bc0a', '[\"*\"]', NULL, NULL, '2026-01-03 01:14:13', '2026-01-03 01:14:13'),
(25, 'App\\Models\\User', 3, 'token', 'aa891f653dc381cb78735e96f43484dcb3524a08f9c6b0eb191a5cbaeb207d2b', '[\"*\"]', NULL, NULL, '2026-01-03 01:15:03', '2026-01-03 01:15:03'),
(26, 'App\\Models\\User', 3, 'token', 'c601cd85715a9dedaa7a8dc1d7763c1b9d7dbc7f0c29974b47498205401c8e29', '[\"*\"]', '2026-01-03 14:08:15', NULL, '2026-01-03 14:00:28', '2026-01-03 14:08:15'),
(27, 'App\\Models\\User', 3, 'token', '0401cd9b28a5544b5f2577c4fcc294a18fae2aff4a42ead01463a0680b325ac0', '[\"*\"]', '2026-01-05 04:21:36', NULL, '2026-01-03 14:08:44', '2026-01-05 04:21:36'),
(28, 'App\\Models\\User', 3, 'token', 'bb35886a22024953225e7bf1c628daa3a7a1d5bebb36d12f90a507796a8d8344', '[\"*\"]', '2026-01-03 16:03:57', NULL, '2026-01-03 15:07:44', '2026-01-03 16:03:57'),
(29, 'App\\Models\\User', 3, 'token', '8479a3da8b29066f97bb601e708208ce5a2c57d75d93303a4ef7a664281c713d', '[\"*\"]', '2026-01-05 05:59:46', NULL, '2026-01-05 02:03:53', '2026-01-05 05:59:46'),
(30, 'App\\Models\\User', 3, 'token', '234ab15dfb16307c6e768bebd57eb45f5186bdb2c3573594abdf91270be7f4a7', '[\"*\"]', '2026-01-05 02:37:25', NULL, '2026-01-05 02:28:02', '2026-01-05 02:37:25'),
(31, 'App\\Models\\User', 3, 'token', 'b68a2f783b1ee6401358aafd5452bc2381dfd5d88298eac1605970766ff137c4', '[\"*\"]', '2026-01-05 03:21:32', NULL, '2026-01-05 02:39:16', '2026-01-05 03:21:32'),
(32, 'App\\Models\\User', 4, 'token', 'e95867012a773bb4be9d40c0e96000d0a201501e25e62d90f0ed4cb1467b6768', '[\"*\"]', '2026-01-05 03:52:51', NULL, '2026-01-05 03:25:04', '2026-01-05 03:52:51'),
(33, 'App\\Models\\User', 3, 'token', '10dab685641f9188ebf0b4a2f8a9e51f510a8fbf769c5ca003f0f90ce5f290dc', '[\"*\"]', NULL, NULL, '2026-01-05 07:53:33', '2026-01-05 07:53:33'),
(34, 'App\\Models\\User', 3, 'token', '6aa2e1614c4c9e9d4c4e5cbc2556fd5a29526c53449d180f7568ec991cc44a00', '[\"*\"]', '2026-01-06 13:30:33', NULL, '2026-01-05 08:01:07', '2026-01-06 13:30:33'),
(35, 'App\\Models\\User', 3, 'token', '1996b034d3e78194a802c1b707aede5560748247489ded15f7145a6861030ca2', '[\"*\"]', '2026-01-05 08:57:21', NULL, '2026-01-05 08:03:04', '2026-01-05 08:57:21'),
(36, 'App\\Models\\User', 3, 'token', '72357a015cbbed3dbda00726b63d7cb6edf8937ed9760c0ce38d2013d754c820', '[\"*\"]', NULL, NULL, '2026-01-05 08:05:18', '2026-01-05 08:05:18'),
(37, 'App\\Models\\User', 4, 'token', '4f72930b4d8688322fde9dd91c173f45d69516333e8337b8c86e7fc7eec8032a', '[\"*\"]', '2026-01-06 05:32:01', NULL, '2026-01-05 08:57:31', '2026-01-06 05:32:01'),
(38, 'App\\Models\\User', 1, 'token', '786891a2f080c3e4f2e5148b1225e23f6762550a23a146cf9bfc198636c092fd', '[\"*\"]', '2026-01-10 04:09:07', NULL, '2026-01-05 09:00:29', '2026-01-10 04:09:07'),
(39, 'App\\Models\\User', 4, 'token', '23f46f7ade252617f49a43dcba928edb755af3e6195219ee7e69e45903470ebe', '[\"*\"]', '2026-01-06 14:22:11', NULL, '2026-01-06 05:32:09', '2026-01-06 14:22:11'),
(40, 'App\\Models\\User', 4, 'token', '7dc02d33ca44fdb7e373cedac6025354ee7dcfd880c3ae1371c55a04d43b9b75', '[\"*\"]', '2026-01-10 04:10:56', NULL, '2026-01-10 00:51:27', '2026-01-10 04:10:56'),
(41, 'App\\Models\\User', 1, 'token', 'f0d133b379ecbb1b91577f383e708e2d80ccd8c19f44f379f61a9d40528ed355', '[\"*\"]', '2026-01-10 04:11:22', NULL, '2026-01-10 04:11:17', '2026-01-10 04:11:22'),
(42, 'App\\Models\\User', 4, 'token', 'ded33a70426784343d1f01e799dad333eaba38784d7466d392d0eae4d499fa64', '[\"*\"]', '2026-01-10 04:13:18', NULL, '2026-01-10 04:13:17', '2026-01-10 04:13:18'),
(43, 'App\\Models\\User', 3, 'token', '337bc17c842bb7e3c26c93debf2e8dc2a0942b3877d77be5359ba1a219ff1b7d', '[\"*\"]', '2026-01-10 08:03:02', NULL, '2026-01-10 04:13:26', '2026-01-10 08:03:02');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
CREATE TABLE IF NOT EXISTS `products` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `price` double NOT NULL,
  `compare_price` double DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `short_description` text COLLATE utf8mb4_unicode_ci,
  `image` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `category_id` bigint UNSIGNED NOT NULL,
  `brand_id` bigint UNSIGNED DEFAULT NULL,
  `qty` int DEFAULT NULL,
  `sku` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `barcode` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` int NOT NULL DEFAULT '1',
  `is_featured` enum('yes','no') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'no',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `products_category_id_foreign` (`category_id`),
  KEY `products_brand_id_foreign` (`brand_id`)
) ENGINE=MyISAM AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `title`, `price`, `compare_price`, `description`, `short_description`, `image`, `category_id`, `brand_id`, `qty`, `sku`, `barcode`, `status`, `is_featured`, `created_at`, `updated_at`) VALUES
(7, 'Red Tshirt', 25, 5, '<p>Dummy Description</p>', 'Dummy Short Description', '7-1766236170712.jpg', 1, 5, 2, 'KS766SKSJ', 'HKJSHUI4743', 1, 'yes', '2025-12-20 07:39:30', '2025-12-20 07:39:31'),
(6, 'Blue Shirt', 89, 5, '<p>Description</p>', 'Short Description', '6-1766235163827.jpg', 1, 6, 2, 'KSHSG26', 'HKJSHUI4743', 1, 'yes', '2025-12-20 07:22:43', '2025-12-20 07:22:44'),
(8, 'Black Jacket', 123, 5, NULL, 'Short Description', '8-1766236339077.jpg', 5, 3, 1, 'OISKSHAG', 'FUHTYUU778', 1, 'yes', '2025-12-20 07:42:19', '2025-12-20 08:36:19'),
(9, 'White Shirt & T-Shirt', 120, 20, '<p>Description</p>', 'Short Description', '9-1766236444061.jpg', 1, 2, 1, 'IUTR76756', 'HKJSHUI4743', 1, 'yes', '2025-12-20 07:44:04', '2025-12-20 07:44:04'),
(10, 'Green Tshirt', 50, 20, NULL, 'Short Description', '10-1766236534590.jpg', 3, 8, 1, 'JK73673JJ', 'FUHTYUU778', 1, 'yes', '2025-12-20 07:45:34', '2025-12-20 08:35:47'),
(11, 'Tranding Tshirt', 120, 10, NULL, 'Short Description', '11-1766236656494.jpg', 1, 7, 1, 'UHKUK65675', 'GKUI675675', 1, 'no', '2025-12-20 07:47:36', '2025-12-20 08:19:58');

-- --------------------------------------------------------

--
-- Table structure for table `product_images`
--

DROP TABLE IF EXISTS `product_images`;
CREATE TABLE IF NOT EXISTS `product_images` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `product_id` bigint UNSIGNED NOT NULL,
  `image` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `product_images_product_id_foreign` (`product_id`)
) ENGINE=MyISAM AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `product_images`
--

INSERT INTO `product_images` (`id`, `product_id`, `image`, `created_at`, `updated_at`) VALUES
(8, 7, '7-1766236171122.jpg', '2025-12-20 07:39:31', '2025-12-20 07:39:31'),
(7, 7, '7-1766236170712.jpg', '2025-12-20 07:39:31', '2025-12-20 07:39:31'),
(5, 6, '6-1766235163827.jpg', '2025-12-20 07:22:44', '2025-12-20 07:22:44'),
(6, 6, '6-1766235164228.jpg', '2025-12-20 07:22:44', '2025-12-20 07:22:44'),
(9, 8, '8-1766236339077.jpg', '2025-12-20 07:42:19', '2025-12-20 07:42:19'),
(10, 8, '8-1766236339467.jpg', '2025-12-20 07:42:19', '2025-12-20 07:42:19'),
(11, 9, '9-1766236444061.jpg', '2025-12-20 07:44:04', '2025-12-20 07:44:04'),
(12, 9, '9-1766236444453.jpg', '2025-12-20 07:44:04', '2025-12-20 07:44:04'),
(13, 10, '10-1766236534590.jpg', '2025-12-20 07:45:34', '2025-12-20 07:45:34'),
(14, 11, '11-1766236656494.jpg', '2025-12-20 07:47:36', '2025-12-20 07:47:36'),
(15, 11, '11-1766236656902.jpg', '2025-12-20 07:47:37', '2025-12-20 07:47:37');

-- --------------------------------------------------------

--
-- Table structure for table `product_sizes`
--

DROP TABLE IF EXISTS `product_sizes`;
CREATE TABLE IF NOT EXISTS `product_sizes` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `product_id` bigint UNSIGNED NOT NULL,
  `size_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `product_sizes_product_id_foreign` (`product_id`),
  KEY `product_sizes_size_id_foreign` (`size_id`)
) ENGINE=MyISAM AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `product_sizes`
--

INSERT INTO `product_sizes` (`id`, `product_id`, `size_id`, `created_at`, `updated_at`) VALUES
(10, 7, 1, '2025-12-20 07:39:30', '2025-12-20 07:39:30'),
(9, 7, 2, '2025-12-20 07:39:30', '2025-12-20 07:39:30'),
(7, 6, 3, '2025-12-20 07:22:43', '2025-12-20 07:22:43'),
(8, 6, 4, '2025-12-20 07:22:43', '2025-12-20 07:22:43'),
(26, 8, 2, '2025-12-20 08:36:19', '2025-12-20 08:36:19'),
(25, 8, 3, '2025-12-20 08:36:19', '2025-12-20 08:36:19'),
(13, 9, 3, '2025-12-20 07:44:04', '2025-12-20 07:44:04'),
(14, 9, 2, '2025-12-20 07:44:04', '2025-12-20 07:44:04'),
(24, 10, 1, '2025-12-20 08:35:47', '2025-12-20 08:35:47'),
(23, 10, 2, '2025-12-20 08:35:47', '2025-12-20 08:35:47'),
(22, 11, 1, '2025-12-20 08:19:58', '2025-12-20 08:19:58'),
(21, 11, 2, '2025-12-20 08:19:58', '2025-12-20 08:19:58'),
(20, 11, 3, '2025-12-20 08:19:58', '2025-12-20 08:19:58');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
CREATE TABLE IF NOT EXISTS `sessions` (
  `id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('xnFDElkDJgnw9NZaytj45mP4aruv1pJbc9tYVX68', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMzJpWjJ0QzJmNnMxNEtJRjcweFg0SzN1cXd6d1M0UlljdWxnU2M3TiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1764069312),
('ZqmvlEia02qixZKnMKOizEzmzUYCK5bMDkMTiPGs', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36 Edg/142.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoickVpUWV3cHFtenpMd05DQmFlVExWdWhaSjRTbE9aQjl6TWl0bklvbCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1764483164),
('tnNqgked2s9zXhm4nLdiK6vbiflC2xlVkGRlzNMB', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36 Edg/142.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRVBCZmNaR0ZuSm1RMVZvdURNRGVsbUQ0MER3cG9oSTJ0RlVpVkkxTyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1764483334),
('Qysa6W9fNEz4UYavKDLjXO5s1ZTUkhZqbX7vtEZD', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibkN4a0lmTVRmNEQ0ZjlwTGl4cXY3SEhBTkpjck53eHBsSnlkY291SCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1764483347);

-- --------------------------------------------------------

--
-- Table structure for table `shipping_charges`
--

DROP TABLE IF EXISTS `shipping_charges`;
CREATE TABLE IF NOT EXISTS `shipping_charges` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `shipping_charge` double NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `shipping_charges`
--

INSERT INTO `shipping_charges` (`id`, `shipping_charge`, `created_at`, `updated_at`) VALUES
(1, 5, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `sizes`
--

DROP TABLE IF EXISTS `sizes`;
CREATE TABLE IF NOT EXISTS `sizes` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sizes`
--

INSERT INTO `sizes` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, 'S', NULL, NULL),
(2, 'M', NULL, NULL),
(3, 'L', NULL, NULL),
(4, 'XL', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `temp_images`
--

DROP TABLE IF EXISTS `temp_images`;
CREATE TABLE IF NOT EXISTS `temp_images` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=40 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `temp_images`
--

INSERT INTO `temp_images` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, '1765089039.jpg', '2025-12-07 01:00:39', '2025-12-07 01:00:39'),
(2, '1765089050.jpg', '2025-12-07 01:00:50', '2025-12-07 01:00:50'),
(3, '1765089416.jpg', '2025-12-07 01:06:56', '2025-12-07 01:06:56'),
(4, '1765089424.jpg', '2025-12-07 01:07:04', '2025-12-07 01:07:04'),
(5, '1765093820.jpg', '2025-12-07 02:20:20', '2025-12-07 02:20:20'),
(6, '1765093856.jpg', '2025-12-07 02:20:56', '2025-12-07 02:20:56'),
(7, '1765094148.jpg', '2025-12-07 02:25:48', '2025-12-07 02:25:48'),
(8, '1765302923.jpg', '2025-12-09 12:25:23', '2025-12-09 12:25:23'),
(9, '1765303585.jpg', '2025-12-09 12:36:25', '2025-12-09 12:36:25'),
(10, '1765303715.jpg', '2025-12-09 12:38:35', '2025-12-09 12:38:35'),
(11, '1765303722.jpg', '2025-12-09 12:38:42', '2025-12-09 12:38:42'),
(12, '1765349088.jpg', '2025-12-10 01:14:48', '2025-12-10 01:14:48'),
(13, '1765349169.jpg', '2025-12-10 01:16:09', '2025-12-10 01:16:09'),
(14, '1765349567.jpg', '2025-12-10 01:22:47', '2025-12-10 01:22:47'),
(15, '1766147095.jpg', '2025-12-19 06:54:55', '2025-12-19 06:54:55'),
(16, '1766147131.jpg', '2025-12-19 06:55:31', '2025-12-19 06:55:31'),
(17, '1766152239.jpg', '2025-12-19 08:20:39', '2025-12-19 08:20:39'),
(18, '1766152256.jpg', '2025-12-19 08:20:56', '2025-12-19 08:20:56'),
(19, '1766232504.jpg', '2025-12-20 06:38:24', '2025-12-20 06:38:24'),
(20, '1766232511.jpg', '2025-12-20 06:38:31', '2025-12-20 06:38:31'),
(21, '1766234014.jpg', '2025-12-20 07:03:34', '2025-12-20 07:03:34'),
(22, '1766234021.jpg', '2025-12-20 07:03:41', '2025-12-20 07:03:41'),
(23, '1766234251.jpg', '2025-12-20 07:07:31', '2025-12-20 07:07:31'),
(24, '1766234258.jpg', '2025-12-20 07:07:38', '2025-12-20 07:07:38'),
(25, '1766234424.jpg', '2025-12-20 07:10:24', '2025-12-20 07:10:24'),
(26, '1766234974.jpg', '2025-12-20 07:19:34', '2025-12-20 07:19:34'),
(27, '1766235064.jpg', '2025-12-20 07:21:04', '2025-12-20 07:21:04'),
(28, '1766235074.jpg', '2025-12-20 07:21:14', '2025-12-20 07:21:14'),
(29, '1766235155.jpg', '2025-12-20 07:22:35', '2025-12-20 07:22:35'),
(30, '1766235161.jpg', '2025-12-20 07:22:41', '2025-12-20 07:22:41'),
(31, '1766236162.jpg', '2025-12-20 07:39:22', '2025-12-20 07:39:22'),
(32, '1766236167.jpg', '2025-12-20 07:39:27', '2025-12-20 07:39:27'),
(33, '1766236331.jpg', '2025-12-20 07:42:11', '2025-12-20 07:42:11'),
(34, '1766236337.jpg', '2025-12-20 07:42:17', '2025-12-20 07:42:17'),
(35, '1766236372.jpg', '2025-12-20 07:42:52', '2025-12-20 07:42:52'),
(36, '1766236377.jpg', '2025-12-20 07:42:57', '2025-12-20 07:42:57'),
(37, '1766236475.jpg', '2025-12-20 07:44:35', '2025-12-20 07:44:35'),
(38, '1766236586.jpg', '2025-12-20 07:46:26', '2025-12-20 07:46:26'),
(39, '1766236592.jpg', '2025-12-20 07:46:32', '2025-12-20 07:46:32');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
CREATE TABLE IF NOT EXISTS `users` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `address` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `city` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `state` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `zip` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mobile` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `role` enum('customer','admin') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'customer',
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=MyISAM AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `address`, `city`, `state`, `zip`, `mobile`, `role`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Admin', 'admin@example.com', NULL, NULL, NULL, NULL, NULL, 'admin', '2025-11-30 00:56:45', '$2y$12$yPObFa4hhYz/BUIyMwtvjOgsKMnZmVA3IBOlpvEXBZYiJFjd5ljoO', 'UWQucVDj0u', '2025-11-30 00:56:45', '2025-11-30 00:56:45'),
(2, 'John Doe', 'john@example.com', NULL, NULL, NULL, NULL, NULL, 'customer', NULL, '$2y$12$8xWn1yBib.AmNYQwAek6IOax/R.Jnf43mLqOgPkhbbxBoUAw5VO8i', NULL, '2025-12-24 03:21:01', '2025-12-24 03:21:01'),
(3, 'Lokesh Tiwari', 'lokesht@gmail.com', NULL, NULL, NULL, NULL, NULL, 'customer', NULL, '$2y$12$Y4vCZeiXrqBZ3Jo.pl1jueFe105jHTtNryMoF5ww2LMkm7fszUVcm', NULL, '2026-01-03 00:33:18', '2026-01-03 00:33:18'),
(4, 'Priyesh Tiwari (updated)', 'priyesht5152@gmail.com', 'Flat no A-101, bldg no 181, sri prastha', 'Nalasopara west', 'Mahashatra', '401203', '8788107606', 'customer', NULL, '$2y$12$dioIf1iAvFWVx/ACic26sOVJ42fVNfluI2gv8GWkJchcsDtPDw2lm', NULL, '2026-01-05 03:24:56', '2026-01-06 05:46:26');
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
