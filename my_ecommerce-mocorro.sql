-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 19, 2026 at 03:50 PM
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
-- Database: `my_ecommerce-mocorro`
--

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
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, 'Shoes', '2026-12-18 07:58:32', '2026-12-18 07:58:32'),
(2, 'Electronics', '2026-12-18 07:58:32', '2026-12-18 07:58:32'),
(3, 'Clothing', '2026-12-18 07:58:32', '2026-12-18 07:58:32'),
(4, 'Bags', '2026-12-18 07:58:32', '2026-12-18 07:58:32'),
(5, 'Home', '2026-12-18 07:58:32', '2026-12-18 07:58:32');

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
(4, '2026_12_17_000001_create_categories_table', 1),
(5, '2026_12_17_000002_create_products_table', 1);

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
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `stock` int(11) NOT NULL,
  `image` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `category_id`, `name`, `description`, `price`, `stock`, `image`, `created_at`, `updated_at`) VALUES
(1, 4, 'Uniqlo Round Mini Shoulder Bag', 'Magaan at water-repellent na nylon crossbody bag na sikat sa compact pero maluwang na design para sa everyday essentials.', 790.00, 10, 'products/TpyZOsspRSV3KmzFhRp8ySnLe2UaaU8nwaHjhIZ2.jpg', '2026-12-18 08:10:00', '2026-12-18 08:10:00'),
(2, 4, 'adidas Classic 3-Stripes Backpack', 'Everyday backpack na may iconic 3-stripes design, maluwang na main compartment, front zip pocket, at side slip-in pockets.', 1800.00, 15, 'products/ZQP56c7iNe9h4IHP7YXYUFlTLfuE6SHQBGgogU0C.jpg', '2026-12-18 08:10:39', '2026-12-18 08:10:39'),
(3, 4, 'Nike Heritage Backpack', 'Classic 25L/23L backpack na gawa sa matibay na polyester, may internal sleeve para sa hanggang 15-inch laptop at padded shoulder straps.', 2195.00, 15, 'products/77OopQx9trqT7hEYlwqKIy82OcH4s87pEFbXIg6w.jpg', '2026-12-18 08:11:33', '2026-12-18 08:11:33'),
(4, 4, 'Charles & Keith Double-Handle Tote Bag', 'Structured faux-leather tote bag na malinis at professional tingnan, sakto para sa opisina o semi-formal na lakad.', 4599.00, 40, 'products/tff3Gnp6yMC1LV1cwljBhnzqoHT5ICTn3rc7Ixit.jpg', '2026-12-18 08:12:21', '2026-12-18 08:12:21'),
(5, 4, 'Fjällräven Kånken Classic Backpack', 'Iconic rectangular backpack na gawa sa water-resistant Vinylon F fabric, may top handles at removable seat pad.', 5490.00, 25, 'products/mTs4GW0KGjdLR6QSRjZot9X4kZOklzAo009aMsYr.jpg', '2026-12-18 08:12:59', '2026-12-18 08:12:59'),
(6, 4, 'Pacsafe Vibe 325 Anti-Theft Sling Pack', 'Secure 10L crossbody sling pack na may eXomesh slashguard, locking zippers, at RFID-blocking pocket para sa travel o commute.', 5990.00, 40, 'products/jBjQXocnEmnSWhgwUmnGihZVzhcihPHSOmugsXgs.jpg', '2026-12-18 08:13:42', '2026-12-18 08:13:42'),
(7, 4, 'Herschel Little America Backpack', 'Mountaineering-inspired 30L backpack na may magnetic strap closures, padded laptop sleeve, at contoured shoulder straps.', 6990.00, 20, 'products/U2nS3ftSpsEIrp7X7wmCCCG5b0jCjuWc9MkviHlH.jpg', '2026-12-18 08:14:24', '2026-12-18 08:14:24'),
(8, 4, 'Bellroy Classic Backpack Compact', 'Minimalist commuter backpack na may smart internal organization, fleece-lined sunglasses pocket, at padded laptop compartment.', 7500.00, 45, 'products/yYXCX9C0OOSzxMa2N8xTWV0PrZX2JXj0efP2YBKA.jpg', '2026-12-18 08:14:49', '2026-12-18 08:14:49'),
(9, 4, 'Longchamp Le Pliage Original Tote Bag', 'Lightweight at foldable na nylon tote bag na may leather trim at snap-flap closure, paborito para sa work at travel.', 8499.98, 50, 'products/DuSiITYU7RAeMql3iJDIiJ2cEXqh4iBYqd6rU8fr.jpg', '2026-12-18 08:15:18', '2026-12-18 08:15:18'),
(10, 4, 'Tommy Hilfiger Essential Laptop Bag', 'Sleek business laptop bag na may dedicated padded sleeve, top handles, at detachable crossbody strap para sa malinis na office look', 8950.00, 30, 'products/2RbxCbh0sdID1prYHc3IAS8NlwA9Zk8485kvHnou.jpg', '2026-12-18 08:15:47', '2026-12-18 08:15:47'),
(11, 1, 'Decathlon Kalenji Essential Men’s Sneakers', 'Magaan na everyday sneakers na gawa sa breathable 100% polyester upper at malambot na EVA foam sole.', 990.00, 10, 'products/S1fHMyHBEqaHn7ucJrYyRPn7CMgdFcsvuYzBFFFk.jpg', '2026-12-18 08:16:41', '2026-12-18 08:16:41'),
(12, 1, 'CLN Bryce Lace-up Sneakers', 'Budget-friendly at malinis tingnan na puting lace-up sneakers na gawa sa PU leather.', 799.00, 20, 'products/z09PXNIYjO4vw99KjcUiZgFAWZ9SXTUkLCTnxxhf.jpg', '2026-12-18 08:17:16', '2026-12-18 08:17:16'),
(13, 1, 'Sanuk Men\'s Shaka Sneakers', 'Ultralight slip-on style sneakers na may elastic no-tie laces, cotton canvas upper, at cushiony cupsole.', 1398.00, 20, 'products/reJL44ghNvAdwDfyj4wff4Tai3AZGA85Yd5MWbEL.jpg', '2026-12-18 08:17:48', '2026-12-18 08:17:48'),
(14, 1, 'World Balance Freeman Neo M', 'Classic black lace-up sneakers na may man-made leather at suede toebox plus durable gum rubber outsole.', 1899.00, 15, 'products/wqJkgCbknzxPaAi4Qa73SMswzIvp4XLF6wOa5Qs6.jpg', '2026-12-18 08:18:17', '2026-12-18 08:18:17'),
(15, 1, 'World Balance Harlow Men\'s Lifestyle Shoes', 'Versatile low-top sneakers na pinagsama ang breathable mesh at man-made leather na may rubber sole.', 1899.00, 15, 'products/TxWE2bpgoj4xFNQrkhvvAlpkeRhlXi9EX5PYwIBp.jpg', '2026-12-18 08:20:08', '2026-12-18 08:20:08'),
(16, 1, 'Nike Uplift SC Men\'s Shoes', 'Minimalist black sneakers na may lightweight textile upper, malambot na foam midsole, at flexible forefoot grooves.', 2561.25, 40, 'products/4N2TqOZJtRGNLF14jfcpRymPWKDFiF6pNJAEYy8z.jpg', '2026-12-18 08:20:39', '2026-12-18 08:20:39'),
(17, 1, 'adidas Team Court 2.0 STR Shoes', 'Classic court-inspired low-top sneakers na gawa sa synthetic leather, matibay at madaling punasan.', 2650.00, 30, 'products/eZ5bV7EQ46zzTqUB2kZWmMY3jNZ4lRp7voOGg8TX.jpg', '2026-12-18 08:21:59', '2026-12-18 08:21:59'),
(18, 1, 'Nike Metro Tek Men\'s Trainers', 'Street-ready sneakers na may maaliwalas na mesh upper, responsive foam cushioning, at rubber outsole.', 2663.24, 50, 'products/LswBG7QaT5qjwK76cedz8K4h90diZGRpKdFosb4C.jpg', '2026-12-18 08:22:34', '2026-12-18 08:22:34'),
(19, 1, 'Clarks Solevana Sport Sneakers', 'Para sa matagalang tayuan at lakaran gamit ang ultra-light Solevana foam outsole at PillowSoft footbed', 3465.00, 50, 'products/BJtzk7ZZeKBvIS64QFYHMgNHepIvnS7dmYqXu1PP.jpg', '2026-12-18 08:23:07', '2026-12-18 08:23:07'),
(20, 1, 'DC Central Leather Shoes', 'Chunky skate-inspired sneakers na gawa sa leather, nubuck, at mesh na may makapal na rubber sole.', 3483.00, 25, 'products/0Ha35fHj4CRK9G3szdtMl5kfOO2XpqAMJJXCXzcC.jpg', '2026-12-18 08:23:58', '2026-12-18 08:23:58'),
(21, 1, 'Nike Court Heritage SL Shoes', 'Classic tennis-style lifestyle sneakers na gawa sa perforated synthetic leather para sa magandang airflow.', 4039.00, 15, 'products/CWHMYG2pwPRLkUPFm6uQhcGehhukTvds89zkLupn.jpg', '2026-12-18 08:24:33', '2026-12-18 08:24:33'),
(22, 1, 'adidas Paris Shoes', 'Vintage training-inspired sneakers na may makinis na brown suede upper, iconic 3-stripes, at firm-grip rubber outsole', 4275.00, 35, 'products/t2MXwqUryoKvLyu94wflcDss94CdHwtoYzE7PrVA.jpg', '2026-12-18 08:25:32', '2026-12-18 08:25:32'),
(23, 1, 'Nike Air Max Metro', 'May visible Nike Air cushioning at Cushlon 3.0 midsole na may layered synthetic leather, suede, at mesh upper.', 4633.50, 10, 'products/fxhd5Je5ZxPyLWazVdBUDMWEtCAiGpgv7BZahfe0.jpg', '2026-12-18 08:26:02', '2026-12-18 08:26:02'),
(24, 1, 'Nike Dunk Low Retro Premium', 'Iconic low-top basketball lifestyle sneakers na may premium materials at plush collar padding.', 4753.50, 20, 'products/3dXDNJFRZpiJ1OOp6qeYKQOhCtxLvxSlR2F9Db0O.jpg', '2026-12-18 08:26:28', '2026-12-18 08:26:28'),
(25, 1, 'Lacoste L001 Set Sneaker', '1980s tennis-inspired leather sneakers na may perforated panels, signature crocodile logo, at textured rubber outsole.', 6450.00, 25, 'products/ul52zKk6TbtuXCiLvwy9MEmR0DnaaU5U9VmDa0iw.jpg', '2026-12-18 08:27:14', '2026-12-18 08:27:14'),
(26, 1, 'Decathlon Run One Men\'s Running Shoes', 'Napakagaang beginner running at walking shoes (180g lang per shoe) para sa jogging at gym.', 790.00, 60, 'products/AfFGNRjQLhtnv1q6IawGnTPpZITuxWefruxvkgxO.jpg', '2026-12-18 08:27:57', '2026-12-18 08:27:57'),
(27, 1, 'Decathlon Run One Men\'s Running Shoes', 'Napakagaang beginner running at walking shoes (180g lang per shoe) para sa jogging at gym.', 790.00, 60, 'products/LaWRYWdH9nmq9wREw5Y8JhPbbZqXOyb0DcIvd7eF.jpg', '2026-12-18 08:27:57', '2026-12-18 08:27:57'),
(28, 1, 'Nike Promina Men\'s Walking/Training Shoes', 'May mataas na foam stack at grooved rocker outsole para sa malambot na cushioning sa mahabang lakaran.', 3130.00, 55, 'products/vDMAynbBBGSD3XKyETG6laQnKWVbLyB9Bw3Qz97R.jpg', '2026-12-18 08:28:28', '2026-12-18 08:28:28'),
(29, 1, 'World Balance Speed Runners', 'Lightweight running shoes para sa mabilisang takbo at long-distance road runs.', 3299.00, 45, 'products/fjNMOs2ciLD6r3OlCNyY7C4fpWjbf8xLnevb8tGt.jpg', '2026-12-18 08:29:06', '2026-12-18 08:29:06'),
(30, 1, 'Nike Quest 7 Men\'s Road Running Shoes', 'Road running shoes na may dagdag na espasyo sa forefoot at high-traction rubber outsole.', 3726.80, 30, 'products/wUptCyKgfak6i9vGuUiUyh7XI3IsfbDkpxScSejQ.jpg', '2026-12-18 08:29:45', '2026-12-18 08:29:45'),
(31, 1, 'Nike Revolution 8 Men\'s Road Running Shoes', 'May mas breathable na mesh upper, malambot na foam midsole, at flexible forefoot.', 4531.00, 20, 'products/YOdMbb9Fkpv3KxrQYjCzdwv957YC6PM8kC0JtBXQ.jpg', '2026-12-18 08:30:08', '2026-12-18 08:30:08'),
(32, 2, 'Anker Soundcore R50i NC', 'True wireless earbuds na may 10mm drivers, Active Noise Cancellation (ANC), Bluetooth 5.3, at hanggang 45 oras na playtime.', 1294.98, 15, 'products/KXDYxvY3JVOW8BPmwbRQehffNoBhJNIO5lJTbijA.jpg', '2026-12-18 08:33:13', '2026-12-18 08:33:13'),
(33, 2, 'Logitech G435 Lightspeed Wireless', 'Ultra-light wireless gaming headset na may dual beamforming mics, 40mm drivers, at 18-hour battery life.', 3795.00, 20, 'products/1Ma545td2BY9j0YbmNA09el4f1ZPdK8WeGq4AW90.jpg', '2026-12-18 08:33:43', '2026-12-18 08:33:43'),
(34, 2, 'JBL Go 4', 'Pocket-sized IP67 waterproof at dustproof speaker na may JBL Pro Sound at hanggang 7–9 oras na playtime.', 2209.00, 25, 'products/HXLz438ST7IsQQBOhSqKJSoHSQaaXFaXkYZWTbOC.jpg', '2026-12-18 08:34:09', '2026-12-18 08:34:09'),
(35, 2, 'Bavin PC007 22.5W Fast Charging', 'High-capacity power bank na may built-in Type-C at Lightning cables, LED display, at 22.5W fast charging.', 949.00, 33, 'products/WkTslwLFZbMMIuUaLx1MY5SxLFq8ev4FWulVemRn.jpg', '2026-12-18 08:34:38', '2026-12-18 08:34:38'),
(36, 2, 'Huawei Watch Fit 4', 'Manipis (9.5mm) at magaan (27g) na smartwatch na may 1.82\" AMOLED screen, 24/7 health monitoring, at Bluetooth calling.', 5499.00, 47, 'products/AfsWecvI477kmmaKjUo5aTJJ6TgNYqbdO94txndL.jpg', '2026-12-18 08:35:11', '2026-12-18 08:35:11'),
(37, 2, 'Logitech G304 Lightspeed', 'Lightweight wireless gaming mouse na may HERO sensor (hanggang 12,000 DPI) at 250-hour battery life.', 1599.00, 40, 'products/5pG3AEJBamSCtcSLXdAxTbVLGYilPnrHqkC0HZMY.jpg', '2026-12-18 08:35:55', '2026-12-18 08:35:55'),
(38, 2, 'AULA F99 Wireless Mechanical Keyboard', '98% layout tri-mode keyboard (Bluetooth 5.0, 2.4GHz, USB-C) na hot-swappable, may PBT keycaps, at 8000mAh battery.', 2795.00, 30, 'products/ozKVnTjbGO9w7ezasfkAcXLNkZ1AnLo58rDhYCur.jpg', '2026-12-18 08:36:24', '2026-12-18 08:36:24'),
(39, 2, 'Logitech Brio 100 Full HD Webcam', '1080p plug-and-play webcam na may auto-light balance, built-in mic, at sliding privacy shutter.', 1706.00, 60, 'products/bNV9ftK1l3rZZPB2Y35rp3ZM1I7i1hMP9NW0kxji.jpg', '2026-12-18 08:37:10', '2026-12-18 08:37:10'),
(40, 2, 'LG 27U411B-B 27\" FHD 144Hz IPS', '6,295.00', 6295.00, 10, 'products/2oESg8i0AAkwzKR3wn4Szo6fs7vhaHKDEOw000uD.jpg', '2026-12-18 08:37:36', '2026-12-18 08:37:36'),
(41, 2, 'UGREEN Nexode 65W GaN', 'Compact GaN wall charger na kayang mag-fast charge ng laptop, tablet, at smartphone nang sabay-sabay.', 989.00, 15, 'products/3z5qPFkBPSa05l1ijx3b6iItrMuzCnB2Xz0Nebjb.jpg', '2026-12-18 08:38:02', '2026-12-18 08:38:02');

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
('6MQSXlEJ9g8fPaJIeT9WguXPh2UiW1dwSxXObRBr', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWUhRSUxkUXNFempJTVVQdzl5czZKbVFuRjI2NTFITG03bHdacmh1NCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mzc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMS9wcm9kdWN0cy9jcmVhdGUiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1797611883),
('uWrh9urSPYpbatNf1c6ElAPcAJeP653xJz9jDGuR', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.141.0 Chrome/150.0.7871.250 Electron/43.7.7 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNmQ5WENDRjV4SUdoSllhWEpkNVRwbDZaREsyT1BkYXAzZUpTV3dzcCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMS9wcm9kdWN0cyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1797610135);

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
-- Indexes for dumped tables
--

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
-- Indexes for table `categories`
--
ALTER TABLE `categories`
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
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `products_category_id_foreign` (`category_id`);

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
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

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
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=42;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
