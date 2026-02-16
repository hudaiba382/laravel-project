-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 16, 2026 at 08:17 PM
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
-- Database: `ornexx`
--

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `username` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `first_name` varchar(255) DEFAULT NULL,
  `last_name` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admins`
--

INSERT INTO `admins` (`id`, `username`, `email`, `password`, `first_name`, `last_name`, `is_active`, `created_at`, `updated_at`) VALUES
(8, 'owais', 'owais@gmial.com', '$2y$12$IgkQmWvG.dHoHthCY04ytOw1eh2qOlufIHue.RHOAQfZDnXuWgCXe', 'Hudaiba', 'Sohail', 1, '2025-08-14 18:25:47', '2025-08-14 18:25:47'),
(12, 'ornex', 'admin@orevnx.com', '$2y$12$82b1YCOLTPTgLbvhpdVP1.eEH7.aYH6hYIs1LS.8R/8N89jLnCA/u', 'renex', 'renex', 1, '2025-08-15 12:56:39', '2025-08-15 12:56:39'),
(13, 'waqas', 'waqas@gmail.com', '$2y$12$j3rAANxacWSffQhwkwHjv.KnYZOrUBof9uz9i3cHvEHp8Djaia8eG', 'waqas', 'waqs', 1, '2025-08-25 12:24:40', '2025-08-25 12:24:40'),
(14, 'rameen', 'rameeb@gmail.com', '$2y$12$Q3xax0/zDyUuIiZGYgyGaeC9KvGLd2ZQQN59szPZsFrQoG5zLmDLi', 'rameen', 'Sohail', 1, '2025-08-25 12:33:27', '2025-08-25 12:33:27'),
(15, 'areeba', 'areeba.suhail4566@gmail.com', '$2y$12$TnLHm0.6dg.dl51zfX3DDO8tAx9KgNWsTEp2v2zxnICZ5vSyIlFuq', 'areeba', 'Sohail', 1, '2025-08-26 10:30:02', '2025-08-26 10:30:02');

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `contacts`
--

CREATE TABLE `contacts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `contacts`
--

INSERT INTO `contacts` (`id`, `name`, `email`, `message`, `created_at`, `updated_at`) VALUES
(1, 'hudaiba', 'hudaibasohail5@gmail.com', 'areeba', '2025-08-14 13:42:55', '2025-08-14 13:42:55'),
(2, 'waqas', 'waqas@gmail.com', 'waqas', '2025-08-14 15:16:15', '2025-08-14 15:16:15'),
(3, 'hudaiba', 'hudaibasohail5@gmail.com', 'hudaiba', '2025-08-14 18:43:40', '2025-08-14 18:43:40'),
(4, 'hudaiba', 'hudaibasohail5@gmail.com', 'wasem', '2025-08-26 11:56:08', '2025-08-26 11:56:08');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2025_08_14_151855_create_portfolios_table', 2),
(5, '2025_08_14_152031_create_admins_table', 2),
(6, '2025_08_14_152114_create_services_table', 2),
(7, '2025_08_14_152216_create_contacts_table', 2),
(8, '2025_08_14_152242_create_user_verifications_table', 2),
(9, '2025_08_14_183010_create_contacts_table', 3);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `portfolios`
--

CREATE TABLE `portfolios` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `short_description` varchar(255) DEFAULT NULL,
  `image_url` varchar(255) DEFAULT NULL,
  `project_url` varchar(255) DEFAULT NULL,
  `technologies` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`technologies`)),
  `category` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `is_featured` tinyint(1) NOT NULL DEFAULT 0,
  `order_position` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `portfolios`
--

INSERT INTO `portfolios` (`id`, `title`, `description`, `short_description`, `image_url`, `project_url`, `technologies`, `category`, `is_active`, `is_featured`, `order_position`, `created_at`, `updated_at`) VALUES
(9, 'E-Commerce website', 'Ecommerce Website', NULL, 'portfolio_images/t5EFgBUS7kZoUy0U9W9r5Fyu1GcYrXsNbyxhLhoZ.jpg', NULL, NULL, NULL, 1, 0, 0, '2025-08-26 11:40:51', '2025-08-26 11:40:51'),
(10, 'Mobile Apps', 'Mobile Apps', NULL, 'portfolio_images/GjETMCAmraqm8e1OVdvHkbfjfi1AnuigBU5Blyi7.jpg', NULL, NULL, NULL, 0, 0, 0, '2025-08-26 11:43:52', '2025-08-26 11:43:52'),
(11, 'Mobile Apps', 'Mobile Apps', NULL, 'portfolio_images/0mL6UvRTqXd3Ss2LUoUi6BY8QDdNHBf5upTihgU0.jpg', NULL, NULL, NULL, 1, 0, 0, '2025-08-26 11:44:25', '2025-08-26 11:44:25'),
(12, 'Food Delivery Website', 'Food Delivery Website', NULL, 'portfolio_images/UfazzwjqNXPWoxKWZ4B9Qgf2xcDmswSUf9DorUTI.jpg', NULL, NULL, NULL, 1, 0, 0, '2025-08-26 11:45:36', '2025-08-26 11:45:36');

-- --------------------------------------------------------

--
-- Table structure for table `services`
--

CREATE TABLE `services` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `short_description` varchar(255) DEFAULT NULL,
  `list` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`list`)),
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `order_position` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `services`
--

INSERT INTO `services` (`id`, `title`, `description`, `short_description`, `list`, `is_active`, `order_position`, `created_at`, `updated_at`) VALUES
(6, 'Startups & Small Businesses', 'Website, branding, social media, marketing', NULL, '\"Website Development Graphic Design Digital Marketing E-Commerce IT Consultancy\"', 1, 0, '2025-08-14 16:24:27', '2025-08-14 16:24:27'),
(7, 'E-Commerce Sellers / Brands', 'Store setup, SEO, design, product videos', NULL, '\"E-Commerce Solutions UI\\/UX Design Video Editing Digital Marketing\"', 1, 0, '2025-08-14 16:27:28', '2025-08-14 16:27:28'),
(8, 'Educational Institutes', 'App, branding, website, software', NULL, NULL, 1, 0, '2025-08-15 12:57:28', '2025-08-15 12:57:28');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('9JPrz9PdVieAGqI8LUpCuI4QdFyJmtSqpq8Sjf5B', 27, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoieWE1UVpSRjZaWWVSSkUwc1AwclhGeDJ5WmJ2NWVnMjBkMElmMkNVeSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MjY6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9ob21lIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6Mjc7fQ==', 1766000937),
('A1EYel8Qwl44E9LgolBW63Vj84TP6zGiYe5vQrdW', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiN2MwZEFwQ2tWRFdkWlA0MHptbWVwNHZlbDdoYjlPNDBwYWVRYjY4aSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9yZWdpc3RlciI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1768578796),
('Aaab0mzZVMG2y3cclGhp4UetF9H0gMXeAQfkgqDk', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNTBzd25BZkZ6Qk5BVWhBSjVvUEx5ZmRacWdjdEl3R1U2VnQyd1ludCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9yZWdpc3RlciI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1768578797),
('DV2qPCYdxYv2KswlUiFL0xAGaLtmdYXIWLLQCQEn', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS0tjcmk0ZmswZWU0cjVrZHg3azNUbjhObmlSY293aVN0dlRWZnJJNiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9yZWdpc3RlciI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1768578801),
('e4gv4K0cMA0awRbYtVrzRo5nmGCB10gb5o68bVIY', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQWZxOEJ5ckJ4cWZTZjJBNGREQnR6dVh2eVJNRWM2c0d5eFh0cTlYSSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9yZWdpc3RlciI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1768578801),
('eH56yhixk6pP4axqba51dCLUULGNmK36GneUgU7Y', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoieDhxdVN1eFhyMklyRDBZZjAzMmEzNFlDeXBtN2J6QktoWHlGeTBCeSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9yZWdpc3RlciI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1768565434),
('ftyFWjKZ9XbrIy8JWTIBnipT0rfanCI2MM2pU6tX', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiT0U4ejZMWlpGbWlPUHNpODRRSEhkc0pWMjFEc1VVWmZHSmNmZEdkWCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9yZWdpc3RlciI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1768578795),
('kF3qK9C44E4eOJ2gNaykvBH7QTeJYG2HOKdNfyRG', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibGpBa1E4UDFYcEZORHV4Y2hidHR2bVN6bWpSSFNpYUROc0hxZVBKWSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9yZWdpc3RlciI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1768578799),
('njDixXaE9y6ejmdKGI3XI749XMp2vUVcbXzn4vNZ', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaXB5NEJWYUh2bGU3b0FLak1jd1lCdzAwODBEVXZ0STRqVjFINVIxeSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1768565453),
('nNpoVQlswRqh1hOGxo2yqgijHuCob9OBqqvgMZKJ', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUVhiZ2t5ZXhUTWxMNURhakhnaUFHZkZuVktPT1BsZVNEbXlEdW9LbSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9yZWdpc3RlciI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1768578800),
('sUKPvw5LUz08qTUUBSdJCiNxEkW2Tc51R5HhUCTu', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiN3VjMU0zSHhRbVNCM0VzQm5DalM4NWhLaUtUMlI0dEJnSE9EUzdKaCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9yZWdpc3RlciI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1768578796),
('wN22kbqzjtk4vcHs4rWTRyFmZqXR0aTVTT2grCzn', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoib1F6M0ZJWGUwS3BMNWcwQU5heGhhcW0zbXlIbzZHWFN5MFpLT2dJeiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9yZWdpc3RlciI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1768578807),
('X0FjYcQTwaKCJrQfV3oUGGcuUcL1EdAv2DzRAdSo', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoic2QzMTNycTQweUcwb09nZklqTDY2YlhPUzltN3NWN2ZEcFI1OW5ZQiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9yZWdpc3RlciI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1768565433),
('yao4fye6qDTUOsnddlGoPnMbuSLI5L63CS0JfGQC', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVmFXb0x2Z2tOcHhEUk5JUHNpenprbHJqUmFrUTJ0UTBJMXBZTk9rMCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9yZWdpc3RlciI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1768565432),
('yTDkmUqliMefdY4zqYPZx0fTahdmioY8okOA4elM', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36 Edg/143.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiMVM1N3ZnNGtCV2RGWENTaWlOb2dPdHhxWFB6MmFYQU1nZFVzQXdBeCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9yZWdpc3RlciI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1768578798);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(2, 'hudaiba', 'admin@elegance.com', NULL, '$2y$12$2NFGtQegb/FwpvDquBg/OetgCW/btZdMBi4sewomXGQPa/sfZHjLK', NULL, '2025-08-14 10:45:52', '2025-08-14 10:45:52'),
(4, 'hudaiba', 'hudaibasohail5@gmail.com', NULL, '$2y$12$.toFd2ed6fHjkE0961PgieEydHg9MGpzxO0mIAScYrhHJfDzGq5B.', NULL, '2025-08-14 15:47:39', '2025-08-14 15:47:39'),
(9, 'waqas', 'waqas@gmail.com', NULL, '$2y$12$NyGLpRaYZEXGEa3JzSNlI.dHHd6.PysAEyeFYaHEehjrypoNSnBZG', NULL, '2025-08-14 18:37:11', '2025-08-14 18:37:11'),
(10, 'hudaiba', 'hudaibasohail841@gmail.com', NULL, '$2y$12$pPcTp/Xu4nB2bllDyQJsKuCvSLqxAVqbMcBmL0t3tp7OnVnRaQUF6', NULL, '2025-08-14 18:41:59', '2025-08-14 18:41:59'),
(13, 'hudaiba', 'admin@orevnx.com', NULL, '$2y$12$vPgW2KRkzQZaVSVHp/tzfeFuB/6s71MbCsprE5Vh84LhhUzFPTP.O', NULL, '2025-08-14 21:05:57', '2025-08-14 21:05:57'),
(22, 'shayan', 'shayan@gmail.com', NULL, '$2y$12$qKpWq/dRqYzQvICOHpRDGuhdYxoR4LiXd2v76juIwIIITG8wlgpBK', NULL, '2025-08-26 11:35:48', '2025-08-26 11:35:48'),
(23, 'wasem', 'waseem@gmail.com', NULL, '$2y$12$Gq7Ws247MiHXbt6sFNQL3OThPAlCbcNCt.98pb.Z.i51Xb3oDD/Le', NULL, '2025-08-26 14:46:42', '2025-08-26 14:46:42'),
(24, 'rida', 'rida@gmail.com', NULL, '$2y$12$DKdIa57qCE.x6kLV2WcRiuHXCDMI1oFG4waQtSH2bbQAqsXSR72Eq', NULL, '2025-08-26 19:30:58', '2025-08-26 19:30:58'),
(25, 'rabia', 'rabia@gmail.com', NULL, '$2y$12$GfJq19xjK8uLQ3dfVLFXYO2ACmOcp7oFjrbPU3QWxuQ7ilmVL2LVO', NULL, '2025-08-26 19:45:31', '2025-08-26 19:45:31'),
(26, 'hudaiba', 'orevnx@gmail.com', NULL, '$2y$12$Ol1Mxdyp8OX3cvlCCYMh.uxpiVpYYf7HF3DDMlI.HQkfavDekiAlO', NULL, '2025-12-17 14:44:53', '2025-12-17 14:44:53'),
(27, 'arfeen', 'arfeensohail@gmail.com', NULL, '$2y$12$62/ufedP5cjVbD83Eo1qIeC50Zv7Ogae7mo4DMGTIBUog6YAtaW0m', NULL, '2025-12-17 14:48:56', '2025-12-17 14:48:56');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `admins_username_unique` (`username`),
  ADD UNIQUE KEY `admins_email_unique` (`email`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `contacts`
--
ALTER TABLE `contacts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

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
-- Indexes for table `portfolios`
--
ALTER TABLE `portfolios`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `services`
--
ALTER TABLE `services`
  ADD PRIMARY KEY (`id`);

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
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `contacts`
--
ALTER TABLE `contacts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `portfolios`
--
ALTER TABLE `portfolios`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `services`
--
ALTER TABLE `services`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
