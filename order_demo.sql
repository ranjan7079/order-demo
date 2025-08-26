-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Aug 26, 2025 at 10:09 AM
-- Server version: 9.1.0
-- PHP Version: 8.2.26

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `order_demo`
--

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
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `failed_jobs`
--

INSERT INTO `failed_jobs` (`id`, `uuid`, `connection`, `queue`, `payload`, `exception`, `failed_at`) VALUES
(1, '5fcc75d5-db3f-4837-84d3-d21b349ab086', 'database', 'default', '{\"uuid\":\"5fcc75d5-db3f-4837-84d3-d21b349ab086\",\"displayName\":\"App\\\\Jobs\\\\ProcessOrderJob\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":3,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":\"10\",\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\ProcessOrderJob\",\"command\":\"O:24:\\\"App\\\\Jobs\\\\ProcessOrderJob\\\":2:{s:7:\\\"orderId\\\";i:3;s:11:\\\"afterCommit\\\";b:1;}\"}}', 'InvalidArgumentException: View [view.name] not found. in C:\\wamp64\\www\\order-demo\\vendor\\laravel\\framework\\src\\Illuminate\\View\\FileViewFinder.php:137\nStack trace:\n#0 C:\\wamp64\\www\\order-demo\\vendor\\laravel\\framework\\src\\Illuminate\\View\\FileViewFinder.php(79): Illuminate\\View\\FileViewFinder->findInPaths()\n#1 C:\\wamp64\\www\\order-demo\\vendor\\laravel\\framework\\src\\Illuminate\\View\\Factory.php(138): Illuminate\\View\\FileViewFinder->find()\n#2 C:\\wamp64\\www\\order-demo\\vendor\\laravel\\framework\\src\\Illuminate\\Mail\\Mailer.php(383): Illuminate\\View\\Factory->make()\n#3 C:\\wamp64\\www\\order-demo\\vendor\\laravel\\framework\\src\\Illuminate\\Mail\\Mailer.php(360): Illuminate\\Mail\\Mailer->renderView()\n#4 C:\\wamp64\\www\\order-demo\\vendor\\laravel\\framework\\src\\Illuminate\\Mail\\Mailer.php(272): Illuminate\\Mail\\Mailer->addContent()\n#5 C:\\wamp64\\www\\order-demo\\vendor\\laravel\\framework\\src\\Illuminate\\Mail\\Mailable.php(212): Illuminate\\Mail\\Mailer->send()\n#6 C:\\wamp64\\www\\order-demo\\vendor\\laravel\\framework\\src\\Illuminate\\Support\\Traits\\Localizable.php(19): Illuminate\\Mail\\Mailable->Illuminate\\Mail\\{closure}()\n#7 C:\\wamp64\\www\\order-demo\\vendor\\laravel\\framework\\src\\Illuminate\\Mail\\Mailable.php(213): Illuminate\\Mail\\Mailable->withLocale()\n#8 C:\\wamp64\\www\\order-demo\\vendor\\laravel\\framework\\src\\Illuminate\\Mail\\Mailer.php(309): Illuminate\\Mail\\Mailable->send()\n#9 C:\\wamp64\\www\\order-demo\\vendor\\laravel\\framework\\src\\Illuminate\\Mail\\Mailer.php(253): Illuminate\\Mail\\Mailer->sendMailable()\n#10 C:\\wamp64\\www\\order-demo\\vendor\\laravel\\framework\\src\\Illuminate\\Mail\\PendingMail.php(124): Illuminate\\Mail\\Mailer->send()\n#11 C:\\wamp64\\www\\order-demo\\app\\Jobs\\ProcessOrderJob.php(37): Illuminate\\Mail\\PendingMail->send()\n#12 C:\\wamp64\\www\\order-demo\\vendor\\laravel\\framework\\src\\Illuminate\\Database\\Concerns\\ManagesTransactions.php(30): App\\Jobs\\ProcessOrderJob->App\\Jobs\\{closure}()\n#13 C:\\wamp64\\www\\order-demo\\vendor\\laravel\\framework\\src\\Illuminate\\Database\\DatabaseManager.php(469): Illuminate\\Database\\Connection->transaction()\n#14 C:\\wamp64\\www\\order-demo\\vendor\\laravel\\framework\\src\\Illuminate\\Support\\Facades\\Facade.php(338): Illuminate\\Database\\DatabaseManager->__call()\n#15 C:\\wamp64\\www\\order-demo\\app\\Jobs\\ProcessOrderJob.php(38): Illuminate\\Support\\Facades\\Facade::__callStatic()\n#16 C:\\wamp64\\www\\order-demo\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\BoundMethod.php(36): App\\Jobs\\ProcessOrderJob->handle()\n#17 C:\\wamp64\\www\\order-demo\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\Util.php(41): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#18 C:\\wamp64\\www\\order-demo\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\BoundMethod.php(93): Illuminate\\Container\\Util::unwrapIfClosure()\n#19 C:\\wamp64\\www\\order-demo\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\BoundMethod.php(37): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#20 C:\\wamp64\\www\\order-demo\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\Container.php(661): Illuminate\\Container\\BoundMethod::call()\n#21 C:\\wamp64\\www\\order-demo\\vendor\\laravel\\framework\\src\\Illuminate\\Bus\\Dispatcher.php(128): Illuminate\\Container\\Container->call()\n#22 C:\\wamp64\\www\\order-demo\\vendor\\laravel\\framework\\src\\Illuminate\\Pipeline\\Pipeline.php(141): Illuminate\\Bus\\Dispatcher->Illuminate\\Bus\\{closure}()\n#23 C:\\wamp64\\www\\order-demo\\vendor\\laravel\\framework\\src\\Illuminate\\Pipeline\\Pipeline.php(116): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#24 C:\\wamp64\\www\\order-demo\\vendor\\laravel\\framework\\src\\Illuminate\\Bus\\Dispatcher.php(132): Illuminate\\Pipeline\\Pipeline->then()\n#25 C:\\wamp64\\www\\order-demo\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\CallQueuedHandler.php(124): Illuminate\\Bus\\Dispatcher->dispatchNow()\n#26 C:\\wamp64\\www\\order-demo\\vendor\\laravel\\framework\\src\\Illuminate\\Pipeline\\Pipeline.php(141): Illuminate\\Queue\\CallQueuedHandler->Illuminate\\Queue\\{closure}()\n#27 C:\\wamp64\\www\\order-demo\\vendor\\laravel\\framework\\src\\Illuminate\\Pipeline\\Pipeline.php(116): Illuminate\\Pipeline\\Pipeline->Illuminate\\Pipeline\\{closure}()\n#28 C:\\wamp64\\www\\order-demo\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\CallQueuedHandler.php(126): Illuminate\\Pipeline\\Pipeline->then()\n#29 C:\\wamp64\\www\\order-demo\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\CallQueuedHandler.php(70): Illuminate\\Queue\\CallQueuedHandler->dispatchThroughMiddleware()\n#30 C:\\wamp64\\www\\order-demo\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\Jobs\\Job.php(98): Illuminate\\Queue\\CallQueuedHandler->call()\n#31 C:\\wamp64\\www\\order-demo\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\Worker.php(425): Illuminate\\Queue\\Jobs\\Job->fire()\n#32 C:\\wamp64\\www\\order-demo\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\Worker.php(375): Illuminate\\Queue\\Worker->process()\n#33 C:\\wamp64\\www\\order-demo\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\Worker.php(173): Illuminate\\Queue\\Worker->runJob()\n#34 C:\\wamp64\\www\\order-demo\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\Console\\WorkCommand.php(148): Illuminate\\Queue\\Worker->daemon()\n#35 C:\\wamp64\\www\\order-demo\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\Console\\WorkCommand.php(131): Illuminate\\Queue\\Console\\WorkCommand->runWorker()\n#36 C:\\wamp64\\www\\order-demo\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\BoundMethod.php(36): Illuminate\\Queue\\Console\\WorkCommand->handle()\n#37 C:\\wamp64\\www\\order-demo\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\Util.php(41): Illuminate\\Container\\BoundMethod::Illuminate\\Container\\{closure}()\n#38 C:\\wamp64\\www\\order-demo\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\BoundMethod.php(93): Illuminate\\Container\\Util::unwrapIfClosure()\n#39 C:\\wamp64\\www\\order-demo\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\BoundMethod.php(37): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#40 C:\\wamp64\\www\\order-demo\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\Container.php(661): Illuminate\\Container\\BoundMethod::call()\n#41 C:\\wamp64\\www\\order-demo\\vendor\\laravel\\framework\\src\\Illuminate\\Console\\Command.php(183): Illuminate\\Container\\Container->call()\n#42 C:\\wamp64\\www\\order-demo\\vendor\\symfony\\console\\Command\\Command.php(291): Illuminate\\Console\\Command->execute()\n#43 C:\\wamp64\\www\\order-demo\\vendor\\laravel\\framework\\src\\Illuminate\\Console\\Command.php(153): Symfony\\Component\\Console\\Command\\Command->run()\n#44 C:\\wamp64\\www\\order-demo\\vendor\\symfony\\console\\Application.php(1014): Illuminate\\Console\\Command->run()\n#45 C:\\wamp64\\www\\order-demo\\vendor\\symfony\\console\\Application.php(301): Symfony\\Component\\Console\\Application->doRunCommand()\n#46 C:\\wamp64\\www\\order-demo\\vendor\\symfony\\console\\Application.php(171): Symfony\\Component\\Console\\Application->doRun()\n#47 C:\\wamp64\\www\\order-demo\\vendor\\laravel\\framework\\src\\Illuminate\\Console\\Application.php(102): Symfony\\Component\\Console\\Application->run()\n#48 C:\\wamp64\\www\\order-demo\\vendor\\laravel\\framework\\src\\Illuminate\\Foundation\\Console\\Kernel.php(155): Illuminate\\Console\\Application->run()\n#49 C:\\wamp64\\www\\order-demo\\artisan(37): Illuminate\\Foundation\\Console\\Kernel->handle()\n#50 {main}', '2025-08-26 03:05:35');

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
) ENGINE=MyISAM AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
) ENGINE=MyISAM AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_resets_table', 1),
(3, '2019_08_19_000000_create_failed_jobs_table', 1),
(4, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(5, '2025_08_25_101827_create_jobs_table', 1),
(6, '2025_08_25_101905_create_failed_jobs_table', 2),
(7, '2025_08_25_102147_create_orders_table', 2);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
CREATE TABLE IF NOT EXISTS `orders` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` bigint UNSIGNED NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `status` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `customer_email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `orders_user_id_index` (`user_id`)
) ENGINE=MyISAM AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `user_id`, `amount`, `status`, `customer_email`, `meta`, `created_at`, `updated_at`) VALUES
(1, 1, 1499.00, 'pending', NULL, '{\"note\": \"first order\", \"items\": [1, 2, 3]}', '2025-08-25 06:10:42', '2025-08-25 06:10:42'),
(2, 1, 1499.00, 'processed', NULL, '{\"note\": \"first order\", \"items\": [1, 2, 3]}', '2025-08-25 06:18:23', '2025-08-25 06:18:27'),
(3, 1, 1499.00, 'failed', NULL, '{\"note\": \"first order\", \"items\": [1, 2, 3]}', '2025-08-26 02:31:07', '2025-08-26 03:05:35'),
(4, 3, 1420.00, 'pending', 'sharmaranjan7079@gmail.com', '{\"note\": \"1st order\", \"items\": [1, 2, 0, 3]}', '2025-08-26 03:30:07', '2025-08-26 03:30:07'),
(5, 3, 1420.00, 'pending', 'sharmaranjan7079@gmail.com', '{\"note\": \"1st order\", \"items\": [1, 2, 0, 3]}', '2025-08-26 03:31:31', '2025-08-26 03:31:31'),
(6, 3, 1420.00, 'processed', 'sharmaranjan7079@gmail.com', '{\"note\": \"1st order\", \"items\": [1, 2, 0, 3]}', '2025-08-26 03:31:49', '2025-08-26 03:38:10'),
(7, 4, 3300.00, 'processed', 'kaalbhairo7079@gmail.com', '{\"note\": \"1st order\", \"items\": [1, 2, 0, 3]}', '2025-08-26 03:36:28', '2025-08-26 03:38:16'),
(8, 4, 3300.00, 'processed', 'kaalbhairo7079@gmail.com', '{\"note\": \"1st order\", \"items\": [1, 2, 0, 3]}', '2025-08-26 03:38:16', '2025-08-26 03:38:17'),
(9, 4, 3300.00, 'processed', 'kaalbhairo7079@gmail.com', '{\"note\": \"1st order\", \"items\": [1, 2, 0, 3]}', '2025-08-26 03:40:49', '2025-08-26 03:40:51'),
(10, 4, 3300.00, 'processed', 'kaalbhairo7079@gmail.com', '{\"note\": \"1st order\", \"items\": [1, 2, 0, 3]}', '2025-08-26 03:43:38', '2025-08-26 03:43:39'),
(11, 4, 3300.00, 'processed', 'kaalbhairo7079@gmail.com', '{\"note\": \"1st order\", \"items\": [1, 2, 0, 3]}', '2025-08-26 04:09:02', '2025-08-26 04:09:05');

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

DROP TABLE IF EXISTS `password_resets`;
CREATE TABLE IF NOT EXISTS `password_resets` (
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
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
CREATE TABLE IF NOT EXISTS `users` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
