-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3307
-- Generation Time: Nov 27, 2025 at 09:12 AM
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
-- Database: `quizolve_production`
--

-- --------------------------------------------------------

--
-- Table structure for table `answers`
--

CREATE TABLE `answers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `quiz_id` bigint(20) UNSIGNED NOT NULL,
  `level` varchar(12) NOT NULL,
  `content` text NOT NULL,
  `points_credited` decimal(5,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `answers`
--

INSERT INTO `answers` (`id`, `user_id`, `quiz_id`, `level`, `content`, `points_credited`, `created_at`, `updated_at`) VALUES
(387, 0, 64, 'level_one', '{\"user_score\":0,\"total_score\":27,\"user_time\":180,\"user_time_ms\":180000,\"total_time\":\"180\",\"result\":{\"869\":\"false\",\"870\":\"false\",\"871\":\"false\",\"872\":\"false\",\"873\":\"false\",\"874\":\"false\",\"875\":\"false\",\"876\":\"false\",\"877\":\"false\",\"878\":\"false\",\"879\":\"false\",\"880\":\"false\",\"881\":\"false\",\"882\":\"false\",\"883\":\"false\",\"884\":\"false\",\"885\":\"false\",\"886\":\"false\",\"887\":\"false\",\"888\":\"false\",\"889\":\"false\",\"890\":\"false\",\"891\":\"false\",\"892\":\"false\",\"893\":\"false\",\"894\":\"false\",\"895\":\"false\"},\"display_order\":[869,870,871,872,873,874,875,876,877,878,879,880,881,882,883,884,885,886,887,888,889,890,891,892,893,894,895],\"time_increased\":false}', 0.00, '2025-11-23 05:58:17', '2025-11-23 05:58:17'),
(388, 0, 114, 'level_one', '{\"user_score\":0,\"total_score\":6,\"user_time\":15,\"user_time_ms\":15000,\"total_time\":\"15\",\"result\":{\"1954\":\"false\",\"1955\":\"false\",\"1956\":\"false\",\"1957\":\"false\",\"1958\":\"false\",\"1959\":\"false\"},\"display_order\":[1954,1955,1956,1957,1958,1959],\"time_increased\":false}', 0.00, '2025-11-26 09:40:29', '2025-11-26 09:40:29');

-- --------------------------------------------------------

--
-- Table structure for table `blogs`
--

CREATE TABLE `blogs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `display_id` int(10) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `highlighted_content` varchar(800) NOT NULL,
  `content` text NOT NULL,
  `image` varchar(80) NOT NULL,
  `status` varchar(20) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `blog_comments`
--

CREATE TABLE `blog_comments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `blog_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `content` varchar(300) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('313756e5199032b4f1850a42ce33d1b2', 'i:1;', 1764223598),
('313756e5199032b4f1850a42ce33d1b2:timer', 'i:1764223598;', 1764223598);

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
  `title` varchar(80) NOT NULL,
  `color_class` varchar(15) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `title`, `color_class`) VALUES
(3, 'General Knowledge', 'bg-blue-600'),
(4, 'Science & Nature', 'bg-green-600'),
(5, 'Mathematics', 'bg-purple-700'),
(6, 'History', 'bg-yellow-800'),
(7, 'Geography', 'bg-teal-600'),
(8, 'Literature & Books', 'bg-rose-700'),
(9, 'Sports', 'bg-red-600'),
(10, 'Technology & Computers', 'bg-indigo-700'),
(11, 'Puzzles & Logic', 'bg-gray-700'),
(12, 'Current Affairs', 'bg-orange-600'),
(13, 'Languages & Vocabulary', 'bg-cyan-600'),
(14, 'Business & Finance', 'bg-amber-700'),
(15, 'Miscellaneous', 'bg-pink-600');

-- --------------------------------------------------------

--
-- Table structure for table `comments`
--

CREATE TABLE `comments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `quiz_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `content` varchar(300) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `contacts`
--

CREATE TABLE `contacts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(80) NOT NULL,
  `email` varchar(80) NOT NULL,
  `message` varchar(800) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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

--
-- Dumping data for table `jobs`
--

INSERT INTO `jobs` (`id`, `queue`, `payload`, `attempts`, `reserved_at`, `available_at`, `created_at`) VALUES
(1, 'default', '{\"uuid\":\"d2e7f2a8-2827-427c-8a5b-f21714f2d39e\",\"displayName\":\"App\\\\Notifications\\\\CustomResetPassword\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:2;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:37:\\\"App\\\\Notifications\\\\CustomResetPassword\\\":3:{s:6:\\\"\\u0000*\\u0000url\\\";s:135:\\\"http:\\/\\/localhost:3000\\/reset-password?token=a76c99523c4a7dfc80186413e364f689e8d11d06fd2d5d2b1a86433e36605a29&email=userqz1%40yopmail.com\\\";s:7:\\\"\\u0000*\\u0000user\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";i:2;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"ea09ceb4-2918-4d52-8edc-bb1608094571\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\"}}', 0, NULL, 1761918359, 1761918359),
(2, 'default', '{\"uuid\":\"21b020ca-9372-4be3-b7db-cfe958dd99c2\",\"displayName\":\"App\\\\Notifications\\\\CustomResetPassword\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:2;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:37:\\\"App\\\\Notifications\\\\CustomResetPassword\\\":3:{s:6:\\\"\\u0000*\\u0000url\\\";s:135:\\\"http:\\/\\/127.0.0.1:8001\\/reset-password?token=6c0bee5bd6095e56c6e7b4c1183135c9f483344021012f98522942940063847e&email=userqz1%40yopmail.com\\\";s:7:\\\"\\u0000*\\u0000user\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";i:2;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"a52f1d1f-587d-4cd4-80fe-10e68139d93c\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\"}}', 0, NULL, 1761919320, 1761919320),
(3, 'default', '{\"uuid\":\"7ae26726-4aa4-430a-a9ef-fff4e16c73cd\",\"displayName\":\"App\\\\Notifications\\\\CustomResetPassword\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:2;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:37:\\\"App\\\\Notifications\\\\CustomResetPassword\\\":3:{s:6:\\\"\\u0000*\\u0000url\\\";s:135:\\\"http:\\/\\/127.0.0.1:8001\\/reset-password?token=182f6b5daa6bf4e7afd6cf8a0340ee16b0b46872deb902cea21778e8e9062d34&email=userqz1%40yopmail.com\\\";s:7:\\\"\\u0000*\\u0000user\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";i:2;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"739817f6-396f-4c92-b633-3a95ab7d2237\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\"}}', 0, NULL, 1761919504, 1761919504),
(4, 'default', '{\"uuid\":\"af3c288c-cc3c-42aa-b190-34c98050c87f\",\"displayName\":\"App\\\\Notifications\\\\CustomResetPassword\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:2;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:37:\\\"App\\\\Notifications\\\\CustomResetPassword\\\":3:{s:6:\\\"\\u0000*\\u0000url\\\";s:135:\\\"http:\\/\\/127.0.0.1:8001\\/reset-password?token=f59c97ef700a2f89051e7421e0b28cdbb7f8c01e97dcb146a524fd1c44d875e2&email=userqz1%40yopmail.com\\\";s:7:\\\"\\u0000*\\u0000user\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";i:2;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"4e597f2d-9ab6-473b-9c88-1ef4881c2a67\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\"}}', 0, NULL, 1761919888, 1761919888),
(5, 'default', '{\"uuid\":\"0cf2eb5f-530b-4c94-871a-9cbaaeb0e497\",\"displayName\":\"App\\\\Notifications\\\\WelcomeEmail\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:14;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:30:\\\"App\\\\Notifications\\\\WelcomeEmail\\\":2:{s:7:\\\"\\u0000*\\u0000user\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";i:14;s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:2:\\\"id\\\";s:36:\\\"7eb99ccf-6455-43d6-8d50-bdb4bbf3925e\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:4:\\\"mail\\\";}}\"}}', 0, NULL, 1763658186, 1763658186);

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
(4, '2024_07_22_092012_create_user_details_table', 1),
(5, '2024_07_22_144556_create_categories_table', 1),
(6, '2024_07_23_142459_create_quizzes_table', 1),
(7, '2024_07_27_180301_create_questions_table', 1),
(8, '2024_08_05_141944_create_answers_table', 1),
(9, '2024_08_20_050525_create_comments_table', 1),
(10, '2024_08_21_060254_create_reactions_table', 1),
(11, '2024_08_21_060311_create_ratings_table', 1),
(12, '2024_08_24_163927_create_subcategories_table', 1),
(13, '2024_08_30_095209_create_blogs_table', 1),
(14, '2024_08_31_122517_create_blog_comments_table', 1),
(15, '2024_09_09_131904_create_contacts_table', 1),
(16, '2024_11_05_074023_create_personal_access_tokens_table', 1),
(17, '2024_11_06_075300_add_two_factor_columns_to_users_table', 1),
(18, '2025_07_26_140132_create_user_quiz_attempts_table', 1),
(19, '2025_08_07_171509_create_question_stats_table', 1),
(20, '2025_09_13_125923_update_defaults_in_question_stats_table', 2);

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
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `questions`
--

CREATE TABLE `questions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `quiz_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(800) NOT NULL,
  `content` text NOT NULL,
  `display_order` smallint(6) NOT NULL DEFAULT 0,
  `total_attempts` int(11) NOT NULL DEFAULT 0,
  `correct_attempts` int(11) NOT NULL DEFAULT 0,
  `total_attempts_level_one` int(11) NOT NULL DEFAULT 0,
  `correct_attempts_level_one` int(11) NOT NULL DEFAULT 0,
  `total_attempts_level_two` int(11) NOT NULL DEFAULT 0,
  `correct_attempts_level_two` int(11) NOT NULL DEFAULT 0,
  `total_attempts_level_three` int(11) NOT NULL DEFAULT 0,
  `correct_attempts_level_three` int(11) NOT NULL DEFAULT 0,
  `total_attempts_level_four` int(11) NOT NULL DEFAULT 0,
  `correct_attempts_level_four` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `questions`
--

INSERT INTO `questions` (`id`, `quiz_id`, `title`, `content`, `display_order`, `total_attempts`, `correct_attempts`, `total_attempts_level_one`, `correct_attempts_level_one`, `total_attempts_level_two`, `correct_attempts_level_two`, `total_attempts_level_three`, `correct_attempts_level_three`, `total_attempts_level_four`, `correct_attempts_level_four`, `created_at`, `updated_at`) VALUES
(246, 43, 'Violet', '{\"hint\":\"V\",\"answer\":\"Violet\",\"extra_match\":null,\"extra_hint\":null}', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-20 11:59:29', '2025-11-20 11:59:29'),
(247, 43, 'Indigo', '{\"hint\":\"I\",\"answer\":\"Indigo\",\"extra_match\":null,\"extra_hint\":null}', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-20 11:59:29', '2025-11-20 11:59:29'),
(248, 43, 'Blue', '{\"hint\":\"B\",\"answer\":\"Blue\",\"extra_match\":null,\"extra_hint\":null}', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-20 11:59:29', '2025-11-20 11:59:29'),
(249, 43, 'Green', '{\"hint\":\"G\",\"answer\":\"Green\",\"extra_match\":null,\"extra_hint\":null}', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-20 11:59:29', '2025-11-20 11:59:29'),
(250, 43, 'Yellow', '{\"hint\":\"Y\",\"answer\":\"Yellow\",\"extra_match\":null,\"extra_hint\":null}', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-20 11:59:29', '2025-11-20 11:59:29'),
(251, 43, 'Orange', '{\"hint\":\"O\",\"answer\":\"Orange\",\"extra_match\":null,\"extra_hint\":null}', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-20 11:59:29', '2025-11-20 11:59:29'),
(252, 43, 'Red', '{\"hint\":\"R\",\"answer\":\"Red\",\"extra_match\":null,\"extra_hint\":null}', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-20 11:59:29', '2025-11-20 11:59:29'),
(253, 44, 'Sunday', '{\"hint\":\"SUN\",\"answer\":\"Sunday\",\"extra_match\":null,\"extra_hint\":null}', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-20 12:02:22', '2025-11-20 12:02:22'),
(254, 44, 'Monday', '{\"hint\":\"MON\",\"answer\":\"Monday\",\"extra_match\":null,\"extra_hint\":null}', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-20 12:02:22', '2025-11-20 12:02:22'),
(255, 44, 'Tuesday', '{\"hint\":\"TUE\",\"answer\":\"Tuesday\",\"extra_match\":null,\"extra_hint\":null}', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-20 12:02:22', '2025-11-20 12:02:22'),
(256, 44, 'Wednesday', '{\"hint\":\"WED\",\"answer\":\"Wednesday\",\"extra_match\":null,\"extra_hint\":null}', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-20 12:02:22', '2025-11-20 12:02:22'),
(257, 44, 'Thursday', '{\"hint\":\"THU\",\"answer\":\"Thursday\",\"extra_match\":null,\"extra_hint\":null}', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-20 12:02:22', '2025-11-20 12:02:22'),
(258, 44, 'Friday', '{\"hint\":\"FRI\",\"answer\":\"Friday\",\"extra_match\":null,\"extra_hint\":null}', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-20 12:02:22', '2025-11-20 12:02:22'),
(259, 44, 'Saturday', '{\"hint\":\"SAT\",\"answer\":\"Saturday\",\"extra_match\":null,\"extra_hint\":null}', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-20 12:02:22', '2025-11-20 12:02:22'),
(260, 45, 'January', '{\"hint\":\"1\",\"answer\":\"January\",\"extra_match\":null,\"extra_hint\":null}', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-20 12:10:44', '2025-11-20 12:10:44'),
(261, 45, 'February', '{\"hint\":\"2\",\"answer\":\"February\",\"extra_match\":null,\"extra_hint\":null}', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-20 12:10:44', '2025-11-20 12:10:44'),
(262, 45, 'March', '{\"hint\":\"3\",\"answer\":\"March\",\"extra_match\":null,\"extra_hint\":null}', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-20 12:10:44', '2025-11-20 12:10:44'),
(263, 45, 'April', '{\"hint\":\"4\",\"answer\":\"April\",\"extra_match\":null,\"extra_hint\":null}', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-20 12:10:44', '2025-11-20 12:10:44'),
(264, 45, 'May', '{\"hint\":\"5\",\"answer\":\"May\",\"extra_match\":null,\"extra_hint\":null}', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-20 12:10:44', '2025-11-20 12:10:44'),
(265, 45, 'June', '{\"hint\":\"6\",\"answer\":\"June\",\"extra_match\":null,\"extra_hint\":null}', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-20 12:10:44', '2025-11-20 12:10:44'),
(266, 45, 'July', '{\"hint\":\"7\",\"answer\":\"July\",\"extra_match\":null,\"extra_hint\":null}', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-20 12:10:44', '2025-11-20 12:10:44'),
(267, 45, 'August', '{\"hint\":\"8\",\"answer\":\"August\",\"extra_match\":null,\"extra_hint\":null}', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-20 12:10:44', '2025-11-20 12:10:44'),
(268, 45, 'September', '{\"hint\":\"9\",\"answer\":\"September\",\"extra_match\":null,\"extra_hint\":null}', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-20 12:10:44', '2025-11-20 12:10:44'),
(269, 45, 'October', '{\"hint\":\"10\",\"answer\":\"October\",\"extra_match\":null,\"extra_hint\":null}', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-20 12:10:44', '2025-11-20 12:10:44'),
(270, 45, 'November', '{\"hint\":\"11\",\"answer\":\"November\",\"extra_match\":null,\"extra_hint\":null}', 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-20 12:10:44', '2025-11-20 12:10:44'),
(271, 45, 'December', '{\"hint\":\"12\",\"answer\":\"December\",\"extra_match\":null,\"extra_hint\":null}', 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-20 12:10:44', '2025-11-20 12:10:44'),
(272, 46, 'Africa', '{\"hint\":null,\"answer\":\"Africa\",\"extra_match\":null,\"extra_hint\":null}', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 08:46:41', '2025-11-21 08:46:41'),
(273, 46, 'Antarctica', '{\"hint\":null,\"answer\":\"Antarctica\",\"extra_match\":null,\"extra_hint\":null}', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 08:46:41', '2025-11-21 08:46:41'),
(274, 46, 'Asia', '{\"hint\":null,\"answer\":\"Asia\",\"extra_match\":null,\"extra_hint\":null}', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 08:46:41', '2025-11-21 08:46:41'),
(275, 46, 'Australia', '{\"hint\":null,\"answer\":\"Australia\",\"extra_match\":\"Oceania\",\"extra_hint\":null}', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 08:46:41', '2025-11-21 08:46:41'),
(276, 46, 'Europe', '{\"hint\":null,\"answer\":\"Europe\",\"extra_match\":null,\"extra_hint\":null}', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 08:46:41', '2025-11-21 08:46:41'),
(277, 46, 'North America', '{\"hint\":null,\"answer\":\"North America\",\"extra_match\":null,\"extra_hint\":null}', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 08:46:41', '2025-11-21 08:46:41'),
(278, 46, 'South America', '{\"hint\":null,\"answer\":\"South America\",\"extra_match\":null,\"extra_hint\":null}', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 08:46:41', '2025-11-21 08:46:41'),
(279, 47, 'Arctic', '{\"hint\":null,\"answer\":\"Arctic\",\"extra_match\":null,\"extra_hint\":null}', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 08:53:06', '2025-11-21 08:53:06'),
(280, 47, 'Atlantic', '{\"hint\":null,\"answer\":\"Atlantic\",\"extra_match\":null,\"extra_hint\":null}', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 08:53:06', '2025-11-21 08:53:06'),
(281, 47, 'Indian', '{\"hint\":null,\"answer\":\"Indian\",\"extra_match\":null,\"extra_hint\":null}', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 08:53:06', '2025-11-21 08:53:06'),
(282, 47, 'Pacific', '{\"hint\":null,\"answer\":\"Pacific\",\"extra_match\":null,\"extra_hint\":null}', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 08:53:06', '2025-11-21 08:53:06'),
(283, 47, 'Southern', '{\"hint\":null,\"answer\":\"Southern\",\"extra_match\":\"Antarctic\",\"extra_hint\":null}', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 08:53:06', '2025-11-21 08:53:06'),
(284, 48, 'Mercury', '{\"hint\":\"1\",\"answer\":\"Mercury\",\"extra_match\":null,\"extra_hint\":null}', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 09:06:09', '2025-11-21 09:06:09'),
(285, 48, 'Venus', '{\"hint\":\"2\",\"answer\":\"Venus\",\"extra_match\":null,\"extra_hint\":null}', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 09:06:09', '2025-11-21 09:06:09'),
(286, 48, 'Earth', '{\"hint\":\"3\",\"answer\":\"Earth\",\"extra_match\":null,\"extra_hint\":null}', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 09:06:09', '2025-11-21 09:06:09'),
(287, 48, 'Mars', '{\"hint\":\"4\",\"answer\":\"Mars\",\"extra_match\":null,\"extra_hint\":null}', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 09:06:09', '2025-11-21 09:06:09'),
(288, 48, 'Jupiter', '{\"hint\":\"5\",\"answer\":\"Jupiter\",\"extra_match\":null,\"extra_hint\":null}', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 09:06:09', '2025-11-21 09:06:09'),
(289, 48, 'Saturn', '{\"hint\":\"6\",\"answer\":\"Saturn\",\"extra_match\":null,\"extra_hint\":null}', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 09:06:09', '2025-11-21 09:06:09'),
(290, 48, 'Uranus', '{\"hint\":\"7\",\"answer\":\"Uranus\",\"extra_match\":null,\"extra_hint\":null}', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 09:06:09', '2025-11-21 09:06:09'),
(291, 48, 'Neptune', '{\"hint\":\"8\",\"answer\":\"Neptune\",\"extra_match\":null,\"extra_hint\":null}', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 09:06:09', '2025-11-21 09:06:09'),
(292, 49, 'Laugh out loud', '{\"hint\":\"LOL\",\"answer\":\"Laugh out loud\",\"extra_match\":null,\"extra_hint\":null}', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 09:35:26', '2025-11-21 09:35:26'),
(293, 49, 'Be right back', '{\"hint\":\"BRB\",\"answer\":\"Be right back\",\"extra_match\":null,\"extra_hint\":null}', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 09:35:26', '2025-11-21 09:35:26'),
(294, 49, 'I don’t know', '{\"hint\":\"IDK\",\"answer\":\"I don\\u2019t know\",\"extra_match\":\"I dont know\",\"extra_hint\":null}', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 09:35:26', '2025-11-21 09:35:26'),
(295, 49, 'By the way', '{\"hint\":\"BTW\",\"answer\":\"By the way\",\"extra_match\":null,\"extra_hint\":null}', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 09:35:26', '2025-11-21 09:35:26'),
(296, 49, 'Oh my god', '{\"hint\":\"OMG\",\"answer\":\"Oh my god\",\"extra_match\":null,\"extra_hint\":null}', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 09:35:26', '2025-11-21 09:35:26'),
(297, 49, 'To be honest', '{\"hint\":\"TBH\",\"answer\":\"To be honest\",\"extra_match\":null,\"extra_hint\":null}', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 09:35:26', '2025-11-21 09:35:26'),
(298, 49, 'In my opinion', '{\"hint\":\"IMO\",\"answer\":\"In my opinion\",\"extra_match\":null,\"extra_hint\":null}', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 09:35:26', '2025-11-21 09:35:26'),
(299, 49, 'Direct message', '{\"hint\":\"DM\",\"answer\":\"Direct message\",\"extra_match\":null,\"extra_hint\":null}', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 09:35:26', '2025-11-21 09:35:26'),
(300, 49, 'Talk to you later', '{\"hint\":\"TTYL\",\"answer\":\"Talk to you later\",\"extra_match\":null,\"extra_hint\":null}', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 09:35:26', '2025-11-21 09:35:26'),
(301, 49, 'Let me know', '{\"hint\":\"LMK\",\"answer\":\"Let me know\",\"extra_match\":null,\"extra_hint\":null}', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 09:35:26', '2025-11-21 09:35:26'),
(302, 49, 'As soon as possible', '{\"hint\":\"ASAP\",\"answer\":\"As soon as possible\",\"extra_match\":null,\"extra_hint\":null}', 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 09:35:26', '2025-11-21 09:35:26'),
(303, 49, 'For your information', '{\"hint\":\"FYI\",\"answer\":\"For your information\",\"extra_match\":null,\"extra_hint\":null}', 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 09:35:26', '2025-11-21 09:35:26'),
(304, 49, 'Got to go', '{\"hint\":\"GTG\",\"answer\":\"Got to go\",\"extra_match\":null,\"extra_hint\":null}', 13, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 09:35:26', '2025-11-21 09:35:26'),
(305, 49, 'In real life', '{\"hint\":\"IRL\",\"answer\":\"In real life\",\"extra_match\":null,\"extra_hint\":null}', 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 09:35:26', '2025-11-21 09:35:26'),
(306, 49, 'Just kidding', '{\"hint\":\"JK\",\"answer\":\"Just kidding\",\"extra_match\":null,\"extra_hint\":null}', 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 09:35:26', '2025-11-21 09:35:26'),
(307, 49, 'Right now', '{\"hint\":\"RN\",\"answer\":\"Right now\",\"extra_match\":null,\"extra_hint\":null}', 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 09:35:26', '2025-11-21 09:35:26'),
(308, 49, 'I love you', '{\"hint\":\"ILY\",\"answer\":\"I love you\",\"extra_match\":null,\"extra_hint\":null}', 17, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 09:35:26', '2025-11-21 09:35:26'),
(309, 49, 'Best friends forever', '{\"hint\":\"BFF\",\"answer\":\"Best friends forever\",\"extra_match\":null,\"extra_hint\":null}', 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 09:35:26', '2025-11-21 09:35:26'),
(310, 49, 'Good game', '{\"hint\":\"GG\",\"answer\":\"Good game\",\"extra_match\":null,\"extra_hint\":null}', 19, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 09:35:26', '2025-11-21 09:35:26'),
(311, 49, 'Away from keyboard', '{\"hint\":\"AFK\",\"answer\":\"Away from keyboard\",\"extra_match\":null,\"extra_hint\":null}', 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 09:35:26', '2025-11-21 09:35:26'),
(312, 50, 'Not gonna lie', '{\"hint\":\"NGL\",\"answer\":\"Not gonna lie\",\"extra_match\":null,\"extra_hint\":null}', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 09:40:46', '2025-11-21 09:40:46'),
(313, 50, 'Shaking my head', '{\"hint\":\"SMH\",\"answer\":\"Shaking my head\",\"extra_match\":null,\"extra_hint\":null}', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 09:40:46', '2025-11-21 09:40:46'),
(314, 50, 'I don’t care', '{\"hint\":\"IDC\",\"answer\":\"I don\\u2019t care\",\"extra_match\":\"I dont care\",\"extra_hint\":null}', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 09:40:46', '2025-11-21 09:40:46'),
(315, 50, 'For real', '{\"hint\":\"FR\",\"answer\":\"For real\",\"extra_match\":null,\"extra_hint\":null}', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 09:40:46', '2025-11-21 09:40:46'),
(316, 50, 'What you doing?', '{\"hint\":\"WYD\",\"answer\":\"What you doing?\",\"extra_match\":\"What you doing\",\"extra_hint\":null}', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 09:40:46', '2025-11-21 09:40:46'),
(317, 50, 'Hit me up', '{\"hint\":\"HMU\",\"answer\":\"Hit me up\",\"extra_match\":null,\"extra_hint\":null}', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 09:40:46', '2025-11-21 09:40:46'),
(318, 50, 'How you doing?', '{\"hint\":\"HYD\",\"answer\":\"How you doing?\",\"extra_match\":\"How you doing\",\"extra_hint\":null}', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 09:40:46', '2025-11-21 09:40:46'),
(319, 50, 'Work from home', '{\"hint\":\"WFH\",\"answer\":\"Work from home\",\"extra_match\":null,\"extra_hint\":null}', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 09:40:46', '2025-11-21 09:40:46'),
(320, 50, 'Too much information', '{\"hint\":\"TMI\",\"answer\":\"Too much information\",\"extra_match\":null,\"extra_hint\":null}', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 09:40:46', '2025-11-21 09:40:46'),
(321, 50, 'Rolling on the floor laughing', '{\"hint\":\"ROFL\",\"answer\":\"Rolling on the floor laughing\",\"extra_match\":null,\"extra_hint\":null}', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 09:40:46', '2025-11-21 09:40:46'),
(322, 50, 'For the win', '{\"hint\":\"FTW\",\"answer\":\"For the win\",\"extra_match\":null,\"extra_hint\":null}', 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 09:40:46', '2025-11-21 09:40:46'),
(323, 50, 'In my honest opinion', '{\"hint\":\"IMHO\",\"answer\":\"In my honest opinion\",\"extra_match\":\"In my humble opinion\",\"extra_hint\":null}', 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 09:40:46', '2025-11-21 09:40:46'),
(324, 50, 'Laughing my ass off', '{\"hint\":\"LMAO\",\"answer\":\"Laughing my ass off\",\"extra_match\":null,\"extra_hint\":null}', 13, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 09:40:46', '2025-11-21 09:40:46'),
(325, 50, 'One of my followers', '{\"hint\":\"OOMF\",\"answer\":\"One of my followers\",\"extra_match\":null,\"extra_hint\":null}', 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 09:40:46', '2025-11-21 09:40:46'),
(326, 50, 'Best at something', '{\"hint\":\"CEO OF\",\"answer\":\"Best at something\",\"extra_match\":null,\"extra_hint\":null}', 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 09:40:46', '2025-11-21 09:40:46'),
(327, 50, 'I love you so much', '{\"hint\":\"ILYSM\",\"answer\":\"I love you so much\",\"extra_match\":null,\"extra_hint\":null}', 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 09:40:46', '2025-11-21 09:40:46'),
(328, 50, 'Where you at?', '{\"hint\":\"WYA\",\"answer\":\"Where you at?\",\"extra_match\":\"Where you at\",\"extra_hint\":null}', 17, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 09:40:46', '2025-11-21 09:40:46'),
(329, 50, 'How about you?', '{\"hint\":\"HBU\",\"answer\":\"How about you?\",\"extra_match\":\"How about you\",\"extra_hint\":null}', 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 09:40:46', '2025-11-21 09:40:46'),
(330, 50, 'One true pairing', '{\"hint\":\"OTP\",\"answer\":\"One true pairing\",\"extra_match\":null,\"extra_hint\":null}', 19, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 09:40:46', '2025-11-21 09:40:46'),
(331, 50, 'Whatever', '{\"hint\":\"WTV\",\"answer\":\"Whatever\",\"extra_match\":null,\"extra_hint\":null}', 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 09:40:46', '2025-11-21 09:40:46'),
(332, 51, 'If you know, you know', '{\"hint\":\"IYKYK\",\"answer\":\"If you know, you know\",\"extra_match\":\"If you know you know\",\"extra_hint\":null}', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 09:50:23', '2025-11-21 09:50:23'),
(333, 51, 'I swear to god', '{\"hint\":\"ISTG\",\"answer\":\"I swear to god\",\"extra_match\":null,\"extra_hint\":null}', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 09:50:23', '2025-11-21 09:50:23'),
(334, 51, 'On god', '{\"hint\":\"ONG\",\"answer\":\"On god\",\"extra_match\":null,\"extra_hint\":null}', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 09:50:23', '2025-11-21 09:50:23'),
(335, 51, 'For you page', '{\"hint\":\"FYP\",\"answer\":\"For you page\",\"extra_match\":null,\"extra_hint\":null}', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 09:50:23', '2025-11-21 09:50:23'),
(336, 51, 'Point of view', '{\"hint\":\"POV\",\"answer\":\"Point of view\",\"extra_match\":null,\"extra_hint\":null}', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 09:50:23', '2025-11-21 09:50:23'),
(337, 51, 'Get ready with me', '{\"hint\":\"GRWM\",\"answer\":\"Get ready with me\",\"extra_match\":null,\"extra_hint\":null}', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 09:50:23', '2025-11-21 09:50:23'),
(338, 51, 'Outfit of the day', '{\"hint\":\"OOTD\",\"answer\":\"Outfit of the day\",\"extra_match\":null,\"extra_hint\":null}', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 09:50:23', '2025-11-21 09:50:23'),
(339, 51, 'Swear to god', '{\"hint\":\"STG\",\"answer\":\"Swear to god\",\"extra_match\":null,\"extra_hint\":null}', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 09:50:23', '2025-11-21 09:50:23'),
(340, 51, 'Too long; didn’t read', '{\"hint\":\"TL;DR\",\"answer\":\"Too long; didn\\u2019t read\",\"extra_match\":\"Too long didn\\u2019t read\",\"extra_hint\":null}', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 09:50:23', '2025-11-21 09:50:23'),
(341, 51, 'Your mileage may vary', '{\"hint\":\"YMMV\",\"answer\":\"Your mileage may vary\",\"extra_match\":null,\"extra_hint\":null}', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 09:50:23', '2025-11-21 09:50:23'),
(342, 51, 'Don’t worry', '{\"hint\":\"DW\",\"answer\":\"Don\\u2019t worry\",\"extra_match\":\"Dont worry\",\"extra_hint\":null}', 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 09:50:23', '2025-11-21 09:50:23'),
(343, 51, 'I don’t really care', '{\"hint\":\"IDRC\",\"answer\":\"I don\\u2019t really care\",\"extra_match\":\"I dont really care\",\"extra_hint\":null}', 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 09:50:23', '2025-11-21 09:50:23'),
(344, 51, 'What the hell', '{\"hint\":\"WTH\",\"answer\":\"What the hell\",\"extra_match\":null,\"extra_hint\":null}', 13, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 09:50:23', '2025-11-21 09:50:23'),
(345, 51, 'In case you missed it', '{\"hint\":\"ICYMI\",\"answer\":\"In case you missed it\",\"extra_match\":null,\"extra_hint\":null}', 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 09:50:23', '2025-11-21 09:50:23'),
(346, 51, 'To be fair', '{\"hint\":\"TBF\",\"answer\":\"To be fair\",\"extra_match\":null,\"extra_hint\":null}', 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 09:50:23', '2025-11-21 09:50:23'),
(347, 51, 'Suspicious', '{\"hint\":\"SUS\",\"answer\":\"Suspicious\",\"extra_match\":\"Shady\",\"extra_hint\":null}', 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 09:50:23', '2025-11-21 09:50:23'),
(348, 51, 'Lie', '{\"hint\":\"CAP\",\"answer\":\"Lie\",\"extra_match\":\"Not true\",\"extra_hint\":null}', 17, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 09:50:23', '2025-11-21 09:50:23'),
(349, 51, 'No lie', '{\"hint\":\"NO CAP\",\"answer\":\"No lie\",\"extra_match\":\"seriously\",\"extra_hint\":null}', 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 09:50:23', '2025-11-21 09:50:23'),
(350, 51, 'Direct messages', '{\"hint\":\"DMs\",\"answer\":\"Direct messages\",\"extra_match\":null,\"extra_hint\":null}', 19, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 09:50:23', '2025-11-21 09:50:23'),
(351, 51, 'How I feel when', '{\"hint\":\"HIFW\",\"answer\":\"How I feel when\",\"extra_match\":null,\"extra_hint\":null}', 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 09:50:23', '2025-11-21 09:50:23'),
(352, 52, 'Original poster', '{\"hint\":\"OP\",\"answer\":\"Original poster\",\"extra_match\":\"Overpowered\",\"extra_hint\":null}', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 10:04:55', '2025-11-21 10:04:55'),
(353, 52, 'Non playable character', '{\"hint\":\"NPC\",\"answer\":\"Non playable character\",\"extra_match\":null,\"extra_hint\":null}', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 10:04:55', '2025-11-21 10:04:55'),
(354, 52, 'Tiny or cute', '{\"hint\":\"SMOL\",\"answer\":\"Tiny or cute\",\"extra_match\":null,\"extra_hint\":null}', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 10:04:55', '2025-11-21 10:04:55'),
(355, 52, 'Express excitement', '{\"hint\":\"YEET\",\"answer\":\"Express excitement\",\"extra_match\":\"Throw\",\"extra_hint\":null}', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 10:04:55', '2025-11-21 10:04:55'),
(356, 52, 'Fear of missing out', '{\"hint\":\"FOMO\",\"answer\":\"Fear of missing out\",\"extra_match\":null,\"extra_hint\":null}', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 10:04:55', '2025-11-21 10:04:55'),
(357, 52, 'Right now I’m scrolling aimlessly', '{\"hint\":\"RNISA\",\"answer\":\"Right now I\\u2019m scrolling aimlessly\",\"extra_match\":\"Right now I am scrolling aimlessly\",\"extra_hint\":null}', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 10:04:55', '2025-11-21 10:04:55'),
(358, 52, 'Timeline', '{\"hint\":\"TL\",\"answer\":\"Timeline\",\"extra_match\":null,\"extra_hint\":null}', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 10:04:55', '2025-11-21 10:04:55'),
(359, 52, 'Copypasta', '{\"hint\":\"CP\",\"answer\":\"Copypasta\",\"extra_match\":null,\"extra_hint\":null}', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 10:04:55', '2025-11-21 10:04:55'),
(360, 52, 'Out of context', '{\"hint\":\"OOC\",\"answer\":\"Out of context\",\"extra_match\":null,\"extra_hint\":null}', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 10:04:55', '2025-11-21 10:04:55'),
(361, 52, 'Operational security', '{\"hint\":\"OPSEC\",\"answer\":\"Operational security\",\"extra_match\":null,\"extra_hint\":null}', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 10:04:55', '2025-11-21 10:04:55'),
(362, 52, 'Send me that', '{\"hint\":\"SMT\",\"answer\":\"Send me that\",\"extra_match\":null,\"extra_hint\":null}', 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 10:04:55', '2025-11-21 10:04:55'),
(363, 52, 'Roleplay', '{\"hint\":\"RP\",\"answer\":\"Roleplay\",\"extra_match\":null,\"extra_hint\":null}', 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 10:04:55', '2025-11-21 10:04:55'),
(364, 52, 'Good game, well played', '{\"hint\":\"GGWP\",\"answer\":\"Good game, well played\",\"extra_match\":\"Good game well played\",\"extra_hint\":null}', 13, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 10:04:55', '2025-11-21 10:04:55'),
(365, 52, 'Word of mouth', '{\"hint\":\"WOM\",\"answer\":\"Word of mouth\",\"extra_match\":null,\"extra_hint\":null}', 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 10:04:55', '2025-11-21 10:04:55'),
(366, 52, 'Among us', '{\"hint\":\"AMOGUS\",\"answer\":\"Among us\",\"extra_match\":null,\"extra_hint\":null}', 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 10:04:55', '2025-11-21 10:04:55'),
(367, 52, 'As far as I know', '{\"hint\":\"AFAIK\",\"answer\":\"As far as I know\",\"extra_match\":null,\"extra_hint\":null}', 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 10:04:55', '2025-11-21 10:04:55'),
(368, 52, 'Before anyone else', '{\"hint\":\"BAE\",\"answer\":\"Before anyone else\",\"extra_match\":null,\"extra_hint\":null}', 17, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 10:04:55', '2025-11-21 10:04:55'),
(369, 52, 'Read no more', '{\"hint\":\"RNM\",\"answer\":\"Read no more\",\"extra_match\":\"Skip this\",\"extra_hint\":null}', 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 10:04:55', '2025-11-21 10:04:55'),
(370, 52, 'For what it’s worth', '{\"hint\":\"FWIW\",\"answer\":\"For what it\\u2019s worth\",\"extra_match\":\"For what it is worth\",\"extra_hint\":null}', 19, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 10:04:55', '2025-11-21 10:04:55'),
(371, 52, 'Never mind', '{\"hint\":\"NVM\",\"answer\":\"Never mind\",\"extra_match\":null,\"extra_hint\":null}', 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 10:04:55', '2025-11-21 10:04:55'),
(372, 53, 'In any event', '{\"hint\":\"IAE\",\"answer\":\"In any event\",\"extra_match\":null,\"extra_hint\":null}', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 10:27:33', '2025-11-21 10:27:33'),
(373, 53, 'Shaking my head in disbelief', '{\"hint\":\"SMHID\",\"answer\":\"Shaking my head in disbelief\",\"extra_match\":null,\"extra_hint\":null}', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 10:27:33', '2025-11-21 10:27:33'),
(374, 53, 'Put me on your story', '{\"hint\":\"PMOYS\",\"answer\":\"Put me on your story\",\"extra_match\":null,\"extra_hint\":null}', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 10:27:33', '2025-11-21 10:27:33'),
(375, 53, 'For your entertainment', '{\"hint\":\"FYE\",\"answer\":\"For your entertainment\",\"extra_match\":null,\"extra_hint\":null}', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 10:27:33', '2025-11-21 10:27:33'),
(376, 53, 'That feeling when', '{\"hint\":\"TFW\",\"answer\":\"That feeling when\",\"extra_match\":null,\"extra_hint\":null}', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 10:27:33', '2025-11-21 10:27:33'),
(377, 53, 'My face when', '{\"hint\":\"MFW\",\"answer\":\"My face when\",\"extra_match\":null,\"extra_hint\":null}', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 10:27:33', '2025-11-21 10:27:33'),
(378, 53, 'Happy birthday reminder', '{\"hint\":\"HBDR\",\"answer\":\"Happy birthday reminder\",\"extra_match\":null,\"extra_hint\":null}', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 10:27:33', '2025-11-21 10:27:33'),
(379, 53, 'Explain like I’m 5', '{\"hint\":\"ELI5\",\"answer\":\"Explain like I\\u2019m 5\",\"extra_match\":\"Explain like I am 5\",\"extra_hint\":null}', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 10:27:33', '2025-11-21 10:27:33'),
(380, 53, 'Transformation trend', '{\"hint\":\"TT\",\"answer\":\"Transformation trend\",\"extra_match\":null,\"extra_hint\":null}', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 10:27:33', '2025-11-21 10:27:33'),
(381, 53, 'Today I learned', '{\"hint\":\"TIL\",\"answer\":\"Today I learned\",\"extra_match\":null,\"extra_hint\":null}', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 10:27:33', '2025-11-21 10:27:33'),
(382, 53, 'Change my view', '{\"hint\":\"CMV\",\"answer\":\"Change my view\",\"extra_match\":null,\"extra_hint\":null}', 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 10:27:33', '2025-11-21 10:27:33'),
(383, 53, 'Does anyone else', '{\"hint\":\"DAE\",\"answer\":\"Does anyone else\",\"extra_match\":null,\"extra_hint\":null}', 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 10:27:33', '2025-11-21 10:27:33'),
(384, 53, 'What do you mean', '{\"hint\":\"WDYM\",\"answer\":\"What do you mean\",\"extra_match\":null,\"extra_hint\":null}', 13, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 10:27:33', '2025-11-21 10:27:33'),
(385, 53, 'MTFBWY', '{\"hint\":\"MTFBWY\",\"answer\":\"MTFBWY\",\"extra_match\":null,\"extra_hint\":null}', 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 10:27:33', '2025-11-21 10:27:33'),
(386, 53, 'Slang indicating excitement or attraction', '{\"hint\":\"GYAT\",\"answer\":\"Slang indicating excitement or attraction\",\"extra_match\":null,\"extra_hint\":null}', 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 10:27:33', '2025-11-21 10:27:33'),
(387, 53, 'No reply needed', '{\"hint\":\"NRN\",\"answer\":\"No reply needed\",\"extra_match\":null,\"extra_hint\":null}', 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 10:27:33', '2025-11-21 10:27:33'),
(388, 53, 'Family', '{\"hint\":\"FAM\",\"answer\":\"Family\",\"extra_match\":null,\"extra_hint\":null}', 17, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 10:27:33', '2025-11-21 10:27:33'),
(389, 53, 'Shocked', '{\"hint\":\"SHOOK\",\"answer\":\"Shocked\",\"extra_match\":\"Surprised\",\"extra_hint\":null}', 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 10:27:33', '2025-11-21 10:27:33'),
(390, 53, 'Fixed that for you', '{\"hint\":\"FTFY\",\"answer\":\"Fixed that for you\",\"extra_match\":null,\"extra_hint\":null}', 19, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 10:27:33', '2025-11-21 10:27:33'),
(391, 53, 'Greatest of all time', '{\"hint\":\"GOAT\",\"answer\":\"Greatest of all time\",\"extra_match\":null,\"extra_hint\":null}', 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-21 10:27:33', '2025-11-21 10:27:33'),
(392, 54, 'Uruguay', '{\"hint\":\"1930\",\"answer\":\"Uruguay\",\"extra_match\":null,\"extra_hint\":null}', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:39:18', '2025-11-22 00:39:18'),
(393, 54, 'Italy', '{\"hint\":\"1934\",\"answer\":\"Italy\",\"extra_match\":null,\"extra_hint\":null}', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:39:18', '2025-11-22 00:39:18'),
(394, 54, 'Italy', '{\"hint\":\"1938\",\"answer\":\"Italy\",\"extra_match\":null,\"extra_hint\":null}', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:39:18', '2025-11-22 00:39:18'),
(395, 54, 'Uruguay', '{\"hint\":\"1950\",\"answer\":\"Uruguay\",\"extra_match\":null,\"extra_hint\":null}', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:39:18', '2025-11-22 00:39:18'),
(396, 54, 'West Germany', '{\"hint\":\"1954\",\"answer\":\"West Germany\",\"extra_match\":null,\"extra_hint\":null}', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:39:18', '2025-11-22 00:39:18'),
(397, 54, 'Brazil', '{\"hint\":\"1958\",\"answer\":\"Brazil\",\"extra_match\":null,\"extra_hint\":null}', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:39:18', '2025-11-22 00:39:18'),
(398, 54, 'Brazil', '{\"hint\":\"1962\",\"answer\":\"Brazil\",\"extra_match\":null,\"extra_hint\":null}', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:39:18', '2025-11-22 00:39:18'),
(399, 54, 'England', '{\"hint\":\"1966\",\"answer\":\"England\",\"extra_match\":null,\"extra_hint\":null}', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:39:18', '2025-11-22 00:39:18'),
(400, 54, 'Brazil', '{\"hint\":\"1970\",\"answer\":\"Brazil\",\"extra_match\":null,\"extra_hint\":null}', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:39:18', '2025-11-22 00:39:18'),
(401, 54, 'West Germany', '{\"hint\":\"1974\",\"answer\":\"West Germany\",\"extra_match\":null,\"extra_hint\":null}', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:39:18', '2025-11-22 00:39:18'),
(402, 54, 'Argentina', '{\"hint\":\"1978\",\"answer\":\"Argentina\",\"extra_match\":null,\"extra_hint\":null}', 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:39:18', '2025-11-22 00:39:18'),
(403, 54, 'Italy', '{\"hint\":\"1982\",\"answer\":\"Italy\",\"extra_match\":null,\"extra_hint\":null}', 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:39:18', '2025-11-22 00:39:18'),
(404, 54, 'Argentina', '{\"hint\":\"1986\",\"answer\":\"Argentina\",\"extra_match\":null,\"extra_hint\":null}', 13, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:39:18', '2025-11-22 00:39:18'),
(405, 54, 'West Germany', '{\"hint\":\"1990\",\"answer\":\"West Germany\",\"extra_match\":null,\"extra_hint\":null}', 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:39:18', '2025-11-22 00:39:18'),
(406, 54, 'Brazil', '{\"hint\":\"1994\",\"answer\":\"Brazil\",\"extra_match\":null,\"extra_hint\":null}', 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:39:18', '2025-11-22 00:39:18'),
(407, 54, 'France', '{\"hint\":\"1998\",\"answer\":\"France\",\"extra_match\":null,\"extra_hint\":null}', 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:39:18', '2025-11-22 00:39:18'),
(408, 54, 'Brazil', '{\"hint\":\"2002\",\"answer\":\"Brazil\",\"extra_match\":null,\"extra_hint\":null}', 17, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:39:18', '2025-11-22 00:39:18'),
(409, 54, 'Italy', '{\"hint\":\"2006\",\"answer\":\"Italy\",\"extra_match\":null,\"extra_hint\":null}', 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:39:18', '2025-11-22 00:39:18'),
(410, 54, 'Spain', '{\"hint\":\"2010\",\"answer\":\"Spain\",\"extra_match\":null,\"extra_hint\":null}', 19, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:39:18', '2025-11-22 00:39:18'),
(411, 54, 'Germany', '{\"hint\":\"2014\",\"answer\":\"Germany\",\"extra_match\":null,\"extra_hint\":null}', 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:39:18', '2025-11-22 00:39:18'),
(412, 54, 'France', '{\"hint\":\"2018\",\"answer\":\"France\",\"extra_match\":null,\"extra_hint\":null}', 21, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:39:18', '2025-11-22 00:39:18'),
(413, 54, 'Argentina', '{\"hint\":\"2022\",\"answer\":\"Argentina\",\"extra_match\":null,\"extra_hint\":null}', 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:39:18', '2025-11-22 00:39:18'),
(414, 55, 'Argentina', '{\"hint\":\"1930\",\"answer\":\"Argentina\",\"extra_match\":null,\"extra_hint\":null}', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:45:21', '2025-11-22 00:45:21'),
(415, 55, 'Czechoslovakia', '{\"hint\":\"1934\",\"answer\":\"Czechoslovakia\",\"extra_match\":null,\"extra_hint\":null}', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:45:21', '2025-11-22 00:45:21'),
(416, 55, 'Hungary', '{\"hint\":\"1938\",\"answer\":\"Hungary\",\"extra_match\":null,\"extra_hint\":null}', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:45:21', '2025-11-22 00:45:21'),
(417, 55, 'Brazil', '{\"hint\":\"1950\",\"answer\":\"Brazil\",\"extra_match\":null,\"extra_hint\":null}', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:45:21', '2025-11-22 00:45:21'),
(418, 55, 'Hungary', '{\"hint\":\"1954\",\"answer\":\"Hungary\",\"extra_match\":null,\"extra_hint\":null}', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:45:21', '2025-11-22 00:45:21'),
(419, 55, 'Sweden', '{\"hint\":\"1958\",\"answer\":\"Sweden\",\"extra_match\":null,\"extra_hint\":null}', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:45:21', '2025-11-22 00:45:21'),
(420, 55, 'Czechoslovakia', '{\"hint\":\"1962\",\"answer\":\"Czechoslovakia\",\"extra_match\":null,\"extra_hint\":null}', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:45:21', '2025-11-22 00:45:21'),
(421, 55, 'West Germany', '{\"hint\":\"1966\",\"answer\":\"West Germany\",\"extra_match\":null,\"extra_hint\":null}', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:45:21', '2025-11-22 00:45:21'),
(422, 55, 'Italy', '{\"hint\":\"1970\",\"answer\":\"Italy\",\"extra_match\":null,\"extra_hint\":null}', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:45:21', '2025-11-22 00:45:21'),
(423, 55, 'Netherlands', '{\"hint\":\"1974\",\"answer\":\"Netherlands\",\"extra_match\":null,\"extra_hint\":null}', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:45:21', '2025-11-22 00:45:21'),
(424, 55, 'Netherlands', '{\"hint\":\"1978\",\"answer\":\"Netherlands\",\"extra_match\":null,\"extra_hint\":null}', 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:45:21', '2025-11-22 00:45:21'),
(425, 55, 'West Germany', '{\"hint\":\"1982\",\"answer\":\"West Germany\",\"extra_match\":null,\"extra_hint\":null}', 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:45:21', '2025-11-22 00:45:21'),
(426, 55, 'West Germany', '{\"hint\":\"1986\",\"answer\":\"West Germany\",\"extra_match\":null,\"extra_hint\":null}', 13, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:45:21', '2025-11-22 00:45:21'),
(427, 55, 'Argentina', '{\"hint\":\"1990\",\"answer\":\"Argentina\",\"extra_match\":null,\"extra_hint\":null}', 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:45:21', '2025-11-22 00:45:21'),
(428, 55, 'Italy', '{\"hint\":\"1994\",\"answer\":\"Italy\",\"extra_match\":null,\"extra_hint\":null}', 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:45:21', '2025-11-22 00:45:21'),
(429, 55, 'Brazil', '{\"hint\":\"1998\",\"answer\":\"Brazil\",\"extra_match\":null,\"extra_hint\":null}', 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:45:21', '2025-11-22 00:45:21'),
(430, 55, 'Germany', '{\"hint\":\"2002\",\"answer\":\"Germany\",\"extra_match\":null,\"extra_hint\":null}', 17, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:45:21', '2025-11-22 00:45:21'),
(431, 55, 'France', '{\"hint\":\"2006\",\"answer\":\"France\",\"extra_match\":null,\"extra_hint\":null}', 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:45:21', '2025-11-22 00:45:21'),
(432, 55, 'Netherlands', '{\"hint\":\"2010\",\"answer\":\"Netherlands\",\"extra_match\":null,\"extra_hint\":null}', 19, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:45:21', '2025-11-22 00:45:21'),
(433, 55, 'Argentina', '{\"hint\":\"2014\",\"answer\":\"Argentina\",\"extra_match\":null,\"extra_hint\":null}', 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:45:21', '2025-11-22 00:45:21'),
(434, 55, 'Croatia', '{\"hint\":\"2018\",\"answer\":\"Croatia\",\"extra_match\":null,\"extra_hint\":null}', 21, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:45:21', '2025-11-22 00:45:21'),
(435, 55, 'France', '{\"hint\":\"2022\",\"answer\":\"France\",\"extra_match\":null,\"extra_hint\":null}', 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:45:21', '2025-11-22 00:45:21'),
(436, 56, 'Uruguay', '{\"hint\":\"1930\",\"answer\":\"Uruguay\",\"extra_match\":null,\"extra_hint\":null}', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:52:31', '2025-11-22 00:52:31'),
(437, 56, 'Italy', '{\"hint\":\"1934\",\"answer\":\"Italy\",\"extra_match\":null,\"extra_hint\":null}', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:52:31', '2025-11-22 00:52:31'),
(438, 56, 'France', '{\"hint\":\"1938\",\"answer\":\"France\",\"extra_match\":null,\"extra_hint\":null}', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:52:31', '2025-11-22 00:52:31'),
(439, 56, 'Brazil', '{\"hint\":\"1950\",\"answer\":\"Brazil\",\"extra_match\":null,\"extra_hint\":null}', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:52:31', '2025-11-22 00:52:31'),
(440, 56, 'Switzerland', '{\"hint\":\"1954\",\"answer\":\"Switzerland\",\"extra_match\":null,\"extra_hint\":null}', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:52:31', '2025-11-22 00:52:31'),
(441, 56, 'Sweden', '{\"hint\":\"1958\",\"answer\":\"Sweden\",\"extra_match\":null,\"extra_hint\":null}', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:52:31', '2025-11-22 00:52:31'),
(442, 56, 'Chile', '{\"hint\":\"1962\",\"answer\":\"Chile\",\"extra_match\":null,\"extra_hint\":null}', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:52:31', '2025-11-22 00:52:31'),
(443, 56, 'England', '{\"hint\":\"1966\",\"answer\":\"England\",\"extra_match\":null,\"extra_hint\":null}', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:52:31', '2025-11-22 00:52:31'),
(444, 56, 'Mexico', '{\"hint\":\"1970\",\"answer\":\"Mexico\",\"extra_match\":null,\"extra_hint\":null}', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:52:31', '2025-11-22 00:52:31'),
(445, 56, 'West Germany', '{\"hint\":\"1974\",\"answer\":\"West Germany\",\"extra_match\":null,\"extra_hint\":null}', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:52:31', '2025-11-22 00:52:31'),
(446, 56, 'Argentina', '{\"hint\":\"1978\",\"answer\":\"Argentina\",\"extra_match\":null,\"extra_hint\":null}', 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:52:31', '2025-11-22 00:52:31'),
(447, 56, 'Spain', '{\"hint\":\"1982\",\"answer\":\"Spain\",\"extra_match\":null,\"extra_hint\":null}', 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:52:31', '2025-11-22 00:52:31'),
(448, 56, 'Mexico', '{\"hint\":\"1986\",\"answer\":\"Mexico\",\"extra_match\":null,\"extra_hint\":null}', 13, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:52:31', '2025-11-22 00:52:31'),
(449, 56, 'Italy', '{\"hint\":\"1990\",\"answer\":\"Italy\",\"extra_match\":null,\"extra_hint\":null}', 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:52:31', '2025-11-22 00:52:31'),
(450, 56, 'United States', '{\"hint\":\"1994\",\"answer\":\"United States\",\"extra_match\":\"US\",\"extra_hint\":null}', 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:52:31', '2025-11-22 00:52:31'),
(451, 56, 'France', '{\"hint\":\"1998\",\"answer\":\"France\",\"extra_match\":null,\"extra_hint\":null}', 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:52:31', '2025-11-22 00:52:31'),
(452, 56, 'Japan', '{\"hint\":\"2002\",\"answer\":\"Japan\",\"extra_match\":null,\"extra_hint\":null}', 17, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:52:31', '2025-11-22 00:52:31'),
(453, 56, 'Germany', '{\"hint\":\"2006\",\"answer\":\"Germany\",\"extra_match\":null,\"extra_hint\":null}', 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:52:31', '2025-11-22 00:52:31'),
(454, 56, 'South Africa', '{\"hint\":\"2010\",\"answer\":\"South Africa\",\"extra_match\":null,\"extra_hint\":null}', 19, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:52:31', '2025-11-22 00:52:31'),
(455, 56, 'Brazil', '{\"hint\":\"2014\",\"answer\":\"Brazil\",\"extra_match\":null,\"extra_hint\":null}', 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:52:31', '2025-11-22 00:52:31'),
(456, 56, 'Russia', '{\"hint\":\"2018\",\"answer\":\"Russia\",\"extra_match\":null,\"extra_hint\":null}', 21, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:52:31', '2025-11-22 00:52:31'),
(457, 56, 'Qatar', '{\"hint\":\"2022\",\"answer\":\"Qatar\",\"extra_match\":null,\"extra_hint\":null}', 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:52:31', '2025-11-22 00:52:31'),
(458, 57, 'Montevideo', '{\"hint\":\"1930\",\"answer\":\"Montevideo\",\"extra_match\":null,\"extra_hint\":null}', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:58:59', '2025-11-22 00:58:59'),
(459, 57, 'Rome', '{\"hint\":\"1934\",\"answer\":\"Rome\",\"extra_match\":null,\"extra_hint\":null}', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:58:59', '2025-11-22 00:58:59'),
(460, 57, 'Paris', '{\"hint\":\"1938\",\"answer\":\"Paris\",\"extra_match\":null,\"extra_hint\":null}', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:58:59', '2025-11-22 00:58:59'),
(461, 57, 'Rio de Janeiro', '{\"hint\":\"1950\",\"answer\":\"Rio de Janeiro\",\"extra_match\":null,\"extra_hint\":null}', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:58:59', '2025-11-22 00:58:59'),
(462, 57, 'Bern', '{\"hint\":\"1954\",\"answer\":\"Bern\",\"extra_match\":null,\"extra_hint\":null}', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:58:59', '2025-11-22 00:58:59'),
(463, 57, 'Solna', '{\"hint\":\"1958\",\"answer\":\"Solna\",\"extra_match\":null,\"extra_hint\":null}', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:58:59', '2025-11-22 00:58:59'),
(464, 57, 'Santiago', '{\"hint\":\"1962\",\"answer\":\"Santiago\",\"extra_match\":null,\"extra_hint\":null}', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:58:59', '2025-11-22 00:58:59'),
(465, 57, 'London', '{\"hint\":\"1966\",\"answer\":\"London\",\"extra_match\":null,\"extra_hint\":null}', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:58:59', '2025-11-22 00:58:59'),
(466, 57, 'Mexico City', '{\"hint\":\"1970\",\"answer\":\"Mexico City\",\"extra_match\":null,\"extra_hint\":null}', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:58:59', '2025-11-22 00:58:59'),
(467, 57, 'Munich', '{\"hint\":\"1974\",\"answer\":\"Munich\",\"extra_match\":null,\"extra_hint\":null}', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:58:59', '2025-11-22 00:58:59'),
(468, 57, 'Buenos Aires', '{\"hint\":\"1978\",\"answer\":\"Buenos Aires\",\"extra_match\":null,\"extra_hint\":null}', 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:58:59', '2025-11-22 00:58:59'),
(469, 57, 'Madrid', '{\"hint\":\"1982\",\"answer\":\"Madrid\",\"extra_match\":null,\"extra_hint\":null}', 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:58:59', '2025-11-22 00:58:59'),
(470, 57, 'Mexico City', '{\"hint\":\"1986\",\"answer\":\"Mexico City\",\"extra_match\":null,\"extra_hint\":null}', 13, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:58:59', '2025-11-22 00:58:59'),
(471, 57, 'Rome', '{\"hint\":\"1990\",\"answer\":\"Rome\",\"extra_match\":null,\"extra_hint\":null}', 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:58:59', '2025-11-22 00:58:59'),
(472, 57, 'Pasadena', '{\"hint\":\"1994\",\"answer\":\"Pasadena\",\"extra_match\":\"California\",\"extra_hint\":null}', 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:58:59', '2025-11-22 00:58:59'),
(473, 57, 'Saint-Denis', '{\"hint\":\"1998\",\"answer\":\"Saint-Denis\",\"extra_match\":null,\"extra_hint\":null}', 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:58:59', '2025-11-22 00:58:59'),
(474, 57, 'Yokohama', '{\"hint\":\"2002\",\"answer\":\"Yokohama\",\"extra_match\":null,\"extra_hint\":null}', 17, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:58:59', '2025-11-22 00:58:59'),
(475, 57, 'Berlin', '{\"hint\":\"2006\",\"answer\":\"Berlin\",\"extra_match\":null,\"extra_hint\":null}', 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:58:59', '2025-11-22 00:58:59'),
(476, 57, 'Johannesburg', '{\"hint\":\"2010\",\"answer\":\"Johannesburg\",\"extra_match\":null,\"extra_hint\":null}', 19, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:58:59', '2025-11-22 00:58:59'),
(477, 57, 'Rio de Janeiro', '{\"hint\":\"2014\",\"answer\":\"Rio de Janeiro\",\"extra_match\":null,\"extra_hint\":null}', 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:58:59', '2025-11-22 00:58:59'),
(478, 57, 'Moscow', '{\"hint\":\"2018\",\"answer\":\"Moscow\",\"extra_match\":null,\"extra_hint\":null}', 21, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:58:59', '2025-11-22 00:58:59'),
(479, 57, 'Lusail', '{\"hint\":\"2022\",\"answer\":\"Lusail\",\"extra_match\":null,\"extra_hint\":null}', 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 00:58:59', '2025-11-22 00:58:59'),
(480, 58, 'Alabama', '{\"hint\":\"AL\",\"answer\":\"Alabama\",\"extra_match\":null,\"extra_hint\":null}', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:31:51', '2025-11-22 01:31:51'),
(481, 58, 'Alaska', '{\"hint\":\"AK\",\"answer\":\"Alaska\",\"extra_match\":null,\"extra_hint\":null}', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:31:51', '2025-11-22 01:31:51'),
(482, 58, 'Arizona', '{\"hint\":\"AZ\",\"answer\":\"Arizona\",\"extra_match\":null,\"extra_hint\":null}', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:31:51', '2025-11-22 01:31:51'),
(483, 58, 'Arkansas', '{\"hint\":\"AR\",\"answer\":\"Arkansas\",\"extra_match\":null,\"extra_hint\":null}', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:31:51', '2025-11-22 01:31:51'),
(484, 58, 'California', '{\"hint\":\"CA\",\"answer\":\"California\",\"extra_match\":null,\"extra_hint\":null}', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:31:51', '2025-11-22 01:31:51'),
(485, 58, 'Colorado', '{\"hint\":\"CO\",\"answer\":\"Colorado\",\"extra_match\":null,\"extra_hint\":null}', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:31:51', '2025-11-22 01:31:51'),
(486, 58, 'Connecticut', '{\"hint\":\"CT\",\"answer\":\"Connecticut\",\"extra_match\":null,\"extra_hint\":null}', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:31:51', '2025-11-22 01:31:51'),
(487, 58, 'Delaware', '{\"hint\":\"DE\",\"answer\":\"Delaware\",\"extra_match\":null,\"extra_hint\":null}', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:31:51', '2025-11-22 01:31:51'),
(488, 58, 'Florida', '{\"hint\":\"FL\",\"answer\":\"Florida\",\"extra_match\":null,\"extra_hint\":null}', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:31:51', '2025-11-22 01:31:51'),
(489, 58, 'Georgia', '{\"hint\":\"GA\",\"answer\":\"Georgia\",\"extra_match\":null,\"extra_hint\":null}', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:31:51', '2025-11-22 01:31:51'),
(490, 58, 'Hawaii', '{\"hint\":\"HI\",\"answer\":\"Hawaii\",\"extra_match\":null,\"extra_hint\":null}', 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:31:51', '2025-11-22 01:31:51'),
(491, 58, 'Idaho', '{\"hint\":\"ID\",\"answer\":\"Idaho\",\"extra_match\":null,\"extra_hint\":null}', 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:31:51', '2025-11-22 01:31:51'),
(492, 58, 'Illinois', '{\"hint\":\"IL\",\"answer\":\"Illinois\",\"extra_match\":null,\"extra_hint\":null}', 13, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:31:51', '2025-11-22 01:31:51'),
(493, 58, 'Indiana', '{\"hint\":\"IN\",\"answer\":\"Indiana\",\"extra_match\":null,\"extra_hint\":null}', 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:31:51', '2025-11-22 01:31:51'),
(494, 58, 'Iowa', '{\"hint\":\"IA\",\"answer\":\"Iowa\",\"extra_match\":null,\"extra_hint\":null}', 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:31:51', '2025-11-22 01:31:51'),
(495, 58, 'Kansas', '{\"hint\":\"KS\",\"answer\":\"Kansas\",\"extra_match\":null,\"extra_hint\":null}', 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:31:51', '2025-11-22 01:31:51'),
(496, 58, 'Kentucky', '{\"hint\":\"KY\",\"answer\":\"Kentucky\",\"extra_match\":null,\"extra_hint\":null}', 17, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:31:51', '2025-11-22 01:31:51'),
(497, 58, 'Louisiana', '{\"hint\":\"LA\",\"answer\":\"Louisiana\",\"extra_match\":null,\"extra_hint\":null}', 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:31:51', '2025-11-22 01:31:51'),
(498, 58, 'Maine', '{\"hint\":\"ME\",\"answer\":\"Maine\",\"extra_match\":null,\"extra_hint\":null}', 19, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:31:51', '2025-11-22 01:31:51'),
(499, 58, 'Maryland', '{\"hint\":\"MD\",\"answer\":\"Maryland\",\"extra_match\":null,\"extra_hint\":null}', 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:31:51', '2025-11-22 01:31:51'),
(500, 58, 'Massachusetts', '{\"hint\":\"MA\",\"answer\":\"Massachusetts\",\"extra_match\":null,\"extra_hint\":null}', 21, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:31:51', '2025-11-22 01:31:51');
INSERT INTO `questions` (`id`, `quiz_id`, `title`, `content`, `display_order`, `total_attempts`, `correct_attempts`, `total_attempts_level_one`, `correct_attempts_level_one`, `total_attempts_level_two`, `correct_attempts_level_two`, `total_attempts_level_three`, `correct_attempts_level_three`, `total_attempts_level_four`, `correct_attempts_level_four`, `created_at`, `updated_at`) VALUES
(501, 58, 'Michigan', '{\"hint\":\"MI\",\"answer\":\"Michigan\",\"extra_match\":null,\"extra_hint\":null}', 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:31:51', '2025-11-22 01:31:51'),
(502, 58, 'Minnesota', '{\"hint\":\"MN\",\"answer\":\"Minnesota\",\"extra_match\":null,\"extra_hint\":null}', 23, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:31:51', '2025-11-22 01:31:51'),
(503, 58, 'Mississippi', '{\"hint\":\"MS\",\"answer\":\"Mississippi\",\"extra_match\":null,\"extra_hint\":null}', 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:31:51', '2025-11-22 01:31:51'),
(504, 58, 'Missouri', '{\"hint\":\"MO\",\"answer\":\"Missouri\",\"extra_match\":null,\"extra_hint\":null}', 25, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:31:51', '2025-11-22 01:31:51'),
(505, 58, 'Montana', '{\"hint\":\"MT\",\"answer\":\"Montana\",\"extra_match\":null,\"extra_hint\":null}', 26, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:31:51', '2025-11-22 01:31:51'),
(506, 58, 'Nebraska', '{\"hint\":\"NE\",\"answer\":\"Nebraska\",\"extra_match\":null,\"extra_hint\":null}', 27, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:31:51', '2025-11-22 01:31:51'),
(507, 58, 'Nevada', '{\"hint\":\"NV\",\"answer\":\"Nevada\",\"extra_match\":null,\"extra_hint\":null}', 28, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:31:51', '2025-11-22 01:31:51'),
(508, 58, 'New Hampshire', '{\"hint\":\"NH\",\"answer\":\"New Hampshire\",\"extra_match\":null,\"extra_hint\":null}', 29, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:31:51', '2025-11-22 01:31:51'),
(509, 58, 'New Jersey', '{\"hint\":\"NJ\",\"answer\":\"New Jersey\",\"extra_match\":null,\"extra_hint\":null}', 30, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:31:51', '2025-11-22 01:31:51'),
(510, 58, 'New Mexico', '{\"hint\":\"NM\",\"answer\":\"New Mexico\",\"extra_match\":null,\"extra_hint\":null}', 31, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:31:51', '2025-11-22 01:31:51'),
(511, 58, 'New York', '{\"hint\":\"NY\",\"answer\":\"New York\",\"extra_match\":null,\"extra_hint\":null}', 32, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:31:51', '2025-11-22 01:31:51'),
(512, 58, 'North Carolina', '{\"hint\":\"NC\",\"answer\":\"North Carolina\",\"extra_match\":null,\"extra_hint\":null}', 33, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:31:51', '2025-11-22 01:31:51'),
(513, 58, 'North Dakota', '{\"hint\":\"ND\",\"answer\":\"North Dakota\",\"extra_match\":null,\"extra_hint\":null}', 34, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:31:51', '2025-11-22 01:31:51'),
(514, 58, 'Ohio', '{\"hint\":\"OH\",\"answer\":\"Ohio\",\"extra_match\":null,\"extra_hint\":null}', 35, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:31:51', '2025-11-22 01:31:51'),
(515, 58, 'Oklahoma', '{\"hint\":\"OK\",\"answer\":\"Oklahoma\",\"extra_match\":null,\"extra_hint\":null}', 36, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:31:51', '2025-11-22 01:31:51'),
(516, 58, 'Oregon', '{\"hint\":\"OR\",\"answer\":\"Oregon\",\"extra_match\":null,\"extra_hint\":null}', 37, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:31:51', '2025-11-22 01:31:51'),
(517, 58, 'Pennsylvania', '{\"hint\":\"PA\",\"answer\":\"Pennsylvania\",\"extra_match\":null,\"extra_hint\":null}', 38, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:31:51', '2025-11-22 01:31:51'),
(518, 58, 'Rhode Island', '{\"hint\":\"RI\",\"answer\":\"Rhode Island\",\"extra_match\":null,\"extra_hint\":null}', 39, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:31:51', '2025-11-22 01:31:51'),
(519, 58, 'South Carolina', '{\"hint\":\"SC\",\"answer\":\"South Carolina\",\"extra_match\":null,\"extra_hint\":null}', 40, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:31:51', '2025-11-22 01:31:51'),
(520, 58, 'South Dakota', '{\"hint\":\"SD\",\"answer\":\"South Dakota\",\"extra_match\":null,\"extra_hint\":null}', 41, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:31:51', '2025-11-22 01:31:51'),
(521, 58, 'Tennessee', '{\"hint\":\"TN\",\"answer\":\"Tennessee\",\"extra_match\":null,\"extra_hint\":null}', 42, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:31:51', '2025-11-22 01:31:51'),
(522, 58, 'Texas', '{\"hint\":\"TX\",\"answer\":\"Texas\",\"extra_match\":null,\"extra_hint\":null}', 43, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:31:51', '2025-11-22 01:31:51'),
(523, 58, 'Utah', '{\"hint\":\"UT\",\"answer\":\"Utah\",\"extra_match\":null,\"extra_hint\":null}', 44, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:31:51', '2025-11-22 01:31:51'),
(524, 58, 'Vermont', '{\"hint\":\"VT\",\"answer\":\"Vermont\",\"extra_match\":null,\"extra_hint\":null}', 45, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:31:51', '2025-11-22 01:31:51'),
(525, 58, 'Virginia', '{\"hint\":\"VA\",\"answer\":\"Virginia\",\"extra_match\":null,\"extra_hint\":null}', 46, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:31:51', '2025-11-22 01:31:51'),
(526, 58, 'Washington', '{\"hint\":\"WA\",\"answer\":\"Washington\",\"extra_match\":null,\"extra_hint\":null}', 47, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:31:51', '2025-11-22 01:31:51'),
(527, 58, 'West Virginia', '{\"hint\":\"WV\",\"answer\":\"West Virginia\",\"extra_match\":null,\"extra_hint\":null}', 48, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:31:51', '2025-11-22 01:31:51'),
(528, 58, 'Wisconsin', '{\"hint\":\"WI\",\"answer\":\"Wisconsin\",\"extra_match\":null,\"extra_hint\":null}', 49, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:31:51', '2025-11-22 01:31:51'),
(529, 58, 'Wyoming', '{\"hint\":\"WY\",\"answer\":\"Wyoming\",\"extra_match\":null,\"extra_hint\":null}', 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:31:51', '2025-11-22 01:31:51'),
(530, 59, 'Hydrogen', '{\"hint\":\"H\",\"answer\":\"Hydrogen\",\"extra_match\":null,\"extra_hint\":null}', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(531, 59, 'Helium', '{\"hint\":\"He\",\"answer\":\"Helium\",\"extra_match\":null,\"extra_hint\":null}', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(532, 59, 'Lithium', '{\"hint\":\"Li\",\"answer\":\"Lithium\",\"extra_match\":null,\"extra_hint\":null}', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(533, 59, 'Beryllium', '{\"hint\":\"Be\",\"answer\":\"Beryllium\",\"extra_match\":null,\"extra_hint\":null}', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(534, 59, 'Boron', '{\"hint\":\"B\",\"answer\":\"Boron\",\"extra_match\":null,\"extra_hint\":null}', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(535, 59, 'Carbon', '{\"hint\":\"C\",\"answer\":\"Carbon\",\"extra_match\":null,\"extra_hint\":null}', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(536, 59, 'Nitrogen', '{\"hint\":\"N\",\"answer\":\"Nitrogen\",\"extra_match\":null,\"extra_hint\":null}', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(537, 59, 'Oxygen', '{\"hint\":\"O\",\"answer\":\"Oxygen\",\"extra_match\":null,\"extra_hint\":null}', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(538, 59, 'Fluorine', '{\"hint\":\"F\",\"answer\":\"Fluorine\",\"extra_match\":null,\"extra_hint\":null}', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(539, 59, 'Neon', '{\"hint\":\"Ne\",\"answer\":\"Neon\",\"extra_match\":null,\"extra_hint\":null}', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(540, 59, 'Sodium', '{\"hint\":\"Na\",\"answer\":\"Sodium\",\"extra_match\":null,\"extra_hint\":null}', 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(541, 59, 'Magnesium', '{\"hint\":\"Mg\",\"answer\":\"Magnesium\",\"extra_match\":null,\"extra_hint\":null}', 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(542, 59, 'Aluminum', '{\"hint\":\"Al\",\"answer\":\"Aluminum\",\"extra_match\":null,\"extra_hint\":null}', 13, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(543, 59, 'Silicon', '{\"hint\":\"Si\",\"answer\":\"Silicon\",\"extra_match\":null,\"extra_hint\":null}', 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(544, 59, 'Phosphorus', '{\"hint\":\"P\",\"answer\":\"Phosphorus\",\"extra_match\":null,\"extra_hint\":null}', 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(545, 59, 'Sulfur', '{\"hint\":\"S\",\"answer\":\"Sulfur\",\"extra_match\":null,\"extra_hint\":null}', 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(546, 59, 'Chlorine', '{\"hint\":\"Cl\",\"answer\":\"Chlorine\",\"extra_match\":null,\"extra_hint\":null}', 17, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(547, 59, 'Argon', '{\"hint\":\"Ar\",\"answer\":\"Argon\",\"extra_match\":null,\"extra_hint\":null}', 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(548, 59, 'Potassium', '{\"hint\":\"K\",\"answer\":\"Potassium\",\"extra_match\":null,\"extra_hint\":null}', 19, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(549, 59, 'Calcium', '{\"hint\":\"Ca\",\"answer\":\"Calcium\",\"extra_match\":null,\"extra_hint\":null}', 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(550, 59, 'Scandium', '{\"hint\":\"Sc\",\"answer\":\"Scandium\",\"extra_match\":null,\"extra_hint\":null}', 21, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(551, 59, 'Titanium', '{\"hint\":\"Ti\",\"answer\":\"Titanium\",\"extra_match\":null,\"extra_hint\":null}', 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(552, 59, 'Vanadium', '{\"hint\":\"V\",\"answer\":\"Vanadium\",\"extra_match\":null,\"extra_hint\":null}', 23, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(553, 59, 'Chromium', '{\"hint\":\"Cr\",\"answer\":\"Chromium\",\"extra_match\":null,\"extra_hint\":null}', 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(554, 59, 'Manganese', '{\"hint\":\"Mn\",\"answer\":\"Manganese\",\"extra_match\":null,\"extra_hint\":null}', 25, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(555, 59, 'Iron', '{\"hint\":\"Fe\",\"answer\":\"Iron\",\"extra_match\":null,\"extra_hint\":null}', 26, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(556, 59, 'Cobalt', '{\"hint\":\"Co\",\"answer\":\"Cobalt\",\"extra_match\":null,\"extra_hint\":null}', 27, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(557, 59, 'Nickel', '{\"hint\":\"Ni\",\"answer\":\"Nickel\",\"extra_match\":null,\"extra_hint\":null}', 28, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(558, 59, 'Copper', '{\"hint\":\"Cu\",\"answer\":\"Copper\",\"extra_match\":null,\"extra_hint\":null}', 29, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(559, 59, 'Zinc', '{\"hint\":\"Zn\",\"answer\":\"Zinc\",\"extra_match\":null,\"extra_hint\":null}', 30, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(560, 59, 'Gallium', '{\"hint\":\"Ga\",\"answer\":\"Gallium\",\"extra_match\":null,\"extra_hint\":null}', 31, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(561, 59, 'Germanium', '{\"hint\":\"Ge\",\"answer\":\"Germanium\",\"extra_match\":null,\"extra_hint\":null}', 32, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(562, 59, 'Arsenic', '{\"hint\":\"As\",\"answer\":\"Arsenic\",\"extra_match\":null,\"extra_hint\":null}', 33, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(563, 59, 'Selenium', '{\"hint\":\"Se\",\"answer\":\"Selenium\",\"extra_match\":null,\"extra_hint\":null}', 34, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(564, 59, 'Bromine', '{\"hint\":\"Br\",\"answer\":\"Bromine\",\"extra_match\":null,\"extra_hint\":null}', 35, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(565, 59, 'Krypton', '{\"hint\":\"Kr\",\"answer\":\"Krypton\",\"extra_match\":null,\"extra_hint\":null}', 36, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(566, 59, 'Rubidium', '{\"hint\":\"Rb\",\"answer\":\"Rubidium\",\"extra_match\":null,\"extra_hint\":null}', 37, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(567, 59, 'Strontium', '{\"hint\":\"Sr\",\"answer\":\"Strontium\",\"extra_match\":null,\"extra_hint\":null}', 38, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(568, 59, 'Yttrium', '{\"hint\":\"Y\",\"answer\":\"Yttrium\",\"extra_match\":null,\"extra_hint\":null}', 39, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(569, 59, 'Zirconium', '{\"hint\":\"Zr\",\"answer\":\"Zirconium\",\"extra_match\":null,\"extra_hint\":null}', 40, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(570, 59, 'Niobium', '{\"hint\":\"Nb\",\"answer\":\"Niobium\",\"extra_match\":null,\"extra_hint\":null}', 41, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(571, 59, 'Molybdenum', '{\"hint\":\"Mo\",\"answer\":\"Molybdenum\",\"extra_match\":null,\"extra_hint\":null}', 42, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(572, 59, 'Technetium', '{\"hint\":\"Tc\",\"answer\":\"Technetium\",\"extra_match\":null,\"extra_hint\":null}', 43, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(573, 59, 'Ruthenium', '{\"hint\":\"Ru\",\"answer\":\"Ruthenium\",\"extra_match\":null,\"extra_hint\":null}', 44, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(574, 59, 'Rhodium', '{\"hint\":\"Rh\",\"answer\":\"Rhodium\",\"extra_match\":null,\"extra_hint\":null}', 45, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(575, 59, 'Palladium', '{\"hint\":\"Pd\",\"answer\":\"Palladium\",\"extra_match\":null,\"extra_hint\":null}', 46, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(576, 59, 'Silver', '{\"hint\":\"Ag\",\"answer\":\"Silver\",\"extra_match\":null,\"extra_hint\":null}', 47, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(577, 59, 'Cadmium', '{\"hint\":\"Cd\",\"answer\":\"Cadmium\",\"extra_match\":null,\"extra_hint\":null}', 48, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(578, 59, 'Indium', '{\"hint\":\"In\",\"answer\":\"Indium\",\"extra_match\":null,\"extra_hint\":null}', 49, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(579, 59, 'Tin', '{\"hint\":\"Sn\",\"answer\":\"Tin\",\"extra_match\":null,\"extra_hint\":null}', 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(580, 59, 'Antimony', '{\"hint\":\"Sb\",\"answer\":\"Antimony\",\"extra_match\":null,\"extra_hint\":null}', 51, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(581, 59, 'Tellurium', '{\"hint\":\"Te\",\"answer\":\"Tellurium\",\"extra_match\":null,\"extra_hint\":null}', 52, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(582, 59, 'Iodine', '{\"hint\":\"I\",\"answer\":\"Iodine\",\"extra_match\":null,\"extra_hint\":null}', 53, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(583, 59, 'Xenon', '{\"hint\":\"Xe\",\"answer\":\"Xenon\",\"extra_match\":null,\"extra_hint\":null}', 54, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(584, 59, 'Cesium', '{\"hint\":\"Cs\",\"answer\":\"Cesium\",\"extra_match\":null,\"extra_hint\":null}', 55, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(585, 59, 'Barium', '{\"hint\":\"Ba\",\"answer\":\"Barium\",\"extra_match\":null,\"extra_hint\":null}', 56, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(586, 59, 'Lanthanum', '{\"hint\":\"La\",\"answer\":\"Lanthanum\",\"extra_match\":null,\"extra_hint\":null}', 57, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(587, 59, 'Cerium', '{\"hint\":\"Ce\",\"answer\":\"Cerium\",\"extra_match\":null,\"extra_hint\":null}', 58, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(588, 59, 'Praseodymium', '{\"hint\":\"Pr\",\"answer\":\"Praseodymium\",\"extra_match\":null,\"extra_hint\":null}', 59, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(589, 59, 'Neodymium', '{\"hint\":\"Nd\",\"answer\":\"Neodymium\",\"extra_match\":null,\"extra_hint\":null}', 60, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(590, 59, 'Promethium', '{\"hint\":\"Pm\",\"answer\":\"Promethium\",\"extra_match\":null,\"extra_hint\":null}', 61, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(591, 59, 'Samarium', '{\"hint\":\"Sm\",\"answer\":\"Samarium\",\"extra_match\":null,\"extra_hint\":null}', 62, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(592, 59, 'Europium', '{\"hint\":\"Eu\",\"answer\":\"Europium\",\"extra_match\":null,\"extra_hint\":null}', 63, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(593, 59, 'Gadolinium', '{\"hint\":\"Gd\",\"answer\":\"Gadolinium\",\"extra_match\":null,\"extra_hint\":null}', 64, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(594, 59, 'Terbium', '{\"hint\":\"Tb\",\"answer\":\"Terbium\",\"extra_match\":null,\"extra_hint\":null}', 65, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(595, 59, 'Dysprosium', '{\"hint\":\"Dy\",\"answer\":\"Dysprosium\",\"extra_match\":null,\"extra_hint\":null}', 66, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(596, 59, 'Holmium', '{\"hint\":\"Ho\",\"answer\":\"Holmium\",\"extra_match\":null,\"extra_hint\":null}', 67, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(597, 59, 'Erbium', '{\"hint\":\"Er\",\"answer\":\"Erbium\",\"extra_match\":null,\"extra_hint\":null}', 68, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(598, 59, 'Thulium', '{\"hint\":\"Tm\",\"answer\":\"Thulium\",\"extra_match\":null,\"extra_hint\":null}', 69, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(599, 59, 'Ytterbium', '{\"hint\":\"Yb\",\"answer\":\"Ytterbium\",\"extra_match\":null,\"extra_hint\":null}', 70, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(600, 59, 'Lutetium', '{\"hint\":\"Lu\",\"answer\":\"Lutetium\",\"extra_match\":null,\"extra_hint\":null}', 71, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(601, 59, 'Hafnium', '{\"hint\":\"Hf\",\"answer\":\"Hafnium\",\"extra_match\":null,\"extra_hint\":null}', 72, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(602, 59, 'Tantalum', '{\"hint\":\"Ta\",\"answer\":\"Tantalum\",\"extra_match\":null,\"extra_hint\":null}', 73, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:44:12', '2025-11-22 01:44:12'),
(603, 59, 'Tungsten', '{\"hint\":\"W\",\"answer\":\"Tungsten\",\"extra_match\":null,\"extra_hint\":null}', 74, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:49:42', '2025-11-22 01:49:42'),
(604, 59, 'Rhenium', '{\"hint\":\"Re\",\"answer\":\"Rhenium\",\"extra_match\":null,\"extra_hint\":null}', 75, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:49:42', '2025-11-22 01:49:42'),
(605, 59, 'Osmium', '{\"hint\":\"Os\",\"answer\":\"Osmium\",\"extra_match\":null,\"extra_hint\":null}', 76, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:49:42', '2025-11-22 01:49:42'),
(606, 59, 'Iridium', '{\"hint\":\"Ir\",\"answer\":\"Iridium\",\"extra_match\":null,\"extra_hint\":null}', 77, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:49:42', '2025-11-22 01:49:42'),
(607, 59, 'Platinum', '{\"hint\":\"Pt\",\"answer\":\"Platinum\",\"extra_match\":null,\"extra_hint\":null}', 78, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:49:42', '2025-11-22 01:49:42'),
(608, 59, 'Gold', '{\"hint\":\"Au\",\"answer\":\"Gold\",\"extra_match\":null,\"extra_hint\":null}', 79, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:49:42', '2025-11-22 01:49:42'),
(609, 59, 'Mercury', '{\"hint\":\"Hg\",\"answer\":\"Mercury\",\"extra_match\":null,\"extra_hint\":null}', 80, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:49:43', '2025-11-22 01:49:43'),
(610, 59, 'Thallium', '{\"hint\":\"Tl\",\"answer\":\"Thallium\",\"extra_match\":null,\"extra_hint\":null}', 81, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:49:43', '2025-11-22 01:49:43'),
(611, 59, 'Lead', '{\"hint\":\"Pb\",\"answer\":\"Lead\",\"extra_match\":null,\"extra_hint\":null}', 82, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:49:43', '2025-11-22 01:49:43'),
(612, 59, 'Bismuth', '{\"hint\":\"Bi\",\"answer\":\"Bismuth\",\"extra_match\":null,\"extra_hint\":null}', 83, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:49:43', '2025-11-22 01:49:43'),
(613, 59, 'Polonium', '{\"hint\":\"Po\",\"answer\":\"Polonium\",\"extra_match\":null,\"extra_hint\":null}', 84, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:49:43', '2025-11-22 01:49:43'),
(614, 59, 'Astatine', '{\"hint\":\"At\",\"answer\":\"Astatine\",\"extra_match\":null,\"extra_hint\":null}', 85, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:49:43', '2025-11-22 01:49:43'),
(615, 59, 'Radon', '{\"hint\":\"Rn\",\"answer\":\"Radon\",\"extra_match\":null,\"extra_hint\":null}', 86, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:49:43', '2025-11-22 01:49:43'),
(616, 59, 'Francium', '{\"hint\":\"Fr\",\"answer\":\"Francium\",\"extra_match\":null,\"extra_hint\":null}', 87, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:49:43', '2025-11-22 01:49:43'),
(617, 59, 'Radium', '{\"hint\":\"Ra\",\"answer\":\"Radium\",\"extra_match\":null,\"extra_hint\":null}', 88, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:49:43', '2025-11-22 01:49:43'),
(618, 59, 'Actinium', '{\"hint\":\"Ac\",\"answer\":\"Actinium\",\"extra_match\":null,\"extra_hint\":null}', 89, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:49:43', '2025-11-22 01:49:43'),
(619, 59, 'Thorium', '{\"hint\":\"Th\",\"answer\":\"Thorium\",\"extra_match\":null,\"extra_hint\":null}', 90, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:49:43', '2025-11-22 01:49:43'),
(620, 59, 'Protactinium', '{\"hint\":\"Pa\",\"answer\":\"Protactinium\",\"extra_match\":null,\"extra_hint\":null}', 91, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:49:43', '2025-11-22 01:49:43'),
(621, 59, 'Uranium', '{\"hint\":\"U\",\"answer\":\"Uranium\",\"extra_match\":null,\"extra_hint\":null}', 92, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:49:43', '2025-11-22 01:49:43'),
(622, 59, 'Neptunium', '{\"hint\":\"Np\",\"answer\":\"Neptunium\",\"extra_match\":null,\"extra_hint\":null}', 93, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:49:43', '2025-11-22 01:49:43'),
(623, 59, 'Plutonium', '{\"hint\":\"Pu\",\"answer\":\"Plutonium\",\"extra_match\":null,\"extra_hint\":null}', 94, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:49:43', '2025-11-22 01:49:43'),
(624, 59, 'Americium', '{\"hint\":\"Am\",\"answer\":\"Americium\",\"extra_match\":null,\"extra_hint\":null}', 95, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:49:43', '2025-11-22 01:49:43'),
(625, 59, 'Curium', '{\"hint\":\"Cm\",\"answer\":\"Curium\",\"extra_match\":null,\"extra_hint\":null}', 96, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:49:43', '2025-11-22 01:49:43'),
(626, 59, 'Berkelium', '{\"hint\":\"Bk\",\"answer\":\"Berkelium\",\"extra_match\":null,\"extra_hint\":null}', 97, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:49:43', '2025-11-22 01:49:43'),
(627, 59, 'Californium', '{\"hint\":\"Cf\",\"answer\":\"Californium\",\"extra_match\":null,\"extra_hint\":null}', 98, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:49:43', '2025-11-22 01:49:43'),
(628, 59, 'Einsteinium', '{\"hint\":\"Es\",\"answer\":\"Einsteinium\",\"extra_match\":null,\"extra_hint\":null}', 99, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:49:43', '2025-11-22 01:49:43'),
(629, 59, 'Fermium', '{\"hint\":\"Fm\",\"answer\":\"Fermium\",\"extra_match\":null,\"extra_hint\":null}', 100, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:49:43', '2025-11-22 01:49:43'),
(630, 59, 'Mendelevium', '{\"hint\":\"Md\",\"answer\":\"Mendelevium\",\"extra_match\":null,\"extra_hint\":null}', 101, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:49:43', '2025-11-22 01:49:43'),
(631, 59, 'Nobelium', '{\"hint\":\"No\",\"answer\":\"Nobelium\",\"extra_match\":null,\"extra_hint\":null}', 102, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:49:43', '2025-11-22 01:49:43'),
(632, 59, 'Lawrencium', '{\"hint\":\"Lr\",\"answer\":\"Lawrencium\",\"extra_match\":null,\"extra_hint\":null}', 103, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:49:43', '2025-11-22 01:49:43'),
(633, 59, 'Rutherfordium', '{\"hint\":\"Rf\",\"answer\":\"Rutherfordium\",\"extra_match\":null,\"extra_hint\":null}', 104, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:49:43', '2025-11-22 01:49:43'),
(634, 59, 'Dubnium', '{\"hint\":\"Db\",\"answer\":\"Dubnium\",\"extra_match\":null,\"extra_hint\":null}', 105, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:49:43', '2025-11-22 01:49:43'),
(635, 59, 'Seaborgium', '{\"hint\":\"Sg\",\"answer\":\"Seaborgium\",\"extra_match\":null,\"extra_hint\":null}', 106, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:49:43', '2025-11-22 01:49:43'),
(636, 59, 'Bohrium', '{\"hint\":\"Bh\",\"answer\":\"Bohrium\",\"extra_match\":null,\"extra_hint\":null}', 107, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:49:43', '2025-11-22 01:49:43'),
(637, 59, 'Hassium', '{\"hint\":\"Hs\",\"answer\":\"Hassium\",\"extra_match\":null,\"extra_hint\":null}', 108, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:49:43', '2025-11-22 01:49:43'),
(638, 59, 'Meitnerium', '{\"hint\":\"Mt\",\"answer\":\"Meitnerium\",\"extra_match\":null,\"extra_hint\":null}', 109, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:49:43', '2025-11-22 01:49:43'),
(639, 59, 'Darmstadtium', '{\"hint\":\"Ds\",\"answer\":\"Darmstadtium\",\"extra_match\":null,\"extra_hint\":null}', 110, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:49:43', '2025-11-22 01:49:43'),
(640, 59, 'Roentgenium', '{\"hint\":\"Rg\",\"answer\":\"Roentgenium\",\"extra_match\":null,\"extra_hint\":null}', 111, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:49:43', '2025-11-22 01:49:43'),
(641, 59, 'Copernicium', '{\"hint\":\"Cn\",\"answer\":\"Copernicium\",\"extra_match\":null,\"extra_hint\":null}', 112, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:49:43', '2025-11-22 01:49:43'),
(642, 59, 'Nihonium', '{\"hint\":\"Nh\",\"answer\":\"Nihonium\",\"extra_match\":null,\"extra_hint\":null}', 113, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:49:43', '2025-11-22 01:49:43'),
(643, 59, 'Flerovium', '{\"hint\":\"Fl\",\"answer\":\"Flerovium\",\"extra_match\":null,\"extra_hint\":null}', 114, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:49:43', '2025-11-22 01:49:43'),
(644, 59, 'Moscovium', '{\"hint\":\"Mc\",\"answer\":\"Moscovium\",\"extra_match\":null,\"extra_hint\":null}', 115, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:49:43', '2025-11-22 01:49:43'),
(645, 59, 'Livermorium', '{\"hint\":\"Lv\",\"answer\":\"Livermorium\",\"extra_match\":null,\"extra_hint\":null}', 116, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:49:43', '2025-11-22 01:49:43'),
(646, 59, 'Tennessine', '{\"hint\":\"Ts\",\"answer\":\"Tennessine\",\"extra_match\":null,\"extra_hint\":null}', 117, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:49:43', '2025-11-22 01:49:43'),
(647, 59, 'Oganesson', '{\"hint\":\"Og\",\"answer\":\"Oganesson\",\"extra_match\":null,\"extra_hint\":null}', 118, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 01:49:43', '2025-11-22 01:49:43'),
(648, 60, 'and', '{\"hint\":null,\"answer\":\"and\",\"extra_match\":null,\"extra_hint\":null}', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 07:59:53', '2025-11-22 07:59:53'),
(649, 60, 'as', '{\"hint\":null,\"answer\":\"as\",\"extra_match\":null,\"extra_hint\":null}', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 07:59:53', '2025-11-22 07:59:53'),
(650, 60, 'assert', '{\"hint\":null,\"answer\":\"assert\",\"extra_match\":null,\"extra_hint\":null}', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 07:59:53', '2025-11-22 07:59:53'),
(651, 60, 'async', '{\"hint\":null,\"answer\":\"async\",\"extra_match\":null,\"extra_hint\":null}', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 07:59:53', '2025-11-22 07:59:53'),
(652, 60, 'await', '{\"hint\":null,\"answer\":\"await\",\"extra_match\":null,\"extra_hint\":null}', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 07:59:53', '2025-11-22 07:59:53'),
(653, 60, 'break', '{\"hint\":null,\"answer\":\"break\",\"extra_match\":null,\"extra_hint\":null}', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 07:59:53', '2025-11-22 07:59:53'),
(654, 60, 'case', '{\"hint\":null,\"answer\":\"case\",\"extra_match\":null,\"extra_hint\":null}', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 07:59:53', '2025-11-22 07:59:53'),
(655, 60, 'class', '{\"hint\":null,\"answer\":\"class\",\"extra_match\":null,\"extra_hint\":null}', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 07:59:53', '2025-11-22 07:59:53'),
(656, 60, 'continue', '{\"hint\":null,\"answer\":\"continue\",\"extra_match\":null,\"extra_hint\":null}', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 07:59:53', '2025-11-22 07:59:53'),
(657, 60, 'def', '{\"hint\":null,\"answer\":\"def\",\"extra_match\":null,\"extra_hint\":null}', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 07:59:53', '2025-11-22 07:59:53'),
(658, 60, 'del', '{\"hint\":null,\"answer\":\"del\",\"extra_match\":null,\"extra_hint\":null}', 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 07:59:53', '2025-11-22 07:59:53'),
(659, 60, 'elif', '{\"hint\":null,\"answer\":\"elif\",\"extra_match\":null,\"extra_hint\":null}', 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 07:59:53', '2025-11-22 07:59:53'),
(660, 60, 'else', '{\"hint\":null,\"answer\":\"else\",\"extra_match\":null,\"extra_hint\":null}', 13, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 07:59:53', '2025-11-22 07:59:53'),
(661, 60, 'except', '{\"hint\":null,\"answer\":\"except\",\"extra_match\":null,\"extra_hint\":null}', 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 07:59:53', '2025-11-22 07:59:53'),
(662, 60, 'False', '{\"hint\":null,\"answer\":\"False\",\"extra_match\":null,\"extra_hint\":null}', 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 07:59:53', '2025-11-22 07:59:53'),
(663, 60, 'finally', '{\"hint\":null,\"answer\":\"finally\",\"extra_match\":null,\"extra_hint\":null}', 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 07:59:53', '2025-11-22 07:59:53'),
(664, 60, 'for', '{\"hint\":null,\"answer\":\"for\",\"extra_match\":null,\"extra_hint\":null}', 17, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 07:59:53', '2025-11-22 07:59:53'),
(665, 60, 'from', '{\"hint\":null,\"answer\":\"from\",\"extra_match\":null,\"extra_hint\":null}', 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 07:59:53', '2025-11-22 07:59:53'),
(666, 60, 'global', '{\"hint\":null,\"answer\":\"global\",\"extra_match\":null,\"extra_hint\":null}', 19, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 07:59:53', '2025-11-22 07:59:53'),
(667, 60, 'if', '{\"hint\":null,\"answer\":\"if\",\"extra_match\":null,\"extra_hint\":null}', 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 07:59:53', '2025-11-22 07:59:53'),
(668, 60, 'import', '{\"hint\":null,\"answer\":\"import\",\"extra_match\":null,\"extra_hint\":null}', 21, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 07:59:53', '2025-11-22 07:59:53'),
(669, 60, 'in', '{\"hint\":null,\"answer\":\"in\",\"extra_match\":null,\"extra_hint\":null}', 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 07:59:53', '2025-11-22 07:59:53'),
(670, 60, 'is', '{\"hint\":null,\"answer\":\"is\",\"extra_match\":null,\"extra_hint\":null}', 23, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 07:59:53', '2025-11-22 07:59:53'),
(671, 60, 'lambda', '{\"hint\":null,\"answer\":\"lambda\",\"extra_match\":null,\"extra_hint\":null}', 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 07:59:53', '2025-11-22 07:59:53'),
(672, 60, 'match', '{\"hint\":null,\"answer\":\"match\",\"extra_match\":null,\"extra_hint\":null}', 25, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 07:59:53', '2025-11-22 07:59:53'),
(673, 60, 'None', '{\"hint\":null,\"answer\":\"None\",\"extra_match\":null,\"extra_hint\":null}', 26, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 07:59:53', '2025-11-22 07:59:53'),
(674, 60, 'nonlocal', '{\"hint\":null,\"answer\":\"nonlocal\",\"extra_match\":null,\"extra_hint\":null}', 27, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 07:59:53', '2025-11-22 07:59:53'),
(675, 60, 'not', '{\"hint\":null,\"answer\":\"not\",\"extra_match\":null,\"extra_hint\":null}', 28, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 07:59:53', '2025-11-22 07:59:53'),
(676, 60, 'or', '{\"hint\":null,\"answer\":\"or\",\"extra_match\":null,\"extra_hint\":null}', 29, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 07:59:53', '2025-11-22 07:59:53'),
(677, 60, 'pass', '{\"hint\":null,\"answer\":\"pass\",\"extra_match\":null,\"extra_hint\":null}', 30, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 07:59:53', '2025-11-22 07:59:53'),
(678, 60, 'raise', '{\"hint\":null,\"answer\":\"raise\",\"extra_match\":null,\"extra_hint\":null}', 31, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 07:59:53', '2025-11-22 07:59:53'),
(679, 60, 'return', '{\"hint\":null,\"answer\":\"return\",\"extra_match\":null,\"extra_hint\":null}', 32, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 07:59:53', '2025-11-22 07:59:53'),
(680, 60, 'True', '{\"hint\":null,\"answer\":\"True\",\"extra_match\":null,\"extra_hint\":null}', 33, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 07:59:53', '2025-11-22 07:59:53'),
(681, 60, 'try', '{\"hint\":null,\"answer\":\"try\",\"extra_match\":null,\"extra_hint\":null}', 34, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 07:59:53', '2025-11-22 07:59:53'),
(682, 60, 'while', '{\"hint\":null,\"answer\":\"while\",\"extra_match\":null,\"extra_hint\":null}', 35, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 07:59:53', '2025-11-22 07:59:53'),
(683, 60, 'with', '{\"hint\":null,\"answer\":\"with\",\"extra_match\":null,\"extra_hint\":null}', 36, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 07:59:53', '2025-11-22 07:59:53'),
(684, 60, 'yield', '{\"hint\":null,\"answer\":\"yield\",\"extra_match\":null,\"extra_hint\":null}', 37, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 07:59:53', '2025-11-22 07:59:53'),
(685, 61, 'abstract', '{\"hint\":null,\"answer\":\"abstract\",\"extra_match\":null,\"extra_hint\":null}', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:06:17', '2025-11-22 08:06:17'),
(686, 61, 'assert', '{\"hint\":null,\"answer\":\"assert\",\"extra_match\":null,\"extra_hint\":null}', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:06:17', '2025-11-22 08:06:17'),
(687, 61, 'boolean', '{\"hint\":null,\"answer\":\"boolean\",\"extra_match\":null,\"extra_hint\":null}', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:06:17', '2025-11-22 08:06:17'),
(688, 61, 'break', '{\"hint\":null,\"answer\":\"break\",\"extra_match\":null,\"extra_hint\":null}', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:06:17', '2025-11-22 08:06:17'),
(689, 61, 'byte', '{\"hint\":null,\"answer\":\"byte\",\"extra_match\":null,\"extra_hint\":null}', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:06:17', '2025-11-22 08:06:17'),
(690, 61, 'case', '{\"hint\":null,\"answer\":\"case\",\"extra_match\":null,\"extra_hint\":null}', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:06:17', '2025-11-22 08:06:17'),
(691, 61, 'catch', '{\"hint\":null,\"answer\":\"catch\",\"extra_match\":null,\"extra_hint\":null}', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:06:17', '2025-11-22 08:06:17'),
(692, 61, 'char', '{\"hint\":null,\"answer\":\"char\",\"extra_match\":null,\"extra_hint\":null}', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:06:17', '2025-11-22 08:06:17'),
(693, 61, 'class', '{\"hint\":null,\"answer\":\"class\",\"extra_match\":null,\"extra_hint\":null}', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:06:17', '2025-11-22 08:06:17'),
(694, 61, 'continue', '{\"hint\":null,\"answer\":\"continue\",\"extra_match\":null,\"extra_hint\":null}', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:06:17', '2025-11-22 08:06:17'),
(695, 61, 'const', '{\"hint\":null,\"answer\":\"const\",\"extra_match\":null,\"extra_hint\":null}', 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:06:17', '2025-11-22 08:06:17'),
(696, 61, 'default', '{\"hint\":null,\"answer\":\"default\",\"extra_match\":null,\"extra_hint\":null}', 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:06:17', '2025-11-22 08:06:17'),
(697, 61, 'do', '{\"hint\":null,\"answer\":\"do\",\"extra_match\":null,\"extra_hint\":null}', 13, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:06:17', '2025-11-22 08:06:17'),
(698, 61, 'double', '{\"hint\":null,\"answer\":\"double\",\"extra_match\":null,\"extra_hint\":null}', 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:06:17', '2025-11-22 08:06:17'),
(699, 61, 'else', '{\"hint\":null,\"answer\":\"else\",\"extra_match\":null,\"extra_hint\":null}', 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:06:17', '2025-11-22 08:06:17'),
(700, 61, 'enum', '{\"hint\":null,\"answer\":\"enum\",\"extra_match\":null,\"extra_hint\":null}', 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:06:17', '2025-11-22 08:06:17'),
(701, 61, 'exports', '{\"hint\":null,\"answer\":\"exports\",\"extra_match\":null,\"extra_hint\":null}', 17, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:06:17', '2025-11-22 08:06:17'),
(702, 61, 'extends', '{\"hint\":null,\"answer\":\"extends\",\"extra_match\":null,\"extra_hint\":null}', 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:06:17', '2025-11-22 08:06:17'),
(703, 61, 'final', '{\"hint\":null,\"answer\":\"final\",\"extra_match\":null,\"extra_hint\":null}', 19, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:06:17', '2025-11-22 08:06:17'),
(704, 61, 'finally', '{\"hint\":null,\"answer\":\"finally\",\"extra_match\":null,\"extra_hint\":null}', 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:06:17', '2025-11-22 08:06:17'),
(705, 61, 'float', '{\"hint\":null,\"answer\":\"float\",\"extra_match\":null,\"extra_hint\":null}', 21, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:06:17', '2025-11-22 08:06:17'),
(706, 61, 'for', '{\"hint\":null,\"answer\":\"for\",\"extra_match\":null,\"extra_hint\":null}', 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:06:17', '2025-11-22 08:06:17'),
(707, 61, 'goto', '{\"hint\":null,\"answer\":\"goto\",\"extra_match\":null,\"extra_hint\":null}', 23, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:06:17', '2025-11-22 08:06:17'),
(708, 61, 'if', '{\"hint\":null,\"answer\":\"if\",\"extra_match\":null,\"extra_hint\":null}', 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:06:17', '2025-11-22 08:06:17'),
(709, 61, 'implements', '{\"hint\":null,\"answer\":\"implements\",\"extra_match\":null,\"extra_hint\":null}', 25, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:06:17', '2025-11-22 08:06:17'),
(710, 61, 'import', '{\"hint\":null,\"answer\":\"import\",\"extra_match\":null,\"extra_hint\":null}', 26, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:06:17', '2025-11-22 08:06:17'),
(711, 61, 'instanceof', '{\"hint\":null,\"answer\":\"instanceof\",\"extra_match\":null,\"extra_hint\":null}', 27, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:06:17', '2025-11-22 08:06:17'),
(712, 61, 'int', '{\"hint\":null,\"answer\":\"int\",\"extra_match\":null,\"extra_hint\":null}', 28, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:06:17', '2025-11-22 08:06:17'),
(713, 61, 'interface', '{\"hint\":null,\"answer\":\"interface\",\"extra_match\":null,\"extra_hint\":null}', 29, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:06:17', '2025-11-22 08:06:17'),
(714, 61, 'long', '{\"hint\":null,\"answer\":\"long\",\"extra_match\":null,\"extra_hint\":null}', 30, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:06:17', '2025-11-22 08:06:17'),
(715, 61, 'module', '{\"hint\":null,\"answer\":\"module\",\"extra_match\":null,\"extra_hint\":null}', 31, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:06:17', '2025-11-22 08:06:17'),
(716, 61, 'native', '{\"hint\":null,\"answer\":\"native\",\"extra_match\":null,\"extra_hint\":null}', 32, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:06:17', '2025-11-22 08:06:17'),
(717, 61, 'new', '{\"hint\":null,\"answer\":\"new\",\"extra_match\":null,\"extra_hint\":null}', 33, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:06:17', '2025-11-22 08:06:17'),
(718, 61, 'package', '{\"hint\":null,\"answer\":\"package\",\"extra_match\":null,\"extra_hint\":null}', 34, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:06:17', '2025-11-22 08:06:17'),
(719, 61, 'private', '{\"hint\":null,\"answer\":\"private\",\"extra_match\":null,\"extra_hint\":null}', 35, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:06:17', '2025-11-22 08:06:17'),
(720, 61, 'protected', '{\"hint\":null,\"answer\":\"protected\",\"extra_match\":null,\"extra_hint\":null}', 36, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:06:17', '2025-11-22 08:06:17'),
(721, 61, 'public', '{\"hint\":null,\"answer\":\"public\",\"extra_match\":null,\"extra_hint\":null}', 37, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:06:17', '2025-11-22 08:06:17'),
(722, 61, 'requires', '{\"hint\":null,\"answer\":\"requires\",\"extra_match\":null,\"extra_hint\":null}', 38, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:06:17', '2025-11-22 08:06:17'),
(723, 61, 'return', '{\"hint\":null,\"answer\":\"return\",\"extra_match\":null,\"extra_hint\":null}', 39, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:06:17', '2025-11-22 08:06:17'),
(724, 61, 'short', '{\"hint\":null,\"answer\":\"short\",\"extra_match\":null,\"extra_hint\":null}', 40, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:06:17', '2025-11-22 08:06:17'),
(725, 61, 'static', '{\"hint\":null,\"answer\":\"static\",\"extra_match\":null,\"extra_hint\":null}', 41, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:06:17', '2025-11-22 08:06:17'),
(726, 61, 'strictfp', '{\"hint\":null,\"answer\":\"strictfp\",\"extra_match\":null,\"extra_hint\":null}', 42, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:06:17', '2025-11-22 08:06:17'),
(727, 61, 'super', '{\"hint\":null,\"answer\":\"super\",\"extra_match\":null,\"extra_hint\":null}', 43, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:06:17', '2025-11-22 08:06:17'),
(728, 61, 'switch', '{\"hint\":null,\"answer\":\"switch\",\"extra_match\":null,\"extra_hint\":null}', 44, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:06:17', '2025-11-22 08:06:17'),
(729, 61, 'synchronized', '{\"hint\":null,\"answer\":\"synchronized\",\"extra_match\":null,\"extra_hint\":null}', 45, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:06:17', '2025-11-22 08:06:17'),
(730, 61, 'this', '{\"hint\":null,\"answer\":\"this\",\"extra_match\":null,\"extra_hint\":null}', 46, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:06:17', '2025-11-22 08:06:17'),
(731, 61, 'throw', '{\"hint\":null,\"answer\":\"throw\",\"extra_match\":null,\"extra_hint\":null}', 47, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:06:17', '2025-11-22 08:06:17'),
(732, 61, 'throws', '{\"hint\":null,\"answer\":\"throws\",\"extra_match\":null,\"extra_hint\":null}', 48, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:06:17', '2025-11-22 08:06:17'),
(733, 61, 'transient', '{\"hint\":null,\"answer\":\"transient\",\"extra_match\":null,\"extra_hint\":null}', 49, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:06:17', '2025-11-22 08:06:17'),
(734, 61, 'try', '{\"hint\":null,\"answer\":\"try\",\"extra_match\":null,\"extra_hint\":null}', 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:06:17', '2025-11-22 08:06:17'),
(735, 61, 'var', '{\"hint\":null,\"answer\":\"var\",\"extra_match\":null,\"extra_hint\":null}', 51, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:06:17', '2025-11-22 08:06:17'),
(736, 61, 'void', '{\"hint\":null,\"answer\":\"void\",\"extra_match\":null,\"extra_hint\":null}', 52, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:06:17', '2025-11-22 08:06:17'),
(737, 61, 'volatile', '{\"hint\":null,\"answer\":\"volatile\",\"extra_match\":null,\"extra_hint\":null}', 53, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:06:17', '2025-11-22 08:06:17'),
(738, 61, 'while', '{\"hint\":null,\"answer\":\"while\",\"extra_match\":null,\"extra_hint\":null}', 54, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:06:17', '2025-11-22 08:06:17'),
(739, 62, 'abstract', '{\"hint\":null,\"answer\":\"abstract\",\"extra_match\":null,\"extra_hint\":null}', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:15:29', '2025-11-22 08:15:29'),
(740, 62, 'arguments', '{\"hint\":null,\"answer\":\"arguments\",\"extra_match\":null,\"extra_hint\":null}', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:15:29', '2025-11-22 08:15:29'),
(741, 62, 'async', '{\"hint\":null,\"answer\":\"async\",\"extra_match\":null,\"extra_hint\":null}', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:15:29', '2025-11-22 08:15:29'),
(742, 62, 'await', '{\"hint\":null,\"answer\":\"await\",\"extra_match\":null,\"extra_hint\":null}', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:15:29', '2025-11-22 08:15:29'),
(743, 62, 'boolean', '{\"hint\":null,\"answer\":\"boolean\",\"extra_match\":null,\"extra_hint\":null}', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:15:29', '2025-11-22 08:15:29'),
(744, 62, 'break', '{\"hint\":null,\"answer\":\"break\",\"extra_match\":null,\"extra_hint\":null}', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:15:29', '2025-11-22 08:15:29'),
(745, 62, 'byte', '{\"hint\":null,\"answer\":\"byte\",\"extra_match\":null,\"extra_hint\":null}', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:15:29', '2025-11-22 08:15:29'),
(746, 62, 'case', '{\"hint\":null,\"answer\":\"case\",\"extra_match\":null,\"extra_hint\":null}', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:15:29', '2025-11-22 08:15:29'),
(747, 62, 'catch', '{\"hint\":null,\"answer\":\"catch\",\"extra_match\":null,\"extra_hint\":null}', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:15:29', '2025-11-22 08:15:29'),
(748, 62, 'char', '{\"hint\":null,\"answer\":\"char\",\"extra_match\":null,\"extra_hint\":null}', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:15:29', '2025-11-22 08:15:29'),
(749, 62, 'class', '{\"hint\":null,\"answer\":\"class\",\"extra_match\":null,\"extra_hint\":null}', 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:15:29', '2025-11-22 08:15:29'),
(750, 62, 'const', '{\"hint\":null,\"answer\":\"const\",\"extra_match\":null,\"extra_hint\":null}', 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:15:29', '2025-11-22 08:15:29'),
(751, 62, 'continue', '{\"hint\":null,\"answer\":\"continue\",\"extra_match\":null,\"extra_hint\":null}', 13, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:15:29', '2025-11-22 08:15:29'),
(752, 62, 'debugger', '{\"hint\":null,\"answer\":\"debugger\",\"extra_match\":null,\"extra_hint\":null}', 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:15:29', '2025-11-22 08:15:29'),
(753, 62, 'default', '{\"hint\":null,\"answer\":\"default\",\"extra_match\":null,\"extra_hint\":null}', 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:15:29', '2025-11-22 08:15:29'),
(754, 62, 'delete', '{\"hint\":null,\"answer\":\"delete\",\"extra_match\":null,\"extra_hint\":null}', 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:15:29', '2025-11-22 08:15:29'),
(755, 62, 'do', '{\"hint\":null,\"answer\":\"do\",\"extra_match\":null,\"extra_hint\":null}', 17, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:15:29', '2025-11-22 08:15:29'),
(756, 62, 'double', '{\"hint\":null,\"answer\":\"double\",\"extra_match\":null,\"extra_hint\":null}', 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:15:29', '2025-11-22 08:15:29'),
(757, 62, 'else', '{\"hint\":null,\"answer\":\"else\",\"extra_match\":null,\"extra_hint\":null}', 19, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:15:29', '2025-11-22 08:15:29'),
(758, 62, 'enum', '{\"hint\":null,\"answer\":\"enum\",\"extra_match\":null,\"extra_hint\":null}', 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:15:29', '2025-11-22 08:15:29'),
(759, 62, 'eval', '{\"hint\":null,\"answer\":\"eval\",\"extra_match\":null,\"extra_hint\":null}', 21, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:15:29', '2025-11-22 08:15:29'),
(760, 62, 'export', '{\"hint\":null,\"answer\":\"export\",\"extra_match\":null,\"extra_hint\":null}', 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:15:29', '2025-11-22 08:15:29'),
(761, 62, 'extends', '{\"hint\":null,\"answer\":\"extends\",\"extra_match\":null,\"extra_hint\":null}', 23, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:15:29', '2025-11-22 08:15:29'),
(762, 62, 'false', '{\"hint\":null,\"answer\":\"false\",\"extra_match\":null,\"extra_hint\":null}', 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:15:29', '2025-11-22 08:15:29'),
(763, 62, 'final', '{\"hint\":null,\"answer\":\"final\",\"extra_match\":null,\"extra_hint\":null}', 25, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:15:29', '2025-11-22 08:15:29'),
(764, 62, 'finally', '{\"hint\":null,\"answer\":\"finally\",\"extra_match\":null,\"extra_hint\":null}', 26, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:15:29', '2025-11-22 08:15:29'),
(765, 62, 'float', '{\"hint\":null,\"answer\":\"float\",\"extra_match\":null,\"extra_hint\":null}', 27, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:15:29', '2025-11-22 08:15:29'),
(766, 62, 'for', '{\"hint\":null,\"answer\":\"for\",\"extra_match\":null,\"extra_hint\":null}', 28, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:15:29', '2025-11-22 08:15:29'),
(767, 62, 'function', '{\"hint\":null,\"answer\":\"function\",\"extra_match\":null,\"extra_hint\":null}', 29, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:15:29', '2025-11-22 08:15:29'),
(768, 62, 'goto', '{\"hint\":null,\"answer\":\"goto\",\"extra_match\":null,\"extra_hint\":null}', 30, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:15:29', '2025-11-22 08:15:29'),
(769, 62, 'if', '{\"hint\":null,\"answer\":\"if\",\"extra_match\":null,\"extra_hint\":null}', 31, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:15:29', '2025-11-22 08:15:29'),
(770, 62, 'implements', '{\"hint\":null,\"answer\":\"implements\",\"extra_match\":null,\"extra_hint\":null}', 32, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:15:29', '2025-11-22 08:15:29');
INSERT INTO `questions` (`id`, `quiz_id`, `title`, `content`, `display_order`, `total_attempts`, `correct_attempts`, `total_attempts_level_one`, `correct_attempts_level_one`, `total_attempts_level_two`, `correct_attempts_level_two`, `total_attempts_level_three`, `correct_attempts_level_three`, `total_attempts_level_four`, `correct_attempts_level_four`, `created_at`, `updated_at`) VALUES
(771, 62, 'import', '{\"hint\":null,\"answer\":\"import\",\"extra_match\":null,\"extra_hint\":null}', 33, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:15:29', '2025-11-22 08:15:29'),
(772, 62, 'in', '{\"hint\":null,\"answer\":\"in\",\"extra_match\":null,\"extra_hint\":null}', 34, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:15:29', '2025-11-22 08:15:29'),
(773, 62, 'instanceof', '{\"hint\":null,\"answer\":\"instanceof\",\"extra_match\":null,\"extra_hint\":null}', 35, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:15:29', '2025-11-22 08:15:29'),
(774, 62, 'int', '{\"hint\":null,\"answer\":\"int\",\"extra_match\":null,\"extra_hint\":null}', 36, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:15:29', '2025-11-22 08:15:29'),
(775, 62, 'interface', '{\"hint\":null,\"answer\":\"interface\",\"extra_match\":null,\"extra_hint\":null}', 37, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:15:29', '2025-11-22 08:15:29'),
(776, 62, 'let', '{\"hint\":null,\"answer\":\"let\",\"extra_match\":null,\"extra_hint\":null}', 38, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:15:29', '2025-11-22 08:15:29'),
(777, 62, 'long', '{\"hint\":null,\"answer\":\"long\",\"extra_match\":null,\"extra_hint\":null}', 39, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:15:29', '2025-11-22 08:15:29'),
(778, 62, 'native', '{\"hint\":null,\"answer\":\"native\",\"extra_match\":null,\"extra_hint\":null}', 40, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:15:29', '2025-11-22 08:15:29'),
(779, 62, 'new', '{\"hint\":null,\"answer\":\"new\",\"extra_match\":null,\"extra_hint\":null}', 41, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:15:29', '2025-11-22 08:15:29'),
(780, 62, 'null', '{\"hint\":null,\"answer\":\"null\",\"extra_match\":null,\"extra_hint\":null}', 42, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:15:29', '2025-11-22 08:15:29'),
(781, 62, 'package', '{\"hint\":null,\"answer\":\"package\",\"extra_match\":null,\"extra_hint\":null}', 43, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:15:29', '2025-11-22 08:15:29'),
(782, 62, 'private', '{\"hint\":null,\"answer\":\"private\",\"extra_match\":null,\"extra_hint\":null}', 44, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:15:29', '2025-11-22 08:15:29'),
(783, 62, 'protected', '{\"hint\":null,\"answer\":\"protected\",\"extra_match\":null,\"extra_hint\":null}', 45, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:15:29', '2025-11-22 08:15:29'),
(784, 62, 'public', '{\"hint\":null,\"answer\":\"public\",\"extra_match\":null,\"extra_hint\":null}', 46, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:15:29', '2025-11-22 08:15:29'),
(785, 62, 'return', '{\"hint\":null,\"answer\":\"return\",\"extra_match\":null,\"extra_hint\":null}', 47, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:15:29', '2025-11-22 08:15:29'),
(786, 62, 'short', '{\"hint\":null,\"answer\":\"short\",\"extra_match\":null,\"extra_hint\":null}', 48, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:15:29', '2025-11-22 08:15:29'),
(787, 62, 'static', '{\"hint\":null,\"answer\":\"static\",\"extra_match\":null,\"extra_hint\":null}', 49, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:15:29', '2025-11-22 08:15:29'),
(788, 62, 'super', '{\"hint\":null,\"answer\":\"super\",\"extra_match\":null,\"extra_hint\":null}', 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:15:29', '2025-11-22 08:15:29'),
(789, 62, 'switch', '{\"hint\":null,\"answer\":\"switch\",\"extra_match\":null,\"extra_hint\":null}', 51, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:15:29', '2025-11-22 08:15:29'),
(790, 62, 'synchronized', '{\"hint\":null,\"answer\":\"synchronized\",\"extra_match\":null,\"extra_hint\":null}', 52, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:15:29', '2025-11-22 08:15:29'),
(791, 62, 'this', '{\"hint\":null,\"answer\":\"this\",\"extra_match\":null,\"extra_hint\":null}', 53, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:15:29', '2025-11-22 08:15:29'),
(792, 62, 'throw', '{\"hint\":null,\"answer\":\"throw\",\"extra_match\":null,\"extra_hint\":null}', 54, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:15:29', '2025-11-22 08:15:29'),
(793, 62, 'throws', '{\"hint\":null,\"answer\":\"throws\",\"extra_match\":null,\"extra_hint\":null}', 55, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:15:29', '2025-11-22 08:15:29'),
(794, 62, 'transient', '{\"hint\":null,\"answer\":\"transient\",\"extra_match\":null,\"extra_hint\":null}', 56, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:15:29', '2025-11-22 08:15:29'),
(795, 62, 'true', '{\"hint\":null,\"answer\":\"true\",\"extra_match\":null,\"extra_hint\":null}', 57, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:15:29', '2025-11-22 08:15:29'),
(796, 62, 'try', '{\"hint\":null,\"answer\":\"try\",\"extra_match\":null,\"extra_hint\":null}', 58, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:15:29', '2025-11-22 08:15:29'),
(797, 62, 'typeof', '{\"hint\":null,\"answer\":\"typeof\",\"extra_match\":null,\"extra_hint\":null}', 59, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:15:29', '2025-11-22 08:15:29'),
(798, 62, 'using', '{\"hint\":null,\"answer\":\"using\",\"extra_match\":null,\"extra_hint\":null}', 60, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:15:29', '2025-11-22 08:15:29'),
(799, 62, 'var', '{\"hint\":null,\"answer\":\"var\",\"extra_match\":null,\"extra_hint\":null}', 61, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:15:29', '2025-11-22 08:15:29'),
(800, 62, 'void', '{\"hint\":null,\"answer\":\"void\",\"extra_match\":null,\"extra_hint\":null}', 62, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:15:29', '2025-11-22 08:15:29'),
(801, 62, 'volatile', '{\"hint\":null,\"answer\":\"volatile\",\"extra_match\":null,\"extra_hint\":null}', 63, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:15:29', '2025-11-22 08:15:29'),
(802, 62, 'while', '{\"hint\":null,\"answer\":\"while\",\"extra_match\":null,\"extra_hint\":null}', 64, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:15:29', '2025-11-22 08:15:29'),
(803, 62, 'with', '{\"hint\":null,\"answer\":\"with\",\"extra_match\":null,\"extra_hint\":null}', 65, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:15:29', '2025-11-22 08:15:29'),
(804, 62, 'yield', '{\"hint\":null,\"answer\":\"yield\",\"extra_match\":null,\"extra_hint\":null}', 66, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:15:29', '2025-11-22 08:15:29'),
(805, 63, 'abstract', '{\"hint\":null,\"answer\":\"abstract\",\"extra_match\":null,\"extra_hint\":null}', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:24:53', '2025-11-22 08:24:53'),
(806, 63, 'and', '{\"hint\":null,\"answer\":\"and\",\"extra_match\":null,\"extra_hint\":null}', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:24:53', '2025-11-22 08:24:53'),
(807, 63, 'as', '{\"hint\":null,\"answer\":\"as\",\"extra_match\":null,\"extra_hint\":null}', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:24:53', '2025-11-22 08:24:53'),
(808, 63, 'break', '{\"hint\":null,\"answer\":\"break\",\"extra_match\":null,\"extra_hint\":null}', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:24:53', '2025-11-22 08:24:53'),
(809, 63, 'callable', '{\"hint\":null,\"answer\":\"callable\",\"extra_match\":null,\"extra_hint\":null}', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:24:53', '2025-11-22 08:24:53'),
(810, 63, 'case', '{\"hint\":null,\"answer\":\"case\",\"extra_match\":null,\"extra_hint\":null}', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:24:53', '2025-11-22 08:24:53'),
(811, 63, 'catch', '{\"hint\":null,\"answer\":\"catch\",\"extra_match\":null,\"extra_hint\":null}', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:24:53', '2025-11-22 08:24:53'),
(812, 63, 'class', '{\"hint\":null,\"answer\":\"class\",\"extra_match\":null,\"extra_hint\":null}', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:24:53', '2025-11-22 08:24:53'),
(813, 63, 'clone', '{\"hint\":null,\"answer\":\"clone\",\"extra_match\":null,\"extra_hint\":null}', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:24:53', '2025-11-22 08:24:53'),
(814, 63, 'const', '{\"hint\":null,\"answer\":\"const\",\"extra_match\":null,\"extra_hint\":null}', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:24:53', '2025-11-22 08:24:53'),
(815, 63, 'continue', '{\"hint\":null,\"answer\":\"continue\",\"extra_match\":null,\"extra_hint\":null}', 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:24:53', '2025-11-22 08:24:53'),
(816, 63, 'declare', '{\"hint\":null,\"answer\":\"declare\",\"extra_match\":null,\"extra_hint\":null}', 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:24:53', '2025-11-22 08:24:53'),
(817, 63, 'default', '{\"hint\":null,\"answer\":\"default\",\"extra_match\":null,\"extra_hint\":null}', 13, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:24:53', '2025-11-22 08:24:53'),
(818, 63, 'do', '{\"hint\":null,\"answer\":\"do\",\"extra_match\":null,\"extra_hint\":null}', 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:24:53', '2025-11-22 08:24:53'),
(819, 63, 'echo', '{\"hint\":null,\"answer\":\"echo\",\"extra_match\":null,\"extra_hint\":null}', 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:24:53', '2025-11-22 08:24:53'),
(820, 63, 'else', '{\"hint\":null,\"answer\":\"else\",\"extra_match\":null,\"extra_hint\":null}', 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:24:53', '2025-11-22 08:24:53'),
(821, 63, 'elseif', '{\"hint\":null,\"answer\":\"elseif\",\"extra_match\":null,\"extra_hint\":null}', 17, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:24:53', '2025-11-22 08:24:53'),
(822, 63, 'empty', '{\"hint\":null,\"answer\":\"empty\",\"extra_match\":null,\"extra_hint\":null}', 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:24:53', '2025-11-22 08:24:53'),
(823, 63, 'enddeclare', '{\"hint\":null,\"answer\":\"enddeclare\",\"extra_match\":null,\"extra_hint\":null}', 19, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:24:53', '2025-11-22 08:24:53'),
(824, 63, 'endfor', '{\"hint\":null,\"answer\":\"endfor\",\"extra_match\":null,\"extra_hint\":null}', 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:24:53', '2025-11-22 08:24:53'),
(825, 63, 'endforeach', '{\"hint\":null,\"answer\":\"endforeach\",\"extra_match\":null,\"extra_hint\":null}', 21, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:24:53', '2025-11-22 08:24:53'),
(826, 63, 'endif', '{\"hint\":null,\"answer\":\"endif\",\"extra_match\":null,\"extra_hint\":null}', 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:24:53', '2025-11-22 08:24:53'),
(827, 63, 'endswitch', '{\"hint\":null,\"answer\":\"endswitch\",\"extra_match\":null,\"extra_hint\":null}', 23, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:24:53', '2025-11-22 08:24:53'),
(828, 63, 'endwhile', '{\"hint\":null,\"answer\":\"endwhile\",\"extra_match\":null,\"extra_hint\":null}', 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:24:53', '2025-11-22 08:24:53'),
(829, 63, 'extends', '{\"hint\":null,\"answer\":\"extends\",\"extra_match\":null,\"extra_hint\":null}', 25, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:24:54', '2025-11-22 08:24:54'),
(830, 63, 'final', '{\"hint\":null,\"answer\":\"final\",\"extra_match\":null,\"extra_hint\":null}', 26, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:24:54', '2025-11-22 08:24:54'),
(831, 63, 'finally', '{\"hint\":null,\"answer\":\"finally\",\"extra_match\":null,\"extra_hint\":null}', 27, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:24:54', '2025-11-22 08:24:54'),
(832, 63, 'fn', '{\"hint\":null,\"answer\":\"fn\",\"extra_match\":null,\"extra_hint\":null}', 28, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:24:54', '2025-11-22 08:24:54'),
(833, 63, 'for', '{\"hint\":null,\"answer\":\"for\",\"extra_match\":null,\"extra_hint\":null}', 29, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:24:54', '2025-11-22 08:24:54'),
(834, 63, 'foreach', '{\"hint\":null,\"answer\":\"foreach\",\"extra_match\":null,\"extra_hint\":null}', 30, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:24:54', '2025-11-22 08:24:54'),
(835, 63, 'function', '{\"hint\":null,\"answer\":\"function\",\"extra_match\":null,\"extra_hint\":null}', 31, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:24:54', '2025-11-22 08:24:54'),
(836, 63, 'global', '{\"hint\":null,\"answer\":\"global\",\"extra_match\":null,\"extra_hint\":null}', 32, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:24:54', '2025-11-22 08:24:54'),
(837, 63, 'goto', '{\"hint\":null,\"answer\":\"goto\",\"extra_match\":null,\"extra_hint\":null}', 33, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:24:54', '2025-11-22 08:24:54'),
(838, 63, 'if', '{\"hint\":null,\"answer\":\"if\",\"extra_match\":null,\"extra_hint\":null}', 34, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:24:54', '2025-11-22 08:24:54'),
(839, 63, 'implements', '{\"hint\":null,\"answer\":\"implements\",\"extra_match\":null,\"extra_hint\":null}', 35, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:24:54', '2025-11-22 08:24:54'),
(840, 63, 'include', '{\"hint\":null,\"answer\":\"include\",\"extra_match\":null,\"extra_hint\":null}', 36, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:24:54', '2025-11-22 08:24:54'),
(841, 63, 'include_once', '{\"hint\":null,\"answer\":\"include_once\",\"extra_match\":null,\"extra_hint\":null}', 37, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:24:54', '2025-11-22 08:24:54'),
(842, 63, 'instanceof', '{\"hint\":null,\"answer\":\"instanceof\",\"extra_match\":null,\"extra_hint\":null}', 38, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:24:54', '2025-11-22 08:24:54'),
(843, 63, 'insteadof', '{\"hint\":null,\"answer\":\"insteadof\",\"extra_match\":null,\"extra_hint\":null}', 39, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:24:54', '2025-11-22 08:24:54'),
(844, 63, 'interface', '{\"hint\":null,\"answer\":\"interface\",\"extra_match\":null,\"extra_hint\":null}', 40, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:24:54', '2025-11-22 08:24:54'),
(845, 63, 'isset', '{\"hint\":null,\"answer\":\"isset\",\"extra_match\":null,\"extra_hint\":null}', 41, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:24:54', '2025-11-22 08:24:54'),
(846, 63, 'list', '{\"hint\":null,\"answer\":\"list\",\"extra_match\":null,\"extra_hint\":null}', 42, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:24:54', '2025-11-22 08:24:54'),
(847, 63, 'namespace', '{\"hint\":null,\"answer\":\"namespace\",\"extra_match\":null,\"extra_hint\":null}', 43, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:24:54', '2025-11-22 08:24:54'),
(848, 63, 'new', '{\"hint\":null,\"answer\":\"new\",\"extra_match\":null,\"extra_hint\":null}', 44, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:24:54', '2025-11-22 08:24:54'),
(849, 63, 'or', '{\"hint\":null,\"answer\":\"or\",\"extra_match\":null,\"extra_hint\":null}', 45, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:24:54', '2025-11-22 08:24:54'),
(850, 63, 'print', '{\"hint\":null,\"answer\":\"print\",\"extra_match\":null,\"extra_hint\":null}', 46, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:24:54', '2025-11-22 08:24:54'),
(851, 63, 'private', '{\"hint\":null,\"answer\":\"private\",\"extra_match\":null,\"extra_hint\":null}', 47, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:24:54', '2025-11-22 08:24:54'),
(852, 63, 'protected', '{\"hint\":null,\"answer\":\"protected\",\"extra_match\":null,\"extra_hint\":null}', 48, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:24:54', '2025-11-22 08:24:54'),
(853, 63, 'public', '{\"hint\":null,\"answer\":\"public\",\"extra_match\":null,\"extra_hint\":null}', 49, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:24:54', '2025-11-22 08:24:54'),
(854, 63, 'require', '{\"hint\":null,\"answer\":\"require\",\"extra_match\":null,\"extra_hint\":null}', 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:24:54', '2025-11-22 08:24:54'),
(855, 63, 'require_once', '{\"hint\":null,\"answer\":\"require_once\",\"extra_match\":null,\"extra_hint\":null}', 51, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:24:54', '2025-11-22 08:24:54'),
(856, 63, 'return', '{\"hint\":null,\"answer\":\"return\",\"extra_match\":null,\"extra_hint\":null}', 52, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:24:54', '2025-11-22 08:24:54'),
(857, 63, 'static', '{\"hint\":null,\"answer\":\"static\",\"extra_match\":null,\"extra_hint\":null}', 53, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:24:54', '2025-11-22 08:24:54'),
(858, 63, 'switch', '{\"hint\":null,\"answer\":\"switch\",\"extra_match\":null,\"extra_hint\":null}', 54, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:24:54', '2025-11-22 08:24:54'),
(859, 63, 'throw', '{\"hint\":null,\"answer\":\"throw\",\"extra_match\":null,\"extra_hint\":null}', 55, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:24:54', '2025-11-22 08:24:54'),
(860, 63, 'trait', '{\"hint\":null,\"answer\":\"trait\",\"extra_match\":null,\"extra_hint\":null}', 56, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:24:54', '2025-11-22 08:24:54'),
(861, 63, 'try', '{\"hint\":null,\"answer\":\"try\",\"extra_match\":null,\"extra_hint\":null}', 57, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:24:54', '2025-11-22 08:24:54'),
(862, 63, 'unset', '{\"hint\":null,\"answer\":\"unset\",\"extra_match\":null,\"extra_hint\":null}', 58, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:24:54', '2025-11-22 08:24:54'),
(863, 63, 'use', '{\"hint\":null,\"answer\":\"use\",\"extra_match\":null,\"extra_hint\":null}', 59, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:24:54', '2025-11-22 08:24:54'),
(864, 63, 'var', '{\"hint\":null,\"answer\":\"var\",\"extra_match\":null,\"extra_hint\":null}', 60, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:24:54', '2025-11-22 08:24:54'),
(865, 63, 'while', '{\"hint\":null,\"answer\":\"while\",\"extra_match\":null,\"extra_hint\":null}', 61, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:24:54', '2025-11-22 08:24:54'),
(866, 63, 'xor', '{\"hint\":null,\"answer\":\"xor\",\"extra_match\":null,\"extra_hint\":null}', 62, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:24:54', '2025-11-22 08:24:54'),
(867, 63, 'yield', '{\"hint\":null,\"answer\":\"yield\",\"extra_match\":null,\"extra_hint\":null}', 63, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:24:54', '2025-11-22 08:24:54'),
(868, 63, 'yield from', '{\"hint\":null,\"answer\":\"yield from\",\"extra_match\":null,\"extra_hint\":null}', 64, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:24:54', '2025-11-22 08:24:54'),
(869, 64, 'break', '{\"hint\":null,\"answer\":\"break\",\"extra_match\":null,\"extra_hint\":null}', 1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:28:24', '2025-11-23 05:58:17'),
(870, 64, 'case', '{\"hint\":null,\"answer\":\"case\",\"extra_match\":null,\"extra_hint\":null}', 2, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:28:24', '2025-11-23 05:58:17'),
(871, 64, 'char', '{\"hint\":null,\"answer\":\"char\",\"extra_match\":null,\"extra_hint\":null}', 3, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:28:24', '2025-11-23 05:58:17'),
(872, 64, 'const', '{\"hint\":null,\"answer\":\"const\",\"extra_match\":null,\"extra_hint\":null}', 4, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:28:24', '2025-11-23 05:58:17'),
(873, 64, 'continue', '{\"hint\":null,\"answer\":\"continue\",\"extra_match\":null,\"extra_hint\":null}', 5, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:28:24', '2025-11-23 05:58:17'),
(874, 64, 'default', '{\"hint\":null,\"answer\":\"default\",\"extra_match\":null,\"extra_hint\":null}', 6, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:28:24', '2025-11-23 05:58:17'),
(875, 64, 'do', '{\"hint\":null,\"answer\":\"do\",\"extra_match\":null,\"extra_hint\":null}', 7, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:28:24', '2025-11-23 05:58:17'),
(876, 64, 'double', '{\"hint\":null,\"answer\":\"double\",\"extra_match\":null,\"extra_hint\":null}', 8, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:28:24', '2025-11-23 05:58:17'),
(877, 64, 'else', '{\"hint\":null,\"answer\":\"else\",\"extra_match\":null,\"extra_hint\":null}', 9, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:28:24', '2025-11-23 05:58:17'),
(878, 64, 'enum', '{\"hint\":null,\"answer\":\"enum\",\"extra_match\":null,\"extra_hint\":null}', 10, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:28:24', '2025-11-23 05:58:17'),
(879, 64, 'float', '{\"hint\":null,\"answer\":\"float\",\"extra_match\":null,\"extra_hint\":null}', 11, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:28:24', '2025-11-23 05:58:17'),
(880, 64, 'for', '{\"hint\":null,\"answer\":\"for\",\"extra_match\":null,\"extra_hint\":null}', 12, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:28:24', '2025-11-23 05:58:17'),
(881, 64, 'goto', '{\"hint\":null,\"answer\":\"goto\",\"extra_match\":null,\"extra_hint\":null}', 13, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:28:24', '2025-11-23 05:58:17'),
(882, 64, 'if', '{\"hint\":null,\"answer\":\"if\",\"extra_match\":null,\"extra_hint\":null}', 14, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:28:24', '2025-11-23 05:58:17'),
(883, 64, 'int', '{\"hint\":null,\"answer\":\"int\",\"extra_match\":null,\"extra_hint\":null}', 15, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:28:24', '2025-11-23 05:58:17'),
(884, 64, 'long', '{\"hint\":null,\"answer\":\"long\",\"extra_match\":null,\"extra_hint\":null}', 16, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:28:24', '2025-11-23 05:58:17'),
(885, 64, 'return', '{\"hint\":null,\"answer\":\"return\",\"extra_match\":null,\"extra_hint\":null}', 17, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:28:24', '2025-11-23 05:58:17'),
(886, 64, 'short', '{\"hint\":null,\"answer\":\"short\",\"extra_match\":null,\"extra_hint\":null}', 18, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:28:24', '2025-11-23 05:58:17'),
(887, 64, 'signed', '{\"hint\":null,\"answer\":\"signed\",\"extra_match\":null,\"extra_hint\":null}', 19, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:28:24', '2025-11-23 05:58:17'),
(888, 64, 'sizeof', '{\"hint\":null,\"answer\":\"sizeof\",\"extra_match\":null,\"extra_hint\":null}', 20, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:28:24', '2025-11-23 05:58:17'),
(889, 64, 'static', '{\"hint\":null,\"answer\":\"static\",\"extra_match\":null,\"extra_hint\":null}', 21, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:28:24', '2025-11-23 05:58:17'),
(890, 64, 'struct', '{\"hint\":null,\"answer\":\"struct\",\"extra_match\":null,\"extra_hint\":null}', 22, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:28:24', '2025-11-23 05:58:17'),
(891, 64, 'switch', '{\"hint\":null,\"answer\":\"switch\",\"extra_match\":null,\"extra_hint\":null}', 23, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:28:24', '2025-11-23 05:58:17'),
(892, 64, 'typedef', '{\"hint\":null,\"answer\":\"typedef\",\"extra_match\":null,\"extra_hint\":null}', 24, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:28:24', '2025-11-23 05:58:17'),
(893, 64, 'unsigned', '{\"hint\":null,\"answer\":\"unsigned\",\"extra_match\":null,\"extra_hint\":null}', 25, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:28:24', '2025-11-23 05:58:17'),
(894, 64, 'void', '{\"hint\":null,\"answer\":\"void\",\"extra_match\":null,\"extra_hint\":null}', 26, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:28:24', '2025-11-23 05:58:17'),
(895, 64, 'while', '{\"hint\":null,\"answer\":\"while\",\"extra_match\":null,\"extra_hint\":null}', 27, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:28:24', '2025-11-23 05:58:17'),
(896, 65, 'and', '{\"hint\":null,\"answer\":\"and\",\"extra_match\":null,\"extra_hint\":null}', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:34:57', '2025-11-22 08:34:57'),
(897, 65, 'and_eq', '{\"hint\":null,\"answer\":\"and_eq\",\"extra_match\":null,\"extra_hint\":null}', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:34:57', '2025-11-22 08:34:57'),
(898, 65, 'auto', '{\"hint\":null,\"answer\":\"auto\",\"extra_match\":null,\"extra_hint\":null}', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:34:57', '2025-11-22 08:34:57'),
(899, 65, 'bitand', '{\"hint\":null,\"answer\":\"bitand\",\"extra_match\":null,\"extra_hint\":null}', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:34:57', '2025-11-22 08:34:57'),
(900, 65, 'bitor', '{\"hint\":null,\"answer\":\"bitor\",\"extra_match\":null,\"extra_hint\":null}', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:34:57', '2025-11-22 08:34:57'),
(901, 65, 'bool', '{\"hint\":null,\"answer\":\"bool\",\"extra_match\":null,\"extra_hint\":null}', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:34:57', '2025-11-22 08:34:57'),
(902, 65, 'break', '{\"hint\":null,\"answer\":\"break\",\"extra_match\":null,\"extra_hint\":null}', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:34:57', '2025-11-22 08:34:57'),
(903, 65, 'case', '{\"hint\":null,\"answer\":\"case\",\"extra_match\":null,\"extra_hint\":null}', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:34:57', '2025-11-22 08:34:57'),
(904, 65, 'catch', '{\"hint\":null,\"answer\":\"catch\",\"extra_match\":null,\"extra_hint\":null}', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:34:57', '2025-11-22 08:34:57'),
(905, 65, 'char', '{\"hint\":null,\"answer\":\"char\",\"extra_match\":null,\"extra_hint\":null}', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:34:57', '2025-11-22 08:34:57'),
(906, 65, 'class', '{\"hint\":null,\"answer\":\"class\",\"extra_match\":null,\"extra_hint\":null}', 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:34:57', '2025-11-22 08:34:57'),
(907, 65, 'compl', '{\"hint\":null,\"answer\":\"compl\",\"extra_match\":null,\"extra_hint\":null}', 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:34:57', '2025-11-22 08:34:57'),
(908, 65, 'const', '{\"hint\":null,\"answer\":\"const\",\"extra_match\":null,\"extra_hint\":null}', 13, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:34:57', '2025-11-22 08:34:57'),
(909, 65, 'continue', '{\"hint\":null,\"answer\":\"continue\",\"extra_match\":null,\"extra_hint\":null}', 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:34:57', '2025-11-22 08:34:57'),
(910, 65, 'default', '{\"hint\":null,\"answer\":\"default\",\"extra_match\":null,\"extra_hint\":null}', 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:34:57', '2025-11-22 08:34:57'),
(911, 65, 'delete', '{\"hint\":null,\"answer\":\"delete\",\"extra_match\":null,\"extra_hint\":null}', 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:34:57', '2025-11-22 08:34:57'),
(912, 65, 'do', '{\"hint\":null,\"answer\":\"do\",\"extra_match\":null,\"extra_hint\":null}', 17, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:34:57', '2025-11-22 08:34:57'),
(913, 65, 'double', '{\"hint\":null,\"answer\":\"double\",\"extra_match\":null,\"extra_hint\":null}', 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:34:57', '2025-11-22 08:34:57'),
(914, 65, 'else', '{\"hint\":null,\"answer\":\"else\",\"extra_match\":null,\"extra_hint\":null}', 19, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:34:57', '2025-11-22 08:34:57'),
(915, 65, 'enum', '{\"hint\":null,\"answer\":\"enum\",\"extra_match\":null,\"extra_hint\":null}', 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:34:57', '2025-11-22 08:34:57'),
(916, 65, 'false', '{\"hint\":null,\"answer\":\"false\",\"extra_match\":null,\"extra_hint\":null}', 21, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:34:57', '2025-11-22 08:34:57'),
(917, 65, 'float', '{\"hint\":null,\"answer\":\"float\",\"extra_match\":null,\"extra_hint\":null}', 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:34:57', '2025-11-22 08:34:57'),
(918, 65, 'for', '{\"hint\":null,\"answer\":\"for\",\"extra_match\":null,\"extra_hint\":null}', 23, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:34:57', '2025-11-22 08:34:57'),
(919, 65, 'friend', '{\"hint\":null,\"answer\":\"friend\",\"extra_match\":null,\"extra_hint\":null}', 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:34:57', '2025-11-22 08:34:57'),
(920, 65, 'goto', '{\"hint\":null,\"answer\":\"goto\",\"extra_match\":null,\"extra_hint\":null}', 25, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:34:57', '2025-11-22 08:34:57'),
(921, 65, 'if', '{\"hint\":null,\"answer\":\"if\",\"extra_match\":null,\"extra_hint\":null}', 26, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:34:57', '2025-11-22 08:34:57'),
(922, 65, 'int', '{\"hint\":null,\"answer\":\"int\",\"extra_match\":null,\"extra_hint\":null}', 27, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:34:57', '2025-11-22 08:34:57'),
(923, 65, 'long', '{\"hint\":null,\"answer\":\"long\",\"extra_match\":null,\"extra_hint\":null}', 28, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:34:57', '2025-11-22 08:34:57'),
(924, 65, 'namespace', '{\"hint\":null,\"answer\":\"namespace\",\"extra_match\":null,\"extra_hint\":null}', 29, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:34:57', '2025-11-22 08:34:57'),
(925, 65, 'new', '{\"hint\":null,\"answer\":\"new\",\"extra_match\":null,\"extra_hint\":null}', 30, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:34:57', '2025-11-22 08:34:57'),
(926, 65, 'not', '{\"hint\":null,\"answer\":\"not\",\"extra_match\":null,\"extra_hint\":null}', 31, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:34:57', '2025-11-22 08:34:57'),
(927, 65, 'not_eq', '{\"hint\":null,\"answer\":\"not_eq\",\"extra_match\":null,\"extra_hint\":null}', 32, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:34:57', '2025-11-22 08:34:57'),
(928, 65, 'or', '{\"hint\":null,\"answer\":\"or\",\"extra_match\":null,\"extra_hint\":null}', 33, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:34:57', '2025-11-22 08:34:57'),
(929, 65, 'or_eq', '{\"hint\":null,\"answer\":\"or_eq\",\"extra_match\":null,\"extra_hint\":null}', 34, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:34:57', '2025-11-22 08:34:57'),
(930, 65, 'private', '{\"hint\":null,\"answer\":\"private\",\"extra_match\":null,\"extra_hint\":null}', 35, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:34:57', '2025-11-22 08:34:57'),
(931, 65, 'protected', '{\"hint\":null,\"answer\":\"protected\",\"extra_match\":null,\"extra_hint\":null}', 36, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:34:57', '2025-11-22 08:34:57'),
(932, 65, 'public', '{\"hint\":null,\"answer\":\"public\",\"extra_match\":null,\"extra_hint\":null}', 37, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:34:57', '2025-11-22 08:34:57'),
(933, 65, 'return', '{\"hint\":null,\"answer\":\"return\",\"extra_match\":null,\"extra_hint\":null}', 38, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:34:57', '2025-11-22 08:34:57'),
(934, 65, 'short', '{\"hint\":null,\"answer\":\"short\",\"extra_match\":null,\"extra_hint\":null}', 39, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:34:57', '2025-11-22 08:34:57'),
(935, 65, 'signed', '{\"hint\":null,\"answer\":\"signed\",\"extra_match\":null,\"extra_hint\":null}', 40, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:34:57', '2025-11-22 08:34:57'),
(936, 65, 'sizeof', '{\"hint\":null,\"answer\":\"sizeof\",\"extra_match\":null,\"extra_hint\":null}', 41, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:34:57', '2025-11-22 08:34:57'),
(937, 65, 'static', '{\"hint\":null,\"answer\":\"static\",\"extra_match\":null,\"extra_hint\":null}', 42, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:34:57', '2025-11-22 08:34:57'),
(938, 65, 'struct', '{\"hint\":null,\"answer\":\"struct\",\"extra_match\":null,\"extra_hint\":null}', 43, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:34:57', '2025-11-22 08:34:57'),
(939, 65, 'switch', '{\"hint\":null,\"answer\":\"switch\",\"extra_match\":null,\"extra_hint\":null}', 44, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:34:57', '2025-11-22 08:34:57'),
(940, 65, 'template', '{\"hint\":null,\"answer\":\"template\",\"extra_match\":null,\"extra_hint\":null}', 45, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:34:57', '2025-11-22 08:34:57'),
(941, 65, 'this', '{\"hint\":null,\"answer\":\"this\",\"extra_match\":null,\"extra_hint\":null}', 46, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:34:57', '2025-11-22 08:34:57'),
(942, 65, 'throw', '{\"hint\":null,\"answer\":\"throw\",\"extra_match\":null,\"extra_hint\":null}', 47, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:34:57', '2025-11-22 08:34:57'),
(943, 65, 'true', '{\"hint\":null,\"answer\":\"true\",\"extra_match\":null,\"extra_hint\":null}', 48, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:34:57', '2025-11-22 08:34:57'),
(944, 65, 'try', '{\"hint\":null,\"answer\":\"try\",\"extra_match\":null,\"extra_hint\":null}', 49, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:34:57', '2025-11-22 08:34:57'),
(945, 65, 'typedef', '{\"hint\":null,\"answer\":\"typedef\",\"extra_match\":null,\"extra_hint\":null}', 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:34:57', '2025-11-22 08:34:57'),
(946, 65, 'unsigned', '{\"hint\":null,\"answer\":\"unsigned\",\"extra_match\":null,\"extra_hint\":null}', 51, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:34:57', '2025-11-22 08:34:57'),
(947, 65, 'using', '{\"hint\":null,\"answer\":\"using\",\"extra_match\":null,\"extra_hint\":null}', 52, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:34:57', '2025-11-22 08:34:57'),
(948, 65, 'virtual', '{\"hint\":null,\"answer\":\"virtual\",\"extra_match\":null,\"extra_hint\":null}', 53, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:34:57', '2025-11-22 08:34:57'),
(949, 65, 'void', '{\"hint\":null,\"answer\":\"void\",\"extra_match\":null,\"extra_hint\":null}', 54, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:34:57', '2025-11-22 08:34:57'),
(950, 65, 'while', '{\"hint\":null,\"answer\":\"while\",\"extra_match\":null,\"extra_hint\":null}', 55, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:34:57', '2025-11-22 08:34:57'),
(951, 65, 'xor', '{\"hint\":null,\"answer\":\"xor\",\"extra_match\":null,\"extra_hint\":null}', 56, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:34:57', '2025-11-22 08:34:57'),
(952, 65, 'xor_eq', '{\"hint\":null,\"answer\":\"xor_eq\",\"extra_match\":null,\"extra_hint\":null}', 57, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:34:57', '2025-11-22 08:34:57'),
(953, 66, '__ENCODING__', '{\"hint\":null,\"answer\":\"__ENCODING__\",\"extra_match\":null,\"extra_hint\":null}', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:43:55', '2025-11-22 08:43:55'),
(954, 66, '__LINE__', '{\"hint\":null,\"answer\":\"__LINE__\",\"extra_match\":null,\"extra_hint\":null}', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:43:55', '2025-11-22 08:43:55'),
(955, 66, '__FILE__', '{\"hint\":null,\"answer\":\"__FILE__\",\"extra_match\":null,\"extra_hint\":null}', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:43:55', '2025-11-22 08:43:55'),
(956, 66, 'BEGIN', '{\"hint\":null,\"answer\":\"BEGIN\",\"extra_match\":null,\"extra_hint\":null}', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:43:55', '2025-11-22 08:43:55'),
(957, 66, 'END', '{\"hint\":null,\"answer\":\"END\",\"extra_match\":null,\"extra_hint\":null}', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:43:55', '2025-11-22 08:43:55'),
(958, 66, 'alias', '{\"hint\":null,\"answer\":\"alias\",\"extra_match\":null,\"extra_hint\":null}', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:43:55', '2025-11-22 08:43:55'),
(959, 66, 'and', '{\"hint\":null,\"answer\":\"and\",\"extra_match\":null,\"extra_hint\":null}', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:43:55', '2025-11-22 08:43:55'),
(960, 66, 'begin', '{\"hint\":null,\"answer\":\"begin\",\"extra_match\":null,\"extra_hint\":null}', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:43:55', '2025-11-22 08:43:55'),
(961, 66, 'break', '{\"hint\":null,\"answer\":\"break\",\"extra_match\":null,\"extra_hint\":null}', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:43:55', '2025-11-22 08:43:55'),
(962, 66, 'case', '{\"hint\":null,\"answer\":\"case\",\"extra_match\":null,\"extra_hint\":null}', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:43:55', '2025-11-22 08:43:55'),
(963, 66, 'class', '{\"hint\":null,\"answer\":\"class\",\"extra_match\":null,\"extra_hint\":null}', 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:43:55', '2025-11-22 08:43:55'),
(964, 66, 'def', '{\"hint\":null,\"answer\":\"def\",\"extra_match\":null,\"extra_hint\":null}', 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:43:55', '2025-11-22 08:43:55'),
(965, 66, 'defined?', '{\"hint\":null,\"answer\":\"defined?\",\"extra_match\":\"defined\",\"extra_hint\":null}', 13, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:43:55', '2025-11-22 08:53:16'),
(966, 66, 'do', '{\"hint\":null,\"answer\":\"do\",\"extra_match\":null,\"extra_hint\":null}', 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:43:55', '2025-11-22 08:43:55'),
(967, 66, 'else', '{\"hint\":null,\"answer\":\"else\",\"extra_match\":null,\"extra_hint\":null}', 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:43:55', '2025-11-22 08:43:55'),
(968, 66, 'elsif', '{\"hint\":null,\"answer\":\"elsif\",\"extra_match\":null,\"extra_hint\":null}', 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:43:55', '2025-11-22 08:43:55'),
(969, 66, 'end', '{\"hint\":null,\"answer\":\"end\",\"extra_match\":null,\"extra_hint\":null}', 17, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:43:55', '2025-11-22 08:43:55'),
(970, 66, 'ensure', '{\"hint\":null,\"answer\":\"ensure\",\"extra_match\":null,\"extra_hint\":null}', 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:43:55', '2025-11-22 08:43:55'),
(971, 66, 'false', '{\"hint\":null,\"answer\":\"false\",\"extra_match\":null,\"extra_hint\":null}', 19, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:43:55', '2025-11-22 08:43:55'),
(972, 66, 'for', '{\"hint\":null,\"answer\":\"for\",\"extra_match\":null,\"extra_hint\":null}', 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:43:55', '2025-11-22 08:43:55'),
(973, 66, 'if', '{\"hint\":null,\"answer\":\"if\",\"extra_match\":null,\"extra_hint\":null}', 21, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:43:55', '2025-11-22 08:43:55'),
(974, 66, 'in', '{\"hint\":null,\"answer\":\"in\",\"extra_match\":null,\"extra_hint\":null}', 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:43:55', '2025-11-22 08:43:55'),
(975, 66, 'module', '{\"hint\":null,\"answer\":\"module\",\"extra_match\":null,\"extra_hint\":null}', 23, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:43:55', '2025-11-22 08:43:55'),
(976, 66, 'next', '{\"hint\":null,\"answer\":\"next\",\"extra_match\":null,\"extra_hint\":null}', 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:43:55', '2025-11-22 08:43:55'),
(977, 66, 'nil', '{\"hint\":null,\"answer\":\"nil\",\"extra_match\":null,\"extra_hint\":null}', 25, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:43:55', '2025-11-22 08:43:55'),
(978, 66, 'not', '{\"hint\":null,\"answer\":\"not\",\"extra_match\":null,\"extra_hint\":null}', 26, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:43:55', '2025-11-22 08:43:55'),
(979, 66, 'or', '{\"hint\":null,\"answer\":\"or\",\"extra_match\":null,\"extra_hint\":null}', 27, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:43:55', '2025-11-22 08:43:55'),
(980, 66, 'redo', '{\"hint\":null,\"answer\":\"redo\",\"extra_match\":null,\"extra_hint\":null}', 28, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:43:55', '2025-11-22 08:43:55'),
(981, 66, 'rescue', '{\"hint\":null,\"answer\":\"rescue\",\"extra_match\":null,\"extra_hint\":null}', 29, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:43:55', '2025-11-22 08:43:55'),
(982, 66, 'retry', '{\"hint\":null,\"answer\":\"retry\",\"extra_match\":null,\"extra_hint\":null}', 30, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:43:55', '2025-11-22 08:43:55'),
(983, 66, 'return', '{\"hint\":null,\"answer\":\"return\",\"extra_match\":null,\"extra_hint\":null}', 31, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:43:55', '2025-11-22 08:43:55'),
(984, 66, 'self', '{\"hint\":null,\"answer\":\"self\",\"extra_match\":null,\"extra_hint\":null}', 32, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:43:55', '2025-11-22 08:43:55'),
(985, 66, 'super', '{\"hint\":null,\"answer\":\"super\",\"extra_match\":null,\"extra_hint\":null}', 33, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:43:55', '2025-11-22 08:43:55'),
(986, 66, 'then', '{\"hint\":null,\"answer\":\"then\",\"extra_match\":null,\"extra_hint\":null}', 34, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:43:55', '2025-11-22 08:43:55'),
(987, 66, 'true', '{\"hint\":null,\"answer\":\"true\",\"extra_match\":null,\"extra_hint\":null}', 35, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:43:55', '2025-11-22 08:43:55'),
(988, 66, 'undef', '{\"hint\":null,\"answer\":\"undef\",\"extra_match\":null,\"extra_hint\":null}', 36, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:43:55', '2025-11-22 08:43:55'),
(989, 66, 'unless', '{\"hint\":null,\"answer\":\"unless\",\"extra_match\":null,\"extra_hint\":null}', 37, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:43:55', '2025-11-22 08:43:55'),
(990, 66, 'until', '{\"hint\":null,\"answer\":\"until\",\"extra_match\":null,\"extra_hint\":null}', 38, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:43:55', '2025-11-22 08:43:55'),
(991, 66, 'when', '{\"hint\":null,\"answer\":\"when\",\"extra_match\":null,\"extra_hint\":null}', 39, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:43:55', '2025-11-22 08:43:55'),
(992, 66, 'while', '{\"hint\":null,\"answer\":\"while\",\"extra_match\":null,\"extra_hint\":null}', 40, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:43:55', '2025-11-22 08:43:55'),
(993, 66, 'yield', '{\"hint\":null,\"answer\":\"yield\",\"extra_match\":null,\"extra_hint\":null}', 41, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:43:55', '2025-11-22 08:43:55'),
(994, 67, 'break', '{\"hint\":null,\"answer\":\"break\",\"extra_match\":null,\"extra_hint\":null}', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:52:11', '2025-11-22 08:52:11'),
(995, 67, 'case', '{\"hint\":null,\"answer\":\"case\",\"extra_match\":null,\"extra_hint\":null}', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:52:11', '2025-11-22 08:52:11'),
(996, 67, 'chan', '{\"hint\":null,\"answer\":\"chan\",\"extra_match\":null,\"extra_hint\":null}', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:52:11', '2025-11-22 08:52:11'),
(997, 67, 'const', '{\"hint\":null,\"answer\":\"const\",\"extra_match\":null,\"extra_hint\":null}', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:52:11', '2025-11-22 08:52:11'),
(998, 67, 'continue', '{\"hint\":null,\"answer\":\"continue\",\"extra_match\":null,\"extra_hint\":null}', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:52:11', '2025-11-22 08:52:11'),
(999, 67, 'default', '{\"hint\":null,\"answer\":\"default\",\"extra_match\":null,\"extra_hint\":null}', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:52:11', '2025-11-22 08:52:11'),
(1000, 67, 'defer', '{\"hint\":null,\"answer\":\"defer\",\"extra_match\":null,\"extra_hint\":null}', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:52:11', '2025-11-22 08:52:11'),
(1001, 67, 'else', '{\"hint\":null,\"answer\":\"else\",\"extra_match\":null,\"extra_hint\":null}', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:52:11', '2025-11-22 08:52:11'),
(1002, 67, 'fallthrough', '{\"hint\":null,\"answer\":\"fallthrough\",\"extra_match\":null,\"extra_hint\":null}', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:52:11', '2025-11-22 08:52:11'),
(1003, 67, 'for', '{\"hint\":null,\"answer\":\"for\",\"extra_match\":null,\"extra_hint\":null}', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:52:11', '2025-11-22 08:52:11'),
(1004, 67, 'func', '{\"hint\":null,\"answer\":\"func\",\"extra_match\":null,\"extra_hint\":null}', 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:52:11', '2025-11-22 08:52:11'),
(1005, 67, 'go', '{\"hint\":null,\"answer\":\"go\",\"extra_match\":null,\"extra_hint\":null}', 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:52:11', '2025-11-22 08:52:11'),
(1006, 67, 'goto', '{\"hint\":null,\"answer\":\"goto\",\"extra_match\":null,\"extra_hint\":null}', 13, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:52:11', '2025-11-22 08:52:11'),
(1007, 67, 'if', '{\"hint\":null,\"answer\":\"if\",\"extra_match\":null,\"extra_hint\":null}', 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:52:11', '2025-11-22 08:52:11'),
(1008, 67, 'import', '{\"hint\":null,\"answer\":\"import\",\"extra_match\":null,\"extra_hint\":null}', 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:52:11', '2025-11-22 08:52:11'),
(1009, 67, 'interface', '{\"hint\":null,\"answer\":\"interface\",\"extra_match\":null,\"extra_hint\":null}', 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:52:11', '2025-11-22 08:52:11'),
(1010, 67, 'map', '{\"hint\":null,\"answer\":\"map\",\"extra_match\":null,\"extra_hint\":null}', 17, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:52:11', '2025-11-22 08:52:11'),
(1011, 67, 'package', '{\"hint\":null,\"answer\":\"package\",\"extra_match\":null,\"extra_hint\":null}', 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:52:11', '2025-11-22 08:52:11'),
(1012, 67, 'range', '{\"hint\":null,\"answer\":\"range\",\"extra_match\":null,\"extra_hint\":null}', 19, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:52:11', '2025-11-22 08:52:11'),
(1013, 67, 'return', '{\"hint\":null,\"answer\":\"return\",\"extra_match\":null,\"extra_hint\":null}', 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:52:11', '2025-11-22 08:52:11'),
(1014, 67, 'select', '{\"hint\":null,\"answer\":\"select\",\"extra_match\":null,\"extra_hint\":null}', 21, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:52:11', '2025-11-22 08:52:11'),
(1015, 67, 'struct', '{\"hint\":null,\"answer\":\"struct\",\"extra_match\":null,\"extra_hint\":null}', 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:52:11', '2025-11-22 08:52:11'),
(1016, 67, 'switch', '{\"hint\":null,\"answer\":\"switch\",\"extra_match\":null,\"extra_hint\":null}', 23, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:52:11', '2025-11-22 08:52:11'),
(1017, 67, 'type', '{\"hint\":null,\"answer\":\"type\",\"extra_match\":null,\"extra_hint\":null}', 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:52:11', '2025-11-22 08:52:11'),
(1018, 67, 'var', '{\"hint\":null,\"answer\":\"var\",\"extra_match\":null,\"extra_hint\":null}', 25, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 08:52:11', '2025-11-22 08:52:11'),
(1019, 68, 'DOCTYPE', '{\"hint\":\"Main root element\",\"answer\":\"DOCTYPE\",\"extra_match\":\"<!DOCTYPE>\",\"extra_hint\":null}', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:33:23', '2025-11-22 10:51:55'),
(1020, 68, 'html', '{\"hint\":\"Main root element\",\"answer\":\"html\",\"extra_match\":\"<html>\",\"extra_hint\":null}', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:33:23', '2025-11-22 10:51:55'),
(1021, 68, 'head', '{\"hint\":\"Document metadata\",\"answer\":\"head\",\"extra_match\":\"<head>\",\"extra_hint\":null}', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:33:23', '2025-11-22 10:51:55'),
(1022, 68, 'title', '{\"hint\":\"Document metadata\",\"answer\":\"title\",\"extra_match\":\"<title>\",\"extra_hint\":null}', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:33:23', '2025-11-22 10:51:55'),
(1023, 68, 'base', '{\"hint\":\"Document metadata\",\"answer\":\"base\",\"extra_match\":\"<base>\",\"extra_hint\":null}', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:38:31', '2025-11-22 10:51:55'),
(1024, 68, 'link', '{\"hint\":\"Document metadata\",\"answer\":\"link\",\"extra_match\":\"<link>\",\"extra_hint\":null}', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:38:31', '2025-11-22 10:51:55'),
(1025, 68, 'meta', '{\"hint\":\"Document metadata\",\"answer\":\"meta\",\"extra_match\":\"<meta>\",\"extra_hint\":null}', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:38:31', '2025-11-22 10:51:55'),
(1026, 68, 'style', '{\"hint\":\"Document metadata\",\"answer\":\"style\",\"extra_match\":\"<style>\",\"extra_hint\":null}', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:38:31', '2025-11-22 10:51:55'),
(1027, 68, 'address', '{\"hint\":\"Content sectioning\",\"answer\":\"address\",\"extra_match\":\"<address>\",\"extra_hint\":null}', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:38:31', '2025-11-22 10:51:55'),
(1028, 68, 'article', '{\"hint\":\"Content sectioning\",\"answer\":\"article\",\"extra_match\":\"<article>\",\"extra_hint\":null}', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:38:31', '2025-11-22 10:51:55'),
(1029, 68, 'aside', '{\"hint\":\"Content sectioning\",\"answer\":\"aside\",\"extra_match\":\"<aside>\",\"extra_hint\":null}', 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:38:31', '2025-11-22 10:51:55'),
(1030, 68, 'footer', '{\"hint\":\"Content sectioning\",\"answer\":\"footer\",\"extra_match\":\"<footer>\",\"extra_hint\":null}', 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:38:31', '2025-11-22 10:51:55'),
(1031, 68, 'header', '{\"hint\":\"Content sectioning\",\"answer\":\"header\",\"extra_match\":\"<header>\",\"extra_hint\":null}', 13, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:38:31', '2025-11-22 10:51:55'),
(1032, 68, 'h1', '{\"hint\":\"Content sectioning\",\"answer\":\"h1\",\"extra_match\":\"<h1>\",\"extra_hint\":null}', 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:38:31', '2025-11-22 10:51:55'),
(1033, 68, 'h2', '{\"hint\":\"Content sectioning\",\"answer\":\"h2\",\"extra_match\":\"<h2>\",\"extra_hint\":null}', 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:38:31', '2025-11-22 10:51:55'),
(1034, 68, 'h3', '{\"hint\":\"Content sectioning\",\"answer\":\"h3\",\"extra_match\":\"<h3>\",\"extra_hint\":null}', 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:38:31', '2025-11-22 10:51:55'),
(1035, 68, 'h4', '{\"hint\":\"Content sectioning\",\"answer\":\"h4\",\"extra_match\":\"<h4>\",\"extra_hint\":null}', 17, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:38:31', '2025-11-22 10:51:55'),
(1036, 68, 'h5', '{\"hint\":\"Content sectioning\",\"answer\":\"h5\",\"extra_match\":\"<h5>\",\"extra_hint\":null}', 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:38:31', '2025-11-22 10:51:55'),
(1037, 68, 'h6', '{\"hint\":\"Content sectioning\",\"answer\":\"h6\",\"extra_match\":\"<h6>\",\"extra_hint\":null}', 19, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:38:31', '2025-11-22 10:51:55'),
(1038, 68, 'hgroup', '{\"hint\":\"Content sectioning\",\"answer\":\"hgroup\",\"extra_match\":\"<hgroup>\",\"extra_hint\":null}', 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:38:31', '2025-11-22 10:51:55'),
(1039, 68, 'main', '{\"hint\":\"Content sectioning\",\"answer\":\"main\",\"extra_match\":\"<main>\",\"extra_hint\":null}', 21, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:38:31', '2025-11-22 10:51:55'),
(1040, 68, 'nav', '{\"hint\":\"Content sectioning\",\"answer\":\"nav\",\"extra_match\":\"<nav>\",\"extra_hint\":null}', 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:38:31', '2025-11-22 10:51:55'),
(1041, 68, 'section', '{\"hint\":\"Content sectioning\",\"answer\":\"section\",\"extra_match\":\"<section>\",\"extra_hint\":null}', 23, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:38:31', '2025-11-22 10:51:55'),
(1042, 68, 'search', '{\"hint\":\"Content sectioning\",\"answer\":\"search\",\"extra_match\":\"<search>\",\"extra_hint\":null}', 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:38:31', '2025-11-22 10:51:55'),
(1043, 68, 'blockquote', '{\"hint\":\"Text content\",\"answer\":\"blockquote\",\"extra_match\":\"<blockquote>\",\"extra_hint\":null}', 25, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:41:04', '2025-11-22 10:51:55');
INSERT INTO `questions` (`id`, `quiz_id`, `title`, `content`, `display_order`, `total_attempts`, `correct_attempts`, `total_attempts_level_one`, `correct_attempts_level_one`, `total_attempts_level_two`, `correct_attempts_level_two`, `total_attempts_level_three`, `correct_attempts_level_three`, `total_attempts_level_four`, `correct_attempts_level_four`, `created_at`, `updated_at`) VALUES
(1044, 68, 'dd', '{\"hint\":\"Text content\",\"answer\":\"dd\",\"extra_match\":\"<dd>\",\"extra_hint\":null}', 26, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:41:04', '2025-11-22 10:51:55'),
(1045, 68, 'div', '{\"hint\":\"Text content\",\"answer\":\"div\",\"extra_match\":\"<div>\",\"extra_hint\":null}', 27, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:41:04', '2025-11-22 10:51:55'),
(1046, 68, 'dl', '{\"hint\":\"Text content\",\"answer\":\"dl\",\"extra_match\":\"<dl>\",\"extra_hint\":null}', 28, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:41:04', '2025-11-22 10:51:55'),
(1047, 68, 'dt', '{\"hint\":\"Text content\",\"answer\":\"dt\",\"extra_match\":\"<dt>\",\"extra_hint\":null}', 29, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:41:04', '2025-11-22 10:51:55'),
(1048, 68, 'figcaption', '{\"hint\":\"Text content\",\"answer\":\"figcaption\",\"extra_match\":\"<figcaption>\",\"extra_hint\":null}', 30, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:41:04', '2025-11-22 10:51:55'),
(1049, 68, 'figure', '{\"hint\":\"Text content\",\"answer\":\"figure\",\"extra_match\":\"<figure>\",\"extra_hint\":null}', 31, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:41:04', '2025-11-22 10:51:55'),
(1050, 68, 'hr', '{\"hint\":\"Text content\",\"answer\":\"hr\",\"extra_match\":\"<hr>\",\"extra_hint\":null}', 32, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:41:04', '2025-11-22 10:51:55'),
(1051, 68, 'li', '{\"hint\":\"Text content\",\"answer\":\"li\",\"extra_match\":\"<li>\",\"extra_hint\":null}', 33, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:41:04', '2025-11-22 10:51:55'),
(1052, 68, 'menu', '{\"hint\":\"Text content\",\"answer\":\"menu\",\"extra_match\":\"<menu>\",\"extra_hint\":null}', 34, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:41:04', '2025-11-22 10:51:55'),
(1053, 68, 'ol', '{\"hint\":\"Text content\",\"answer\":\"ol\",\"extra_match\":\"<ol>\",\"extra_hint\":null}', 35, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:41:04', '2025-11-22 10:51:55'),
(1054, 68, 'p', '{\"hint\":\"Text content\",\"answer\":\"p\",\"extra_match\":\"<p>\",\"extra_hint\":null}', 36, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:41:04', '2025-11-22 10:51:55'),
(1055, 68, 'pre', '{\"hint\":\"Text content\",\"answer\":\"pre\",\"extra_match\":\"<pre>\",\"extra_hint\":null}', 37, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:41:04', '2025-11-22 10:51:55'),
(1056, 68, 'ul', '{\"hint\":\"Text content\",\"answer\":\"ul\",\"extra_match\":\"<ul>\",\"extra_hint\":null}', 38, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:41:04', '2025-11-22 10:51:55'),
(1057, 68, 'a', '{\"hint\":\"Inline text semantics\",\"answer\":\"a\",\"extra_match\":\"<a>\",\"extra_hint\":null}', 39, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:45:40', '2025-11-22 10:51:55'),
(1058, 68, 'abbr', '{\"hint\":\"Inline text semantics\",\"answer\":\"abbr\",\"extra_match\":\"<abbr>\",\"extra_hint\":null}', 40, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:45:40', '2025-11-22 10:51:55'),
(1059, 68, 'b', '{\"hint\":\"Inline text semantics\",\"answer\":\"b\",\"extra_match\":\"<b>\",\"extra_hint\":null}', 41, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:45:40', '2025-11-22 10:51:55'),
(1060, 68, 'bdi', '{\"hint\":\"Inline text semantics\",\"answer\":\"bdi\",\"extra_match\":\"<bdi>\",\"extra_hint\":null}', 42, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:45:40', '2025-11-22 10:51:55'),
(1061, 68, 'bdo', '{\"hint\":\"Inline text semantics\",\"answer\":\"bdo\",\"extra_match\":\"<bdo>\",\"extra_hint\":null}', 43, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:45:40', '2025-11-22 10:51:55'),
(1062, 68, 'br', '{\"hint\":\"Inline text semantics\",\"answer\":\"br\",\"extra_match\":\"<br>\",\"extra_hint\":null}', 44, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:45:40', '2025-11-22 10:51:55'),
(1063, 68, 'cite', '{\"hint\":\"Inline text semantics\",\"answer\":\"cite\",\"extra_match\":\"<cite>\",\"extra_hint\":null}', 45, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:45:40', '2025-11-22 10:51:55'),
(1064, 68, 'code', '{\"hint\":\"Inline text semantics\",\"answer\":\"code\",\"extra_match\":\"<code>\",\"extra_hint\":null}', 46, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:45:40', '2025-11-22 10:51:55'),
(1065, 68, 'data', '{\"hint\":\"Inline text semantics\",\"answer\":\"data\",\"extra_match\":\"<data>\",\"extra_hint\":null}', 47, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:45:40', '2025-11-22 10:51:55'),
(1066, 68, 'dfn', '{\"hint\":\"Inline text semantics\",\"answer\":\"dfn\",\"extra_match\":\"<dfn>\",\"extra_hint\":null}', 48, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:45:40', '2025-11-22 10:51:55'),
(1067, 68, 'em', '{\"hint\":\"Inline text semantics\",\"answer\":\"em\",\"extra_match\":\"<em>\",\"extra_hint\":null}', 49, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:45:40', '2025-11-22 10:51:55'),
(1068, 68, 'i', '{\"hint\":\"Inline text semantics\",\"answer\":\"i\",\"extra_match\":\"<i>\",\"extra_hint\":null}', 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:45:40', '2025-11-22 10:51:55'),
(1069, 68, 'kbd', '{\"hint\":\"Inline text semantics\",\"answer\":\"kbd\",\"extra_match\":\"<kbd>\",\"extra_hint\":null}', 51, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:45:40', '2025-11-22 10:51:55'),
(1070, 68, 'mark', '{\"hint\":\"Inline text semantics\",\"answer\":\"mark\",\"extra_match\":\"<mark>\",\"extra_hint\":null}', 52, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:45:40', '2025-11-22 10:51:55'),
(1071, 68, 'q', '{\"hint\":\"Inline text semantics\",\"answer\":\"q\",\"extra_match\":\"<q>\",\"extra_hint\":null}', 53, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:45:40', '2025-11-22 10:51:55'),
(1072, 68, 'rp', '{\"hint\":\"Inline text semantics\",\"answer\":\"rp\",\"extra_match\":\"<rp>\",\"extra_hint\":null}', 54, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:45:40', '2025-11-22 10:51:55'),
(1073, 68, 'rt', '{\"hint\":\"Inline text semantics\",\"answer\":\"rt\",\"extra_match\":\"<rt>\",\"extra_hint\":null}', 55, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:45:40', '2025-11-22 10:51:55'),
(1074, 68, 'ruby', '{\"hint\":\"Inline text semantics\",\"answer\":\"ruby\",\"extra_match\":\"<ruby>\",\"extra_hint\":null}', 56, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:45:40', '2025-11-22 10:51:55'),
(1075, 68, 's', '{\"hint\":\"Inline text semantics\",\"answer\":\"s\",\"extra_match\":\"<s>\",\"extra_hint\":null}', 57, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:45:40', '2025-11-22 10:51:55'),
(1076, 68, 'samp', '{\"hint\":\"Inline text semantics\",\"answer\":\"samp\",\"extra_match\":\"<samp>\",\"extra_hint\":null}', 58, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:45:40', '2025-11-22 10:51:55'),
(1077, 68, 'small', '{\"hint\":\"Inline text semantics\",\"answer\":\"small\",\"extra_match\":\"<small>\",\"extra_hint\":null}', 59, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:45:40', '2025-11-22 10:51:55'),
(1078, 68, 'span', '{\"hint\":\"Inline text semantics\",\"answer\":\"span\",\"extra_match\":\"<span>\",\"extra_hint\":null}', 60, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:45:40', '2025-11-22 10:51:55'),
(1079, 68, 'strong', '{\"hint\":\"Inline text semantics\",\"answer\":\"strong\",\"extra_match\":\"<strong>\",\"extra_hint\":null}', 61, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:45:40', '2025-11-22 10:51:55'),
(1080, 68, 'sub', '{\"hint\":\"Inline text semantics\",\"answer\":\"sub\",\"extra_match\":\"<sub>\",\"extra_hint\":null}', 62, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:45:40', '2025-11-22 10:51:55'),
(1081, 68, 'sup', '{\"hint\":\"Inline text semantics\",\"answer\":\"sup\",\"extra_match\":\"<sup>\",\"extra_hint\":null}', 63, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:45:40', '2025-11-22 10:51:55'),
(1082, 68, 'time', '{\"hint\":\"Inline text semantics\",\"answer\":\"time\",\"extra_match\":\"<time>\",\"extra_hint\":null}', 64, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:45:40', '2025-11-22 10:51:55'),
(1083, 68, 'u', '{\"hint\":\"Inline text semantics\",\"answer\":\"u\",\"extra_match\":\"<u>\",\"extra_hint\":null}', 65, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:45:40', '2025-11-22 10:51:55'),
(1084, 68, 'var', '{\"hint\":\"Inline text semantics\",\"answer\":\"var\",\"extra_match\":\"<var>\",\"extra_hint\":null}', 66, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:45:40', '2025-11-22 10:51:55'),
(1085, 68, 'wbr', '{\"hint\":\"Inline text semantics\",\"answer\":\"wbr\",\"extra_match\":\"<wbr>\",\"extra_hint\":null}', 67, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:45:40', '2025-11-22 10:51:55'),
(1086, 68, 'area', '{\"hint\":\"Image and multimedia\",\"answer\":\"area\",\"extra_match\":\"<area>\",\"extra_hint\":null}', 68, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:48:39', '2025-11-22 10:51:55'),
(1087, 68, 'audio', '{\"hint\":\"Image and multimedia\",\"answer\":\"audio\",\"extra_match\":\"<audio>\",\"extra_hint\":null}', 69, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:48:39', '2025-11-22 10:51:55'),
(1088, 68, 'img', '{\"hint\":\"Image and multimedia\",\"answer\":\"img\",\"extra_match\":\"<img>\",\"extra_hint\":null}', 70, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:48:39', '2025-11-22 10:51:55'),
(1089, 68, 'map', '{\"hint\":\"Image and multimedia\",\"answer\":\"map\",\"extra_match\":\"<map>\",\"extra_hint\":null}', 71, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:48:39', '2025-11-22 10:51:55'),
(1090, 68, 'track', '{\"hint\":\"Image and multimedia\",\"answer\":\"track\",\"extra_match\":\"<track>\",\"extra_hint\":null}', 72, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:48:39', '2025-11-22 10:51:55'),
(1091, 68, 'video', '{\"hint\":\"Image and multimedia\",\"answer\":\"video\",\"extra_match\":\"<video>\",\"extra_hint\":null}', 73, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:48:39', '2025-11-22 10:51:55'),
(1092, 68, 'picture', '{\"hint\":\"Image and multimedia\",\"answer\":\"picture\",\"extra_match\":\"<picture>\",\"extra_hint\":null}', 74, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:48:39', '2025-11-22 10:51:55'),
(1093, 68, 'source', '{\"hint\":\"Image and multimedia\",\"answer\":\"source\",\"extra_match\":\"<source>\",\"extra_hint\":null}', 75, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:48:39', '2025-11-22 10:51:55'),
(1094, 68, 'embed', '{\"hint\":\"Embedded content\",\"answer\":\"embed\",\"extra_match\":\"<embed>\",\"extra_hint\":null}', 76, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:48:39', '2025-11-22 10:48:39'),
(1095, 68, 'iframe', '{\"hint\":\"Embedded content\",\"answer\":\"iframe\",\"extra_match\":\"<iframe>\",\"extra_hint\":null}', 77, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:48:39', '2025-11-22 10:48:39'),
(1096, 68, 'object', '{\"hint\":\"Embedded content\",\"answer\":\"object\",\"extra_match\":\"<object>\",\"extra_hint\":null}', 78, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:48:39', '2025-11-22 10:48:39'),
(1097, 68, 'portal', '{\"hint\":\"Embedded content\",\"answer\":\"portal\",\"extra_match\":\"<portal>\",\"extra_hint\":null}', 79, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:48:39', '2025-11-22 10:48:39'),
(1098, 68, 'svg', '{\"hint\":\"Embedded content\",\"answer\":\"svg\",\"extra_match\":\"<svg>\",\"extra_hint\":null}', 80, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:48:39', '2025-11-22 10:48:39'),
(1099, 68, 'math', '{\"hint\":\"Embedded content\",\"answer\":\"math\",\"extra_match\":\"<math>\",\"extra_hint\":null}', 81, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:48:39', '2025-11-22 10:48:39'),
(1100, 68, 'canvas', '{\"hint\":\"Scripting\",\"answer\":\"canvas\",\"extra_match\":\"<canvas>\",\"extra_hint\":null}', 82, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:54:46', '2025-11-22 10:54:46'),
(1101, 68, 'noscript', '{\"hint\":\"Scripting\",\"answer\":\"noscript\",\"extra_match\":\"<noscript>\",\"extra_hint\":null}', 83, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:54:46', '2025-11-22 10:54:46'),
(1102, 68, 'script', '{\"hint\":\"Scripting\",\"answer\":\"script\",\"extra_match\":\"<script>\",\"extra_hint\":null}', 84, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:54:46', '2025-11-22 10:54:46'),
(1103, 68, 'del', '{\"hint\":\"Demarcating edits\",\"answer\":\"del\",\"extra_match\":\"<del>\",\"extra_hint\":null}', 85, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:54:46', '2025-11-22 10:54:46'),
(1104, 68, 'ins', '{\"hint\":\"Demarcating edits\",\"answer\":\"ins\",\"extra_match\":\"<ins>\",\"extra_hint\":null}', 86, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:54:46', '2025-11-22 10:54:46'),
(1105, 68, 'caption', '{\"hint\":\"Table content\",\"answer\":\"caption\",\"extra_match\":\"<caption>\",\"extra_hint\":null}', 87, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:54:46', '2025-11-22 10:54:46'),
(1106, 68, 'col', '{\"hint\":\"Table content\",\"answer\":\"col\",\"extra_match\":\"<col>\",\"extra_hint\":null}', 88, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:54:46', '2025-11-22 10:54:46'),
(1107, 68, 'colgroup', '{\"hint\":\"Table content\",\"answer\":\"colgroup\",\"extra_match\":\"<colgroup>\",\"extra_hint\":null}', 89, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:54:46', '2025-11-22 10:54:46'),
(1108, 68, 'table', '{\"hint\":\"Table content\",\"answer\":\"table\",\"extra_match\":\"<table>\",\"extra_hint\":null}', 90, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:54:46', '2025-11-22 10:54:46'),
(1109, 68, 'tbody', '{\"hint\":\"Table content\",\"answer\":\"tbody\",\"extra_match\":\"<tbody>\",\"extra_hint\":null}', 91, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:54:46', '2025-11-22 10:54:46'),
(1110, 68, 'td', '{\"hint\":\"Table content\",\"answer\":\"td\",\"extra_match\":\"<td>\",\"extra_hint\":null}', 92, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:54:46', '2025-11-22 10:54:46'),
(1111, 68, 'tfoot', '{\"hint\":\"Table content\",\"answer\":\"tfoot\",\"extra_match\":\"<tfoot>\",\"extra_hint\":null}', 93, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:54:46', '2025-11-22 10:54:46'),
(1112, 68, 'th', '{\"hint\":\"Table content\",\"answer\":\"th\",\"extra_match\":\"<th>\",\"extra_hint\":null}', 94, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:54:46', '2025-11-22 10:54:46'),
(1113, 68, 'thead', '{\"hint\":\"Table content\",\"answer\":\"thead\",\"extra_match\":\"<thead>\",\"extra_hint\":null}', 95, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:54:46', '2025-11-22 10:54:46'),
(1114, 68, 'tr', '{\"hint\":\"Table content\",\"answer\":\"tr\",\"extra_match\":\"<tr>\",\"extra_hint\":null}', 96, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:54:46', '2025-11-22 10:54:46'),
(1115, 68, 'button', '{\"hint\":\"Forms\",\"answer\":\"button\",\"extra_match\":\"<button>\",\"extra_hint\":null}', 97, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:58:30', '2025-11-22 10:58:30'),
(1116, 68, 'datalist', '{\"hint\":\"Forms\",\"answer\":\"datalist\",\"extra_match\":\"<datalist>\",\"extra_hint\":null}', 98, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:58:30', '2025-11-22 10:58:30'),
(1117, 68, 'fieldset', '{\"hint\":\"Forms\",\"answer\":\"fieldset\",\"extra_match\":\"<fieldset>\",\"extra_hint\":null}', 99, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:58:30', '2025-11-22 10:58:30'),
(1118, 68, 'form', '{\"hint\":\"Forms\",\"answer\":\"form\",\"extra_match\":\"<form>\",\"extra_hint\":null}', 100, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:58:30', '2025-11-22 10:58:30'),
(1119, 68, 'input', '{\"hint\":\"Forms\",\"answer\":\"input\",\"extra_match\":\"<input>\",\"extra_hint\":null}', 101, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:58:30', '2025-11-22 10:58:30'),
(1120, 68, 'label', '{\"hint\":\"Forms\",\"answer\":\"label\",\"extra_match\":\"<label>\",\"extra_hint\":null}', 102, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:58:30', '2025-11-22 10:58:30'),
(1121, 68, 'legend', '{\"hint\":\"Forms\",\"answer\":\"legend\",\"extra_match\":\"<legend>\",\"extra_hint\":null}', 103, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:58:30', '2025-11-22 10:58:30'),
(1122, 68, 'meter', '{\"hint\":\"Forms\",\"answer\":\"meter\",\"extra_match\":\"<meter>\",\"extra_hint\":null}', 104, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:58:30', '2025-11-22 10:58:30'),
(1123, 68, 'optgroup', '{\"hint\":\"Forms\",\"answer\":\"optgroup\",\"extra_match\":\"<optgroup>\",\"extra_hint\":null}', 105, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:58:30', '2025-11-22 10:58:30'),
(1124, 68, 'option', '{\"hint\":\"Forms\",\"answer\":\"option\",\"extra_match\":\"<option>\",\"extra_hint\":null}', 106, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:58:30', '2025-11-22 10:58:30'),
(1125, 68, 'output', '{\"hint\":\"Forms\",\"answer\":\"output\",\"extra_match\":\"<output>\",\"extra_hint\":null}', 107, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:58:30', '2025-11-22 10:58:30'),
(1126, 68, 'progress', '{\"hint\":\"Forms\",\"answer\":\"progress\",\"extra_match\":\"<progress>\",\"extra_hint\":null}', 108, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:58:30', '2025-11-22 10:58:30'),
(1127, 68, 'select', '{\"hint\":\"Forms\",\"answer\":\"select\",\"extra_match\":\"<select>\",\"extra_hint\":null}', 109, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:58:30', '2025-11-22 10:58:30'),
(1128, 68, 'textarea', '{\"hint\":\"Forms\",\"answer\":\"textarea\",\"extra_match\":\"<textarea>\",\"extra_hint\":null}', 110, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:58:30', '2025-11-22 10:58:30'),
(1129, 68, 'details', '{\"hint\":\"Interactive elements\",\"answer\":\"details\",\"extra_match\":\"<details>\",\"extra_hint\":null}', 111, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:58:30', '2025-11-22 10:58:30'),
(1130, 68, 'dialog', '{\"hint\":\"Interactive elements\",\"answer\":\"dialog\",\"extra_match\":\"<dialog>\",\"extra_hint\":null}', 112, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:58:30', '2025-11-22 10:58:30'),
(1131, 68, 'summary', '{\"hint\":\"Interactive elements\",\"answer\":\"summary\",\"extra_match\":\"<summary>\",\"extra_hint\":null}', 113, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:58:30', '2025-11-22 10:58:30'),
(1132, 68, 'slot', '{\"hint\":\"Web components\",\"answer\":\"slot\",\"extra_match\":\"<slot>\",\"extra_hint\":null}', 114, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:58:30', '2025-11-22 10:58:30'),
(1133, 68, 'template', '{\"hint\":\"Web components\",\"answer\":\"template\",\"extra_match\":\"<template>\",\"extra_hint\":null}', 115, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 10:58:30', '2025-11-22 10:58:30'),
(1134, 69, 'A', '{\"hint\":null,\"answer\":\"A\",\"extra_match\":null,\"extra_hint\":null}', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:05:26', '2025-11-22 11:05:26'),
(1135, 69, 'B', '{\"hint\":null,\"answer\":\"B\",\"extra_match\":null,\"extra_hint\":null}', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:05:26', '2025-11-22 11:05:26'),
(1136, 69, 'C', '{\"hint\":null,\"answer\":\"C\",\"extra_match\":null,\"extra_hint\":null}', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:05:26', '2025-11-22 11:05:26'),
(1137, 69, 'D', '{\"hint\":null,\"answer\":\"D\",\"extra_match\":null,\"extra_hint\":null}', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:05:26', '2025-11-22 11:05:26'),
(1138, 69, 'E', '{\"hint\":null,\"answer\":\"E\",\"extra_match\":null,\"extra_hint\":null}', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:05:26', '2025-11-22 11:05:26'),
(1139, 69, 'F', '{\"hint\":null,\"answer\":\"F\",\"extra_match\":null,\"extra_hint\":null}', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:05:26', '2025-11-22 11:05:26'),
(1140, 69, 'G', '{\"hint\":null,\"answer\":\"G\",\"extra_match\":null,\"extra_hint\":null}', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:05:26', '2025-11-22 11:05:26'),
(1141, 69, 'H', '{\"hint\":null,\"answer\":\"H\",\"extra_match\":null,\"extra_hint\":null}', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:05:26', '2025-11-22 11:05:26'),
(1142, 69, 'I', '{\"hint\":null,\"answer\":\"I\",\"extra_match\":null,\"extra_hint\":null}', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:05:26', '2025-11-22 11:05:26'),
(1143, 69, 'J', '{\"hint\":null,\"answer\":\"J\",\"extra_match\":null,\"extra_hint\":null}', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:05:26', '2025-11-22 11:05:26'),
(1144, 69, 'K', '{\"hint\":null,\"answer\":\"K\",\"extra_match\":null,\"extra_hint\":null}', 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:05:26', '2025-11-22 11:05:26'),
(1145, 69, 'L', '{\"hint\":null,\"answer\":\"L\",\"extra_match\":null,\"extra_hint\":null}', 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:05:26', '2025-11-22 11:05:26'),
(1146, 69, 'M', '{\"hint\":null,\"answer\":\"M\",\"extra_match\":null,\"extra_hint\":null}', 13, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:05:26', '2025-11-22 11:05:26'),
(1147, 69, 'N', '{\"hint\":null,\"answer\":\"N\",\"extra_match\":null,\"extra_hint\":null}', 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:05:26', '2025-11-22 11:05:26'),
(1148, 69, 'O', '{\"hint\":null,\"answer\":\"O\",\"extra_match\":null,\"extra_hint\":null}', 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:05:26', '2025-11-22 11:05:26'),
(1149, 69, 'P', '{\"hint\":null,\"answer\":\"P\",\"extra_match\":null,\"extra_hint\":null}', 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:05:26', '2025-11-22 11:05:26'),
(1150, 69, 'Q', '{\"hint\":null,\"answer\":\"Q\",\"extra_match\":null,\"extra_hint\":null}', 17, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:05:26', '2025-11-22 11:05:26'),
(1151, 69, 'R', '{\"hint\":null,\"answer\":\"R\",\"extra_match\":null,\"extra_hint\":null}', 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:05:26', '2025-11-22 11:05:26'),
(1152, 69, 'S', '{\"hint\":null,\"answer\":\"S\",\"extra_match\":null,\"extra_hint\":null}', 19, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:05:26', '2025-11-22 11:05:26'),
(1153, 69, 'T', '{\"hint\":null,\"answer\":\"T\",\"extra_match\":null,\"extra_hint\":null}', 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:05:26', '2025-11-22 11:05:26'),
(1154, 69, 'U', '{\"hint\":null,\"answer\":\"U\",\"extra_match\":null,\"extra_hint\":null}', 21, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:05:26', '2025-11-22 11:05:26'),
(1155, 69, 'V', '{\"hint\":null,\"answer\":\"V\",\"extra_match\":null,\"extra_hint\":null}', 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:05:26', '2025-11-22 11:05:26'),
(1156, 69, 'W', '{\"hint\":null,\"answer\":\"W\",\"extra_match\":null,\"extra_hint\":null}', 23, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:05:26', '2025-11-22 11:05:26'),
(1157, 69, 'X', '{\"hint\":null,\"answer\":\"X\",\"extra_match\":null,\"extra_hint\":null}', 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:05:26', '2025-11-22 11:05:26'),
(1158, 69, 'Y', '{\"hint\":null,\"answer\":\"Y\",\"extra_match\":null,\"extra_hint\":null}', 25, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:05:26', '2025-11-22 11:05:26'),
(1159, 69, 'Z', '{\"hint\":null,\"answer\":\"Z\",\"extra_match\":null,\"extra_hint\":null}', 26, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:05:26', '2025-11-22 11:05:26'),
(1160, 70, 'Z', '{\"hint\":null,\"answer\":\"Z\",\"extra_match\":null,\"extra_hint\":null}', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:09:06', '2025-11-22 11:09:06'),
(1161, 70, 'Y', '{\"hint\":null,\"answer\":\"Y\",\"extra_match\":null,\"extra_hint\":null}', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:09:06', '2025-11-22 11:09:06'),
(1162, 70, 'X', '{\"hint\":null,\"answer\":\"X\",\"extra_match\":null,\"extra_hint\":null}', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:09:06', '2025-11-22 11:09:06'),
(1163, 70, 'W', '{\"hint\":null,\"answer\":\"W\",\"extra_match\":null,\"extra_hint\":null}', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:09:06', '2025-11-22 11:09:06'),
(1164, 70, 'V', '{\"hint\":null,\"answer\":\"V\",\"extra_match\":null,\"extra_hint\":null}', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:09:06', '2025-11-22 11:09:06'),
(1165, 70, 'U', '{\"hint\":null,\"answer\":\"U\",\"extra_match\":null,\"extra_hint\":null}', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:09:06', '2025-11-22 11:09:06'),
(1166, 70, 'T', '{\"hint\":null,\"answer\":\"T\",\"extra_match\":null,\"extra_hint\":null}', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:09:06', '2025-11-22 11:09:06'),
(1167, 70, 'S', '{\"hint\":null,\"answer\":\"S\",\"extra_match\":null,\"extra_hint\":null}', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:09:06', '2025-11-22 11:09:06'),
(1168, 70, 'R', '{\"hint\":null,\"answer\":\"R\",\"extra_match\":null,\"extra_hint\":null}', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:09:06', '2025-11-22 11:09:06'),
(1169, 70, 'Q', '{\"hint\":null,\"answer\":\"Q\",\"extra_match\":null,\"extra_hint\":null}', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:09:06', '2025-11-22 11:09:06'),
(1170, 70, 'P', '{\"hint\":null,\"answer\":\"P\",\"extra_match\":null,\"extra_hint\":null}', 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:09:06', '2025-11-22 11:09:06'),
(1171, 70, 'O', '{\"hint\":null,\"answer\":\"O\",\"extra_match\":null,\"extra_hint\":null}', 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:09:06', '2025-11-22 11:09:06'),
(1172, 70, 'N', '{\"hint\":null,\"answer\":\"N\",\"extra_match\":null,\"extra_hint\":null}', 13, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:09:06', '2025-11-22 11:09:06'),
(1173, 70, 'M', '{\"hint\":null,\"answer\":\"M\",\"extra_match\":null,\"extra_hint\":null}', 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:09:06', '2025-11-22 11:09:06'),
(1174, 70, 'L', '{\"hint\":null,\"answer\":\"L\",\"extra_match\":null,\"extra_hint\":null}', 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:09:06', '2025-11-22 11:09:06'),
(1175, 70, 'K', '{\"hint\":null,\"answer\":\"K\",\"extra_match\":null,\"extra_hint\":null}', 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:09:06', '2025-11-22 11:09:06'),
(1176, 70, 'J', '{\"hint\":null,\"answer\":\"J\",\"extra_match\":null,\"extra_hint\":null}', 17, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:09:06', '2025-11-22 11:09:06'),
(1177, 70, 'I', '{\"hint\":null,\"answer\":\"I\",\"extra_match\":null,\"extra_hint\":null}', 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:09:06', '2025-11-22 11:09:06'),
(1178, 70, 'H', '{\"hint\":null,\"answer\":\"H\",\"extra_match\":null,\"extra_hint\":null}', 19, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:09:06', '2025-11-22 11:09:06'),
(1179, 70, 'G', '{\"hint\":null,\"answer\":\"G\",\"extra_match\":null,\"extra_hint\":null}', 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:09:06', '2025-11-22 11:09:06'),
(1180, 70, 'F', '{\"hint\":null,\"answer\":\"F\",\"extra_match\":null,\"extra_hint\":null}', 21, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:09:06', '2025-11-22 11:09:06'),
(1181, 70, 'E', '{\"hint\":null,\"answer\":\"E\",\"extra_match\":null,\"extra_hint\":null}', 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:09:06', '2025-11-22 11:09:06'),
(1182, 70, 'D', '{\"hint\":null,\"answer\":\"D\",\"extra_match\":null,\"extra_hint\":null}', 23, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:09:06', '2025-11-22 11:09:06'),
(1183, 70, 'C', '{\"hint\":null,\"answer\":\"C\",\"extra_match\":null,\"extra_hint\":null}', 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:09:06', '2025-11-22 11:09:06'),
(1184, 70, 'B', '{\"hint\":null,\"answer\":\"B\",\"extra_match\":null,\"extra_hint\":null}', 25, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:09:06', '2025-11-22 11:09:06'),
(1185, 70, 'A', '{\"hint\":null,\"answer\":\"A\",\"extra_match\":null,\"extra_hint\":null}', 26, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:09:06', '2025-11-22 11:09:06'),
(1186, 71, 'Real Madrid', '{\"hint\":\"1955\\u201356\",\"answer\":\"Real Madrid\",\"extra_match\":null,\"extra_hint\":\"Spain\"}', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:17:26', '2025-11-22 11:17:26'),
(1187, 71, 'Real Madrid', '{\"hint\":\"1956\\u201357\",\"answer\":\"Real Madrid\",\"extra_match\":null,\"extra_hint\":\"Spain\"}', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:17:26', '2025-11-22 11:17:26'),
(1188, 71, 'Real Madrid', '{\"hint\":\"1957\\u201358\",\"answer\":\"Real Madrid\",\"extra_match\":null,\"extra_hint\":\"Spain\"}', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:17:26', '2025-11-22 11:17:26'),
(1189, 71, 'Real Madrid', '{\"hint\":\"1958\\u201359\",\"answer\":\"Real Madrid\",\"extra_match\":null,\"extra_hint\":\"Spain\"}', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:17:26', '2025-11-22 11:17:26'),
(1190, 71, 'Real Madrid', '{\"hint\":\"1959\\u201360\",\"answer\":\"Real Madrid\",\"extra_match\":null,\"extra_hint\":\"Spain\"}', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:17:26', '2025-11-22 11:17:26'),
(1191, 71, 'Benfica', '{\"hint\":\"1960\\u201361\",\"answer\":\"Benfica\",\"extra_match\":null,\"extra_hint\":\"Portugal\"}', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:30:41', '2025-11-22 11:30:41'),
(1192, 71, 'Benfica', '{\"hint\":\"1961\\u201362\",\"answer\":\"Benfica\",\"extra_match\":null,\"extra_hint\":\"Portugal\"}', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:30:41', '2025-11-22 11:30:41'),
(1193, 71, 'AC Milan', '{\"hint\":\"1962\\u201363\",\"answer\":\"AC Milan\",\"extra_match\":\"Milan\",\"extra_hint\":\"Italy\"}', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:30:41', '2025-11-22 11:30:41'),
(1194, 71, 'Inter Milan', '{\"hint\":\"1963\\u201364\",\"answer\":\"Inter Milan\",\"extra_match\":\"Inter\",\"extra_hint\":\"Italy\"}', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:30:41', '2025-11-22 11:30:41'),
(1195, 71, 'Inter Milan', '{\"hint\":\"1964\\u201365\",\"answer\":\"Inter Milan\",\"extra_match\":\"Inter\",\"extra_hint\":\"Italy\"}', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:30:41', '2025-11-22 11:30:41'),
(1196, 71, 'Real Madrid', '{\"hint\":\"1965\\u201366\",\"answer\":\"Real Madrid\",\"extra_match\":null,\"extra_hint\":\"Spain\"}', 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:30:41', '2025-11-22 11:30:41'),
(1197, 71, 'Celtic', '{\"hint\":\"1966\\u201367\",\"answer\":\"Celtic\",\"extra_match\":null,\"extra_hint\":\"Scotland\"}', 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:30:41', '2025-11-22 11:30:41'),
(1198, 71, 'Manchester United', '{\"hint\":\"1967\\u201368\",\"answer\":\"Manchester United\",\"extra_match\":\"Man United\",\"extra_hint\":\"England\"}', 13, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:30:41', '2025-11-22 11:30:41'),
(1199, 71, 'AC Milan', '{\"hint\":\"1968\\u201369\",\"answer\":\"AC Milan\",\"extra_match\":\"Milan\",\"extra_hint\":\"Italy\"}', 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:30:41', '2025-11-22 11:30:41'),
(1200, 71, 'Feyenoord', '{\"hint\":\"1969\\u201370\",\"answer\":\"Feyenoord\",\"extra_match\":null,\"extra_hint\":\"Netherlands\"}', 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:30:41', '2025-11-22 11:30:41'),
(1201, 71, 'Ajax Amsterdam', '{\"hint\":\"1970\\u201371\",\"answer\":\"Ajax Amsterdam\",\"extra_match\":\"Ajax\",\"extra_hint\":\"Netherlands\"}', 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:30:41', '2025-11-22 11:30:41'),
(1202, 71, 'Ajax Amsterdam', '{\"hint\":\"1971\\u201372\",\"answer\":\"Ajax Amsterdam\",\"extra_match\":\"Ajax\",\"extra_hint\":\"Netherlands\"}', 17, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:30:41', '2025-11-22 11:30:41'),
(1203, 71, 'Ajax Amsterdam', '{\"hint\":\"1972\\u201373\",\"answer\":\"Ajax Amsterdam\",\"extra_match\":\"Ajax\",\"extra_hint\":\"Netherlands\"}', 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:30:41', '2025-11-22 11:30:41'),
(1204, 71, 'Bayern Munich', '{\"hint\":\"1973\\u201374\",\"answer\":\"Bayern Munich\",\"extra_match\":\"Bayern\",\"extra_hint\":\"Germany\"}', 19, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:30:41', '2025-11-22 11:30:41'),
(1205, 71, 'Bayern Munich', '{\"hint\":\"1974\\u201375\",\"answer\":\"Bayern Munich\",\"extra_match\":\"Bayern\",\"extra_hint\":\"Germany\"}', 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:30:41', '2025-11-22 11:30:41'),
(1206, 71, 'Bayern Munich', '{\"hint\":\"1975\\u201376\",\"answer\":\"Bayern Munich\",\"extra_match\":\"Bayern\",\"extra_hint\":\"Germany\"}', 21, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:30:41', '2025-11-22 11:30:41'),
(1207, 71, 'Liverpool', '{\"hint\":\"1976\\u201377\",\"answer\":\"Liverpool\",\"extra_match\":null,\"extra_hint\":\"England\"}', 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:30:41', '2025-11-22 11:30:41'),
(1208, 71, 'Liverpool', '{\"hint\":\"1977\\u201378\",\"answer\":\"Liverpool\",\"extra_match\":null,\"extra_hint\":\"England\"}', 23, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:30:41', '2025-11-22 11:30:41'),
(1209, 71, 'Nottingham Forest', '{\"hint\":\"1978\\u201379\",\"answer\":\"Nottingham Forest\",\"extra_match\":null,\"extra_hint\":\"England\"}', 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:30:41', '2025-11-22 11:30:41'),
(1210, 71, 'Nottingham Forest', '{\"hint\":\"1979\\u201380\",\"answer\":\"Nottingham Forest\",\"extra_match\":null,\"extra_hint\":\"England\"}', 25, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:30:41', '2025-11-22 11:30:41'),
(1211, 71, 'Liverpool', '{\"hint\":\"1980\\u201381\",\"answer\":\"Liverpool\",\"extra_match\":null,\"extra_hint\":\"England\"}', 26, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:30:41', '2025-11-22 11:30:41'),
(1212, 71, 'Aston Villa', '{\"hint\":\"1981\\u201382\",\"answer\":\"Aston Villa\",\"extra_match\":null,\"extra_hint\":\"England\"}', 27, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:30:41', '2025-11-22 11:30:41'),
(1213, 71, 'Hamburger SV', '{\"hint\":\"1982\\u201383\",\"answer\":\"Hamburger SV\",\"extra_match\":\"Hamburg\",\"extra_hint\":\"West Germany\"}', 28, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:30:41', '2025-11-22 11:30:41'),
(1214, 71, 'Liverpool', '{\"hint\":\"1983\\u201384\",\"answer\":\"Liverpool\",\"extra_match\":null,\"extra_hint\":\"England\"}', 29, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:30:41', '2025-11-22 11:30:41'),
(1215, 71, 'Juventus', '{\"hint\":\"1984\\u201385\",\"answer\":\"Juventus\",\"extra_match\":null,\"extra_hint\":\"Italy\"}', 30, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:30:41', '2025-11-22 11:30:41'),
(1216, 71, 'Steaua Bucuresti', '{\"hint\":\"1985\\u201386\",\"answer\":\"Steaua Bucuresti\",\"extra_match\":\"FCSB\",\"extra_hint\":\"Romania\"}', 31, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:30:41', '2025-11-22 11:30:41'),
(1217, 71, 'Porto', '{\"hint\":\"1986\\u201387\",\"answer\":\"Porto\",\"extra_match\":null,\"extra_hint\":\"Portugal\"}', 32, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:30:41', '2025-11-22 11:30:41'),
(1218, 71, 'PSV Eindhoven', '{\"hint\":\"1987\\u201388\",\"answer\":\"PSV Eindhoven\",\"extra_match\":\"PSV\",\"extra_hint\":\"Netherlands\"}', 33, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:30:41', '2025-11-22 11:30:41'),
(1219, 71, 'AC Milan', '{\"hint\":\"1988\\u201389\",\"answer\":\"AC Milan\",\"extra_match\":\"Milan\",\"extra_hint\":\"Italy\"}', 34, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:30:41', '2025-11-22 11:30:41'),
(1220, 71, 'AC Milan', '{\"hint\":\"1989\\u201390\",\"answer\":\"AC Milan\",\"extra_match\":\"Milan\",\"extra_hint\":\"Italy\"}', 35, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:30:41', '2025-11-22 11:30:41'),
(1221, 71, 'Red Star Belgrade', '{\"hint\":\"1990\\u201391\",\"answer\":\"Red Star Belgrade\",\"extra_match\":null,\"extra_hint\":\"Yugoslavia\"}', 36, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:30:41', '2025-11-22 11:30:41'),
(1222, 71, 'Barcelona', '{\"hint\":\"1991\\u201392\",\"answer\":\"Barcelona\",\"extra_match\":null,\"extra_hint\":\"Spain\"}', 37, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:30:41', '2025-11-22 11:30:41'),
(1223, 71, 'Marseille', '{\"hint\":\"1992\\u201393\",\"answer\":\"Marseille\",\"extra_match\":null,\"extra_hint\":\"France\"}', 38, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:30:41', '2025-11-22 11:30:41'),
(1224, 71, 'AC Milan', '{\"hint\":\"1993\\u201394\",\"answer\":\"AC Milan\",\"extra_match\":\"Milan\",\"extra_hint\":\"Italy\"}', 39, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:30:41', '2025-11-22 11:30:41'),
(1225, 71, 'Ajax Amsterdam', '{\"hint\":\"1994\\u201395\",\"answer\":\"Ajax Amsterdam\",\"extra_match\":\"Ajax\",\"extra_hint\":\"Netherlands\"}', 40, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:30:41', '2025-11-22 11:30:41'),
(1226, 71, 'Juventus', '{\"hint\":\"1995\\u201396\",\"answer\":\"Juventus\",\"extra_match\":null,\"extra_hint\":\"Italy\"}', 41, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:30:41', '2025-11-22 11:30:41'),
(1227, 71, 'Borussia Dortmund', '{\"hint\":\"1996\\u201397\",\"answer\":\"Borussia Dortmund\",\"extra_match\":\"Dortmund\",\"extra_hint\":\"Germany\"}', 42, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:30:41', '2025-11-22 11:30:41'),
(1228, 71, 'Real Madrid', '{\"hint\":\"1997\\u201398\",\"answer\":\"Real Madrid\",\"extra_match\":null,\"extra_hint\":\"Spain\"}', 43, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:39:04', '2025-11-22 11:39:04'),
(1229, 71, 'Manchester United', '{\"hint\":\"1998\\u201399\",\"answer\":\"Manchester United\",\"extra_match\":\"Man United\",\"extra_hint\":\"England\"}', 44, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:39:04', '2025-11-22 11:39:04'),
(1230, 71, 'Real Madrid', '{\"hint\":\"1999\\u201300\",\"answer\":\"Real Madrid\",\"extra_match\":null,\"extra_hint\":\"Spain\"}', 45, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:39:04', '2025-11-22 11:39:04'),
(1231, 71, 'Bayern Munich', '{\"hint\":\"2000\\u201301\",\"answer\":\"Bayern Munich\",\"extra_match\":\"Bayern\",\"extra_hint\":\"Germany\"}', 46, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:39:04', '2025-11-22 11:39:04'),
(1232, 71, 'Real Madrid', '{\"hint\":\"2001\\u201302\",\"answer\":\"Real Madrid\",\"extra_match\":null,\"extra_hint\":\"Spain\"}', 47, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:39:04', '2025-11-22 11:39:04'),
(1233, 71, 'AC Milan', '{\"hint\":\"2002\\u201303\",\"answer\":\"AC Milan\",\"extra_match\":\"Milan\",\"extra_hint\":\"Italy\"}', 48, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:39:04', '2025-11-22 11:39:04'),
(1234, 71, 'Porto', '{\"hint\":\"2003\\u201304\",\"answer\":\"Porto\",\"extra_match\":null,\"extra_hint\":\"Portugal\"}', 49, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:39:04', '2025-11-22 11:39:04'),
(1235, 71, 'Liverpool', '{\"hint\":\"2004\\u201305\",\"answer\":\"Liverpool\",\"extra_match\":null,\"extra_hint\":\"England\"}', 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:39:04', '2025-11-22 11:39:04'),
(1236, 71, 'Barcelona', '{\"hint\":\"2005\\u201306\",\"answer\":\"Barcelona\",\"extra_match\":null,\"extra_hint\":\"Spain\"}', 51, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:39:04', '2025-11-22 11:39:04'),
(1237, 71, 'AC Milan', '{\"hint\":\"2006\\u201307\",\"answer\":\"AC Milan\",\"extra_match\":\"Milan\",\"extra_hint\":\"Italy\"}', 52, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:39:04', '2025-11-22 11:39:04'),
(1238, 71, 'Manchester United', '{\"hint\":\"2007\\u201308\",\"answer\":\"Manchester United\",\"extra_match\":\"Man United\",\"extra_hint\":\"England\"}', 53, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:39:04', '2025-11-22 11:39:04'),
(1239, 71, 'Barcelona', '{\"hint\":\"2008\\u201309\",\"answer\":\"Barcelona\",\"extra_match\":null,\"extra_hint\":\"Spain\"}', 54, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:39:04', '2025-11-22 11:39:04'),
(1240, 71, 'Inter Milan', '{\"hint\":\"2009\\u201310\",\"answer\":\"Inter Milan\",\"extra_match\":\"Inter\",\"extra_hint\":\"Italy\"}', 55, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:39:04', '2025-11-22 11:39:04'),
(1241, 71, 'Barcelona', '{\"hint\":\"2010\\u201311\",\"answer\":\"Barcelona\",\"extra_match\":null,\"extra_hint\":\"Spain\"}', 56, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:39:04', '2025-11-22 11:39:04'),
(1242, 71, 'Chelsea', '{\"hint\":\"2011\\u201312\",\"answer\":\"Chelsea\",\"extra_match\":null,\"extra_hint\":\"England\"}', 57, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:39:04', '2025-11-22 11:39:04'),
(1243, 71, 'Bayern Munich', '{\"hint\":\"2012\\u201313\",\"answer\":\"Bayern Munich\",\"extra_match\":\"Bayern\",\"extra_hint\":\"Germany\"}', 58, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:39:04', '2025-11-22 11:39:04'),
(1244, 71, 'Real Madrid', '{\"hint\":\"2013\\u201314\",\"answer\":\"Real Madrid\",\"extra_match\":null,\"extra_hint\":\"Spain\"}', 59, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:39:04', '2025-11-22 11:39:04'),
(1245, 71, 'Barcelona', '{\"hint\":\"2014\\u201315\",\"answer\":\"Barcelona\",\"extra_match\":null,\"extra_hint\":\"Spain\"}', 60, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:39:04', '2025-11-22 11:39:04'),
(1246, 71, 'Real Madrid', '{\"hint\":\"2015\\u201316\",\"answer\":\"Real Madrid\",\"extra_match\":null,\"extra_hint\":\"Spain\"}', 61, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:39:04', '2025-11-22 11:39:04'),
(1247, 71, 'Real Madrid', '{\"hint\":\"2016\\u201317\",\"answer\":\"Real Madrid\",\"extra_match\":null,\"extra_hint\":\"Spain\"}', 62, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:39:04', '2025-11-22 11:39:04'),
(1248, 71, 'Real Madrid', '{\"hint\":\"2017\\u201318\",\"answer\":\"Real Madrid\",\"extra_match\":null,\"extra_hint\":\"Spain\"}', 63, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:39:04', '2025-11-22 11:39:04'),
(1249, 71, 'Liverpool', '{\"hint\":\"2018\\u201319\",\"answer\":\"Liverpool\",\"extra_match\":null,\"extra_hint\":\"England\"}', 64, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:39:04', '2025-11-22 11:39:04'),
(1250, 71, 'Bayern Munich', '{\"hint\":\"2019\\u201320\",\"answer\":\"Bayern Munich\",\"extra_match\":\"Bayern\",\"extra_hint\":\"Germany\"}', 65, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:39:04', '2025-11-22 11:39:04'),
(1251, 71, 'Chelsea', '{\"hint\":\"2020\\u201321\",\"answer\":\"Chelsea\",\"extra_match\":null,\"extra_hint\":\"England\"}', 66, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:39:04', '2025-11-22 11:39:04'),
(1252, 71, 'Real Madrid', '{\"hint\":\"2021\\u201322\",\"answer\":\"Real Madrid\",\"extra_match\":null,\"extra_hint\":\"Spain\"}', 67, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:39:04', '2025-11-22 11:39:04'),
(1253, 71, 'Manchester City', '{\"hint\":\"2022\\u201323\",\"answer\":\"Manchester City\",\"extra_match\":\"Man City\",\"extra_hint\":\"England\"}', 68, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:39:04', '2025-11-22 11:39:04'),
(1254, 71, 'Real Madrid', '{\"hint\":\"2023\\u201324\",\"answer\":\"Real Madrid\",\"extra_match\":null,\"extra_hint\":\"Spain\"}', 69, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:39:04', '2025-11-22 11:39:04'),
(1255, 71, 'Paris Saint-Germain', '{\"hint\":\"2024\\u201325\",\"answer\":\"Paris Saint-Germain\",\"extra_match\":\"PSG\",\"extra_hint\":\"France\"}', 70, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:39:04', '2025-11-22 11:39:04'),
(1256, 72, 'Reims', '{\"hint\":\"1955\\u201356\",\"answer\":\"Reims\",\"extra_match\":null,\"extra_hint\":\"France\"}', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:56:22', '2025-11-22 11:56:22'),
(1257, 72, 'Fiorentina', '{\"hint\":\"1956\\u201357\",\"answer\":\"Fiorentina\",\"extra_match\":null,\"extra_hint\":\"Italy\"}', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:56:22', '2025-11-22 11:56:22'),
(1258, 72, 'AC  Milan', '{\"hint\":\"1957\\u201358\",\"answer\":\"AC  Milan\",\"extra_match\":\"Milan\",\"extra_hint\":\"Italy\"}', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:56:22', '2025-11-22 11:56:22'),
(1259, 72, 'Reims', '{\"hint\":\"1958\\u201359\",\"answer\":\"Reims\",\"extra_match\":null,\"extra_hint\":\"France\"}', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:56:22', '2025-11-22 11:56:22'),
(1260, 72, 'Eintracht Frankfurt', '{\"hint\":\"1959\\u201360\",\"answer\":\"Eintracht Frankfurt\",\"extra_match\":null,\"extra_hint\":\"West Germany\"}', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 11:56:22', '2025-11-22 11:56:22'),
(1261, 72, 'Barcelona', '{\"hint\":\"1960\\u201361\",\"answer\":\"Barcelona\",\"extra_match\":null,\"extra_hint\":\"Spain\"}', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 12:18:05', '2025-11-22 12:18:05'),
(1262, 72, 'Real Madrid', '{\"hint\":\"1961\\u201362\",\"answer\":\"Real Madrid\",\"extra_match\":null,\"extra_hint\":\"Spain\"}', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 12:18:05', '2025-11-22 12:18:05'),
(1263, 72, 'Benfica', '{\"hint\":\"1962\\u201363\",\"answer\":\"Benfica\",\"extra_match\":null,\"extra_hint\":\"Portugal\"}', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 12:18:05', '2025-11-22 12:18:05'),
(1264, 72, 'Real Madrid', '{\"hint\":\"1963\\u201364\",\"answer\":\"Real Madrid\",\"extra_match\":null,\"extra_hint\":\"Spain\"}', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 12:18:05', '2025-11-22 12:18:05'),
(1265, 72, 'Benfica', '{\"hint\":\"1964\\u201365\",\"answer\":\"Benfica\",\"extra_match\":null,\"extra_hint\":\"Portugal\"}', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 12:18:05', '2025-11-22 12:18:05'),
(1266, 72, 'Partizan', '{\"hint\":\"1965\\u201366\",\"answer\":\"Partizan\",\"extra_match\":null,\"extra_hint\":\"Yugoslavia\"}', 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 12:18:05', '2025-11-22 12:18:05'),
(1267, 72, 'Inter Milan', '{\"hint\":\"1966\\u201367\",\"answer\":\"Inter Milan\",\"extra_match\":\"Inter\",\"extra_hint\":\"Italy\"}', 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 12:18:05', '2025-11-22 12:18:05'),
(1268, 72, 'Benfica', '{\"hint\":\"1967\\u201368\",\"answer\":\"Benfica\",\"extra_match\":null,\"extra_hint\":\"Portugal\"}', 13, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 12:18:05', '2025-11-22 12:18:05'),
(1269, 72, 'Ajax Amsterdam', '{\"hint\":\"1968\\u201369\",\"answer\":\"Ajax Amsterdam\",\"extra_match\":\"Ajax\",\"extra_hint\":\"Netherlands\"}', 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 12:18:05', '2025-11-22 12:18:05'),
(1270, 72, 'Celtic', '{\"hint\":\"1969\\u201370\",\"answer\":\"Celtic\",\"extra_match\":null,\"extra_hint\":\"Scotland\"}', 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 12:18:05', '2025-11-22 12:18:05'),
(1271, 72, 'Panathinaikos', '{\"hint\":\"1970\\u201371\",\"answer\":\"Panathinaikos\",\"extra_match\":\"PAO\",\"extra_hint\":\"Greece\"}', 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 12:18:05', '2025-11-22 12:18:05'),
(1272, 72, 'Inter Milan', '{\"hint\":\"1971\\u201372\",\"answer\":\"Inter Milan\",\"extra_match\":\"Inter\",\"extra_hint\":\"Italy\"}', 17, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 12:18:05', '2025-11-22 12:18:05'),
(1273, 72, 'Juventus', '{\"hint\":\"1972\\u201373\",\"answer\":\"Juventus\",\"extra_match\":null,\"extra_hint\":\"Italy\"}', 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 12:18:05', '2025-11-22 12:18:05'),
(1274, 72, 'Atletico Madrid', '{\"hint\":\"1973\\u201374\",\"answer\":\"Atletico Madrid\",\"extra_match\":null,\"extra_hint\":\"Spain\"}', 19, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 12:18:05', '2025-11-22 12:18:05'),
(1275, 72, 'Leeds United', '{\"hint\":\"1974\\u201375\",\"answer\":\"Leeds United\",\"extra_match\":null,\"extra_hint\":\"England\"}', 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 12:18:05', '2025-11-22 12:18:05'),
(1276, 72, 'Saint-Etienne', '{\"hint\":\"1975\\u201376\",\"answer\":\"Saint-Etienne\",\"extra_match\":null,\"extra_hint\":\"France\"}', 21, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 12:18:05', '2025-11-22 12:18:05'),
(1277, 72, 'Borussia Monchengladbach', '{\"hint\":\"1976\\u201377\",\"answer\":\"Borussia Monchengladbach\",\"extra_match\":null,\"extra_hint\":\"West Germany\"}', 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 12:18:05', '2025-11-22 12:18:05'),
(1278, 72, 'Club Brugge', '{\"hint\":\"1977\\u201378\",\"answer\":\"Club Brugge\",\"extra_match\":null,\"extra_hint\":\"Belgium\"}', 23, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 12:18:05', '2025-11-22 12:18:05'),
(1279, 72, 'Malmo FF', '{\"hint\":\"1978\\u201379\",\"answer\":\"Malmo FF\",\"extra_match\":\"MMF\",\"extra_hint\":\"Sweden\"}', 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 12:18:05', '2025-11-22 12:18:05'),
(1280, 72, 'Hamburger SV', '{\"hint\":\"1979\\u201380\",\"answer\":\"Hamburger SV\",\"extra_match\":\"Hamburg\",\"extra_hint\":\"West Germany\"}', 25, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 12:18:05', '2025-11-22 12:18:05'),
(1281, 72, 'Real Madrid', '{\"hint\":\"1980\\u201381\",\"answer\":\"Real Madrid\",\"extra_match\":null,\"extra_hint\":\"Spain\"}', 26, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 12:18:05', '2025-11-22 12:18:05'),
(1282, 72, 'Bayern Munich', '{\"hint\":\"1981\\u201382\",\"answer\":\"Bayern Munich\",\"extra_match\":\"Bayern\",\"extra_hint\":\"West Germany\"}', 27, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 12:18:05', '2025-11-22 12:18:05'),
(1283, 72, 'Juventus', '{\"hint\":\"1982\\u201383\",\"answer\":\"Juventus\",\"extra_match\":null,\"extra_hint\":\"Italy\"}', 28, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 12:18:05', '2025-11-22 12:18:05'),
(1284, 72, 'Roma', '{\"hint\":\"1983\\u201384\",\"answer\":\"Roma\",\"extra_match\":null,\"extra_hint\":\"Italy\"}', 29, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 12:18:05', '2025-11-22 12:18:05'),
(1285, 72, 'Liverpool', '{\"hint\":\"1984\\u201385\",\"answer\":\"Liverpool\",\"extra_match\":null,\"extra_hint\":\"England\"}', 30, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 12:18:05', '2025-11-22 12:18:05'),
(1286, 72, 'Barcelona', '{\"hint\":\"1985\\u201386\",\"answer\":\"Barcelona\",\"extra_match\":null,\"extra_hint\":\"Spain\"}', 31, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 12:18:05', '2025-11-22 12:18:05'),
(1287, 72, 'Bayern Munich', '{\"hint\":\"1986\\u201387\",\"answer\":\"Bayern Munich\",\"extra_match\":\"Bayern\",\"extra_hint\":\"West Germany\"}', 32, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 12:18:05', '2025-11-22 12:18:05'),
(1288, 72, 'Benfica', '{\"hint\":\"1987\\u201388\",\"answer\":\"Benfica\",\"extra_match\":null,\"extra_hint\":\"Portugal\"}', 33, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 12:18:05', '2025-11-22 12:18:05'),
(1289, 72, 'Steaua Bucuresti', '{\"hint\":\"1988\\u201389\",\"answer\":\"Steaua Bucuresti\",\"extra_match\":\"FCSB\",\"extra_hint\":\"Romania\"}', 34, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 12:18:05', '2025-11-22 12:18:05'),
(1290, 72, 'Benfica', '{\"hint\":\"1989\\u201390\",\"answer\":\"Benfica\",\"extra_match\":null,\"extra_hint\":\"Portugal\"}', 35, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 12:18:05', '2025-11-22 12:18:05'),
(1291, 72, 'Marseille', '{\"hint\":\"1990\\u201391\",\"answer\":\"Marseille\",\"extra_match\":null,\"extra_hint\":\"France\"}', 36, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 12:18:05', '2025-11-22 12:18:05');
INSERT INTO `questions` (`id`, `quiz_id`, `title`, `content`, `display_order`, `total_attempts`, `correct_attempts`, `total_attempts_level_one`, `correct_attempts_level_one`, `total_attempts_level_two`, `correct_attempts_level_two`, `total_attempts_level_three`, `correct_attempts_level_three`, `total_attempts_level_four`, `correct_attempts_level_four`, `created_at`, `updated_at`) VALUES
(1292, 72, 'Sampdoria', '{\"hint\":\"1991\\u201392\",\"answer\":\"Sampdoria\",\"extra_match\":null,\"extra_hint\":\"Italy\"}', 37, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 12:18:05', '2025-11-22 12:18:05'),
(1293, 72, 'AC Milan', '{\"hint\":\"1992\\u201393\",\"answer\":\"AC Milan\",\"extra_match\":\"Milan\",\"extra_hint\":\"Italy\"}', 38, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 12:18:05', '2025-11-22 12:18:05'),
(1294, 72, 'Barcelona', '{\"hint\":\"1993\\u201394\",\"answer\":\"Barcelona\",\"extra_match\":null,\"extra_hint\":\"Spain\"}', 39, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 12:18:05', '2025-11-22 12:18:05'),
(1295, 72, 'AC Milan', '{\"hint\":\"1994\\u201395\",\"answer\":\"AC Milan\",\"extra_match\":\"Milan\",\"extra_hint\":\"Italy\"}', 40, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 12:18:05', '2025-11-22 12:18:05'),
(1296, 72, 'Ajax Amsterdam', '{\"hint\":\"1995\\u201396\",\"answer\":\"Ajax Amsterdam\",\"extra_match\":\"Ajax\",\"extra_hint\":\"Netherlands\"}', 41, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 12:18:05', '2025-11-22 12:18:05'),
(1297, 72, 'Juventus', '{\"hint\":\"1996\\u201397\",\"answer\":\"Juventus\",\"extra_match\":null,\"extra_hint\":\"Italy\"}', 42, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 12:18:05', '2025-11-22 12:18:05'),
(1298, 72, 'Juventus', '{\"hint\":\"1997\\u201398\",\"answer\":\"Juventus\",\"extra_match\":null,\"extra_hint\":\"Italy\"}', 43, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 12:18:05', '2025-11-22 12:18:05'),
(1299, 72, 'Bayern Munich', '{\"hint\":\"1998\\u201399\",\"answer\":\"Bayern Munich\",\"extra_match\":\"Bayern\",\"extra_hint\":\"Germany\"}', 44, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 12:18:05', '2025-11-22 12:18:05'),
(1300, 72, 'Valencia', '{\"hint\":\"1999\\u201300\",\"answer\":\"Valencia\",\"extra_match\":null,\"extra_hint\":\"Spain\"}', 45, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 12:18:05', '2025-11-22 12:18:05'),
(1301, 72, 'Valencia', '{\"hint\":\"2000\\u201301\",\"answer\":\"Valencia\",\"extra_match\":null,\"extra_hint\":\"Spain\"}', 46, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 12:18:05', '2025-11-22 12:18:05'),
(1302, 72, 'Bayer Leverkusen', '{\"hint\":\"2001\\u201302\",\"answer\":\"Bayer Leverkusen\",\"extra_match\":\"Leverkusen\",\"extra_hint\":\"Germany\"}', 47, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 12:18:05', '2025-11-22 12:18:05'),
(1303, 72, 'Juventus', '{\"hint\":\"2002\\u201303\",\"answer\":\"Juventus\",\"extra_match\":null,\"extra_hint\":\"Italy\"}', 48, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 12:18:05', '2025-11-22 12:18:05'),
(1304, 72, 'Monaco', '{\"hint\":\"2003\\u201304\",\"answer\":\"Monaco\",\"extra_match\":null,\"extra_hint\":\"France\"}', 49, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 12:18:05', '2025-11-22 12:18:05'),
(1305, 72, 'AC Milan', '{\"hint\":\"2004\\u201305\",\"answer\":\"AC Milan\",\"extra_match\":\"Milan\",\"extra_hint\":\"Italy\"}', 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 12:18:05', '2025-11-22 12:18:05'),
(1306, 72, 'Arsenal', '{\"hint\":\"2005\\u201306\",\"answer\":\"Arsenal\",\"extra_match\":null,\"extra_hint\":\"England\"}', 51, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 12:18:05', '2025-11-22 12:18:05'),
(1307, 72, 'Liverpool', '{\"hint\":\"2006\\u201307\",\"answer\":\"Liverpool\",\"extra_match\":null,\"extra_hint\":\"England\"}', 52, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 12:18:05', '2025-11-22 12:18:05'),
(1308, 72, 'Chelsea', '{\"hint\":\"2007\\u201308\",\"answer\":\"Chelsea\",\"extra_match\":null,\"extra_hint\":\"England\"}', 53, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 12:18:05', '2025-11-22 12:18:05'),
(1309, 72, 'Manchester United', '{\"hint\":\"2008\\u201309\",\"answer\":\"Manchester United\",\"extra_match\":\"Man United\",\"extra_hint\":\"England\"}', 54, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 12:18:05', '2025-11-22 12:18:05'),
(1310, 72, 'Bayern Munich', '{\"hint\":\"2009\\u201310\",\"answer\":\"Bayern Munich\",\"extra_match\":\"Bayern\",\"extra_hint\":\"Germany\"}', 55, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 12:18:05', '2025-11-22 12:18:05'),
(1311, 72, 'Manchester United', '{\"hint\":\"2010\\u201311\",\"answer\":\"Manchester United\",\"extra_match\":\"Man United\",\"extra_hint\":\"England\"}', 56, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 12:18:05', '2025-11-22 12:18:05'),
(1312, 72, 'Bayern Munich', '{\"hint\":\"2011\\u201312\",\"answer\":\"Bayern Munich\",\"extra_match\":\"Bayern\",\"extra_hint\":\"Germany\"}', 57, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 12:18:05', '2025-11-22 12:18:05'),
(1313, 72, 'Borussia Dortmund', '{\"hint\":\"2012\\u201313\",\"answer\":\"Borussia Dortmund\",\"extra_match\":\"Dortmund\",\"extra_hint\":\"Germany\"}', 58, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 12:18:05', '2025-11-22 12:18:05'),
(1314, 72, 'Atletico Madrid', '{\"hint\":\"2013\\u201314\",\"answer\":\"Atletico Madrid\",\"extra_match\":null,\"extra_hint\":\"Spain\"}', 59, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 12:18:05', '2025-11-22 12:18:05'),
(1315, 72, 'Juventus', '{\"hint\":\"2014\\u201315\",\"answer\":\"Juventus\",\"extra_match\":null,\"extra_hint\":\"Italy\"}', 60, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 12:18:05', '2025-11-22 12:18:05'),
(1316, 72, 'Atletico Madrid', '{\"hint\":\"2015\\u201316\",\"answer\":\"Atletico Madrid\",\"extra_match\":null,\"extra_hint\":\"Spain\"}', 61, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 12:18:05', '2025-11-22 12:18:05'),
(1317, 72, 'Juventus', '{\"hint\":\"2016\\u201317\",\"answer\":\"Juventus\",\"extra_match\":null,\"extra_hint\":\"Italy\"}', 62, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 12:18:05', '2025-11-22 12:18:05'),
(1318, 72, 'Liverpool', '{\"hint\":\"2017\\u201318\",\"answer\":\"Liverpool\",\"extra_match\":null,\"extra_hint\":\"England\"}', 63, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 12:18:05', '2025-11-22 12:18:05'),
(1319, 72, 'Tottenham Hotspur', '{\"hint\":\"2018\\u201319\",\"answer\":\"Tottenham Hotspur\",\"extra_match\":\"Tottenham\",\"extra_hint\":\"England\"}', 64, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 12:18:05', '2025-11-22 12:18:05'),
(1320, 72, 'Paris Saint-Germain', '{\"hint\":\"2019\\u201320\",\"answer\":\"Paris Saint-Germain\",\"extra_match\":\"PSG\",\"extra_hint\":\"France\"}', 65, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 12:18:05', '2025-11-22 12:18:05'),
(1321, 72, 'Manchester City', '{\"hint\":\"2020\\u201321\",\"answer\":\"Manchester City\",\"extra_match\":\"Man City\",\"extra_hint\":\"England\"}', 66, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 12:18:05', '2025-11-22 12:18:05'),
(1322, 72, 'Liverpool', '{\"hint\":\"2021\\u201322\",\"answer\":\"Liverpool\",\"extra_match\":null,\"extra_hint\":\"England\"}', 67, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 12:18:05', '2025-11-22 12:18:05'),
(1323, 72, 'Inter Milan', '{\"hint\":\"2022\\u201323\",\"answer\":\"Inter Milan\",\"extra_match\":\"Milan\",\"extra_hint\":\"Italy\"}', 68, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 12:18:05', '2025-11-22 12:18:05'),
(1324, 72, 'Borussia Dortmund', '{\"hint\":\"2023\\u201324\",\"answer\":\"Borussia Dortmund\",\"extra_match\":\"Dortmund\",\"extra_hint\":\"Germany\"}', 69, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 12:18:05', '2025-11-22 12:18:05'),
(1325, 72, 'Inter Milan', '{\"hint\":\"2024\\u201325\",\"answer\":\"Inter Milan\",\"extra_match\":\"Milan\",\"extra_hint\":\"Italy\"}', 70, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-22 12:18:05', '2025-11-22 12:18:05'),
(1326, 73, 'France', '{\"hint\":\"1955\\u201356\",\"answer\":\"France\",\"extra_match\":null,\"extra_hint\":null}', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:13:45', '2025-11-23 00:13:45'),
(1327, 73, 'Spain', '{\"hint\":\"1956\\u201357\",\"answer\":\"Spain\",\"extra_match\":null,\"extra_hint\":null}', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:13:45', '2025-11-23 00:13:45'),
(1328, 73, 'Belgium', '{\"hint\":\"1957\\u201358\",\"answer\":\"Belgium\",\"extra_match\":null,\"extra_hint\":null}', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:13:45', '2025-11-23 00:13:45'),
(1329, 73, 'Germany', '{\"hint\":\"1958\\u201359\",\"answer\":\"Germany\",\"extra_match\":null,\"extra_hint\":null}', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:13:45', '2025-11-23 00:13:45'),
(1330, 73, 'Scotland', '{\"hint\":\"1959\\u201360\",\"answer\":\"Scotland\",\"extra_match\":null,\"extra_hint\":null}', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:13:45', '2025-11-23 00:13:45'),
(1331, 73, 'Switzerland', '{\"hint\":\"1960\\u201361\",\"answer\":\"Switzerland\",\"extra_match\":null,\"extra_hint\":null}', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:13:45', '2025-11-23 00:13:45'),
(1332, 73, 'Netherlands', '{\"hint\":\"1961\\u201362\",\"answer\":\"Netherlands\",\"extra_match\":null,\"extra_hint\":null}', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:13:45', '2025-11-23 00:13:45'),
(1333, 73, 'England', '{\"hint\":\"1962\\u201363\",\"answer\":\"England\",\"extra_match\":null,\"extra_hint\":null}', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:13:45', '2025-11-23 00:13:45'),
(1334, 73, 'Austria', '{\"hint\":\"1963\\u201364\",\"answer\":\"Austria\",\"extra_match\":null,\"extra_hint\":null}', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:13:45', '2025-11-23 00:13:45'),
(1335, 73, 'Italy', '{\"hint\":\"1964\\u201365\",\"answer\":\"Italy\",\"extra_match\":null,\"extra_hint\":null}', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:13:45', '2025-11-23 00:13:45'),
(1336, 73, 'Belgium', '{\"hint\":\"1965\\u201366\",\"answer\":\"Belgium\",\"extra_match\":null,\"extra_hint\":null}', 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:13:45', '2025-11-23 00:13:45'),
(1337, 73, 'Portugal', '{\"hint\":\"1966\\u201367\",\"answer\":\"Portugal\",\"extra_match\":null,\"extra_hint\":null}', 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:13:45', '2025-11-23 00:13:45'),
(1338, 73, 'England', '{\"hint\":\"1967\\u201368\",\"answer\":\"England\",\"extra_match\":null,\"extra_hint\":null}', 13, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:13:45', '2025-11-23 00:13:45'),
(1339, 73, 'Spain', '{\"hint\":\"1968\\u201369\",\"answer\":\"Spain\",\"extra_match\":null,\"extra_hint\":null}', 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:13:45', '2025-11-23 00:13:45'),
(1340, 73, 'Italy', '{\"hint\":\"1969\\u201370\",\"answer\":\"Italy\",\"extra_match\":null,\"extra_hint\":null}', 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:13:45', '2025-11-23 00:13:45'),
(1341, 73, 'England', '{\"hint\":\"1970\\u201371\",\"answer\":\"England\",\"extra_match\":null,\"extra_hint\":null}', 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:13:45', '2025-11-23 00:13:45'),
(1342, 73, 'Netherlands', '{\"hint\":\"1971\\u201372\",\"answer\":\"Netherlands\",\"extra_match\":null,\"extra_hint\":null}', 17, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:13:45', '2025-11-23 00:13:45'),
(1343, 73, 'Yugoslavia', '{\"hint\":\"1972\\u201373\",\"answer\":\"Yugoslavia\",\"extra_match\":null,\"extra_hint\":null}', 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:13:45', '2025-11-23 00:13:45'),
(1344, 73, 'Belgium', '{\"hint\":\"1973\\u201374\",\"answer\":\"Belgium\",\"extra_match\":null,\"extra_hint\":null}', 19, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:13:45', '2025-11-23 00:13:45'),
(1345, 73, 'France', '{\"hint\":\"1974\\u201375\",\"answer\":\"France\",\"extra_match\":null,\"extra_hint\":null}', 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:13:45', '2025-11-23 00:13:45'),
(1346, 73, 'Scotland', '{\"hint\":\"1975\\u201376\",\"answer\":\"Scotland\",\"extra_match\":null,\"extra_hint\":null}', 21, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:13:45', '2025-11-23 00:13:45'),
(1347, 73, 'Italy', '{\"hint\":\"1976\\u201377\",\"answer\":\"Italy\",\"extra_match\":null,\"extra_hint\":null}', 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:13:45', '2025-11-23 00:13:45'),
(1348, 73, 'England', '{\"hint\":\"1977\\u201378\",\"answer\":\"England\",\"extra_match\":null,\"extra_hint\":null}', 23, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:13:45', '2025-11-23 00:13:45'),
(1349, 73, 'West Germany', '{\"hint\":\"1978\\u201379\",\"answer\":\"West Germany\",\"extra_match\":null,\"extra_hint\":null}', 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:13:45', '2025-11-23 00:13:45'),
(1350, 73, 'Spain', '{\"hint\":\"1979\\u201380\",\"answer\":\"Spain\",\"extra_match\":null,\"extra_hint\":null}', 25, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:13:45', '2025-11-23 00:13:45'),
(1351, 73, 'France', '{\"hint\":\"1980\\u201381\",\"answer\":\"France\",\"extra_match\":null,\"extra_hint\":null}', 26, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:13:45', '2025-11-23 00:13:45'),
(1352, 73, 'Netherlands', '{\"hint\":\"1981\\u201382\",\"answer\":\"Netherlands\",\"extra_match\":null,\"extra_hint\":null}', 27, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:13:45', '2025-11-23 00:13:45'),
(1353, 73, 'Greece', '{\"hint\":\"1982\\u201383\",\"answer\":\"Greece\",\"extra_match\":null,\"extra_hint\":null}', 28, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:13:45', '2025-11-23 00:13:45'),
(1354, 73, 'Italy', '{\"hint\":\"1983\\u201384\",\"answer\":\"Italy\",\"extra_match\":null,\"extra_hint\":null}', 29, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:13:45', '2025-11-23 00:13:45'),
(1355, 73, 'Belgium', '{\"hint\":\"1984\\u201385\",\"answer\":\"Belgium\",\"extra_match\":null,\"extra_hint\":null}', 30, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:13:45', '2025-11-23 00:13:45'),
(1356, 73, 'Spain', '{\"hint\":\"1985\\u201386\",\"answer\":\"Spain\",\"extra_match\":null,\"extra_hint\":null}', 31, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:13:45', '2025-11-23 00:13:45'),
(1357, 73, 'Austria', '{\"hint\":\"1986\\u201387\",\"answer\":\"Austria\",\"extra_match\":null,\"extra_hint\":null}', 32, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:13:45', '2025-11-23 00:13:45'),
(1358, 73, 'West Germany', '{\"hint\":\"1987\\u201388\",\"answer\":\"West Germany\",\"extra_match\":null,\"extra_hint\":null}', 33, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:13:45', '2025-11-23 00:13:45'),
(1359, 73, 'Spain', '{\"hint\":\"1988\\u201389\",\"answer\":\"Spain\",\"extra_match\":null,\"extra_hint\":null}', 34, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:13:45', '2025-11-23 00:13:45'),
(1360, 73, 'Austria', '{\"hint\":\"1989\\u201390\",\"answer\":\"Austria\",\"extra_match\":null,\"extra_hint\":null}', 35, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:13:45', '2025-11-23 00:13:45'),
(1361, 73, 'Italy', '{\"hint\":\"1990\\u201391\",\"answer\":\"Italy\",\"extra_match\":null,\"extra_hint\":null}', 36, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:38:14', '2025-11-23 00:38:14'),
(1362, 73, 'England', '{\"hint\":\"1991\\u201392\",\"answer\":\"England\",\"extra_match\":null,\"extra_hint\":null}', 37, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:38:14', '2025-11-23 00:38:14'),
(1363, 73, 'Germany', '{\"hint\":\"1992\\u201393\",\"answer\":\"Germany\",\"extra_match\":null,\"extra_hint\":null}', 38, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:38:14', '2025-11-23 00:38:14'),
(1364, 73, 'Greece', '{\"hint\":\"1993\\u201394\",\"answer\":\"Greece\",\"extra_match\":null,\"extra_hint\":null}', 39, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:38:14', '2025-11-23 00:38:14'),
(1365, 73, 'Austria', '{\"hint\":\"1994\\u201395\",\"answer\":\"Austria\",\"extra_match\":null,\"extra_hint\":null}', 40, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:38:14', '2025-11-23 00:38:14'),
(1366, 73, 'Italy', '{\"hint\":\"1995\\u201396\",\"answer\":\"Italy\",\"extra_match\":null,\"extra_hint\":null}', 41, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:38:14', '2025-11-23 00:38:14'),
(1367, 73, 'Germany', '{\"hint\":\"1996\\u201397\",\"answer\":\"Germany\",\"extra_match\":null,\"extra_hint\":null}', 42, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:38:14', '2025-11-23 00:38:14'),
(1368, 73, 'Netherlands', '{\"hint\":\"1997\\u201398\",\"answer\":\"Netherlands\",\"extra_match\":null,\"extra_hint\":null}', 43, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:38:14', '2025-11-23 00:38:14'),
(1369, 73, 'Spain', '{\"hint\":\"1998\\u201399\",\"answer\":\"Spain\",\"extra_match\":null,\"extra_hint\":null}', 44, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:38:14', '2025-11-23 00:38:14'),
(1370, 73, 'France', '{\"hint\":\"1999\\u201300\",\"answer\":\"France\",\"extra_match\":null,\"extra_hint\":null}', 45, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:38:14', '2025-11-23 00:38:14'),
(1371, 73, 'Italy', '{\"hint\":\"2000\\u201301\",\"answer\":\"Italy\",\"extra_match\":null,\"extra_hint\":null}', 46, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:38:14', '2025-11-23 00:38:14'),
(1372, 73, 'Scotland', '{\"hint\":\"2001\\u201302\",\"answer\":\"Scotland\",\"extra_match\":null,\"extra_hint\":null}', 47, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:38:14', '2025-11-23 00:38:14'),
(1373, 73, 'England', '{\"hint\":\"2002\\u201303\",\"answer\":\"England\",\"extra_match\":null,\"extra_hint\":null}', 48, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:38:14', '2025-11-23 00:38:14'),
(1374, 73, 'Germany', '{\"hint\":\"2003\\u201304\",\"answer\":\"Germany\",\"extra_match\":null,\"extra_hint\":null}', 49, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:38:14', '2025-11-23 00:38:14'),
(1375, 73, 'Turkey', '{\"hint\":\"2004\\u201305\",\"answer\":\"Turkey\",\"extra_match\":null,\"extra_hint\":null}', 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:38:14', '2025-11-23 00:38:14'),
(1376, 73, 'France', '{\"hint\":\"2005\\u201306\",\"answer\":\"France\",\"extra_match\":null,\"extra_hint\":null}', 51, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:38:14', '2025-11-23 00:38:14'),
(1377, 73, 'Greece', '{\"hint\":\"2006\\u201307\",\"answer\":\"Greece\",\"extra_match\":null,\"extra_hint\":null}', 52, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:38:14', '2025-11-23 00:38:14'),
(1378, 73, 'Russia', '{\"hint\":\"2007\\u201308\",\"answer\":\"Russia\",\"extra_match\":null,\"extra_hint\":null}', 53, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:38:14', '2025-11-23 00:38:14'),
(1379, 73, 'Italy', '{\"hint\":\"2008\\u201309\",\"answer\":\"Italy\",\"extra_match\":null,\"extra_hint\":null}', 54, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:38:14', '2025-11-23 00:38:14'),
(1380, 73, 'Spain', '{\"hint\":\"2009\\u201310\",\"answer\":\"Spain\",\"extra_match\":null,\"extra_hint\":null}', 55, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:38:14', '2025-11-23 00:38:14'),
(1381, 73, 'England', '{\"hint\":\"2010\\u201311\",\"answer\":\"England\",\"extra_match\":null,\"extra_hint\":null}', 56, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:41:18', '2025-11-23 00:41:18'),
(1382, 73, 'Germany', '{\"hint\":\"2011\\u201312\",\"answer\":\"Germany\",\"extra_match\":null,\"extra_hint\":null}', 57, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:41:18', '2025-11-23 00:41:18'),
(1383, 73, 'England', '{\"hint\":\"2012\\u201313\",\"answer\":\"England\",\"extra_match\":null,\"extra_hint\":null}', 58, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:41:18', '2025-11-23 00:41:18'),
(1384, 73, 'Portugal', '{\"hint\":\"2013\\u201314\",\"answer\":\"Portugal\",\"extra_match\":null,\"extra_hint\":null}', 59, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:41:18', '2025-11-23 00:41:18'),
(1385, 73, 'Germany', '{\"hint\":\"2014\\u201315\",\"answer\":\"Germany\",\"extra_match\":null,\"extra_hint\":null}', 60, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:41:18', '2025-11-23 00:41:18'),
(1386, 73, 'Italy', '{\"hint\":\"2015\\u201316\",\"answer\":\"Italy\",\"extra_match\":null,\"extra_hint\":null}', 61, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:41:18', '2025-11-23 00:41:18'),
(1387, 73, 'Wales', '{\"hint\":\"2016\\u201317\",\"answer\":\"Wales\",\"extra_match\":null,\"extra_hint\":null}', 62, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:41:18', '2025-11-23 00:41:18'),
(1388, 73, 'Ukraine', '{\"hint\":\"2017\\u201318\",\"answer\":\"Ukraine\",\"extra_match\":null,\"extra_hint\":null}', 63, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:41:18', '2025-11-23 00:41:18'),
(1389, 73, 'Spain', '{\"hint\":\"2018\\u201319\",\"answer\":\"Spain\",\"extra_match\":null,\"extra_hint\":null}', 64, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:41:18', '2025-11-23 00:41:18'),
(1390, 73, 'Portugal', '{\"hint\":\"2019\\u201320\",\"answer\":\"Portugal\",\"extra_match\":null,\"extra_hint\":null}', 65, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:41:18', '2025-11-23 00:41:18'),
(1391, 73, 'Portugal', '{\"hint\":\"2020\\u201321\",\"answer\":\"Portugal\",\"extra_match\":null,\"extra_hint\":null}', 66, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:41:18', '2025-11-23 00:41:18'),
(1392, 73, 'France', '{\"hint\":\"2021\\u201322\",\"answer\":\"France\",\"extra_match\":null,\"extra_hint\":null}', 67, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:41:18', '2025-11-23 00:41:18'),
(1393, 73, 'Turkey', '{\"hint\":\"2022\\u201323\",\"answer\":\"Turkey\",\"extra_match\":null,\"extra_hint\":null}', 68, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:41:18', '2025-11-23 00:41:18'),
(1394, 73, 'England', '{\"hint\":\"2023\\u201324\",\"answer\":\"England\",\"extra_match\":null,\"extra_hint\":null}', 69, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:41:18', '2025-11-23 00:41:18'),
(1395, 73, 'Germany', '{\"hint\":\"2024\\u201325\",\"answer\":\"Germany\",\"extra_match\":null,\"extra_hint\":null}', 70, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:41:18', '2025-11-23 00:41:18'),
(1396, 74, 'Paris', '{\"hint\":\"1955\\u201356\",\"answer\":\"Paris\",\"extra_match\":null,\"extra_hint\":null}', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1397, 74, 'Madrid', '{\"hint\":\"1956\\u201357\",\"answer\":\"Madrid\",\"extra_match\":null,\"extra_hint\":null}', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1398, 74, 'Brussels', '{\"hint\":\"1957\\u201358\",\"answer\":\"Brussels\",\"extra_match\":null,\"extra_hint\":null}', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1399, 74, 'Stuttgart', '{\"hint\":\"1958\\u201359\",\"answer\":\"Stuttgart\",\"extra_match\":null,\"extra_hint\":null}', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1400, 74, 'Glasgow', '{\"hint\":\"1959\\u201360\",\"answer\":\"Glasgow\",\"extra_match\":null,\"extra_hint\":null}', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1401, 74, 'Bern', '{\"hint\":\"1960\\u201361\",\"answer\":\"Bern\",\"extra_match\":null,\"extra_hint\":null}', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1402, 74, 'Amsterdam', '{\"hint\":\"1961\\u201362\",\"answer\":\"Amsterdam\",\"extra_match\":null,\"extra_hint\":null}', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1403, 74, 'London', '{\"hint\":\"1962\\u201363\",\"answer\":\"London\",\"extra_match\":null,\"extra_hint\":null}', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1404, 74, 'Vienna', '{\"hint\":\"1963\\u201364\",\"answer\":\"Vienna\",\"extra_match\":null,\"extra_hint\":null}', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1405, 74, 'Italy', '{\"hint\":\"1964\\u201365\",\"answer\":\"Italy\",\"extra_match\":null,\"extra_hint\":null}', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1406, 74, 'Brussels', '{\"hint\":\"1965\\u201366\",\"answer\":\"Brussels\",\"extra_match\":null,\"extra_hint\":null}', 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1407, 74, 'Lisbon', '{\"hint\":\"1966\\u201367\",\"answer\":\"Lisbon\",\"extra_match\":null,\"extra_hint\":null}', 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1408, 74, 'London', '{\"hint\":\"1967\\u201368\",\"answer\":\"London\",\"extra_match\":null,\"extra_hint\":null}', 13, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1409, 74, 'Madrid', '{\"hint\":\"1968\\u201369\",\"answer\":\"Madrid\",\"extra_match\":null,\"extra_hint\":null}', 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1410, 74, 'Milan', '{\"hint\":\"1969\\u201370\",\"answer\":\"Milan\",\"extra_match\":null,\"extra_hint\":null}', 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1411, 74, 'London', '{\"hint\":\"1970\\u201371\",\"answer\":\"London\",\"extra_match\":null,\"extra_hint\":null}', 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1412, 74, 'Rotterdam', '{\"hint\":\"1971\\u201372\",\"answer\":\"Rotterdam\",\"extra_match\":null,\"extra_hint\":null}', 17, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1413, 74, 'Belgrade', '{\"hint\":\"1972\\u201373\",\"answer\":\"Belgrade\",\"extra_match\":null,\"extra_hint\":null}', 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1414, 74, 'Brussels', '{\"hint\":\"1973\\u201374\",\"answer\":\"Brussels\",\"extra_match\":null,\"extra_hint\":null}', 19, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1415, 74, 'Paris', '{\"hint\":\"1974\\u201375\",\"answer\":\"Paris\",\"extra_match\":null,\"extra_hint\":null}', 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1416, 74, 'Glasgow', '{\"hint\":\"1975\\u201376\",\"answer\":\"Glasgow\",\"extra_match\":null,\"extra_hint\":null}', 21, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1417, 74, 'Rome', '{\"hint\":\"1976\\u201377\",\"answer\":\"Rome\",\"extra_match\":null,\"extra_hint\":null}', 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1418, 74, 'London', '{\"hint\":\"1977\\u201378\",\"answer\":\"London\",\"extra_match\":null,\"extra_hint\":null}', 23, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1419, 74, 'Munich', '{\"hint\":\"1978\\u201379\",\"answer\":\"Munich\",\"extra_match\":null,\"extra_hint\":null}', 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1420, 74, 'Madrid', '{\"hint\":\"1979\\u201380\",\"answer\":\"Madrid\",\"extra_match\":null,\"extra_hint\":null}', 25, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1421, 74, 'Paris', '{\"hint\":\"1980\\u201381\",\"answer\":\"Paris\",\"extra_match\":null,\"extra_hint\":null}', 26, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1422, 74, 'Rotterdam', '{\"hint\":\"1981\\u201382\",\"answer\":\"Rotterdam\",\"extra_match\":null,\"extra_hint\":null}', 27, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1423, 74, 'Athens', '{\"hint\":\"1982\\u201383\",\"answer\":\"Athens\",\"extra_match\":null,\"extra_hint\":null}', 28, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1424, 74, 'Rome', '{\"hint\":\"1983\\u201384\",\"answer\":\"Rome\",\"extra_match\":null,\"extra_hint\":null}', 29, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1425, 74, 'Brussels', '{\"hint\":\"1984\\u201385\",\"answer\":\"Brussels\",\"extra_match\":null,\"extra_hint\":null}', 30, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1426, 74, 'Seville', '{\"hint\":\"1985\\u201386\",\"answer\":\"Seville\",\"extra_match\":null,\"extra_hint\":null}', 31, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1427, 74, 'Vienna', '{\"hint\":\"1986\\u201387\",\"answer\":\"Vienna\",\"extra_match\":null,\"extra_hint\":null}', 32, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1428, 74, 'Stuttgart', '{\"hint\":\"1987\\u201388\",\"answer\":\"Stuttgart\",\"extra_match\":null,\"extra_hint\":null}', 33, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1429, 74, 'Barcelona', '{\"hint\":\"1988\\u201389\",\"answer\":\"Barcelona\",\"extra_match\":null,\"extra_hint\":null}', 34, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1430, 74, 'Vienna', '{\"hint\":\"1989\\u201390\",\"answer\":\"Vienna\",\"extra_match\":null,\"extra_hint\":null}', 35, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1431, 74, 'Bari', '{\"hint\":\"1990\\u201391\",\"answer\":\"Bari\",\"extra_match\":null,\"extra_hint\":null}', 36, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1432, 74, 'London', '{\"hint\":\"1991\\u201392\",\"answer\":\"London\",\"extra_match\":null,\"extra_hint\":null}', 37, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1433, 74, 'Munich', '{\"hint\":\"1992\\u201393\",\"answer\":\"Munich\",\"extra_match\":null,\"extra_hint\":null}', 38, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1434, 74, 'Athens', '{\"hint\":\"1993\\u201394\",\"answer\":\"Athens\",\"extra_match\":null,\"extra_hint\":null}', 39, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1435, 74, 'Vienna', '{\"hint\":\"1994\\u201395\",\"answer\":\"Vienna\",\"extra_match\":null,\"extra_hint\":null}', 40, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1436, 74, 'Rome', '{\"hint\":\"1995\\u201396\",\"answer\":\"Rome\",\"extra_match\":null,\"extra_hint\":null}', 41, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1437, 74, 'Munich', '{\"hint\":\"1996\\u201397\",\"answer\":\"Munich\",\"extra_match\":null,\"extra_hint\":null}', 42, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1438, 74, 'Amsterdam', '{\"hint\":\"1997\\u201398\",\"answer\":\"Amsterdam\",\"extra_match\":null,\"extra_hint\":null}', 43, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1439, 74, 'Barcelona', '{\"hint\":\"1998\\u201399\",\"answer\":\"Barcelona\",\"extra_match\":null,\"extra_hint\":null}', 44, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1440, 74, 'Saint-Denis', '{\"hint\":\"1999\\u201300\",\"answer\":\"Saint-Denis\",\"extra_match\":null,\"extra_hint\":null}', 45, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1441, 74, 'Milan', '{\"hint\":\"2000\\u201301\",\"answer\":\"Milan\",\"extra_match\":null,\"extra_hint\":null}', 46, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1442, 74, 'Glasgow', '{\"hint\":\"2001\\u201302\",\"answer\":\"Glasgow\",\"extra_match\":null,\"extra_hint\":null}', 47, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1443, 74, 'Manchester', '{\"hint\":\"2002\\u201303\",\"answer\":\"Manchester\",\"extra_match\":null,\"extra_hint\":null}', 48, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1444, 74, 'Gelsenkirchen', '{\"hint\":\"2003\\u201304\",\"answer\":\"Gelsenkirchen\",\"extra_match\":null,\"extra_hint\":null}', 49, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1445, 74, 'Istanbul', '{\"hint\":\"2004\\u201305\",\"answer\":\"Istanbul\",\"extra_match\":null,\"extra_hint\":null}', 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1446, 74, 'Saint-Denis', '{\"hint\":\"2005\\u201306\",\"answer\":\"Saint-Denis\",\"extra_match\":null,\"extra_hint\":null}', 51, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1447, 74, 'Athens', '{\"hint\":\"2006\\u201307\",\"answer\":\"Athens\",\"extra_match\":null,\"extra_hint\":null}', 52, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1448, 74, 'Moscow', '{\"hint\":\"2007\\u201308\",\"answer\":\"Moscow\",\"extra_match\":null,\"extra_hint\":null}', 53, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1449, 74, 'Rome', '{\"hint\":\"2008\\u201309\",\"answer\":\"Rome\",\"extra_match\":null,\"extra_hint\":null}', 54, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1450, 74, 'Madrid', '{\"hint\":\"2009\\u201310\",\"answer\":\"Madrid\",\"extra_match\":null,\"extra_hint\":null}', 55, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1451, 74, 'London', '{\"hint\":\"2010\\u201311\",\"answer\":\"London\",\"extra_match\":null,\"extra_hint\":null}', 56, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1452, 74, 'Munich', '{\"hint\":\"2011\\u201312\",\"answer\":\"Munich\",\"extra_match\":null,\"extra_hint\":null}', 57, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1453, 74, 'London', '{\"hint\":\"2012\\u201313\",\"answer\":\"London\",\"extra_match\":null,\"extra_hint\":null}', 58, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1454, 74, 'Lisbon', '{\"hint\":\"2013\\u201314\",\"answer\":\"Lisbon\",\"extra_match\":null,\"extra_hint\":null}', 59, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1455, 74, 'Berlin', '{\"hint\":\"2014\\u201315\",\"answer\":\"Berlin\",\"extra_match\":null,\"extra_hint\":null}', 60, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1456, 74, 'Milan', '{\"hint\":\"2015\\u201316\",\"answer\":\"Milan\",\"extra_match\":null,\"extra_hint\":null}', 61, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1457, 74, 'Cardiff', '{\"hint\":\"2016\\u201317\",\"answer\":\"Cardiff\",\"extra_match\":null,\"extra_hint\":null}', 62, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1458, 74, 'Kyiv', '{\"hint\":\"2017\\u201318\",\"answer\":\"Kyiv\",\"extra_match\":null,\"extra_hint\":null}', 63, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1459, 74, 'Madrid', '{\"hint\":\"2018\\u201319\",\"answer\":\"Madrid\",\"extra_match\":null,\"extra_hint\":null}', 64, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1460, 74, 'Lisbon', '{\"hint\":\"2019\\u201320\",\"answer\":\"Lisbon\",\"extra_match\":null,\"extra_hint\":null}', 65, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1461, 74, 'Porto', '{\"hint\":\"2020\\u201321\",\"answer\":\"Porto\",\"extra_match\":null,\"extra_hint\":null}', 66, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1462, 74, 'Saint-Denis', '{\"hint\":\"2021\\u201322\",\"answer\":\"Saint-Denis\",\"extra_match\":null,\"extra_hint\":null}', 67, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1463, 74, 'Istanbul', '{\"hint\":\"2022\\u201323\",\"answer\":\"Istanbul\",\"extra_match\":null,\"extra_hint\":null}', 68, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1464, 74, 'London', '{\"hint\":\"2023\\u201324\",\"answer\":\"London\",\"extra_match\":null,\"extra_hint\":null}', 69, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1465, 74, 'Munich', '{\"hint\":\"2024\\u201325\",\"answer\":\"Munich\",\"extra_match\":null,\"extra_hint\":null}', 70, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 00:55:25', '2025-11-23 00:55:25'),
(1466, 75, 'Gallardo', '[{\"label\":\"Ferrari\",\"value\":\"6922e4fd25f25\",\"is_correct\":false},{\"label\":\"Maseratti\",\"value\":\"6922e4fd25f2c\",\"is_correct\":false},{\"label\":\"Lamborghini\",\"value\":\"6922e4fd25f2e\",\"is_correct\":true},{\"label\":\"Alfa Romeo\",\"value\":\"6922e4fd25f2f\",\"is_correct\":false}]', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 02:26:19', '2025-11-23 05:12:05'),
(1467, 75, 'Mustang', '[{\"label\":\"Chevrolet\",\"value\":\"6922e4fd2b092\",\"is_correct\":false},{\"label\":\"Ford\",\"value\":\"6922e4fd2b095\",\"is_correct\":true},{\"label\":\"Plymouth\",\"value\":\"6922e4fd2b098\",\"is_correct\":false},{\"label\":\"Dodge\",\"value\":\"6922e4fd2b099\",\"is_correct\":false}]', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 02:42:07', '2025-11-23 05:12:05'),
(1468, 75, 'Civic', '[{\"label\":\"Honda\",\"value\":\"6922e4fd2cb87\",\"is_correct\":true},{\"label\":\"Mazda\",\"value\":\"6922e4fd2cb8c\",\"is_correct\":false},{\"label\":\"Subaru\",\"value\":\"6922e4fd2cb8e\",\"is_correct\":false},{\"label\":\"Toyota\",\"value\":\"6922e4fd2cb90\",\"is_correct\":false}]', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 02:42:07', '2025-11-23 05:12:05'),
(1469, 75, 'Land cruiser', '[{\"label\":\"Land Rover\",\"value\":\"6922e4fd2eab1\",\"is_correct\":false},{\"label\":\"Jeep\",\"value\":\"6922e4fd2eab4\",\"is_correct\":false},{\"label\":\"Toyota\",\"value\":\"6922e4fd2eab6\",\"is_correct\":true},{\"label\":\"Nissan\",\"value\":\"6922e4fd2eab8\",\"is_correct\":false}]', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 02:42:07', '2025-11-23 05:12:05'),
(1470, 75, 'Golf', '[{\"label\":\"Volkswagen\",\"value\":\"6922e4fd3017f\",\"is_correct\":true},{\"label\":\"Abarth\",\"value\":\"6922e4fd30183\",\"is_correct\":false},{\"label\":\"Vauxhall\",\"value\":\"6922e4fd30185\",\"is_correct\":false},{\"label\":\"Skoda\",\"value\":\"6922e4fd30187\",\"is_correct\":false}]', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 02:42:07', '2025-11-23 05:12:05'),
(1471, 75, 'Q7', '[{\"label\":\"Infiniti\",\"value\":\"6922e4fd321af\",\"is_correct\":false},{\"label\":\"Audi\",\"value\":\"6922e4fd321b3\",\"is_correct\":true},{\"label\":\"Lexus\",\"value\":\"6922e4fd321b5\",\"is_correct\":false},{\"label\":\"Genesis\",\"value\":\"6922e4fd321b7\",\"is_correct\":false}]', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 02:42:07', '2025-11-23 05:12:05'),
(1472, 75, 'Skyline', '[{\"label\":\"Holden\",\"value\":\"6922e4fd33a38\",\"is_correct\":false},{\"label\":\"Mitsubishi\",\"value\":\"6922e4fd33a3c\",\"is_correct\":false},{\"label\":\"Suzuki\",\"value\":\"6922e4fd33a3e\",\"is_correct\":false},{\"label\":\"Nissan\",\"value\":\"6922e4fd33a41\",\"is_correct\":true}]', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 02:42:07', '2025-11-23 05:12:05'),
(1473, 75, 'E class', '[{\"label\":\"Bentley\",\"value\":\"6922e4fd35558\",\"is_correct\":false},{\"label\":\"Rolls-Royce\",\"value\":\"6922e4fd3555c\",\"is_correct\":false},{\"label\":\"BMW\",\"value\":\"6922e4fd3555e\",\"is_correct\":false},{\"label\":\"Mercedes-Benz\",\"value\":\"6922e4fd35560\",\"is_correct\":true}]', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 02:42:07', '2025-11-23 05:12:05'),
(1474, 75, 'Camaro', '[{\"label\":\"Buick\",\"value\":\"6922e4fd36e08\",\"is_correct\":false},{\"label\":\"Chevrolet\",\"value\":\"6922e4fd36e0b\",\"is_correct\":true},{\"label\":\"Dodge\",\"value\":\"6922e4fd36e0d\",\"is_correct\":false},{\"label\":\"Ford\",\"value\":\"6922e4fd36e0f\",\"is_correct\":false}]', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 02:42:07', '2025-11-23 05:12:05'),
(1475, 75, '911', '[{\"label\":\"Pagani\",\"value\":\"6922e4fd38663\",\"is_correct\":false},{\"label\":\"Porsche\",\"value\":\"6922e4fd38667\",\"is_correct\":true},{\"label\":\"Aston Martin\",\"value\":\"6922e4fd38669\",\"is_correct\":false},{\"label\":\"Mclaren\",\"value\":\"6922e4fd3866a\",\"is_correct\":false}]', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 02:42:07', '2025-11-23 05:12:05'),
(1476, 75, 'Wrangler', '[{\"label\":\"Cadillac\",\"value\":\"6922e4fd39dc4\",\"is_correct\":false},{\"label\":\"Chrysler\",\"value\":\"6922e4fd39dc8\",\"is_correct\":false},{\"label\":\"Jeep\",\"value\":\"6922e4fd39dcb\",\"is_correct\":true},{\"label\":\"GMC\",\"value\":\"6922e4fd39dcd\",\"is_correct\":false}]', 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 02:42:07', '2025-11-23 05:12:05'),
(1477, 75, 'Z4', '[{\"label\":\"BMW\",\"value\":\"6922e4fd3b1d1\",\"is_correct\":true},{\"label\":\"Mini\",\"value\":\"6922e4fd3b1d4\",\"is_correct\":false},{\"label\":\"Volvo\",\"value\":\"6922e4fd3b1d6\",\"is_correct\":false},{\"label\":\"Jaguar\",\"value\":\"6922e4fd3b1d8\",\"is_correct\":false}]', 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 02:42:07', '2025-11-23 05:12:05'),
(1478, 75, 'Phantom', '[{\"label\":\"Lincoln\",\"value\":\"6922e4fd3c75d\",\"is_correct\":false},{\"label\":\"Lexus\",\"value\":\"6922e4fd3c760\",\"is_correct\":false},{\"label\":\"Rolls-Royce\",\"value\":\"6922e4fd3c763\",\"is_correct\":true},{\"label\":\"Bentley\",\"value\":\"6922e4fd3c764\",\"is_correct\":false}]', 13, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 02:42:07', '2025-11-23 05:12:05'),
(1479, 75, 'Discovery', '[{\"label\":\"Ineos\",\"value\":\"6922e4fd3de3b\",\"is_correct\":false},{\"label\":\"Jeep\",\"value\":\"6922e4fd3de3f\",\"is_correct\":false},{\"label\":\"Jaguar\",\"value\":\"6922e4fd3de42\",\"is_correct\":false},{\"label\":\"Land Rover\",\"value\":\"6922e4fd3de44\",\"is_correct\":true}]', 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 02:42:07', '2025-11-23 05:12:05'),
(1480, 75, 'Swift', '[{\"label\":\"Hyundai\",\"value\":\"6922e4fd3f2f0\",\"is_correct\":false},{\"label\":\"Suzuki\",\"value\":\"6922e4fd3f2f3\",\"is_correct\":true},{\"label\":\"Daihatsu\",\"value\":\"6922e4fd3f2f6\",\"is_correct\":false},{\"label\":\"Kia\",\"value\":\"6922e4fd3f2f8\",\"is_correct\":false}]', 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 02:49:45', '2025-11-23 05:12:05'),
(1481, 76, 'Supra', '[{\"label\":\"Mazda\",\"value\":\"6922e811285b3\",\"is_correct\":false},{\"label\":\"Mitsubishi\",\"value\":\"6922e811285ba\",\"is_correct\":false},{\"label\":\"Toyota\",\"value\":\"6922e811285bc\",\"is_correct\":true},{\"label\":\"Subaru\",\"value\":\"6922e811285be\",\"is_correct\":false}]', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 05:25:13', '2025-11-23 05:25:13'),
(1482, 76, 'Lancer', '[{\"label\":\"Mitsubishi\",\"value\":\"6922e8112cb74\",\"is_correct\":true},{\"label\":\"Nissan\",\"value\":\"6922e8112cb7b\",\"is_correct\":false},{\"label\":\"Acura\",\"value\":\"6922e8112cb7d\",\"is_correct\":false},{\"label\":\"Toyota\",\"value\":\"6922e8112cb7f\",\"is_correct\":false}]', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 05:25:13', '2025-11-23 05:25:13'),
(1483, 76, 'Corvette', '[{\"label\":\"Maserati\",\"value\":\"6922e8112df65\",\"is_correct\":false},{\"label\":\"Chevrolet\",\"value\":\"6922e8112df6b\",\"is_correct\":true},{\"label\":\"Lamborghini\",\"value\":\"6922e8112df6d\",\"is_correct\":false},{\"label\":\"Cadillac\",\"value\":\"6922e8112df6e\",\"is_correct\":false}]', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 05:25:13', '2025-11-23 05:25:13'),
(1484, 76, 'H2', '[{\"label\":\"Honda\",\"value\":\"6922e8112ed1b\",\"is_correct\":false},{\"label\":\"Hummer\",\"value\":\"6922e8112ed22\",\"is_correct\":true},{\"label\":\"Hyundai\",\"value\":\"6922e8112ed24\",\"is_correct\":false},{\"label\":\"Holden\",\"value\":\"6922e8112ed25\",\"is_correct\":false}]', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 05:25:13', '2025-11-23 05:25:13'),
(1485, 76, 'XC90', '[{\"label\":\"Jaguar\",\"value\":\"6922e8112f9ec\",\"is_correct\":false},{\"label\":\"Volvo\",\"value\":\"6922e8112f9f3\",\"is_correct\":true},{\"label\":\"Audi\",\"value\":\"6922e8112f9f5\",\"is_correct\":false},{\"label\":\"BMW\",\"value\":\"6922e8112f9f6\",\"is_correct\":false}]', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 05:25:13', '2025-11-23 05:25:13'),
(1486, 76, 'California', '[{\"label\":\"Lincoln\",\"value\":\"6922e81130929\",\"is_correct\":false},{\"label\":\"Pagani\",\"value\":\"6922e81130931\",\"is_correct\":false},{\"label\":\"Chrysler\",\"value\":\"6922e81130933\",\"is_correct\":false},{\"label\":\"Ferrari\",\"value\":\"6922e81130935\",\"is_correct\":true}]', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 05:25:13', '2025-11-23 05:25:13'),
(1487, 76, 'DB9', '[{\"label\":\"DS\",\"value\":\"6922e81131a0c\",\"is_correct\":false},{\"label\":\"Aston Martin\",\"value\":\"6922e81131a13\",\"is_correct\":true},{\"label\":\"Bentley\",\"value\":\"6922e81131a15\",\"is_correct\":false},{\"label\":\"Pontiac\",\"value\":\"6922e81131a17\",\"is_correct\":false}]', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 05:25:13', '2025-11-23 05:25:13'),
(1488, 76, 'Santa Fe', '[{\"label\":\"Hyundai\",\"value\":\"6922e81132710\",\"is_correct\":true},{\"label\":\"Ford\",\"value\":\"6922e81132716\",\"is_correct\":false},{\"label\":\"Isuzu\",\"value\":\"6922e81132718\",\"is_correct\":false},{\"label\":\"Saturn\",\"value\":\"6922e8113271b\",\"is_correct\":false}]', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 05:25:13', '2025-11-23 05:25:13'),
(1489, 76, 'Miata', '[{\"label\":\"Daewoo\",\"value\":\"6922e811332a1\",\"is_correct\":false},{\"label\":\"Mercury\",\"value\":\"6922e811332a8\",\"is_correct\":false},{\"label\":\"Proton\",\"value\":\"6922e811332aa\",\"is_correct\":false},{\"label\":\"Mazda\",\"value\":\"6922e811332ab\",\"is_correct\":true}]', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 05:25:13', '2025-11-23 05:25:13'),
(1490, 76, 'Imprezza', '[{\"label\":\"Dodge\",\"value\":\"6922e81133e1f\",\"is_correct\":false},{\"label\":\"Subaru\",\"value\":\"6922e81133e25\",\"is_correct\":true},{\"label\":\"Lancia\",\"value\":\"6922e81133e27\",\"is_correct\":false},{\"label\":\"Acura\",\"value\":\"6922e81133e28\",\"is_correct\":false}]', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 05:25:13', '2025-11-23 05:25:13'),
(1491, 76, 'Stinger GT', '[{\"label\":\"Ssangyong\",\"value\":\"6922e81134bb0\",\"is_correct\":false},{\"label\":\"HSV\",\"value\":\"6922e81134bb7\",\"is_correct\":false},{\"label\":\"Kia\",\"value\":\"6922e81134bb9\",\"is_correct\":true},{\"label\":\"Holden\",\"value\":\"6922e81134bbb\",\"is_correct\":false}]', 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 05:25:13', '2025-11-23 05:25:13'),
(1492, 76, 'Clio', '[{\"label\":\"Abarth\",\"value\":\"6922e81135cd6\",\"is_correct\":false},{\"label\":\"Skoda\",\"value\":\"6922e81135cdd\",\"is_correct\":false},{\"label\":\"Peugeot\",\"value\":\"6922e81135cdf\",\"is_correct\":true},{\"label\":\"Volkswagen\",\"value\":\"6922e81135ce0\",\"is_correct\":false}]', 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 05:25:13', '2025-11-23 05:25:13'),
(1493, 76, 'Accord', '[{\"label\":\"Infiniti\",\"value\":\"6922e811368f2\",\"is_correct\":false},{\"label\":\"Geely\",\"value\":\"6922e811368f7\",\"is_correct\":false},{\"label\":\"Honda\",\"value\":\"6922e811368f9\",\"is_correct\":true},{\"label\":\"Toyota\",\"value\":\"6922e811368fa\",\"is_correct\":false}]', 13, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 05:25:13', '2025-11-23 05:25:13'),
(1494, 76, 'Cooper', '[{\"label\":\"Citroen\",\"value\":\"6922e81137453\",\"is_correct\":false},{\"label\":\"Mini\",\"value\":\"6922e81137458\",\"is_correct\":true},{\"label\":\"Mazda\",\"value\":\"6922e8113745a\",\"is_correct\":false},{\"label\":\"Chery\",\"value\":\"6922e8113745b\",\"is_correct\":false}]', 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 05:25:13', '2025-11-23 05:25:13'),
(1495, 76, 'Punto', '[{\"label\":\"Fiat\",\"value\":\"6922e81137f91\",\"is_correct\":true},{\"label\":\"Suzuki\",\"value\":\"6922e81137f96\",\"is_correct\":false},{\"label\":\"Haima\",\"value\":\"6922e81137f98\",\"is_correct\":false},{\"label\":\"Lada\",\"value\":\"6922e81137f99\",\"is_correct\":false}]', 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 05:25:13', '2025-11-23 05:25:13'),
(1496, 77, 'Charger', '[{\"label\":\"Chrysler\",\"value\":\"6922ec3d10267\",\"is_correct\":false},{\"label\":\"Lincoln\",\"value\":\"6922ec3d10270\",\"is_correct\":false},{\"label\":\"GMC\",\"value\":\"6922ec3d10272\",\"is_correct\":false},{\"label\":\"Dodge\",\"value\":\"6922ec3d10274\",\"is_correct\":true}]', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 05:43:01', '2025-11-23 05:43:01'),
(1497, 77, 'Veyron', '[{\"label\":\"Pagani\",\"value\":\"6922ec3d2fe8b\",\"is_correct\":false},{\"label\":\"Pininfarina\",\"value\":\"6922ec3d2fea2\",\"is_correct\":false},{\"label\":\"Bugatti\",\"value\":\"6922ec3d2feab\",\"is_correct\":true},{\"label\":\"Gumpert\",\"value\":\"6922ec3d2feae\",\"is_correct\":false}]', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 05:43:01', '2025-11-23 05:43:01'),
(1498, 77, 'LFA', '[{\"label\":\"McLaren\",\"value\":\"6922ec3d31cce\",\"is_correct\":false},{\"label\":\"Cadillac\",\"value\":\"6922ec3d31cec\",\"is_correct\":false},{\"label\":\"Ferrari\",\"value\":\"6922ec3d31cef\",\"is_correct\":false},{\"label\":\"Lexus\",\"value\":\"6922ec3d31cf0\",\"is_correct\":true}]', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 05:43:01', '2025-11-23 05:43:01'),
(1499, 77, 'Jetta', '[{\"label\":\"Volkswagen\",\"value\":\"6922ec3d33e4f\",\"is_correct\":true},{\"label\":\"DS\",\"value\":\"6922ec3d33e5c\",\"is_correct\":false},{\"label\":\"Seat\",\"value\":\"6922ec3d33e63\",\"is_correct\":false},{\"label\":\"Saab\",\"value\":\"6922ec3d33e68\",\"is_correct\":false}]', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 05:43:01', '2025-11-23 05:43:01'),
(1500, 77, 'Forester', '[{\"label\":\"Jeep\",\"value\":\"6922ec3d35462\",\"is_correct\":false},{\"label\":\"Land Rover\",\"value\":\"6922ec3d3546c\",\"is_correct\":false},{\"label\":\"Subaru\",\"value\":\"6922ec3d3546e\",\"is_correct\":true},{\"label\":\"Isuzu\",\"value\":\"6922ec3d35470\",\"is_correct\":false}]', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 05:43:01', '2025-11-23 05:43:01'),
(1501, 77, 'F40', '[{\"label\":\"Ferrari\",\"value\":\"6922ec3d36fcf\",\"is_correct\":true},{\"label\":\"Saleen\",\"value\":\"6922ec3d36fda\",\"is_correct\":false},{\"label\":\"Spyker\",\"value\":\"6922ec3d36fdc\",\"is_correct\":false},{\"label\":\"Fisker\",\"value\":\"6922ec3d36fde\",\"is_correct\":false}]', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 05:43:01', '2025-11-23 05:43:01'),
(1502, 77, 'Optima', '[{\"label\":\"Hyundai\",\"value\":\"6922ec3d38d37\",\"is_correct\":false},{\"label\":\"Kia\",\"value\":\"6922ec3d38d46\",\"is_correct\":true},{\"label\":\"Nissan\",\"value\":\"6922ec3d38d49\",\"is_correct\":false},{\"label\":\"Chevrolet\",\"value\":\"6922ec3d38d4b\",\"is_correct\":false}]', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 05:43:01', '2025-11-23 05:43:01');
INSERT INTO `questions` (`id`, `quiz_id`, `title`, `content`, `display_order`, `total_attempts`, `correct_attempts`, `total_attempts_level_one`, `correct_attempts_level_one`, `total_attempts_level_two`, `correct_attempts_level_two`, `total_attempts_level_three`, `correct_attempts_level_three`, `total_attempts_level_four`, `correct_attempts_level_four`, `created_at`, `updated_at`) VALUES
(1503, 77, 'Urus', '[{\"label\":\"Maserati\",\"value\":\"6922ec3d3b504\",\"is_correct\":false},{\"label\":\"Pagani\",\"value\":\"6922ec3d3b50f\",\"is_correct\":false},{\"label\":\"Ferrari\",\"value\":\"6922ec3d3b511\",\"is_correct\":false},{\"label\":\"Lamborghini\",\"value\":\"6922ec3d3b513\",\"is_correct\":true}]', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 05:43:01', '2025-11-23 05:43:01'),
(1504, 77, 'Model Y', '[{\"label\":\"Tata\",\"value\":\"6922ec3d3d00f\",\"is_correct\":false},{\"label\":\"Tesla\",\"value\":\"6922ec3d3d017\",\"is_correct\":true},{\"label\":\"Toyota\",\"value\":\"6922ec3d3d019\",\"is_correct\":false},{\"label\":\"Mini\",\"value\":\"6922ec3d3d01b\",\"is_correct\":false}]', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 05:43:01', '2025-11-23 05:43:01'),
(1505, 77, 'F1', '[{\"label\":\"Koenigsegg\",\"value\":\"6922ec3d3f8d4\",\"is_correct\":false},{\"label\":\"Pagani\",\"value\":\"6922ec3d3f8e5\",\"is_correct\":false},{\"label\":\"Aston Martin\",\"value\":\"6922ec3d3f8e9\",\"is_correct\":false},{\"label\":\"McLaren\",\"value\":\"6922ec3d3f8eb\",\"is_correct\":true}]', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 05:43:01', '2025-11-23 05:43:01'),
(1506, 77, 'SLK', '[{\"label\":\"Smart\",\"value\":\"6922ec3d41069\",\"is_correct\":false},{\"label\":\"Mercedes-Benz\",\"value\":\"6922ec3d41074\",\"is_correct\":true},{\"label\":\"Maxus\",\"value\":\"6922ec3d41077\",\"is_correct\":false},{\"label\":\"Acura\",\"value\":\"6922ec3d41079\",\"is_correct\":false}]', 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 05:43:01', '2025-11-23 05:43:01'),
(1507, 77, 'Escalade', '[{\"label\":\"Dodge\",\"value\":\"6922ec3d43141\",\"is_correct\":false},{\"label\":\"Buick\",\"value\":\"6922ec3d43150\",\"is_correct\":false},{\"label\":\"Cadillac\",\"value\":\"6922ec3d43153\",\"is_correct\":true},{\"label\":\"Triumph\",\"value\":\"6922ec3d43155\",\"is_correct\":false}]', 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 05:43:01', '2025-11-23 05:43:01'),
(1508, 77, 'Pajero', '[{\"label\":\"Mitsubishi\",\"value\":\"6922ec3d44650\",\"is_correct\":true},{\"label\":\"Ineos\",\"value\":\"6922ec3d4465a\",\"is_correct\":false},{\"label\":\"Lexus\",\"value\":\"6922ec3d4465c\",\"is_correct\":false},{\"label\":\"Infiniti\",\"value\":\"6922ec3d4465e\",\"is_correct\":false}]', 13, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 05:43:01', '2025-11-23 05:43:01'),
(1509, 77, 'Prius', '[{\"label\":\"Polestar\",\"value\":\"6922ec3d45c0e\",\"is_correct\":false},{\"label\":\"Toyota\",\"value\":\"6922ec3d45c18\",\"is_correct\":true},{\"label\":\"Volkswagen\",\"value\":\"6922ec3d45c1a\",\"is_correct\":false},{\"label\":\"Scion\",\"value\":\"6922ec3d45c1e\",\"is_correct\":false}]', 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 05:43:01', '2025-11-23 05:43:01'),
(1510, 77, 'Renegade', '[{\"label\":\"Honda\",\"value\":\"6922ec3d470b8\",\"is_correct\":false},{\"label\":\"Holden\",\"value\":\"6922ec3d470c1\",\"is_correct\":false},{\"label\":\"Jeep\",\"value\":\"6922ec3d470c4\",\"is_correct\":true},{\"label\":\"Renault\",\"value\":\"6922ec3d470c5\",\"is_correct\":false}]', 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 05:43:01', '2025-11-23 05:43:01'),
(1511, 78, 'Discovery', '[{\"label\":\"Volvo\",\"value\":\"69230945458c3\",\"is_correct\":false},{\"label\":\"International\",\"value\":\"69230945458c7\",\"is_correct\":false},{\"label\":\"Dacia\",\"value\":\"69230945458c8\",\"is_correct\":false},{\"label\":\"Land Rover\",\"value\":\"69230945458c9\",\"is_correct\":true}]', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 07:46:53', '2025-11-23 07:46:53'),
(1512, 78, 'Malibu', '[{\"label\":\"Proton\",\"value\":\"692309454851c\",\"is_correct\":false},{\"label\":\"Chevrolet\",\"value\":\"6923094548521\",\"is_correct\":true},{\"label\":\"Vauxhall\",\"value\":\"6923094548522\",\"is_correct\":false},{\"label\":\"Opel\",\"value\":\"6923094548524\",\"is_correct\":false}]', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 07:46:53', '2025-11-23 07:46:53'),
(1513, 78, 'Telluride', '[{\"label\":\"Kia\",\"value\":\"692309454921b\",\"is_correct\":true},{\"label\":\"Honda\",\"value\":\"6923094549221\",\"is_correct\":false},{\"label\":\"Toyota\",\"value\":\"6923094549222\",\"is_correct\":false},{\"label\":\"Hyundai\",\"value\":\"6923094549223\",\"is_correct\":false}]', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 07:46:53', '2025-11-23 07:46:53'),
(1514, 78, 'Enclave', '[{\"label\":\"Scion\",\"value\":\"692309454b152\",\"is_correct\":false},{\"label\":\"Buick\",\"value\":\"692309454b157\",\"is_correct\":true},{\"label\":\"Seat\",\"value\":\"692309454b158\",\"is_correct\":false},{\"label\":\"Dodge\",\"value\":\"692309454b159\",\"is_correct\":false}]', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 07:46:53', '2025-11-23 07:46:53'),
(1515, 78, 'Seal', '[{\"label\":\"BAC\",\"value\":\"692309454ba8e\",\"is_correct\":false},{\"label\":\"MG\",\"value\":\"692309454ba92\",\"is_correct\":false},{\"label\":\"BYD\",\"value\":\"692309454ba93\",\"is_correct\":true},{\"label\":\"DS\",\"value\":\"692309454ba94\",\"is_correct\":false}]', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 07:46:53', '2025-11-23 07:46:53'),
(1516, 78, 'C3', '[{\"label\":\"Citroen\",\"value\":\"692309454c307\",\"is_correct\":true},{\"label\":\"Audi\",\"value\":\"692309454c30b\",\"is_correct\":false},{\"label\":\"Cherry\",\"value\":\"692309454c30c\",\"is_correct\":false},{\"label\":\"Changan\",\"value\":\"692309454c30d\",\"is_correct\":false}]', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 07:46:53', '2025-11-23 07:46:53'),
(1517, 78, 'Granturismo', '[{\"label\":\"BMW\",\"value\":\"692309454cc67\",\"is_correct\":false},{\"label\":\"Maserati\",\"value\":\"692309454cc6b\",\"is_correct\":true},{\"label\":\"Alpine\",\"value\":\"692309454cc6c\",\"is_correct\":false},{\"label\":\"Bentley\",\"value\":\"692309454cc6e\",\"is_correct\":false}]', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 07:46:53', '2025-11-23 07:46:53'),
(1518, 78, 'Barracuda', '[{\"label\":\"Buick\",\"value\":\"692309454d55d\",\"is_correct\":false},{\"label\":\"Dodge\",\"value\":\"692309454d560\",\"is_correct\":false},{\"label\":\"Chevrolet\",\"value\":\"692309454d561\",\"is_correct\":false},{\"label\":\"Plymouth\",\"value\":\"692309454d562\",\"is_correct\":true}]', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 07:46:53', '2025-11-23 07:46:53'),
(1519, 78, 'Duster', '[{\"label\":\"Nissan\",\"value\":\"692309454dd53\",\"is_correct\":false},{\"label\":\"Datsun\",\"value\":\"692309454dd56\",\"is_correct\":false},{\"label\":\"Samsung\",\"value\":\"692309454dd57\",\"is_correct\":false},{\"label\":\"Dacia\",\"value\":\"692309454dd58\",\"is_correct\":true}]', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 07:46:53', '2025-11-23 07:46:53'),
(1520, 78, 'Trooper', '[{\"label\":\"Toyota\",\"value\":\"692309454e556\",\"is_correct\":false},{\"label\":\"Jeep\",\"value\":\"692309454e55a\",\"is_correct\":false},{\"label\":\"Isuzu\",\"value\":\"692309454e55b\",\"is_correct\":true},{\"label\":\"Mahindra\",\"value\":\"692309454e55c\",\"is_correct\":false}]', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 07:46:53', '2025-11-23 07:46:53'),
(1521, 78, 'Vanquish', '[{\"label\":\"Ferrari\",\"value\":\"692309454eef4\",\"is_correct\":false},{\"label\":\"Saleen\",\"value\":\"692309454eef8\",\"is_correct\":false},{\"label\":\"Aston Martin\",\"value\":\"692309454eef9\",\"is_correct\":true},{\"label\":\"Rolls-Royce\",\"value\":\"692309454eefa\",\"is_correct\":false}]', 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 07:46:53', '2025-11-23 07:46:53'),
(1522, 78, 'B2', '[{\"label\":\"Suzuki\",\"value\":\"692309454f91e\",\"is_correct\":false},{\"label\":\"Marussia\",\"value\":\"692309454f922\",\"is_correct\":true},{\"label\":\"Saab\",\"value\":\"692309454f923\",\"is_correct\":false},{\"label\":\"Jetour\",\"value\":\"692309454f924\",\"is_correct\":false}]', 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 07:46:53', '2025-11-23 07:46:53'),
(1523, 78, 'Octavia', '[{\"label\":\"Skoda\",\"value\":\"6923094550122\",\"is_correct\":true},{\"label\":\"Seat\",\"value\":\"6923094550126\",\"is_correct\":false},{\"label\":\"VinFast\",\"value\":\"6923094550127\",\"is_correct\":false},{\"label\":\"Opel\",\"value\":\"6923094550128\",\"is_correct\":false}]', 13, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 07:46:53', '2025-11-23 07:46:53'),
(1524, 78, 'Cybertruck', '[{\"label\":\"MG\",\"value\":\"6923094550b21\",\"is_correct\":false},{\"label\":\"Tesla\",\"value\":\"6923094550b25\",\"is_correct\":true},{\"label\":\"Ineos\",\"value\":\"6923094550b27\",\"is_correct\":false},{\"label\":\"Rimac\",\"value\":\"6923094550b28\",\"is_correct\":false}]', 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 07:46:53', '2025-11-23 07:46:53'),
(1525, 78, 'M5', '[{\"label\":\"McLaren\",\"value\":\"69230945515fa\",\"is_correct\":false},{\"label\":\"BYD\",\"value\":\"69230945515fd\",\"is_correct\":false},{\"label\":\"BMW\",\"value\":\"69230945515fe\",\"is_correct\":true},{\"label\":\"Maserati\",\"value\":\"69230945515ff\",\"is_correct\":false}]', 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 07:46:53', '2025-11-23 07:46:53'),
(1526, 79, 'Compass', '[{\"label\":\"Honda\",\"value\":\"69230e9a303e9\",\"is_correct\":false},{\"label\":\"Mitsubishi\",\"value\":\"69230e9a303ee\",\"is_correct\":false},{\"label\":\"Rover\",\"value\":\"69230e9a303ef\",\"is_correct\":false},{\"label\":\"Jeep\",\"value\":\"69230e9a303f0\",\"is_correct\":true}]', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 08:09:38', '2025-11-23 08:09:38'),
(1527, 79, 'Tahoe', '[{\"label\":\"Ford\",\"value\":\"69230e9a33817\",\"is_correct\":false},{\"label\":\"Chevrolet\",\"value\":\"69230e9a3381d\",\"is_correct\":true},{\"label\":\"GMC\",\"value\":\"69230e9a3381f\",\"is_correct\":false},{\"label\":\"Lincoln\",\"value\":\"69230e9a33820\",\"is_correct\":false}]', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 08:09:38', '2025-11-23 08:09:38'),
(1528, 79, 'Scorpio', '[{\"label\":\"Geely\",\"value\":\"69230e9a34494\",\"is_correct\":false},{\"label\":\"Mahindra\",\"value\":\"69230e9a34499\",\"is_correct\":true},{\"label\":\"TVR\",\"value\":\"69230e9a3449b\",\"is_correct\":false},{\"label\":\"Tata\",\"value\":\"69230e9a3449d\",\"is_correct\":false}]', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 08:09:38', '2025-11-23 08:09:38'),
(1529, 79, 'Ateca', '[{\"label\":\"Saab\",\"value\":\"69230e9a34fe1\",\"is_correct\":false},{\"label\":\"Seat\",\"value\":\"69230e9a34fe6\",\"is_correct\":true},{\"label\":\"Scion\",\"value\":\"69230e9a34fe7\",\"is_correct\":false},{\"label\":\"Lada\",\"value\":\"69230e9a34fe8\",\"is_correct\":false}]', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 08:09:38', '2025-11-23 08:09:38'),
(1530, 79, 'Monaro', '[{\"label\":\"Opel\",\"value\":\"69230e9a35bc8\",\"is_correct\":false},{\"label\":\"Fiat\",\"value\":\"69230e9a35bce\",\"is_correct\":false},{\"label\":\"Vauxhall\",\"value\":\"69230e9a35bd0\",\"is_correct\":true},{\"label\":\"Wiesmann\",\"value\":\"69230e9a35bd1\",\"is_correct\":false}]', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 08:09:38', '2025-11-23 08:09:38'),
(1531, 79, 'Carol', '[{\"label\":\"Kia\",\"value\":\"69230e9a36acf\",\"is_correct\":false},{\"label\":\"Mazda\",\"value\":\"69230e9a36ad5\",\"is_correct\":true},{\"label\":\"Carbon Motors\",\"value\":\"69230e9a36ad7\",\"is_correct\":false},{\"label\":\"Nissan\",\"value\":\"69230e9a36ad9\",\"is_correct\":false}]', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 08:09:38', '2025-11-23 08:09:38'),
(1532, 79, 'T2', '[{\"label\":\"Jetour\",\"value\":\"69230e9a37652\",\"is_correct\":true},{\"label\":\"Tata\",\"value\":\"69230e9a37657\",\"is_correct\":false},{\"label\":\"Peel\",\"value\":\"69230e9a37658\",\"is_correct\":false},{\"label\":\"Proton\",\"value\":\"69230e9a37659\",\"is_correct\":false}]', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 08:09:38', '2025-11-23 08:09:38'),
(1533, 79, 'Commodore', '[{\"label\":\"Isdera\",\"value\":\"69230e9a381d3\",\"is_correct\":false},{\"label\":\"BYD\",\"value\":\"69230e9a381d8\",\"is_correct\":false},{\"label\":\"Borgward\",\"value\":\"69230e9a381da\",\"is_correct\":false},{\"label\":\"Holden\",\"value\":\"69230e9a381dc\",\"is_correct\":true}]', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 08:09:38', '2025-11-23 08:09:38'),
(1534, 79, 'Elise', '[{\"label\":\"Ariel\",\"value\":\"69230e9a38db8\",\"is_correct\":false},{\"label\":\"Lotus\",\"value\":\"69230e9a38dbd\",\"is_correct\":true},{\"label\":\"Lola\",\"value\":\"69230e9a38dbe\",\"is_correct\":false},{\"label\":\"Opel\",\"value\":\"69230e9a38dbf\",\"is_correct\":false}]', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 08:09:38', '2025-11-23 08:09:38'),
(1535, 79, '4C', '[{\"label\":\"Alfa Romeo\",\"value\":\"69230e9a39a69\",\"is_correct\":true},{\"label\":\"Maserati\",\"value\":\"69230e9a39a70\",\"is_correct\":false},{\"label\":\"Abarth\",\"value\":\"69230e9a39a72\",\"is_correct\":false},{\"label\":\"Ginetta\",\"value\":\"69230e9a39a74\",\"is_correct\":false}]', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 08:09:38', '2025-11-23 08:09:38'),
(1536, 79, 'Sportage', '[{\"label\":\"Subaru\",\"value\":\"69230e9a3a61b\",\"is_correct\":false},{\"label\":\"Volkswagen\",\"value\":\"69230e9a3a61f\",\"is_correct\":false},{\"label\":\"Cupra\",\"value\":\"69230e9a3a620\",\"is_correct\":false},{\"label\":\"Kia\",\"value\":\"69230e9a3a621\",\"is_correct\":true}]', 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 08:09:38', '2025-11-23 08:09:38'),
(1537, 79, 'Griffith', '[{\"label\":\"Daihatsu\",\"value\":\"69230e9a3b117\",\"is_correct\":false},{\"label\":\"Renault\",\"value\":\"69230e9a3b11c\",\"is_correct\":false},{\"label\":\"Nissan\",\"value\":\"69230e9a3b11d\",\"is_correct\":false},{\"label\":\"TVR\",\"value\":\"69230e9a3b11e\",\"is_correct\":true}]', 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 08:09:38', '2025-11-23 08:09:38'),
(1538, 79, 'R8', '[{\"label\":\"Ferrari\",\"value\":\"69230e9a3bc62\",\"is_correct\":false},{\"label\":\"Audi\",\"value\":\"69230e9a3bc68\",\"is_correct\":true},{\"label\":\"McLaren\",\"value\":\"69230e9a3bc69\",\"is_correct\":false},{\"label\":\"Marussia\",\"value\":\"69230e9a3bc6b\",\"is_correct\":false}]', 13, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 08:09:38', '2025-11-23 08:09:38'),
(1539, 79, 'Cayenne', '[{\"label\":\"Peugeot\",\"value\":\"69230e9a3c74c\",\"is_correct\":false},{\"label\":\"Jaguar\",\"value\":\"69230e9a3c750\",\"is_correct\":false},{\"label\":\"Porsche\",\"value\":\"69230e9a3c752\",\"is_correct\":true},{\"label\":\"Polestar\",\"value\":\"69230e9a3c753\",\"is_correct\":false}]', 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 08:09:38', '2025-11-23 08:09:38'),
(1540, 79, 'Ghost', '[{\"label\":\"Rolls-Royce\",\"value\":\"69230e9a3d1c5\",\"is_correct\":true},{\"label\":\"Aston Martin\",\"value\":\"69230e9a3d1ca\",\"is_correct\":false},{\"label\":\"Bugatti\",\"value\":\"69230e9a3d1cb\",\"is_correct\":false},{\"label\":\"Lagonda\",\"value\":\"69230e9a3d1cc\",\"is_correct\":false}]', 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 08:09:38', '2025-11-23 08:09:38'),
(1541, 80, 'Passat', '[{\"label\":\"Mercury\",\"value\":\"6923124da2485\",\"is_correct\":false},{\"label\":\"Volkswagen\",\"value\":\"6923124da2489\",\"is_correct\":true},{\"label\":\"Saturn\",\"value\":\"6923124da248a\",\"is_correct\":false},{\"label\":\"Skoda\",\"value\":\"6923124da248b\",\"is_correct\":false}]', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 08:18:56', '2025-11-23 08:25:25'),
(1542, 80, 'Senna', '[{\"label\":\"Lotus\",\"value\":\"6923124da587e\",\"is_correct\":false},{\"label\":\"Mosler\",\"value\":\"6923124da5880\",\"is_correct\":false},{\"label\":\"Saleen\",\"value\":\"6923124da5881\",\"is_correct\":false},{\"label\":\"McLaren\",\"value\":\"6923124da5882\",\"is_correct\":true}]', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 08:18:56', '2025-11-23 08:25:25'),
(1543, 80, 'ZS', '[{\"label\":\"BMW\",\"value\":\"6923124da68d1\",\"is_correct\":false},{\"label\":\"MG\",\"value\":\"6923124da68d2\",\"is_correct\":true},{\"label\":\"BYD\",\"value\":\"6923124da68d4\",\"is_correct\":false},{\"label\":\"Haval\",\"value\":\"6923124da68d5\",\"is_correct\":false}]', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 08:18:56', '2025-11-23 08:25:25'),
(1544, 80, 'Mulsanne', '[{\"label\":\"Lagonda\",\"value\":\"6923124da7ba4\",\"is_correct\":false},{\"label\":\"Genesis\",\"value\":\"6923124da7ba7\",\"is_correct\":false},{\"label\":\"W Motors\",\"value\":\"6923124da7ba8\",\"is_correct\":false},{\"label\":\"Bentley\",\"value\":\"6923124da7ba9\",\"is_correct\":true}]', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 08:18:56', '2025-11-23 08:25:25'),
(1545, 80, 'Quattroporte', '[{\"label\":\"Pagani\",\"value\":\"6923124da8a53\",\"is_correct\":false},{\"label\":\"Ferrari\",\"value\":\"6923124da8a56\",\"is_correct\":false},{\"label\":\"Alfa Romeo\",\"value\":\"6923124da8a58\",\"is_correct\":false},{\"label\":\"Maserati\",\"value\":\"6923124da8a59\",\"is_correct\":true}]', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 08:18:56', '2025-11-23 08:25:25'),
(1546, 80, 'S cross', '[{\"label\":\"Suzuki\",\"value\":\"6923124da981b\",\"is_correct\":true},{\"label\":\"Mazda\",\"value\":\"6923124da981d\",\"is_correct\":false},{\"label\":\"Citroen\",\"value\":\"6923124da981e\",\"is_correct\":false},{\"label\":\"Opel\",\"value\":\"6923124da981f\",\"is_correct\":false}]', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 08:18:56', '2025-11-23 08:25:25'),
(1547, 80, 'Outback', '[{\"label\":\"Hyundai\",\"value\":\"6923124daa4ab\",\"is_correct\":false},{\"label\":\"Subaru\",\"value\":\"6923124daa4ad\",\"is_correct\":true},{\"label\":\"Honda\",\"value\":\"6923124daa4ae\",\"is_correct\":false},{\"label\":\"Toyota\",\"value\":\"6923124daa4af\",\"is_correct\":false}]', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 08:18:56', '2025-11-23 08:25:25'),
(1548, 80, 'Grenadier', '[{\"label\":\"Land Rover\",\"value\":\"6923124dab262\",\"is_correct\":false},{\"label\":\"International\",\"value\":\"6923124dab265\",\"is_correct\":false},{\"label\":\"Ineos\",\"value\":\"6923124dab267\",\"is_correct\":true},{\"label\":\"Jeep\",\"value\":\"6923124dab269\",\"is_correct\":false}]', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 08:18:56', '2025-11-23 08:25:25'),
(1549, 80, 'Yeti', '[{\"label\":\"Dacia\",\"value\":\"6923124dac4f7\",\"is_correct\":false},{\"label\":\"Mahindra\",\"value\":\"6923124dac4fa\",\"is_correct\":false},{\"label\":\"Lancia\",\"value\":\"6923124dac4fb\",\"is_correct\":false},{\"label\":\"Skoda\",\"value\":\"6923124dac4fc\",\"is_correct\":true}]', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 08:18:56', '2025-11-23 08:25:25'),
(1550, 80, 'Nano', '[{\"label\":\"Daewoo\",\"value\":\"6923124dad3eb\",\"is_correct\":false},{\"label\":\"Daihatsu\",\"value\":\"6923124dad3ed\",\"is_correct\":false},{\"label\":\"Tata\",\"value\":\"6923124dad3ef\",\"is_correct\":true},{\"label\":\"Wuling\",\"value\":\"6923124dad3f0\",\"is_correct\":false}]', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 08:25:25', '2025-11-23 08:25:25'),
(1551, 80, 'S7', '[{\"label\":\"Saleen\",\"value\":\"6923124dadc9c\",\"is_correct\":true},{\"label\":\"Caterham\",\"value\":\"6923124dadc9f\",\"is_correct\":false},{\"label\":\"Mercedes-Benz\",\"value\":\"6923124dadca0\",\"is_correct\":false},{\"label\":\"Peel\",\"value\":\"6923124dadca1\",\"is_correct\":false}]', 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 08:25:25', '2025-11-23 08:25:25'),
(1552, 80, 'Delta', '[{\"label\":\"Lancia\",\"value\":\"6923124dae657\",\"is_correct\":true},{\"label\":\"Fiat\",\"value\":\"6923124dae65a\",\"is_correct\":false},{\"label\":\"Volkswagen\",\"value\":\"6923124dae65b\",\"is_correct\":false},{\"label\":\"Suzuki\",\"value\":\"6923124dae65c\",\"is_correct\":false}]', 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 08:25:25', '2025-11-23 08:25:25'),
(1553, 80, 'Viper', '[{\"label\":\"Fisker\",\"value\":\"6923124daf018\",\"is_correct\":false},{\"label\":\"Mosler\",\"value\":\"6923124daf01b\",\"is_correct\":false},{\"label\":\"Noble\",\"value\":\"6923124daf01c\",\"is_correct\":false},{\"label\":\"Dodge\",\"value\":\"6923124daf01d\",\"is_correct\":true}]', 13, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 08:25:25', '2025-11-23 08:25:25'),
(1554, 80, '500', '[{\"label\":\"Peugeot\",\"value\":\"6923124dafe96\",\"is_correct\":false},{\"label\":\"LDV\",\"value\":\"6923124dafe9a\",\"is_correct\":false},{\"label\":\"Abarth\",\"value\":\"6923124dafe9b\",\"is_correct\":true},{\"label\":\"Force\",\"value\":\"6923124dafe9c\",\"is_correct\":false}]', 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 08:25:25', '2025-11-23 08:25:25'),
(1555, 80, 'Eclipse', '[{\"label\":\"Honda\",\"value\":\"6923124db09f2\",\"is_correct\":false},{\"label\":\"Infiniti\",\"value\":\"6923124db09f5\",\"is_correct\":false},{\"label\":\"Mitsubishi\",\"value\":\"6923124db09f7\",\"is_correct\":true},{\"label\":\"Acura\",\"value\":\"6923124db09f9\",\"is_correct\":false}]', 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 08:25:25', '2025-11-23 08:25:25'),
(1556, 81, 'Bronco', '[{\"label\":\"Suzuki\",\"value\":\"69233fb554737\",\"is_correct\":false},{\"label\":\"Chevrolet\",\"value\":\"69233fb554740\",\"is_correct\":false},{\"label\":\"Ford\",\"value\":\"69233fb554742\",\"is_correct\":true},{\"label\":\"Volkswagen\",\"value\":\"69233fb554745\",\"is_correct\":false}]', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 11:39:09', '2025-11-23 11:39:09'),
(1557, 81, 'Battista', '[{\"label\":\"Gumpert\",\"value\":\"69233fb55959a\",\"is_correct\":false},{\"label\":\"Pininfarina\",\"value\":\"69233fb5595a3\",\"is_correct\":true},{\"label\":\"Koenigsegg\",\"value\":\"69233fb5595a6\",\"is_correct\":false},{\"label\":\"Bugatti\",\"value\":\"69233fb5595a8\",\"is_correct\":false}]', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 11:39:09', '2025-11-23 11:39:09'),
(1558, 81, 'Escalade', '[{\"label\":\"Buick\",\"value\":\"69233fb55a76d\",\"is_correct\":false},{\"label\":\"GMC\",\"value\":\"69233fb55a774\",\"is_correct\":false},{\"label\":\"Dodge\",\"value\":\"69233fb55a776\",\"is_correct\":false},{\"label\":\"Cadillac\",\"value\":\"69233fb55a777\",\"is_correct\":true}]', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 11:39:09', '2025-11-23 11:39:09'),
(1559, 81, 'Ayla', '[{\"label\":\"Daewoo\",\"value\":\"69233fb55b501\",\"is_correct\":false},{\"label\":\"Daihatsu\",\"value\":\"69233fb55b508\",\"is_correct\":true},{\"label\":\"Renault\",\"value\":\"69233fb55b50a\",\"is_correct\":false},{\"label\":\"Dacia\",\"value\":\"69233fb55b50c\",\"is_correct\":false}]', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 11:39:09', '2025-11-23 11:39:09'),
(1560, 81, 'F type', '[{\"label\":\"Ferrari\",\"value\":\"69233fb55c4cf\",\"is_correct\":false},{\"label\":\"BMW\",\"value\":\"69233fb55c4d7\",\"is_correct\":false},{\"label\":\"Jaguar\",\"value\":\"69233fb55c4d9\",\"is_correct\":true},{\"label\":\"Porsche\",\"value\":\"69233fb55c4db\",\"is_correct\":false}]', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 11:39:09', '2025-11-23 11:39:09'),
(1561, 81, 'Pilot', '[{\"label\":\"Jeep\",\"value\":\"69233fb55d84a\",\"is_correct\":false},{\"label\":\"Kia\",\"value\":\"69233fb55d853\",\"is_correct\":false},{\"label\":\"Subaru\",\"value\":\"69233fb55d855\",\"is_correct\":false},{\"label\":\"Honda\",\"value\":\"69233fb55d857\",\"is_correct\":true}]', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 11:39:09', '2025-11-23 11:39:09'),
(1562, 81, 'VF7', '[{\"label\":\"Vauxhall\",\"value\":\"69233fb55e673\",\"is_correct\":false},{\"label\":\"VinFast\",\"value\":\"69233fb55e67b\",\"is_correct\":true},{\"label\":\"Volkswagen\",\"value\":\"69233fb55e67c\",\"is_correct\":false},{\"label\":\"Volvo\",\"value\":\"69233fb55e67e\",\"is_correct\":false}]', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 11:39:09', '2025-11-23 11:39:09'),
(1563, 81, 'Taraf', '[{\"label\":\"W Motors\",\"value\":\"69233fb55fb5c\",\"is_correct\":false},{\"label\":\"TVR\",\"value\":\"69233fb55fb62\",\"is_correct\":false},{\"label\":\"Lagonda\",\"value\":\"69233fb55fb65\",\"is_correct\":true},{\"label\":\"Lucid\",\"value\":\"69233fb55fb67\",\"is_correct\":false}]', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 11:39:09', '2025-11-23 11:39:09'),
(1564, 81, 'Storm', '[{\"label\":\"Lister\",\"value\":\"69233fb560cfa\",\"is_correct\":true},{\"label\":\"Fisker\",\"value\":\"69233fb560d03\",\"is_correct\":false},{\"label\":\"Spyker\",\"value\":\"69233fb560d05\",\"is_correct\":false},{\"label\":\"Mosler\",\"value\":\"69233fb560d07\",\"is_correct\":false}]', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 11:39:09', '2025-11-23 11:39:09'),
(1565, 81, 'Navigator', '[{\"label\":\"Toyota\",\"value\":\"69233fb561c75\",\"is_correct\":false},{\"label\":\"Lincoln\",\"value\":\"69233fb561c7d\",\"is_correct\":true},{\"label\":\"Jeep\",\"value\":\"69233fb561c7e\",\"is_correct\":false},{\"label\":\"Chrysler\",\"value\":\"69233fb561c80\",\"is_correct\":false}]', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 11:39:09', '2025-11-23 11:39:09'),
(1566, 81, 'NSX', '[{\"label\":\"Infiniti\",\"value\":\"69233fb562937\",\"is_correct\":false},{\"label\":\"Cadillac\",\"value\":\"69233fb56293e\",\"is_correct\":false},{\"label\":\"Cupra\",\"value\":\"69233fb562940\",\"is_correct\":false},{\"label\":\"Acura\",\"value\":\"69233fb562942\",\"is_correct\":true}]', 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 11:39:09', '2025-11-23 11:39:09'),
(1567, 81, 'Bentayga', '[{\"label\":\"Borgward\",\"value\":\"69233fb563527\",\"is_correct\":false},{\"label\":\"Bertone\",\"value\":\"69233fb56352e\",\"is_correct\":false},{\"label\":\"Bentley\",\"value\":\"69233fb563530\",\"is_correct\":true},{\"label\":\"Brabus\",\"value\":\"69233fb563532\",\"is_correct\":false}]', 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 11:39:09', '2025-11-23 11:39:09'),
(1568, 81, 'Gemera', '[{\"label\":\"Koenigsegg\",\"value\":\"69233fb564271\",\"is_correct\":true},{\"label\":\"Pagani\",\"value\":\"69233fb564282\",\"is_correct\":false},{\"label\":\"Rimac\",\"value\":\"69233fb564284\",\"is_correct\":false},{\"label\":\"Noble\",\"value\":\"69233fb564286\",\"is_correct\":false}]', 13, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 11:39:09', '2025-11-23 11:39:09'),
(1569, 81, 'Gen 2', '[{\"label\":\"Xaomi\",\"value\":\"69233fb565202\",\"is_correct\":false},{\"label\":\"Opel\",\"value\":\"69233fb56520a\",\"is_correct\":false},{\"label\":\"Proton\",\"value\":\"69233fb56520c\",\"is_correct\":true},{\"label\":\"Daewoo\",\"value\":\"69233fb56520e\",\"is_correct\":false}]', 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 11:39:09', '2025-11-23 11:39:09'),
(1570, 81, 'Rexton', '[{\"label\":\"Carbon Motors\",\"value\":\"69233fb566128\",\"is_correct\":false},{\"label\":\"Ssangyong\",\"value\":\"69233fb566130\",\"is_correct\":true},{\"label\":\"Ford\",\"value\":\"69233fb566132\",\"is_correct\":false},{\"label\":\"Geely\",\"value\":\"69233fb566134\",\"is_correct\":false}]', 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 11:39:09', '2025-11-23 11:39:09'),
(1571, 82, 'Bravo', '[{\"label\":\"BYD\",\"value\":\"692344f33b484\",\"is_correct\":false},{\"label\":\"Ariel\",\"value\":\"692344f33b488\",\"is_correct\":false},{\"label\":\"Fiat\",\"value\":\"692344f33b489\",\"is_correct\":true},{\"label\":\"Volkswagen\",\"value\":\"692344f33b48a\",\"is_correct\":false}]', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 12:01:31', '2025-11-23 12:01:31'),
(1572, 82, 'Voyager', '[{\"label\":\"Cadillac\",\"value\":\"692344f33fa8d\",\"is_correct\":false},{\"label\":\"Chrysler\",\"value\":\"692344f33fa92\",\"is_correct\":true},{\"label\":\"Lincoln\",\"value\":\"692344f33fa93\",\"is_correct\":false},{\"label\":\"GMC\",\"value\":\"692344f33fa94\",\"is_correct\":false}]', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 12:01:31', '2025-11-23 12:01:31'),
(1573, 82, 'Lykan Hypersport', '[{\"label\":\"Pininfarina\",\"value\":\"692344f340cbe\",\"is_correct\":false},{\"label\":\"Pagani\",\"value\":\"692344f340cc2\",\"is_correct\":false},{\"label\":\"W Motors\",\"value\":\"692344f340cc3\",\"is_correct\":true},{\"label\":\"Hennessey\",\"value\":\"692344f340cc4\",\"is_correct\":false}]', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 12:01:31', '2025-11-23 12:01:31'),
(1574, 82, 'H6', '[{\"label\":\"Hyundai\",\"value\":\"692344f3416f7\",\"is_correct\":false},{\"label\":\"Holden\",\"value\":\"692344f3416fb\",\"is_correct\":false},{\"label\":\"Hummer\",\"value\":\"692344f3416fc\",\"is_correct\":false},{\"label\":\"Hispano-Suiza\",\"value\":\"692344f3416fd\",\"is_correct\":true}]', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 12:01:31', '2025-11-23 12:01:31'),
(1575, 82, 'Corsa', '[{\"label\":\"Opel\",\"value\":\"692344f3422ee\",\"is_correct\":true},{\"label\":\"Cherry\",\"value\":\"692344f3422f2\",\"is_correct\":false},{\"label\":\"Skoda\",\"value\":\"692344f3422f3\",\"is_correct\":false},{\"label\":\"Renault\",\"value\":\"692344f3422f4\",\"is_correct\":false}]', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 12:01:31', '2025-11-23 12:01:31'),
(1576, 82, 'Aztec', '[{\"label\":\"Seat\",\"value\":\"692344f342dbc\",\"is_correct\":false},{\"label\":\"Mercury\",\"value\":\"692344f342dc0\",\"is_correct\":false},{\"label\":\"Pontiac\",\"value\":\"692344f342dc1\",\"is_correct\":true},{\"label\":\"Honda\",\"value\":\"692344f342dc2\",\"is_correct\":false}]', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 12:01:31', '2025-11-23 12:01:31'),
(1577, 82, 'D90', '[{\"label\":\"Maxus\",\"value\":\"692344f34393d\",\"is_correct\":true},{\"label\":\"Ssangyong\",\"value\":\"692344f343943\",\"is_correct\":false},{\"label\":\"Isuzu\",\"value\":\"692344f343945\",\"is_correct\":false},{\"label\":\"Volvo\",\"value\":\"692344f343947\",\"is_correct\":false}]', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 12:01:31', '2025-11-23 12:01:31'),
(1578, 82, 'Veloster', '[{\"label\":\"Saab\",\"value\":\"692344f3446d0\",\"is_correct\":false},{\"label\":\"Nissan\",\"value\":\"692344f3446d6\",\"is_correct\":false},{\"label\":\"Alfa Romeo\",\"value\":\"692344f3446d9\",\"is_correct\":false},{\"label\":\"Hyundai\",\"value\":\"692344f3446db\",\"is_correct\":true}]', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 12:01:31', '2025-11-23 12:01:31'),
(1579, 82, 'FR-S', '[{\"label\":\"Scion\",\"value\":\"692344f34546c\",\"is_correct\":true},{\"label\":\"Saleen\",\"value\":\"692344f345472\",\"is_correct\":false},{\"label\":\"VinFast\",\"value\":\"692344f345474\",\"is_correct\":false},{\"label\":\"Lexus\",\"value\":\"692344f345476\",\"is_correct\":false}]', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 12:01:31', '2025-11-23 12:01:31'),
(1580, 82, 'One', '[{\"label\":\"McLaren\",\"value\":\"692344f3461ac\",\"is_correct\":false},{\"label\":\"Polestar\",\"value\":\"692344f3461b1\",\"is_correct\":true},{\"label\":\"BAC\",\"value\":\"692344f3461b3\",\"is_correct\":false},{\"label\":\"Rimac\",\"value\":\"692344f3461b4\",\"is_correct\":false}]', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 12:01:31', '2025-11-23 12:01:31'),
(1581, 82, 'Gurkha', '[{\"label\":\"Suzuki\",\"value\":\"692344f346e39\",\"is_correct\":false},{\"label\":\"Mahindra\",\"value\":\"692344f346e3e\",\"is_correct\":false},{\"label\":\"Force\",\"value\":\"692344f346e41\",\"is_correct\":true},{\"label\":\"Tata\",\"value\":\"692344f346e42\",\"is_correct\":false}]', 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 12:01:31', '2025-11-23 12:01:31'),
(1582, 82, 'GV80', '[{\"label\":\"Geely\",\"value\":\"692344f347ca2\",\"is_correct\":false},{\"label\":\"LDV\",\"value\":\"692344f347ca7\",\"is_correct\":false},{\"label\":\"Genesis\",\"value\":\"692344f347caa\",\"is_correct\":true},{\"label\":\"Hongqi\",\"value\":\"692344f347cab\",\"is_correct\":false}]', 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 12:01:31', '2025-11-23 12:01:31'),
(1583, 82, 'Emira', '[{\"label\":\"Lotus\",\"value\":\"692344f348a34\",\"is_correct\":true},{\"label\":\"DS\",\"value\":\"692344f348a3a\",\"is_correct\":false},{\"label\":\"Proton\",\"value\":\"692344f348a3c\",\"is_correct\":false},{\"label\":\"Pontiac\",\"value\":\"692344f348a3d\",\"is_correct\":false}]', 13, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 12:01:31', '2025-11-23 12:01:31'),
(1584, 82, 'Giulia', '[{\"label\":\"Maserati\",\"value\":\"692344f34987e\",\"is_correct\":false},{\"label\":\"Abarth\",\"value\":\"692344f349884\",\"is_correct\":false},{\"label\":\"Ferrari\",\"value\":\"692344f349886\",\"is_correct\":false},{\"label\":\"Alfa Romeo\",\"value\":\"692344f349887\",\"is_correct\":true}]', 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 12:01:31', '2025-11-23 12:01:31'),
(1585, 82, 'Q60', '[{\"label\":\"Infiniti\",\"value\":\"692344f34ae3b\",\"is_correct\":true},{\"label\":\"Volvo\",\"value\":\"692344f34ae41\",\"is_correct\":false},{\"label\":\"Audi\",\"value\":\"692344f34ae44\",\"is_correct\":false},{\"label\":\"Oldsmobile\",\"value\":\"692344f34ae46\",\"is_correct\":false}]', 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 12:01:31', '2025-11-23 12:01:31'),
(1586, 83, 'Nevera', '[{\"label\":\"Nissan\",\"value\":\"69234b5333172\",\"is_correct\":false},{\"label\":\"Mitsubishi\",\"value\":\"69234b5333177\",\"is_correct\":false},{\"label\":\"Rimac\",\"value\":\"69234b5333179\",\"is_correct\":true},{\"label\":\"Ineos\",\"value\":\"69234b533317b\",\"is_correct\":false}]', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 12:15:23', '2025-11-23 12:28:43'),
(1587, 83, 'M600', '[{\"label\":\"Noble\",\"value\":\"69234b53392f7\",\"is_correct\":true},{\"label\":\"Mosler\",\"value\":\"69234b53392fb\",\"is_correct\":false},{\"label\":\"MG\",\"value\":\"69234b53392fd\",\"is_correct\":false},{\"label\":\"Mazda\",\"value\":\"69234b53392fe\",\"is_correct\":false}]', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 12:15:23', '2025-11-23 12:28:43'),
(1588, 83, 'Venom GT', '[{\"label\":\"Lotus\",\"value\":\"69234b533a388\",\"is_correct\":false},{\"label\":\"Hennessey\",\"value\":\"69234b533a38b\",\"is_correct\":true},{\"label\":\"Fisker\",\"value\":\"69234b533a38d\",\"is_correct\":false},{\"label\":\"Koenigsegg\",\"value\":\"69234b533a38e\",\"is_correct\":false}]', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 12:15:23', '2025-11-23 12:28:43'),
(1589, 83, 'G4', '[{\"label\":\"Caterham\",\"value\":\"69234b533c794\",\"is_correct\":false},{\"label\":\"BMW\",\"value\":\"69234b533c796\",\"is_correct\":false},{\"label\":\"Borgward\",\"value\":\"69234b533c797\",\"is_correct\":false},{\"label\":\"Ginetta\",\"value\":\"69234b533c798\",\"is_correct\":true}]', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 12:15:23', '2025-11-23 12:28:43'),
(1590, 83, '530', '[{\"label\":\"Lexus\",\"value\":\"69234b533da06\",\"is_correct\":false},{\"label\":\"Baojun\",\"value\":\"69234b533da08\",\"is_correct\":true},{\"label\":\"GWM\",\"value\":\"69234b533da09\",\"is_correct\":false},{\"label\":\"Jetour\",\"value\":\"69234b533da0a\",\"is_correct\":false}]', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 12:15:23', '2025-11-23 12:28:43'),
(1591, 83, 'Jolion', '[{\"label\":\"Haima\",\"value\":\"69234b533eab9\",\"is_correct\":false},{\"label\":\"Roewe\",\"value\":\"69234b533eabb\",\"is_correct\":false},{\"label\":\"Changan\",\"value\":\"69234b533eabc\",\"is_correct\":false},{\"label\":\"Haval\",\"value\":\"69234b533eabe\",\"is_correct\":true}]', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 12:15:23', '2025-11-23 12:28:43'),
(1592, 83, 'Nexon', '[{\"label\":\"Dacia\",\"value\":\"69234b533faea\",\"is_correct\":false},{\"label\":\"Tata\",\"value\":\"69234b533faed\",\"is_correct\":true},{\"label\":\"Lada\",\"value\":\"69234b533faef\",\"is_correct\":false},{\"label\":\"Nissan\",\"value\":\"69234b533faf0\",\"is_correct\":false}]', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 12:15:23', '2025-11-23 12:28:43'),
(1593, 83, 'Legacy', '[{\"label\":\"Citroen\",\"value\":\"69234b5340995\",\"is_correct\":false},{\"label\":\"Honda\",\"value\":\"69234b5340997\",\"is_correct\":false},{\"label\":\"Rover\",\"value\":\"69234b5340998\",\"is_correct\":false},{\"label\":\"Subaru\",\"value\":\"69234b5340999\",\"is_correct\":true}]', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 12:15:23', '2025-11-23 12:28:43'),
(1594, 83, 'Laguna', '[{\"label\":\"Chrysler\",\"value\":\"69234b5341b23\",\"is_correct\":false},{\"label\":\"Vauxhall\",\"value\":\"69234b5341b25\",\"is_correct\":false},{\"label\":\"Renault\",\"value\":\"69234b5341b27\",\"is_correct\":true},{\"label\":\"Acura\",\"value\":\"69234b5341b28\",\"is_correct\":false}]', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 12:15:23', '2025-11-23 12:28:43'),
(1595, 83, 'Legend', '[{\"label\":\"Honda\",\"value\":\"69234b5342b0d\",\"is_correct\":true},{\"label\":\"Isuzu\",\"value\":\"69234b5342b10\",\"is_correct\":false},{\"label\":\"HSV\",\"value\":\"69234b5342b11\",\"is_correct\":false},{\"label\":\"Lancia\",\"value\":\"69234b5342b12\",\"is_correct\":false}]', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 12:15:23', '2025-11-23 12:28:43'),
(1596, 83, 'Rocky', '[{\"label\":\"Marussia\",\"value\":\"69234b5343a79\",\"is_correct\":false},{\"label\":\"Mercury\",\"value\":\"69234b5343a7c\",\"is_correct\":false},{\"label\":\"Samsung\",\"value\":\"69234b5343a7d\",\"is_correct\":false},{\"label\":\"Daihatsu\",\"value\":\"69234b5343a7e\",\"is_correct\":true}]', 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 12:28:43', '2025-11-23 12:28:43'),
(1597, 83, 'Tivoli', '[{\"label\":\"Kia\",\"value\":\"69234b534446c\",\"is_correct\":false},{\"label\":\"Lagonda\",\"value\":\"69234b5344470\",\"is_correct\":false},{\"label\":\"Ssangyong\",\"value\":\"69234b5344471\",\"is_correct\":true},{\"label\":\"GWM\",\"value\":\"69234b5344472\",\"is_correct\":false}]', 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 12:28:43', '2025-11-23 12:28:43'),
(1598, 83, 'Kizashi', '[{\"label\":\"International\",\"value\":\"69234b53450b4\",\"is_correct\":false},{\"label\":\"Alpine\",\"value\":\"69234b53450ba\",\"is_correct\":false},{\"label\":\"Ariel\",\"value\":\"69234b53450bc\",\"is_correct\":false},{\"label\":\"Suzuki\",\"value\":\"69234b53450be\",\"is_correct\":true}]', 13, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 12:28:43', '2025-11-23 12:28:43'),
(1599, 83, '7', '[{\"label\":\"Peugeot\",\"value\":\"69234b5345ee4\",\"is_correct\":false},{\"label\":\"DS\",\"value\":\"69234b5345ee8\",\"is_correct\":true},{\"label\":\"Saleen\",\"value\":\"69234b5345ee9\",\"is_correct\":false},{\"label\":\"Aston Martin\",\"value\":\"69234b5345eeb\",\"is_correct\":false}]', 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 12:28:43', '2025-11-23 12:28:43'),
(1600, 83, 'Coolray', '[{\"label\":\"Geely\",\"value\":\"69234b53469ad\",\"is_correct\":true},{\"label\":\"LDV\",\"value\":\"69234b53469b1\",\"is_correct\":false},{\"label\":\"Haima\",\"value\":\"69234b53469b2\",\"is_correct\":false},{\"label\":\"Haval\",\"value\":\"69234b53469b3\",\"is_correct\":false}]', 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 12:28:43', '2025-11-23 12:28:43'),
(1601, 84, 'Formentor', '[{\"label\":\"Aston Martin\",\"value\":\"692350bf23e07\",\"is_correct\":false},{\"label\":\"Lotus\",\"value\":\"692350bf23e0b\",\"is_correct\":false},{\"label\":\"Cupra\",\"value\":\"692350bf23e0c\",\"is_correct\":true},{\"label\":\"Chrysler\",\"value\":\"692350bf23e0d\",\"is_correct\":false}]', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 12:51:51', '2025-11-23 12:51:51'),
(1602, 84, '3008', '[{\"label\":\"Peugeot\",\"value\":\"692350bf268f0\",\"is_correct\":true},{\"label\":\"Carbon\",\"value\":\"692350bf268f4\",\"is_correct\":false},{\"label\":\"Mini\",\"value\":\"692350bf268f5\",\"is_correct\":false},{\"label\":\"Mazda\",\"value\":\"692350bf268f6\",\"is_correct\":false}]', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 12:51:51', '2025-11-23 12:51:51'),
(1603, 84, 'H9', '[{\"label\":\"Hongqi\",\"value\":\"692350bf2725a\",\"is_correct\":true},{\"label\":\"Lister\",\"value\":\"692350bf2725e\",\"is_correct\":false},{\"label\":\"KTM\",\"value\":\"692350bf2725f\",\"is_correct\":false},{\"label\":\"Austin\",\"value\":\"692350bf27260\",\"is_correct\":false}]', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 12:51:51', '2025-11-23 12:51:51'),
(1604, 84, 'Mountaineer', '[{\"label\":\"Mitsubishi\",\"value\":\"692350bf27bf1\",\"is_correct\":false},{\"label\":\"Maxus\",\"value\":\"692350bf27bf5\",\"is_correct\":false},{\"label\":\"Land Rover\",\"value\":\"692350bf27bf6\",\"is_correct\":false},{\"label\":\"Mercury\",\"value\":\"692350bf27bf7\",\"is_correct\":true}]', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 12:51:51', '2025-11-23 12:51:51'),
(1605, 84, '900', '[{\"label\":\"Datsun\",\"value\":\"692350bf28599\",\"is_correct\":false},{\"label\":\"Saab\",\"value\":\"692350bf2859d\",\"is_correct\":true},{\"label\":\"Oldsmobile\",\"value\":\"692350bf2859e\",\"is_correct\":false},{\"label\":\"Mosler\",\"value\":\"692350bf2859f\",\"is_correct\":false}]', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 12:51:51', '2025-11-23 12:51:51'),
(1606, 84, 'Outlook', '[{\"label\":\"Seat\",\"value\":\"692350bf28ed0\",\"is_correct\":false},{\"label\":\"Subaru\",\"value\":\"692350bf28ed4\",\"is_correct\":false},{\"label\":\"Saturn\",\"value\":\"692350bf28ed5\",\"is_correct\":true},{\"label\":\"Suzuki\",\"value\":\"692350bf28ed7\",\"is_correct\":false}]', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 12:51:51', '2025-11-23 12:51:51'),
(1607, 84, 'Tiggo 7', '[{\"label\":\"Lola\",\"value\":\"692350bf29798\",\"is_correct\":false},{\"label\":\"Chery\",\"value\":\"692350bf2979c\",\"is_correct\":true},{\"label\":\"BAC\",\"value\":\"692350bf2979d\",\"is_correct\":false},{\"label\":\"Changan\",\"value\":\"692350bf2979e\",\"is_correct\":false}]', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 12:51:51', '2025-11-23 12:51:51'),
(1608, 84, 'Panther', '[{\"label\":\"Nissan\",\"value\":\"692350bf2a190\",\"is_correct\":false},{\"label\":\"Toyota\",\"value\":\"692350bf2a195\",\"is_correct\":false},{\"label\":\"Isuzu\",\"value\":\"692350bf2a196\",\"is_correct\":true},{\"label\":\"Subaru\",\"value\":\"692350bf2a197\",\"is_correct\":false}]', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 12:51:51', '2025-11-23 12:51:51'),
(1609, 84, 'Cala', '[{\"label\":\"Bertone\",\"value\":\"692350bf2ac35\",\"is_correct\":false},{\"label\":\"Italdesign\",\"value\":\"692350bf2ac3a\",\"is_correct\":true},{\"label\":\"Gumpert\",\"value\":\"692350bf2ac3b\",\"is_correct\":false},{\"label\":\"Isdera\",\"value\":\"692350bf2ac3c\",\"is_correct\":false}]', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 12:51:51', '2025-11-23 12:51:51'),
(1610, 84, 'Huayra', '[{\"label\":\"Pagani\",\"value\":\"692350bf2b519\",\"is_correct\":true},{\"label\":\"Koenigsegg\",\"value\":\"692350bf2b51d\",\"is_correct\":false},{\"label\":\"Bugatti\",\"value\":\"692350bf2b51f\",\"is_correct\":false},{\"label\":\"Rimac\",\"value\":\"692350bf2b520\",\"is_correct\":false}]', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 12:51:51', '2025-11-23 12:51:51'),
(1611, 84, 'Riva', '[{\"label\":\"Lancia\",\"value\":\"692350bf2be4b\",\"is_correct\":false},{\"label\":\"Dacia\",\"value\":\"692350bf2be4f\",\"is_correct\":false},{\"label\":\"Lada\",\"value\":\"692350bf2be50\",\"is_correct\":true},{\"label\":\"Lola\",\"value\":\"692350bf2be51\",\"is_correct\":false}]', 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 12:51:51', '2025-11-23 12:51:51'),
(1612, 84, 'Toronado', '[{\"label\":\"Oldsmobile\",\"value\":\"692350bf2c7bf\",\"is_correct\":true},{\"label\":\"Plymouth\",\"value\":\"692350bf2c7c2\",\"is_correct\":false},{\"label\":\"Buick\",\"value\":\"692350bf2c7c4\",\"is_correct\":false},{\"label\":\"Chevrolet\",\"value\":\"692350bf2c7c5\",\"is_correct\":false}]', 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 12:51:51', '2025-11-23 12:51:51'),
(1613, 84, 'Seven 620', '[{\"label\":\"Alpine\",\"value\":\"692350bf2d302\",\"is_correct\":false},{\"label\":\"Ariel\",\"value\":\"692350bf2d305\",\"is_correct\":false},{\"label\":\"Caterham\",\"value\":\"692350bf2d306\",\"is_correct\":true},{\"label\":\"Ginetta\",\"value\":\"692350bf2d307\",\"is_correct\":false}]', 13, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 12:51:51', '2025-11-23 12:51:51'),
(1614, 84, 'Mohave', '[{\"label\":\"Mazda\",\"value\":\"692350bf2dd16\",\"is_correct\":false},{\"label\":\"Kia\",\"value\":\"692350bf2dd19\",\"is_correct\":true},{\"label\":\"Mitsubishi\",\"value\":\"692350bf2dd1b\",\"is_correct\":false},{\"label\":\"Ssangyong\",\"value\":\"692350bf2dd1c\",\"is_correct\":false}]', 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 12:51:51', '2025-11-23 12:51:51'),
(1615, 84, 'Imperator 108i', '[{\"label\":\"Lucid\",\"value\":\"692350bf2e64e\",\"is_correct\":false},{\"label\":\"Isdera\",\"value\":\"692350bf2e653\",\"is_correct\":true},{\"label\":\"Hennessey\",\"value\":\"692350bf2e654\",\"is_correct\":false},{\"label\":\"Noble\",\"value\":\"692350bf2e656\",\"is_correct\":false}]', 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 12:51:51', '2025-11-23 12:51:51'),
(1616, 85, 'I', '{\"hint\":\"1\",\"answer\":\"I\",\"extra_match\":null,\"extra_hint\":null}', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 02:32:16', '2025-11-24 02:32:16'),
(1617, 85, 'II', '{\"hint\":\"2\",\"answer\":\"II\",\"extra_match\":null,\"extra_hint\":null}', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 02:32:16', '2025-11-24 02:32:16'),
(1618, 85, 'III', '{\"hint\":\"3\",\"answer\":\"III\",\"extra_match\":null,\"extra_hint\":null}', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 02:32:16', '2025-11-24 02:32:16'),
(1619, 85, 'IV', '{\"hint\":\"4\",\"answer\":\"IV\",\"extra_match\":null,\"extra_hint\":null}', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 02:32:16', '2025-11-24 02:32:16'),
(1620, 85, 'V', '{\"hint\":\"5\",\"answer\":\"V\",\"extra_match\":null,\"extra_hint\":null}', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 02:32:16', '2025-11-24 02:32:16'),
(1621, 85, 'VI', '{\"hint\":\"6\",\"answer\":\"VI\",\"extra_match\":null,\"extra_hint\":null}', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 02:32:16', '2025-11-24 02:32:16'),
(1622, 85, 'VII', '{\"hint\":\"7\",\"answer\":\"VII\",\"extra_match\":null,\"extra_hint\":null}', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 02:32:16', '2025-11-24 02:32:16'),
(1623, 85, 'VIII', '{\"hint\":\"8\",\"answer\":\"VIII\",\"extra_match\":null,\"extra_hint\":null}', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 02:32:16', '2025-11-24 02:32:16'),
(1624, 85, 'IX', '{\"hint\":\"9\",\"answer\":\"IX\",\"extra_match\":null,\"extra_hint\":null}', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 02:32:16', '2025-11-24 02:32:16'),
(1625, 85, 'X', '{\"hint\":\"10\",\"answer\":\"X\",\"extra_match\":null,\"extra_hint\":null}', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 02:32:16', '2025-11-24 02:32:16'),
(1626, 85, 'XI', '{\"hint\":\"11\",\"answer\":\"XI\",\"extra_match\":null,\"extra_hint\":null}', 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 02:32:16', '2025-11-24 02:32:16'),
(1627, 85, 'XII', '{\"hint\":\"12\",\"answer\":\"XII\",\"extra_match\":null,\"extra_hint\":null}', 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 02:32:16', '2025-11-24 02:32:16'),
(1628, 85, 'XIII', '{\"hint\":\"13\",\"answer\":\"XIII\",\"extra_match\":null,\"extra_hint\":null}', 13, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 02:32:16', '2025-11-24 02:32:16'),
(1629, 85, 'XIV', '{\"hint\":\"14\",\"answer\":\"XIV\",\"extra_match\":null,\"extra_hint\":null}', 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 02:32:16', '2025-11-24 02:32:16'),
(1630, 85, 'XV', '{\"hint\":\"15\",\"answer\":\"XV\",\"extra_match\":null,\"extra_hint\":null}', 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 02:32:16', '2025-11-24 02:32:16'),
(1631, 85, 'XVI', '{\"hint\":\"16\",\"answer\":\"XVI\",\"extra_match\":null,\"extra_hint\":null}', 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 02:32:16', '2025-11-24 02:32:16'),
(1632, 85, 'XVII', '{\"hint\":\"17\",\"answer\":\"XVII\",\"extra_match\":null,\"extra_hint\":null}', 17, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 02:32:16', '2025-11-24 02:32:16'),
(1633, 85, 'XVIII', '{\"hint\":\"18\",\"answer\":\"XVIII\",\"extra_match\":null,\"extra_hint\":null}', 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 02:32:16', '2025-11-24 02:32:16'),
(1634, 85, 'XIX', '{\"hint\":\"19\",\"answer\":\"XIX\",\"extra_match\":null,\"extra_hint\":null}', 19, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 02:32:16', '2025-11-24 02:32:16'),
(1635, 85, 'XX', '{\"hint\":\"20\",\"answer\":\"XX\",\"extra_match\":null,\"extra_hint\":null}', 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 02:32:16', '2025-11-24 02:32:16'),
(1636, 85, 'XXI', '{\"hint\":\"21\",\"answer\":\"XXI\",\"extra_match\":null,\"extra_hint\":null}', 21, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 02:32:16', '2025-11-24 02:32:16'),
(1637, 85, 'XXII', '{\"hint\":\"22\",\"answer\":\"XXII\",\"extra_match\":null,\"extra_hint\":null}', 22, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 02:32:16', '2025-11-24 02:32:16'),
(1638, 85, 'XXIII', '{\"hint\":\"23\",\"answer\":\"XXIII\",\"extra_match\":null,\"extra_hint\":null}', 23, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 02:32:16', '2025-11-24 02:32:16'),
(1639, 85, 'XXIV', '{\"hint\":\"24\",\"answer\":\"XXIV\",\"extra_match\":null,\"extra_hint\":null}', 24, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 02:32:16', '2025-11-24 02:32:16'),
(1640, 85, 'XXV', '{\"hint\":\"25\",\"answer\":\"XXV\",\"extra_match\":null,\"extra_hint\":null}', 25, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 02:32:16', '2025-11-24 02:32:16'),
(1641, 85, 'XXVI', '{\"hint\":\"26\",\"answer\":\"XXVI\",\"extra_match\":null,\"extra_hint\":null}', 26, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 02:32:16', '2025-11-24 02:32:16'),
(1642, 85, 'XXVII', '{\"hint\":\"27\",\"answer\":\"XXVII\",\"extra_match\":null,\"extra_hint\":null}', 27, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 02:32:16', '2025-11-24 02:32:16'),
(1643, 85, 'XXVIII', '{\"hint\":\"28\",\"answer\":\"XXVIII\",\"extra_match\":null,\"extra_hint\":null}', 28, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 02:32:16', '2025-11-24 02:32:16'),
(1644, 85, 'XXIX', '{\"hint\":\"29\",\"answer\":\"XXIX\",\"extra_match\":null,\"extra_hint\":null}', 29, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 02:32:16', '2025-11-24 02:32:16');
INSERT INTO `questions` (`id`, `quiz_id`, `title`, `content`, `display_order`, `total_attempts`, `correct_attempts`, `total_attempts_level_one`, `correct_attempts_level_one`, `total_attempts_level_two`, `correct_attempts_level_two`, `total_attempts_level_three`, `correct_attempts_level_three`, `total_attempts_level_four`, `correct_attempts_level_four`, `created_at`, `updated_at`) VALUES
(1645, 85, 'XXX', '{\"hint\":\"30\",\"answer\":\"XXX\",\"extra_match\":null,\"extra_hint\":null}', 30, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 02:32:16', '2025-11-24 02:32:16'),
(1646, 85, 'XXXI', '{\"hint\":\"31\",\"answer\":\"XXXI\",\"extra_match\":null,\"extra_hint\":null}', 31, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 02:32:16', '2025-11-24 02:32:16'),
(1647, 85, 'XXXII', '{\"hint\":\"32\",\"answer\":\"XXXII\",\"extra_match\":null,\"extra_hint\":null}', 32, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 02:32:16', '2025-11-24 02:32:16'),
(1648, 85, 'XXXIII', '{\"hint\":\"33\",\"answer\":\"XXXIII\",\"extra_match\":null,\"extra_hint\":null}', 33, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 02:32:16', '2025-11-24 02:32:16'),
(1649, 85, 'XXXIV', '{\"hint\":\"34\",\"answer\":\"XXXIV\",\"extra_match\":null,\"extra_hint\":null}', 34, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 02:32:16', '2025-11-24 02:32:16'),
(1650, 85, 'XXXV', '{\"hint\":\"35\",\"answer\":\"XXXV\",\"extra_match\":null,\"extra_hint\":null}', 35, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 02:32:16', '2025-11-24 02:32:16'),
(1651, 85, 'XXXVI', '{\"hint\":\"36\",\"answer\":\"XXXVI\",\"extra_match\":null,\"extra_hint\":null}', 36, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 02:32:16', '2025-11-24 02:32:16'),
(1652, 85, 'XXXVII', '{\"hint\":\"37\",\"answer\":\"XXXVII\",\"extra_match\":null,\"extra_hint\":null}', 37, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 02:32:16', '2025-11-24 02:32:16'),
(1653, 85, 'XXXVIII', '{\"hint\":\"38\",\"answer\":\"XXXVIII\",\"extra_match\":null,\"extra_hint\":null}', 38, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 02:32:16', '2025-11-24 02:32:16'),
(1654, 85, 'XXXIX', '{\"hint\":\"39\",\"answer\":\"XXXIX\",\"extra_match\":null,\"extra_hint\":null}', 39, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 02:32:16', '2025-11-24 02:32:16'),
(1655, 85, 'XL', '{\"hint\":\"40\",\"answer\":\"XL\",\"extra_match\":null,\"extra_hint\":null}', 40, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 02:32:16', '2025-11-24 02:32:16'),
(1656, 85, 'XLI', '{\"hint\":\"41\",\"answer\":\"XLI\",\"extra_match\":null,\"extra_hint\":null}', 41, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 02:32:16', '2025-11-24 02:32:16'),
(1657, 85, 'XLII', '{\"hint\":\"42\",\"answer\":\"XLII\",\"extra_match\":null,\"extra_hint\":null}', 42, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 02:32:16', '2025-11-24 02:32:16'),
(1658, 85, 'XLIII', '{\"hint\":\"43\",\"answer\":\"XLIII\",\"extra_match\":null,\"extra_hint\":null}', 43, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 02:38:24', '2025-11-24 02:38:24'),
(1659, 85, 'XLIV', '{\"hint\":\"44\",\"answer\":\"XLIV\",\"extra_match\":null,\"extra_hint\":null}', 44, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 02:38:24', '2025-11-24 02:38:24'),
(1660, 85, 'XLV', '{\"hint\":\"45\",\"answer\":\"XLV\",\"extra_match\":null,\"extra_hint\":null}', 45, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 02:38:24', '2025-11-24 02:38:24'),
(1661, 85, 'XLVI', '{\"hint\":\"46\",\"answer\":\"XLVI\",\"extra_match\":null,\"extra_hint\":null}', 46, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 02:38:24', '2025-11-24 02:38:24'),
(1662, 85, 'XLVII', '{\"hint\":\"47\",\"answer\":\"XLVII\",\"extra_match\":null,\"extra_hint\":null}', 47, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 02:38:24', '2025-11-24 02:38:24'),
(1663, 85, 'XLVIII', '{\"hint\":\"48\",\"answer\":\"XLVIII\",\"extra_match\":null,\"extra_hint\":null}', 48, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 02:38:24', '2025-11-24 02:38:24'),
(1664, 85, 'XLIX', '{\"hint\":\"49\",\"answer\":\"XLIX\",\"extra_match\":null,\"extra_hint\":null}', 49, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 02:38:24', '2025-11-24 02:38:24'),
(1665, 85, 'L', '{\"hint\":\"50\",\"answer\":\"L\",\"extra_match\":null,\"extra_hint\":null}', 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 02:38:24', '2025-11-24 02:38:24'),
(1666, 86, '2', '{\"hint\":null,\"answer\":\"2\",\"extra_match\":null,\"extra_hint\":null}', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 11:05:41', '2025-11-24 11:05:41'),
(1667, 86, '3', '{\"hint\":null,\"answer\":\"3\",\"extra_match\":null,\"extra_hint\":null}', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 11:05:41', '2025-11-24 11:05:41'),
(1668, 86, '5', '{\"hint\":null,\"answer\":\"5\",\"extra_match\":null,\"extra_hint\":null}', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 11:05:41', '2025-11-24 11:05:41'),
(1669, 86, '7', '{\"hint\":null,\"answer\":\"7\",\"extra_match\":null,\"extra_hint\":null}', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 11:05:41', '2025-11-24 11:05:41'),
(1670, 86, '11', '{\"hint\":null,\"answer\":\"11\",\"extra_match\":null,\"extra_hint\":null}', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 11:05:41', '2025-11-24 11:05:41'),
(1671, 86, '13', '{\"hint\":null,\"answer\":\"13\",\"extra_match\":null,\"extra_hint\":null}', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 11:05:41', '2025-11-24 11:05:41'),
(1672, 86, '17', '{\"hint\":null,\"answer\":\"17\",\"extra_match\":null,\"extra_hint\":null}', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 11:05:41', '2025-11-24 11:05:41'),
(1673, 86, '19', '{\"hint\":null,\"answer\":\"19\",\"extra_match\":null,\"extra_hint\":null}', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 11:05:41', '2025-11-24 11:05:41'),
(1674, 86, '23', '{\"hint\":null,\"answer\":\"23\",\"extra_match\":null,\"extra_hint\":null}', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 11:05:41', '2025-11-24 11:05:41'),
(1675, 86, '29', '{\"hint\":null,\"answer\":\"29\",\"extra_match\":null,\"extra_hint\":null}', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 11:05:41', '2025-11-24 11:05:41'),
(1676, 86, '31', '{\"hint\":null,\"answer\":\"31\",\"extra_match\":null,\"extra_hint\":null}', 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 11:05:41', '2025-11-24 11:05:41'),
(1677, 86, '37', '{\"hint\":null,\"answer\":\"37\",\"extra_match\":null,\"extra_hint\":null}', 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 11:05:41', '2025-11-24 11:05:41'),
(1678, 86, '41', '{\"hint\":null,\"answer\":\"41\",\"extra_match\":null,\"extra_hint\":null}', 13, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 11:05:41', '2025-11-24 11:05:41'),
(1679, 86, '43', '{\"hint\":null,\"answer\":\"43\",\"extra_match\":null,\"extra_hint\":null}', 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 11:05:41', '2025-11-24 11:05:41'),
(1680, 86, '47', '{\"hint\":null,\"answer\":\"47\",\"extra_match\":null,\"extra_hint\":null}', 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 11:05:41', '2025-11-24 11:05:41'),
(1681, 87, '0', '{\"hint\":null,\"answer\":\"0\",\"extra_match\":null,\"extra_hint\":null}', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 23:57:10', '2025-11-24 23:57:10'),
(1682, 87, '1', '{\"hint\":null,\"answer\":\"1\",\"extra_match\":null,\"extra_hint\":null}', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 23:57:10', '2025-11-24 23:57:10'),
(1683, 87, '1', '{\"hint\":null,\"answer\":\"1\",\"extra_match\":null,\"extra_hint\":null}', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 23:57:10', '2025-11-24 23:57:10'),
(1684, 87, '2', '{\"hint\":null,\"answer\":\"2\",\"extra_match\":null,\"extra_hint\":null}', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 23:57:10', '2025-11-24 23:57:10'),
(1685, 87, '3', '{\"hint\":null,\"answer\":\"3\",\"extra_match\":null,\"extra_hint\":null}', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 23:57:10', '2025-11-24 23:57:10'),
(1686, 87, '5', '{\"hint\":null,\"answer\":\"5\",\"extra_match\":null,\"extra_hint\":null}', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 23:57:10', '2025-11-24 23:57:10'),
(1687, 87, '8', '{\"hint\":null,\"answer\":\"8\",\"extra_match\":null,\"extra_hint\":null}', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 23:57:10', '2025-11-24 23:57:10'),
(1688, 87, '13', '{\"hint\":null,\"answer\":\"13\",\"extra_match\":null,\"extra_hint\":null}', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 23:57:10', '2025-11-24 23:57:10'),
(1689, 87, '21', '{\"hint\":null,\"answer\":\"21\",\"extra_match\":null,\"extra_hint\":null}', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 23:57:10', '2025-11-24 23:57:10'),
(1690, 87, '34', '{\"hint\":null,\"answer\":\"34\",\"extra_match\":null,\"extra_hint\":null}', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 23:57:10', '2025-11-24 23:57:10'),
(1691, 87, '55', '{\"hint\":null,\"answer\":\"55\",\"extra_match\":null,\"extra_hint\":null}', 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 23:57:10', '2025-11-24 23:57:10'),
(1692, 87, '89', '{\"hint\":null,\"answer\":\"89\",\"extra_match\":null,\"extra_hint\":null}', 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 23:57:10', '2025-11-24 23:57:10'),
(1693, 87, '144', '{\"hint\":null,\"answer\":\"144\",\"extra_match\":null,\"extra_hint\":null}', 13, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 23:57:10', '2025-11-24 23:57:10'),
(1694, 87, '233', '{\"hint\":null,\"answer\":\"233\",\"extra_match\":null,\"extra_hint\":null}', 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 23:57:10', '2025-11-24 23:57:10'),
(1695, 87, '377', '{\"hint\":null,\"answer\":\"377\",\"extra_match\":null,\"extra_hint\":null}', 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-24 23:57:10', '2025-11-24 23:57:10'),
(1696, 88, '1', '{\"hint\":\"1\",\"answer\":\"1\",\"extra_match\":null,\"extra_hint\":null}', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:03:30', '2025-11-25 00:03:30'),
(1697, 88, '4', '{\"hint\":\"2\",\"answer\":\"4\",\"extra_match\":null,\"extra_hint\":null}', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:03:30', '2025-11-25 00:03:30'),
(1698, 88, '9', '{\"hint\":\"3\",\"answer\":\"9\",\"extra_match\":null,\"extra_hint\":null}', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:03:30', '2025-11-25 00:03:30'),
(1699, 88, '16', '{\"hint\":\"4\",\"answer\":\"16\",\"extra_match\":null,\"extra_hint\":null}', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:03:30', '2025-11-25 00:03:30'),
(1700, 88, '25', '{\"hint\":\"5\",\"answer\":\"25\",\"extra_match\":null,\"extra_hint\":null}', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:03:30', '2025-11-25 00:03:30'),
(1701, 88, '36', '{\"hint\":\"6\",\"answer\":\"36\",\"extra_match\":null,\"extra_hint\":null}', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:03:30', '2025-11-25 00:03:30'),
(1702, 88, '49', '{\"hint\":\"7\",\"answer\":\"49\",\"extra_match\":null,\"extra_hint\":null}', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:03:30', '2025-11-25 00:03:30'),
(1703, 88, '64', '{\"hint\":\"8\",\"answer\":\"64\",\"extra_match\":null,\"extra_hint\":null}', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:03:30', '2025-11-25 00:03:30'),
(1704, 88, '81', '{\"hint\":\"9\",\"answer\":\"81\",\"extra_match\":null,\"extra_hint\":null}', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:03:30', '2025-11-25 00:03:30'),
(1705, 88, '100', '{\"hint\":\"10\",\"answer\":\"100\",\"extra_match\":null,\"extra_hint\":null}', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:03:30', '2025-11-25 00:03:30'),
(1706, 88, '121', '{\"hint\":\"11\",\"answer\":\"121\",\"extra_match\":null,\"extra_hint\":null}', 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:03:30', '2025-11-25 00:03:30'),
(1707, 88, '144', '{\"hint\":\"12\",\"answer\":\"144\",\"extra_match\":null,\"extra_hint\":null}', 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:03:30', '2025-11-25 00:03:30'),
(1708, 88, '169', '{\"hint\":\"13\",\"answer\":\"169\",\"extra_match\":null,\"extra_hint\":null}', 13, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:03:30', '2025-11-25 00:03:30'),
(1709, 88, '196', '{\"hint\":\"14\",\"answer\":\"196\",\"extra_match\":null,\"extra_hint\":null}', 14, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:03:30', '2025-11-25 00:03:30'),
(1710, 88, '225', '{\"hint\":\"15\",\"answer\":\"225\",\"extra_match\":null,\"extra_hint\":null}', 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:03:30', '2025-11-25 00:03:30'),
(1711, 88, '256', '{\"hint\":\"16\",\"answer\":\"256\",\"extra_match\":null,\"extra_hint\":null}', 16, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:03:30', '2025-11-25 00:03:30'),
(1712, 88, '289', '{\"hint\":\"17\",\"answer\":\"289\",\"extra_match\":null,\"extra_hint\":null}', 17, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:03:30', '2025-11-25 00:03:30'),
(1713, 88, '324', '{\"hint\":\"18\",\"answer\":\"324\",\"extra_match\":null,\"extra_hint\":null}', 18, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:03:30', '2025-11-25 00:03:30'),
(1714, 88, '361', '{\"hint\":\"19\",\"answer\":\"361\",\"extra_match\":null,\"extra_hint\":null}', 19, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:03:30', '2025-11-25 00:03:30'),
(1715, 88, '400', '{\"hint\":\"20\",\"answer\":\"400\",\"extra_match\":null,\"extra_hint\":null}', 20, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:03:30', '2025-11-25 00:03:30'),
(1716, 89, '1', '{\"hint\":\"1\",\"answer\":\"1\",\"extra_match\":null,\"extra_hint\":null}', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:06:10', '2025-11-25 00:06:10'),
(1717, 89, '8', '{\"hint\":\"2\",\"answer\":\"8\",\"extra_match\":null,\"extra_hint\":null}', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:06:10', '2025-11-25 00:06:10'),
(1718, 89, '27', '{\"hint\":\"3\",\"answer\":\"27\",\"extra_match\":null,\"extra_hint\":null}', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:06:10', '2025-11-25 00:06:10'),
(1719, 89, '64', '{\"hint\":\"4\",\"answer\":\"64\",\"extra_match\":null,\"extra_hint\":null}', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:06:10', '2025-11-25 00:06:10'),
(1720, 89, '125', '{\"hint\":\"5\",\"answer\":\"125\",\"extra_match\":null,\"extra_hint\":null}', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:06:10', '2025-11-25 00:06:10'),
(1721, 89, '216', '{\"hint\":\"6\",\"answer\":\"216\",\"extra_match\":null,\"extra_hint\":null}', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:06:10', '2025-11-25 00:06:10'),
(1722, 89, '343', '{\"hint\":\"7\",\"answer\":\"343\",\"extra_match\":null,\"extra_hint\":null}', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:06:10', '2025-11-25 00:06:10'),
(1723, 89, '512', '{\"hint\":\"8\",\"answer\":\"512\",\"extra_match\":null,\"extra_hint\":null}', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:06:10', '2025-11-25 00:06:10'),
(1724, 89, '729', '{\"hint\":\"9\",\"answer\":\"729\",\"extra_match\":null,\"extra_hint\":null}', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:06:10', '2025-11-25 00:06:10'),
(1725, 89, '1000', '{\"hint\":\"10\",\"answer\":\"1000\",\"extra_match\":null,\"extra_hint\":null}', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:06:10', '2025-11-25 00:06:10'),
(1726, 90, 'What is 2 + 3?', '[{\"label\":\"4\",\"value\":\"692544e82d014\",\"is_correct\":false},{\"label\":\"5\",\"value\":\"692544e82d018\",\"is_correct\":true},{\"label\":\"6\",\"value\":\"692544e82d01a\",\"is_correct\":false},{\"label\":\"3\",\"value\":\"692544e82d01b\",\"is_correct\":false}]', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:24:44', '2025-11-25 00:25:52'),
(1727, 90, 'What is 7 − 4?', '[{\"label\":\"2\",\"value\":\"692544e830013\",\"is_correct\":false},{\"label\":\"5\",\"value\":\"692544e830016\",\"is_correct\":false},{\"label\":\"3\",\"value\":\"692544e830018\",\"is_correct\":true},{\"label\":\"6\",\"value\":\"692544e83001a\",\"is_correct\":false}]', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:24:44', '2025-11-25 00:25:52'),
(1728, 90, 'What is 5 × 2?', '[{\"label\":\"7\",\"value\":\"692544e831741\",\"is_correct\":false},{\"label\":\"10\",\"value\":\"692544e831743\",\"is_correct\":true},{\"label\":\"12\",\"value\":\"692544e831745\",\"is_correct\":false},{\"label\":\"5\",\"value\":\"692544e831746\",\"is_correct\":false}]', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:24:44', '2025-11-25 00:25:52'),
(1729, 90, 'What is 12 ÷ 3?', '[{\"label\":\"2\",\"value\":\"692544e8327b1\",\"is_correct\":false},{\"label\":\"3\",\"value\":\"692544e8327b3\",\"is_correct\":false},{\"label\":\"4\",\"value\":\"692544e8327b4\",\"is_correct\":true},{\"label\":\"6\",\"value\":\"692544e8327b5\",\"is_correct\":false}]', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:24:44', '2025-11-25 00:25:52'),
(1730, 90, 'What is the next number? 2, 4, 6, 8, …', '[{\"label\":\"9\",\"value\":\"692544e83363f\",\"is_correct\":false},{\"label\":\"10\",\"value\":\"692544e833642\",\"is_correct\":true},{\"label\":\"11\",\"value\":\"692544e833643\",\"is_correct\":false},{\"label\":\"12\",\"value\":\"692544e833644\",\"is_correct\":false}]', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:24:44', '2025-11-25 00:25:52'),
(1731, 90, 'Which is an even number?', '[{\"label\":\"9\",\"value\":\"692544e83454b\",\"is_correct\":false},{\"label\":\"11\",\"value\":\"692544e83454d\",\"is_correct\":false},{\"label\":\"14\",\"value\":\"692544e83454f\",\"is_correct\":true},{\"label\":\"7\",\"value\":\"692544e834550\",\"is_correct\":false}]', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:24:44', '2025-11-25 00:25:52'),
(1732, 90, '3 + 6 = ?', '[{\"label\":\"12\",\"value\":\"692544e835687\",\"is_correct\":false},{\"label\":\"9\",\"value\":\"692544e835689\",\"is_correct\":true},{\"label\":\"18\",\"value\":\"692544e83568a\",\"is_correct\":false},{\"label\":\"6\",\"value\":\"692544e83568b\",\"is_correct\":false}]', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:24:44', '2025-11-25 00:25:52'),
(1733, 90, 'Which is greater?', '[{\"label\":\"9\",\"value\":\"692544e83644e\",\"is_correct\":true},{\"label\":\"4\",\"value\":\"692544e836450\",\"is_correct\":false},{\"label\":\"8\",\"value\":\"692544e836451\",\"is_correct\":false},{\"label\":\"7\",\"value\":\"692544e836452\",\"is_correct\":false}]', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:24:44', '2025-11-25 00:25:52'),
(1734, 90, 'What is 9 − 2?', '[{\"label\":\"9\",\"value\":\"692544e837228\",\"is_correct\":false},{\"label\":\"7\",\"value\":\"692544e83722b\",\"is_correct\":true},{\"label\":\"5\",\"value\":\"692544e83722c\",\"is_correct\":false},{\"label\":\"4\",\"value\":\"692544e83722d\",\"is_correct\":false}]', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:24:44', '2025-11-25 00:25:52'),
(1735, 90, 'What is 1 more than 12?', '[{\"label\":\"11\",\"value\":\"692544e838051\",\"is_correct\":false},{\"label\":\"12\",\"value\":\"692544e838054\",\"is_correct\":false},{\"label\":\"13\",\"value\":\"692544e838055\",\"is_correct\":true},{\"label\":\"14\",\"value\":\"692544e838056\",\"is_correct\":false}]', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:24:44', '2025-11-25 00:25:52'),
(1736, 91, 'What is 8 × 2?', '[{\"label\":\"14\",\"value\":\"692545d39e36c\",\"is_correct\":false},{\"label\":\"10\",\"value\":\"692545d39e373\",\"is_correct\":false},{\"label\":\"16\",\"value\":\"692545d39e375\",\"is_correct\":true},{\"label\":\"18\",\"value\":\"692545d39e378\",\"is_correct\":false}]', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:29:47', '2025-11-25 00:29:47'),
(1737, 91, '15 ÷ 3 = ?', '[{\"label\":\"5\",\"value\":\"692545d3a0da3\",\"is_correct\":true},{\"label\":\"4\",\"value\":\"692545d3a0da7\",\"is_correct\":false},{\"label\":\"6\",\"value\":\"692545d3a0da8\",\"is_correct\":false},{\"label\":\"3\",\"value\":\"692545d3a0da9\",\"is_correct\":false}]', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:29:47', '2025-11-25 00:29:47'),
(1738, 91, 'Which is a prime number?', '[{\"label\":\"10\",\"value\":\"692545d3a165c\",\"is_correct\":false},{\"label\":\"15\",\"value\":\"692545d3a165f\",\"is_correct\":false},{\"label\":\"17\",\"value\":\"692545d3a1661\",\"is_correct\":true},{\"label\":\"21\",\"value\":\"692545d3a1662\",\"is_correct\":false}]', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:29:47', '2025-11-25 00:29:47'),
(1739, 91, 'What is the next number? 5, 10, 15, 20, …', '[{\"label\":\"21\",\"value\":\"692545d3a207a\",\"is_correct\":false},{\"label\":\"24\",\"value\":\"692545d3a207d\",\"is_correct\":false},{\"label\":\"25\",\"value\":\"692545d3a207e\",\"is_correct\":true},{\"label\":\"30\",\"value\":\"692545d3a207f\",\"is_correct\":false}]', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:29:47', '2025-11-25 00:29:47'),
(1740, 91, '14 + 5 = ?', '[{\"label\":\"18\",\"value\":\"692545d3a2f92\",\"is_correct\":false},{\"label\":\"19\",\"value\":\"692545d3a2f96\",\"is_correct\":true},{\"label\":\"20\",\"value\":\"692545d3a2f97\",\"is_correct\":false},{\"label\":\"21\",\"value\":\"692545d3a2f99\",\"is_correct\":false}]', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:29:47', '2025-11-25 00:29:47'),
(1741, 91, '20 − 7 = ?', '[{\"label\":\"12\",\"value\":\"692545d3a39a5\",\"is_correct\":false},{\"label\":\"13\",\"value\":\"692545d3a39a8\",\"is_correct\":true},{\"label\":\"15\",\"value\":\"692545d3a39a9\",\"is_correct\":false},{\"label\":\"14\",\"value\":\"692545d3a39aa\",\"is_correct\":false}]', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:29:47', '2025-11-25 00:29:47'),
(1742, 91, '9 × 3 = ?', '[{\"label\":\"27\",\"value\":\"692545d3a4846\",\"is_correct\":true},{\"label\":\"21\",\"value\":\"692545d3a4849\",\"is_correct\":false},{\"label\":\"24\",\"value\":\"692545d3a484a\",\"is_correct\":false},{\"label\":\"18\",\"value\":\"692545d3a484b\",\"is_correct\":false}]', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:29:47', '2025-11-25 00:29:47'),
(1743, 91, 'What is the square of 4?', '[{\"label\":\"12\",\"value\":\"692545d3a50a0\",\"is_correct\":false},{\"label\":\"14\",\"value\":\"692545d3a50a4\",\"is_correct\":false},{\"label\":\"16\",\"value\":\"692545d3a50a5\",\"is_correct\":true},{\"label\":\"20\",\"value\":\"692545d3a50a6\",\"is_correct\":false}]', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:29:47', '2025-11-25 00:29:47'),
(1744, 91, 'Which fraction is largest?', '[{\"label\":\"1\\/2\",\"value\":\"692545d3a59b1\",\"is_correct\":true},{\"label\":\"1\\/3\",\"value\":\"692545d3a59b4\",\"is_correct\":false},{\"label\":\"1\\/4\",\"value\":\"692545d3a59b5\",\"is_correct\":false},{\"label\":\"1\\/5\",\"value\":\"692545d3a59b6\",\"is_correct\":false}]', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:29:47', '2025-11-25 00:29:47'),
(1745, 91, '18 ÷ 2 = ?', '[{\"label\":\"9\",\"value\":\"692545d3a65d5\",\"is_correct\":true},{\"label\":\"8\",\"value\":\"692545d3a65da\",\"is_correct\":false},{\"label\":\"6\",\"value\":\"692545d3a65dc\",\"is_correct\":false},{\"label\":\"12\",\"value\":\"692545d3a65de\",\"is_correct\":false}]', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:29:47', '2025-11-25 00:29:47'),
(1746, 92, '25 + 18 = ?', '[{\"label\":\"43\",\"value\":\"6925536aaaca4\",\"is_correct\":true},{\"label\":\"41\",\"value\":\"6925536aaaca8\",\"is_correct\":false},{\"label\":\"40\",\"value\":\"6925536aaaca9\",\"is_correct\":false},{\"label\":\"39\",\"value\":\"6925536aaacab\",\"is_correct\":false}]', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:40:32', '2025-11-25 01:27:46'),
(1747, 92, '36 ÷ 4 = ?', '[{\"label\":\"8\",\"value\":\"6925536aae26c\",\"is_correct\":false},{\"label\":\"9\",\"value\":\"6925536aae26f\",\"is_correct\":true},{\"label\":\"7\",\"value\":\"6925536aae271\",\"is_correct\":false},{\"label\":\"6\",\"value\":\"6925536aae272\",\"is_correct\":false}]', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:40:32', '2025-11-25 01:27:46'),
(1748, 92, 'What comes next: 3, 6, 12, 24, …', '[{\"label\":\"36\",\"value\":\"6925536aaf666\",\"is_correct\":false},{\"label\":\"48\",\"value\":\"6925536aaf669\",\"is_correct\":true},{\"label\":\"30\",\"value\":\"6925536aaf66a\",\"is_correct\":false},{\"label\":\"18\",\"value\":\"6925536aaf66b\",\"is_correct\":false}]', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:40:32', '2025-11-25 01:27:46'),
(1749, 92, 'Square of 7?', '[{\"label\":\"42\",\"value\":\"6925536ab0657\",\"is_correct\":false},{\"label\":\"47\",\"value\":\"6925536ab0659\",\"is_correct\":false},{\"label\":\"49\",\"value\":\"6925536ab065b\",\"is_correct\":true},{\"label\":\"52\",\"value\":\"6925536ab065c\",\"is_correct\":false}]', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:40:32', '2025-11-25 01:27:46'),
(1750, 92, 'Cube of 3?', '[{\"label\":\"27\",\"value\":\"6925536ab195c\",\"is_correct\":true},{\"label\":\"18\",\"value\":\"6925536ab195e\",\"is_correct\":false},{\"label\":\"9\",\"value\":\"6925536ab1960\",\"is_correct\":false},{\"label\":\"36\",\"value\":\"6925536ab1961\",\"is_correct\":false}]', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:40:32', '2025-11-25 01:27:46'),
(1751, 92, '45 − 19 = ?', '[{\"label\":\"24\",\"value\":\"6925536ab29bc\",\"is_correct\":false},{\"label\":\"26\",\"value\":\"6925536ab29be\",\"is_correct\":true},{\"label\":\"28\",\"value\":\"6925536ab29bf\",\"is_correct\":false},{\"label\":\"31\",\"value\":\"6925536ab29c0\",\"is_correct\":false}]', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:40:32', '2025-11-25 01:27:46'),
(1752, 92, 'Which is composite?', '[{\"label\":\"2\",\"value\":\"6925536ab3814\",\"is_correct\":false},{\"label\":\"3\",\"value\":\"6925536ab3817\",\"is_correct\":false},{\"label\":\"11\",\"value\":\"6925536ab3819\",\"is_correct\":false},{\"label\":\"15\",\"value\":\"6925536ab381a\",\"is_correct\":true}]', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:40:32', '2025-11-25 01:27:46'),
(1753, 92, '5² + 2² = ?', '[{\"label\":\"21\",\"value\":\"6925536ab4a1a\",\"is_correct\":false},{\"label\":\"29\",\"value\":\"6925536ab4a1f\",\"is_correct\":true},{\"label\":\"25\",\"value\":\"6925536ab4a21\",\"is_correct\":false},{\"label\":\"20\",\"value\":\"6925536ab4a23\",\"is_correct\":false}]', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:40:32', '2025-11-25 01:27:46'),
(1754, 92, '60% of 50 = ?', '[{\"label\":\"35\",\"value\":\"6925536ab5b61\",\"is_correct\":false},{\"label\":\"30\",\"value\":\"6925536ab5b64\",\"is_correct\":true},{\"label\":\"25\",\"value\":\"6925536ab5b65\",\"is_correct\":false},{\"label\":\"20\",\"value\":\"6925536ab5b67\",\"is_correct\":false}]', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:40:32', '2025-11-25 01:27:46'),
(1755, 92, '100 − 37 = ?', '[{\"label\":\"63\",\"value\":\"6925536ab6a10\",\"is_correct\":true},{\"label\":\"65\",\"value\":\"6925536ab6a12\",\"is_correct\":false},{\"label\":\"67\",\"value\":\"6925536ab6a13\",\"is_correct\":false},{\"label\":\"73\",\"value\":\"6925536ab6a14\",\"is_correct\":false}]', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:40:32', '2025-11-25 01:27:46'),
(1756, 93, '18 × 7 = ?', '[{\"label\":\"126\",\"value\":\"692553cbf3526\",\"is_correct\":true},{\"label\":\"130\",\"value\":\"692553cbf3529\",\"is_correct\":false},{\"label\":\"118\",\"value\":\"692553cbf352b\",\"is_correct\":false},{\"label\":\"112\",\"value\":\"692553cbf352c\",\"is_correct\":false}]', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:48:20', '2025-11-25 01:29:24'),
(1757, 93, '96 ÷ 12 = ?', '[{\"label\":\"6\",\"value\":\"692553cc026c8\",\"is_correct\":false},{\"label\":\"7\",\"value\":\"692553cc026cb\",\"is_correct\":false},{\"label\":\"8\",\"value\":\"692553cc026cc\",\"is_correct\":true},{\"label\":\"5\",\"value\":\"692553cc026cd\",\"is_correct\":false}]', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:48:20', '2025-11-25 01:29:24'),
(1758, 93, 'Next term: 10, 13, 16, 19, …', '[{\"label\":\"22\",\"value\":\"692553cc036b3\",\"is_correct\":true},{\"label\":\"23\",\"value\":\"692553cc036b6\",\"is_correct\":false},{\"label\":\"24\",\"value\":\"692553cc036b7\",\"is_correct\":false},{\"label\":\"25\",\"value\":\"692553cc036b8\",\"is_correct\":false}]', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:48:20', '2025-11-25 01:29:24'),
(1759, 93, '√169 = ?', '[{\"label\":\"11\",\"value\":\"692553cc0462e\",\"is_correct\":false},{\"label\":\"12\",\"value\":\"692553cc04630\",\"is_correct\":false},{\"label\":\"13\",\"value\":\"692553cc04632\",\"is_correct\":true},{\"label\":\"14\",\"value\":\"692553cc04633\",\"is_correct\":false}]', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:48:20', '2025-11-25 01:29:24'),
(1760, 93, '30% of 90 = ?', '[{\"label\":\"27\",\"value\":\"692553cc05814\",\"is_correct\":true},{\"label\":\"30\",\"value\":\"692553cc05818\",\"is_correct\":false},{\"label\":\"25\",\"value\":\"692553cc0581a\",\"is_correct\":false},{\"label\":\"20\",\"value\":\"692553cc0581b\",\"is_correct\":false}]', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:48:20', '2025-11-25 01:29:24'),
(1761, 93, '15 × 15 = ?', '[{\"label\":\"200\",\"value\":\"692553cc0672d\",\"is_correct\":false},{\"label\":\"215\",\"value\":\"692553cc06731\",\"is_correct\":false},{\"label\":\"225\",\"value\":\"692553cc06732\",\"is_correct\":true},{\"label\":\"235\",\"value\":\"692553cc06734\",\"is_correct\":false}]', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:48:20', '2025-11-25 01:29:24'),
(1762, 93, '180 − 56 = ?', '[{\"label\":\"114\",\"value\":\"692553cc075b3\",\"is_correct\":false},{\"label\":\"124\",\"value\":\"692553cc075b5\",\"is_correct\":true},{\"label\":\"130\",\"value\":\"692553cc075b6\",\"is_correct\":false},{\"label\":\"136\",\"value\":\"692553cc075b7\",\"is_correct\":false}]', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:48:20', '2025-11-25 01:29:24'),
(1763, 93, '7³ = ?', '[{\"label\":\"243\",\"value\":\"692553cc08481\",\"is_correct\":false},{\"label\":\"343\",\"value\":\"692553cc08484\",\"is_correct\":true},{\"label\":\"352\",\"value\":\"692553cc08485\",\"is_correct\":false},{\"label\":\"289\",\"value\":\"692553cc08486\",\"is_correct\":false}]', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:48:20', '2025-11-25 01:29:24'),
(1764, 93, 'Which is prime?', '[{\"label\":\"27\",\"value\":\"692553cc09716\",\"is_correct\":false},{\"label\":\"39\",\"value\":\"692553cc09719\",\"is_correct\":false},{\"label\":\"47\",\"value\":\"692553cc0971a\",\"is_correct\":true},{\"label\":\"51\",\"value\":\"692553cc0971b\",\"is_correct\":false}]', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:48:20', '2025-11-25 01:29:24'),
(1765, 93, '2⁵ = ?', '[{\"label\":\"16\",\"value\":\"692553cc0a7cc\",\"is_correct\":false},{\"label\":\"32\",\"value\":\"692553cc0a7cf\",\"is_correct\":true},{\"label\":\"64\",\"value\":\"692553cc0a7d0\",\"is_correct\":false},{\"label\":\"128\",\"value\":\"692553cc0a7d1\",\"is_correct\":false}]', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:48:20', '2025-11-25 01:29:24'),
(1766, 94, '125 ÷ 5 = ?', '[{\"label\":\"20\",\"value\":\"6925544c4ef20\",\"is_correct\":false},{\"label\":\"25\",\"value\":\"6925544c4ef23\",\"is_correct\":true},{\"label\":\"30\",\"value\":\"6925544c4ef24\",\"is_correct\":false},{\"label\":\"35\",\"value\":\"6925544c4ef25\",\"is_correct\":false}]', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:55:21', '2025-11-25 01:31:32'),
(1767, 94, 'Next term: 4, 9, 16, 25, …', '[{\"label\":\"30\",\"value\":\"6925544c5200b\",\"is_correct\":false},{\"label\":\"35\",\"value\":\"6925544c5200e\",\"is_correct\":false},{\"label\":\"36\",\"value\":\"6925544c52010\",\"is_correct\":true},{\"label\":\"49\",\"value\":\"6925544c52011\",\"is_correct\":false}]', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:55:21', '2025-11-25 01:31:32'),
(1768, 94, 'What is 18% of 200?', '[{\"label\":\"28\",\"value\":\"6925544c5314f\",\"is_correct\":false},{\"label\":\"32\",\"value\":\"6925544c53152\",\"is_correct\":false},{\"label\":\"36\",\"value\":\"6925544c53153\",\"is_correct\":true},{\"label\":\"40\",\"value\":\"6925544c53155\",\"is_correct\":false}]', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:55:21', '2025-11-25 01:31:32'),
(1769, 94, 'Solve: 3² + 4² + 5²', '[{\"label\":\"40\",\"value\":\"6925544c541c1\",\"is_correct\":false},{\"label\":\"45\",\"value\":\"6925544c541c4\",\"is_correct\":false},{\"label\":\"50\",\"value\":\"6925544c541c6\",\"is_correct\":true},{\"label\":\"60\",\"value\":\"6925544c541c7\",\"is_correct\":false}]', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:55:21', '2025-11-25 01:31:32'),
(1770, 94, 'Cube of 6?', '[{\"label\":\"116\",\"value\":\"6925544c553d3\",\"is_correct\":false},{\"label\":\"216\",\"value\":\"6925544c553d5\",\"is_correct\":true},{\"label\":\"316\",\"value\":\"6925544c553d6\",\"is_correct\":false},{\"label\":\"416\",\"value\":\"6925544c553d7\",\"is_correct\":false}]', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:55:21', '2025-11-25 01:31:32'),
(1771, 94, '72 ÷ 0.5 = ?', '[{\"label\":\"36\",\"value\":\"6925544c5623f\",\"is_correct\":false},{\"label\":\"72\",\"value\":\"6925544c56241\",\"is_correct\":false},{\"label\":\"144\",\"value\":\"6925544c56242\",\"is_correct\":true},{\"label\":\"150\",\"value\":\"6925544c56243\",\"is_correct\":false}]', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:55:21', '2025-11-25 01:31:32'),
(1772, 94, '150 − 89 = ?', '[{\"label\":\"51\",\"value\":\"6925544c56e1f\",\"is_correct\":false},{\"label\":\"59\",\"value\":\"6925544c56e21\",\"is_correct\":false},{\"label\":\"61\",\"value\":\"6925544c56e22\",\"is_correct\":true},{\"label\":\"71\",\"value\":\"6925544c56e23\",\"is_correct\":false}]', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:55:21', '2025-11-25 01:31:32'),
(1773, 94, 'Which is prime?', '[{\"label\":\"57\",\"value\":\"6925544c5794a\",\"is_correct\":false},{\"label\":\"59\",\"value\":\"6925544c5794c\",\"is_correct\":true},{\"label\":\"63\",\"value\":\"6925544c5794d\",\"is_correct\":false},{\"label\":\"69\",\"value\":\"6925544c5794e\",\"is_correct\":false}]', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:55:21', '2025-11-25 01:31:32'),
(1774, 94, '√225 = ?', '[{\"label\":\"13\",\"value\":\"6925544c586c4\",\"is_correct\":false},{\"label\":\"14\",\"value\":\"6925544c586c6\",\"is_correct\":false},{\"label\":\"15\",\"value\":\"6925544c586c7\",\"is_correct\":true},{\"label\":\"16\",\"value\":\"6925544c586c8\",\"is_correct\":false}]', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:55:21', '2025-11-25 01:31:32'),
(1775, 94, '2³ × 3² = ?', '[{\"label\":\"18\",\"value\":\"6925544c595ad\",\"is_correct\":false},{\"label\":\"24\",\"value\":\"6925544c595af\",\"is_correct\":false},{\"label\":\"36\",\"value\":\"6925544c595b0\",\"is_correct\":false},{\"label\":\"72\",\"value\":\"6925544c595b1\",\"is_correct\":true}]', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 00:55:21', '2025-11-25 01:31:32'),
(1776, 95, '144 ÷ 12 = ?', '[{\"label\":\"11\",\"value\":\"6925550ba009e\",\"is_correct\":false},{\"label\":\"12\",\"value\":\"6925550ba00a3\",\"is_correct\":true},{\"label\":\"13\",\"value\":\"6925550ba00a4\",\"is_correct\":false},{\"label\":\"14\",\"value\":\"6925550ba00a6\",\"is_correct\":false}]', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 01:23:53', '2025-11-25 01:34:43'),
(1777, 95, 'Next term: 7, 14, 28, 56, …', '[{\"label\":\"64\",\"value\":\"6925550ba3434\",\"is_correct\":false},{\"label\":\"84\",\"value\":\"6925550ba3437\",\"is_correct\":false},{\"label\":\"98\",\"value\":\"6925550ba3439\",\"is_correct\":false},{\"label\":\"112\",\"value\":\"6925550ba343a\",\"is_correct\":true}]', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 01:23:54', '2025-11-25 01:34:43'),
(1778, 95, 'What is 45% of 160?', '[{\"label\":\"68\",\"value\":\"6925550ba4755\",\"is_correct\":false},{\"label\":\"70\",\"value\":\"6925550ba4758\",\"is_correct\":false},{\"label\":\"72\",\"value\":\"6925550ba475a\",\"is_correct\":true},{\"label\":\"80\",\"value\":\"6925550ba475b\",\"is_correct\":false}]', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 01:23:54', '2025-11-25 01:34:43'),
(1779, 95, 'Solve: 9² − 5²', '[{\"label\":\"26\",\"value\":\"6925550ba587e\",\"is_correct\":false},{\"label\":\"36\",\"value\":\"6925550ba5881\",\"is_correct\":false},{\"label\":\"40\",\"value\":\"6925550ba5882\",\"is_correct\":false},{\"label\":\"56\",\"value\":\"6925550ba5883\",\"is_correct\":true}]', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 01:23:54', '2025-11-25 01:34:43'),
(1780, 95, 'Cube root of 1331?', '[{\"label\":\"9\",\"value\":\"6925550ba66e1\",\"is_correct\":false},{\"label\":\"10\",\"value\":\"6925550ba66e4\",\"is_correct\":false},{\"label\":\"11\",\"value\":\"6925550ba66e6\",\"is_correct\":true},{\"label\":\"12\",\"value\":\"6925550ba66e7\",\"is_correct\":false}]', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 01:23:54', '2025-11-25 01:34:43'),
(1781, 95, '3⁵ = ?', '[{\"label\":\"125\",\"value\":\"6925550ba749f\",\"is_correct\":false},{\"label\":\"243\",\"value\":\"6925550ba74a1\",\"is_correct\":true},{\"label\":\"224\",\"value\":\"6925550ba74a2\",\"is_correct\":false},{\"label\":\"289\",\"value\":\"6925550ba74a3\",\"is_correct\":false}]', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 01:23:54', '2025-11-25 01:34:43'),
(1782, 95, '500 ÷ 0.25 = ?', '[{\"label\":\"1000\",\"value\":\"6925550ba8379\",\"is_correct\":false},{\"label\":\"1250\",\"value\":\"6925550ba837b\",\"is_correct\":false},{\"label\":\"1500\",\"value\":\"6925550ba837c\",\"is_correct\":false},{\"label\":\"2000\",\"value\":\"6925550ba837d\",\"is_correct\":true}]', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 01:23:54', '2025-11-25 01:34:43'),
(1783, 95, 'Which is composite? 31, 41, 49, 53', '[{\"label\":\"31\",\"value\":\"6925550ba9247\",\"is_correct\":false},{\"label\":\"41\",\"value\":\"6925550ba924a\",\"is_correct\":false},{\"label\":\"49\",\"value\":\"6925550ba924b\",\"is_correct\":true},{\"label\":\"53\",\"value\":\"6925550ba924c\",\"is_correct\":false}]', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 01:34:43', '2025-11-25 01:34:43'),
(1784, 95, '√441 = ?', '[{\"label\":\"19\",\"value\":\"6925550ba9a5a\",\"is_correct\":false},{\"label\":\"20\",\"value\":\"6925550ba9a5d\",\"is_correct\":false},{\"label\":\"21\",\"value\":\"6925550ba9a5e\",\"is_correct\":true},{\"label\":\"22\",\"value\":\"6925550ba9a5f\",\"is_correct\":false}]', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 01:34:43', '2025-11-25 01:34:43'),
(1785, 95, '(6 × 7) + 12 = ?', '[{\"label\":\"42\",\"value\":\"6925550baa1e1\",\"is_correct\":false},{\"label\":\"48\",\"value\":\"6925550baa1e4\",\"is_correct\":false},{\"label\":\"52\",\"value\":\"6925550baa1e5\",\"is_correct\":false},{\"label\":\"54\",\"value\":\"6925550baa1e6\",\"is_correct\":true}]', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 01:34:43', '2025-11-25 01:34:43'),
(1786, 96, '18² = ?', '[{\"label\":\"256\",\"value\":\"6925571965a69\",\"is_correct\":false},{\"label\":\"324\",\"value\":\"6925571965a6d\",\"is_correct\":true},{\"label\":\"344\",\"value\":\"6925571965a6f\",\"is_correct\":false},{\"label\":\"360\",\"value\":\"6925571965a71\",\"is_correct\":false}]', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 01:43:29', '2025-11-25 01:43:29'),
(1787, 96, 'Next term: 2, 5, 11, 23, 47, …', '[{\"label\":\"88\",\"value\":\"692557196922a\",\"is_correct\":false},{\"label\":\"92\",\"value\":\"692557196922e\",\"is_correct\":false},{\"label\":\"94\",\"value\":\"692557196922f\",\"is_correct\":false},{\"label\":\"95\",\"value\":\"6925571969231\",\"is_correct\":true}]', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 01:43:29', '2025-11-25 01:43:29'),
(1788, 96, '60% of 250 = ?', '[{\"label\":\"125\",\"value\":\"6925571969c46\",\"is_correct\":false},{\"label\":\"130\",\"value\":\"6925571969c4b\",\"is_correct\":false},{\"label\":\"140\",\"value\":\"6925571969c4d\",\"is_correct\":false},{\"label\":\"150\",\"value\":\"6925571969c4e\",\"is_correct\":true}]', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 01:43:29', '2025-11-25 01:43:29'),
(1789, 96, '15² − 12² = ?', '[{\"label\":\"69\",\"value\":\"692557196a7b3\",\"is_correct\":false},{\"label\":\"81\",\"value\":\"692557196a7b8\",\"is_correct\":true},{\"label\":\"87\",\"value\":\"692557196a7b9\",\"is_correct\":false},{\"label\":\"99\",\"value\":\"692557196a7ba\",\"is_correct\":false}]', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 01:43:29', '2025-11-25 01:43:29'),
(1790, 96, 'Cube of 9 = ?', '[{\"label\":\"720\",\"value\":\"692557196b311\",\"is_correct\":false},{\"label\":\"729\",\"value\":\"692557196b315\",\"is_correct\":true},{\"label\":\"739\",\"value\":\"692557196b317\",\"is_correct\":false},{\"label\":\"750\",\"value\":\"692557196b318\",\"is_correct\":false}]', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 01:43:29', '2025-11-25 01:43:29'),
(1791, 96, '900 ÷ 0.75 = ?', '[{\"label\":\"1000\",\"value\":\"692557196bca5\",\"is_correct\":false},{\"label\":\"1100\",\"value\":\"692557196bca9\",\"is_correct\":false},{\"label\":\"1200\",\"value\":\"692557196bcaa\",\"is_correct\":true},{\"label\":\"1400\",\"value\":\"692557196bcac\",\"is_correct\":false}]', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 01:43:29', '2025-11-25 01:43:29'),
(1792, 96, 'Which is prime?', '[{\"label\":\"91\",\"value\":\"692557196c7a0\",\"is_correct\":false},{\"label\":\"93\",\"value\":\"692557196c7a5\",\"is_correct\":false},{\"label\":\"97\",\"value\":\"692557196c7a7\",\"is_correct\":true},{\"label\":\"99\",\"value\":\"692557196c7a9\",\"is_correct\":false}]', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 01:43:29', '2025-11-25 01:43:29'),
(1793, 96, '√784 = ?', '[{\"label\":\"26\",\"value\":\"692557196d300\",\"is_correct\":false},{\"label\":\"27\",\"value\":\"692557196d305\",\"is_correct\":false},{\"label\":\"28\",\"value\":\"692557196d306\",\"is_correct\":true},{\"label\":\"29\",\"value\":\"692557196d307\",\"is_correct\":false}]', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 01:43:29', '2025-11-25 01:43:29'),
(1794, 96, '4⁵ = ?', '[{\"label\":\"512\",\"value\":\"692557196dc32\",\"is_correct\":false},{\"label\":\"1024\",\"value\":\"692557196dc37\",\"is_correct\":true},{\"label\":\"2048\",\"value\":\"692557196dc38\",\"is_correct\":false},{\"label\":\"4096\",\"value\":\"692557196dc39\",\"is_correct\":false}]', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 01:43:29', '2025-11-25 01:43:29'),
(1795, 96, '3³ + 4³ = ?', '[{\"label\":\"81\",\"value\":\"692557196e657\",\"is_correct\":false},{\"label\":\"91\",\"value\":\"692557196e65c\",\"is_correct\":true},{\"label\":\"99\",\"value\":\"692557196e65d\",\"is_correct\":false},{\"label\":\"125\",\"value\":\"692557196e65e\",\"is_correct\":false}]', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 01:43:29', '2025-11-25 01:43:29'),
(1796, 97, '23² = ?', '[{\"label\":\"489\",\"value\":\"692558b3b2834\",\"is_correct\":false},{\"label\":\"529\",\"value\":\"692558b3b283a\",\"is_correct\":true},{\"label\":\"559\",\"value\":\"692558b3b283c\",\"is_correct\":false},{\"label\":\"600\",\"value\":\"692558b3b283e\",\"is_correct\":false}]', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 01:50:19', '2025-11-25 01:50:19'),
(1797, 97, 'Next term: 1, 4, 13, 40, …', '[{\"label\":\"81\",\"value\":\"692558b3b550e\",\"is_correct\":false},{\"label\":\"121\",\"value\":\"692558b3b5512\",\"is_correct\":true},{\"label\":\"160\",\"value\":\"692558b3b5514\",\"is_correct\":false},{\"label\":\"204\",\"value\":\"692558b3b5515\",\"is_correct\":false}]', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 01:50:19', '2025-11-25 01:50:19'),
(1798, 97, '75% of 360 = ?', '[{\"label\":\"240\",\"value\":\"692558b3b634c\",\"is_correct\":false},{\"label\":\"250\",\"value\":\"692558b3b6350\",\"is_correct\":false},{\"label\":\"260\",\"value\":\"692558b3b6352\",\"is_correct\":false},{\"label\":\"270\",\"value\":\"692558b3b6353\",\"is_correct\":true}]', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 01:50:19', '2025-11-25 01:50:19'),
(1799, 97, '17² − 8² = ?', '[{\"label\":\"225\",\"value\":\"692558b3b6dc3\",\"is_correct\":true},{\"label\":\"231\",\"value\":\"692558b3b6dc7\",\"is_correct\":false},{\"label\":\"239\",\"value\":\"692558b3b6dc8\",\"is_correct\":false},{\"label\":\"241\",\"value\":\"692558b3b6dca\",\"is_correct\":false}]', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 01:50:19', '2025-11-25 01:50:19'),
(1800, 97, 'Cube root of 4913 = ?', '[{\"label\":\"13\",\"value\":\"692558b3b783b\",\"is_correct\":false},{\"label\":\"15\",\"value\":\"692558b3b7840\",\"is_correct\":false},{\"label\":\"17\",\"value\":\"692558b3b7842\",\"is_correct\":true},{\"label\":\"19\",\"value\":\"692558b3b7843\",\"is_correct\":false}]', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 01:50:19', '2025-11-25 01:50:19'),
(1801, 97, '(12 × 15) ÷ 3 = ?', '[{\"label\":\"60\",\"value\":\"692558b3b82cd\",\"is_correct\":true},{\"label\":\"70\",\"value\":\"692558b3b82d1\",\"is_correct\":false},{\"label\":\"80\",\"value\":\"692558b3b82d2\",\"is_correct\":false},{\"label\":\"90\",\"value\":\"692558b3b82d4\",\"is_correct\":false}]', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 01:50:19', '2025-11-25 01:50:19'),
(1802, 97, 'Which is composite? 101, 103, 107, 111', '[{\"label\":\"101\",\"value\":\"692558b3b8bdc\",\"is_correct\":false},{\"label\":\"103\",\"value\":\"692558b3b8bdf\",\"is_correct\":false},{\"label\":\"107\",\"value\":\"692558b3b8be0\",\"is_correct\":false},{\"label\":\"111\",\"value\":\"692558b3b8be1\",\"is_correct\":true}]', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 01:50:19', '2025-11-25 01:50:19'),
(1803, 97, '2⁸ × 2⁵ = ?', '[{\"label\":\"2048\",\"value\":\"692558b3b9502\",\"is_correct\":false},{\"label\":\"4096\",\"value\":\"692558b3b9508\",\"is_correct\":false},{\"label\":\"8192\",\"value\":\"692558b3b9509\",\"is_correct\":true},{\"label\":\"16384\",\"value\":\"692558b3b950b\",\"is_correct\":false}]', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 01:50:19', '2025-11-25 01:50:19'),
(1804, 97, '√1156 = ?', '[{\"label\":\"32\",\"value\":\"692558b3b9e14\",\"is_correct\":false},{\"label\":\"33\",\"value\":\"692558b3b9e18\",\"is_correct\":false},{\"label\":\"34\",\"value\":\"692558b3b9e19\",\"is_correct\":true},{\"label\":\"35\",\"value\":\"692558b3b9e1a\",\"is_correct\":false}]', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 01:50:19', '2025-11-25 01:50:19'),
(1805, 97, '5³ + 6³ = ?', '[{\"label\":\"341\",\"value\":\"692558b3ba7fd\",\"is_correct\":true},{\"label\":\"371\",\"value\":\"692558b3ba800\",\"is_correct\":false},{\"label\":\"421\",\"value\":\"692558b3ba802\",\"is_correct\":false},{\"label\":\"451\",\"value\":\"692558b3ba803\",\"is_correct\":false}]', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 01:50:19', '2025-11-25 01:50:19'),
(1806, 98, '29² = ?', '[{\"label\":\"729\",\"value\":\"69255a2c146df\",\"is_correct\":false},{\"label\":\"841\",\"value\":\"69255a2c146e5\",\"is_correct\":true},{\"label\":\"861\",\"value\":\"69255a2c146e7\",\"is_correct\":false},{\"label\":\"900\",\"value\":\"69255a2c146e9\",\"is_correct\":false}]', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 01:56:36', '2025-11-25 01:56:36'),
(1807, 98, 'Next term: 3, 7, 15, 31, 63, …', '[{\"label\":\"120\",\"value\":\"69255a2c17387\",\"is_correct\":false},{\"label\":\"127\",\"value\":\"69255a2c1738d\",\"is_correct\":true},{\"label\":\"130\",\"value\":\"69255a2c1738e\",\"is_correct\":false},{\"label\":\"135\",\"value\":\"69255a2c17390\",\"is_correct\":false}]', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 01:56:36', '2025-11-25 01:56:36'),
(1808, 98, '85% of 480 = ?', '[{\"label\":\"380\",\"value\":\"69255a2c18218\",\"is_correct\":false},{\"label\":\"400\",\"value\":\"69255a2c1821d\",\"is_correct\":false},{\"label\":\"408\",\"value\":\"69255a2c1821e\",\"is_correct\":true},{\"label\":\"425\",\"value\":\"69255a2c1821f\",\"is_correct\":false}]', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 01:56:36', '2025-11-25 01:56:36'),
(1809, 98, '22² − 11² = ?', '[{\"label\":\"231\",\"value\":\"69255a2c18b0b\",\"is_correct\":false},{\"label\":\"242\",\"value\":\"69255a2c18b0f\",\"is_correct\":false},{\"label\":\"253\",\"value\":\"69255a2c18b10\",\"is_correct\":false},{\"label\":\"363\",\"value\":\"69255a2c18b11\",\"is_correct\":true}]', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 01:56:36', '2025-11-25 01:56:36'),
(1810, 98, 'Cube of 12 = ?', '[{\"label\":\"1728\",\"value\":\"69255a2c19401\",\"is_correct\":true},{\"label\":\"1738\",\"value\":\"69255a2c19405\",\"is_correct\":false},{\"label\":\"1836\",\"value\":\"69255a2c19406\",\"is_correct\":false},{\"label\":\"1920\",\"value\":\"69255a2c19407\",\"is_correct\":false}]', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 01:56:36', '2025-11-25 01:56:36'),
(1811, 98, '1500 ÷ 0.12 = ?', '[{\"label\":\"10000\",\"value\":\"69255a2c19efa\",\"is_correct\":false},{\"label\":\"12000\",\"value\":\"69255a2c19efe\",\"is_correct\":false},{\"label\":\"12500\",\"value\":\"69255a2c19eff\",\"is_correct\":true},{\"label\":\"15000\",\"value\":\"69255a2c19f01\",\"is_correct\":false}]', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 01:56:36', '2025-11-25 01:56:36'),
(1812, 98, 'Which is prime? 121, 137, 143, 169', '[{\"label\":\"121\",\"value\":\"69255a2c1a7e5\",\"is_correct\":false},{\"label\":\"137\",\"value\":\"69255a2c1a7e8\",\"is_correct\":true},{\"label\":\"143\",\"value\":\"69255a2c1a7e9\",\"is_correct\":false},{\"label\":\"169\",\"value\":\"69255a2c1a7ea\",\"is_correct\":false}]', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 01:56:36', '2025-11-25 01:56:36'),
(1813, 98, '√1681 = ?', '[{\"label\":\"39\",\"value\":\"69255a2c1b05e\",\"is_correct\":false},{\"label\":\"40\",\"value\":\"69255a2c1b062\",\"is_correct\":false},{\"label\":\"41\",\"value\":\"69255a2c1b063\",\"is_correct\":true},{\"label\":\"42\",\"value\":\"69255a2c1b064\",\"is_correct\":false}]', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 01:56:36', '2025-11-25 01:56:36'),
(1814, 98, '7⁴ = ?', '[{\"label\":\"1201\",\"value\":\"69255a2c1bc6f\",\"is_correct\":false},{\"label\":\"1407\",\"value\":\"69255a2c1bc72\",\"is_correct\":false},{\"label\":\"2401\",\"value\":\"69255a2c1bc73\",\"is_correct\":true},{\"label\":\"2801\",\"value\":\"69255a2c1bc74\",\"is_correct\":false}]', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 01:56:36', '2025-11-25 01:56:36'),
(1815, 98, '(15 × 14) + 16 = ?', '[{\"label\":\"206\",\"value\":\"69255a2c1c37f\",\"is_correct\":false},{\"label\":\"216\",\"value\":\"69255a2c1c381\",\"is_correct\":false},{\"label\":\"226\",\"value\":\"69255a2c1c382\",\"is_correct\":true},{\"label\":\"236\",\"value\":\"69255a2c1c383\",\"is_correct\":false}]', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 01:56:36', '2025-11-25 01:56:36'),
(1816, 99, '35² = ?', '[{\"label\":\"1150\",\"value\":\"69255bb03ad22\",\"is_correct\":false},{\"label\":\"1200\",\"value\":\"69255bb03ad27\",\"is_correct\":false},{\"label\":\"1225\",\"value\":\"69255bb03ad29\",\"is_correct\":true},{\"label\":\"1325\",\"value\":\"69255bb03ad2a\",\"is_correct\":false}]', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 02:03:04', '2025-11-25 02:03:04');
INSERT INTO `questions` (`id`, `quiz_id`, `title`, `content`, `display_order`, `total_attempts`, `correct_attempts`, `total_attempts_level_one`, `correct_attempts_level_one`, `total_attempts_level_two`, `correct_attempts_level_two`, `total_attempts_level_three`, `correct_attempts_level_three`, `total_attempts_level_four`, `correct_attempts_level_four`, `created_at`, `updated_at`) VALUES
(1817, 99, 'Next term: 5, 11, 23, 47, 95, …', '[{\"label\":\"180\",\"value\":\"69255bb03d770\",\"is_correct\":false},{\"label\":\"189\",\"value\":\"69255bb03d774\",\"is_correct\":false},{\"label\":\"191\",\"value\":\"69255bb03d775\",\"is_correct\":true},{\"label\":\"197\",\"value\":\"69255bb03d776\",\"is_correct\":false}]', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 02:03:04', '2025-11-25 02:03:04'),
(1818, 99, '120% of 540 = ?', '[{\"label\":\"620\",\"value\":\"69255bb03dfcf\",\"is_correct\":false},{\"label\":\"648\",\"value\":\"69255bb03dfd3\",\"is_correct\":true},{\"label\":\"668\",\"value\":\"69255bb03dfd4\",\"is_correct\":false},{\"label\":\"680\",\"value\":\"69255bb03dfd5\",\"is_correct\":false}]', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 02:03:04', '2025-11-25 02:03:04'),
(1819, 99, '28² − 14² = ?', '[{\"label\":\"588\",\"value\":\"69255bb03e72c\",\"is_correct\":true},{\"label\":\"672\",\"value\":\"69255bb03e72f\",\"is_correct\":false},{\"label\":\"784\",\"value\":\"69255bb03e730\",\"is_correct\":false},{\"label\":\"882\",\"value\":\"69255bb03e731\",\"is_correct\":false}]', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 02:03:04', '2025-11-25 02:03:04'),
(1820, 99, 'Cube of 15 = ?', '[{\"label\":\"3050\",\"value\":\"69255bb03eea6\",\"is_correct\":false},{\"label\":\"3125\",\"value\":\"69255bb03eea8\",\"is_correct\":false},{\"label\":\"3375\",\"value\":\"69255bb03eea9\",\"is_correct\":true},{\"label\":\"3600\",\"value\":\"69255bb03eeaa\",\"is_correct\":false}]', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 02:03:04', '2025-11-25 02:03:04'),
(1821, 99, '√3600 = ?', '[{\"label\":\"55\",\"value\":\"69255bb03f5f4\",\"is_correct\":false},{\"label\":\"56\",\"value\":\"69255bb03f5f7\",\"is_correct\":false},{\"label\":\"58\",\"value\":\"69255bb03f5f8\",\"is_correct\":false},{\"label\":\"60\",\"value\":\"69255bb03f5f9\",\"is_correct\":true}]', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 02:03:04', '2025-11-25 02:03:04'),
(1822, 99, 'Which is prime? 187, 199, 203, 209', '[{\"label\":\"187\",\"value\":\"69255bb03fe63\",\"is_correct\":false},{\"label\":\"199\",\"value\":\"69255bb03fe66\",\"is_correct\":true},{\"label\":\"203\",\"value\":\"69255bb03fe67\",\"is_correct\":false},{\"label\":\"209\",\"value\":\"69255bb03fe68\",\"is_correct\":false}]', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 02:03:04', '2025-11-25 02:03:04'),
(1823, 99, '9⁴ = ?', '[{\"label\":\"5658\",\"value\":\"69255bb0405f3\",\"is_correct\":false},{\"label\":\"6561\",\"value\":\"69255bb0405f6\",\"is_correct\":true},{\"label\":\"7624\",\"value\":\"69255bb0405f7\",\"is_correct\":false},{\"label\":\"8100\",\"value\":\"69255bb0405f8\",\"is_correct\":false}]', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 02:03:04', '2025-11-25 02:03:04'),
(1824, 99, '2400 ÷ 0.06 = ?', '[{\"label\":\"25000\",\"value\":\"69255bb040d9b\",\"is_correct\":false},{\"label\":\"30000\",\"value\":\"69255bb040d9e\",\"is_correct\":false},{\"label\":\"36000\",\"value\":\"69255bb040d9f\",\"is_correct\":false},{\"label\":\"40000\",\"value\":\"69255bb040da0\",\"is_correct\":true}]', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 02:03:04', '2025-11-25 02:03:04'),
(1825, 99, '(25 × 24) − (18 × 15) = ?', '[{\"label\":\"150\",\"value\":\"69255bb04166e\",\"is_correct\":false},{\"label\":\"180\",\"value\":\"69255bb041672\",\"is_correct\":false},{\"label\":\"210\",\"value\":\"69255bb041673\",\"is_correct\":false},{\"label\":\"330\",\"value\":\"69255bb041674\",\"is_correct\":true}]', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 02:03:04', '2025-11-25 02:03:04'),
(1826, 100, 'sin 30° = ?', '[{\"label\":\"1\",\"value\":\"6925beb9bbc21\",\"is_correct\":false},{\"label\":\"0\",\"value\":\"6925beb9bbc2b\",\"is_correct\":false},{\"label\":\"1\\/2\",\"value\":\"6925beb9bbc2e\",\"is_correct\":true},{\"label\":\"\\u221a3\\/2\",\"value\":\"6925beb9bbc30\",\"is_correct\":false}]', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 07:53:20', '2025-11-25 09:05:37'),
(1827, 100, 'cos 60° = ?', '[{\"label\":\"1\\/2\",\"value\":\"6925beb9c1208\",\"is_correct\":true},{\"label\":\"\\u221a3\\/2\",\"value\":\"6925beb9c120d\",\"is_correct\":false},{\"label\":\"1\",\"value\":\"6925beb9c1210\",\"is_correct\":false},{\"label\":\"0\",\"value\":\"6925beb9c1212\",\"is_correct\":false}]', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 07:53:20', '2025-11-25 09:05:37'),
(1828, 100, 'tan 45° = ?', '[{\"label\":\"0\",\"value\":\"6925beb9c348c\",\"is_correct\":false},{\"label\":\"1\",\"value\":\"6925beb9c3492\",\"is_correct\":true},{\"label\":\"\\u221a3\",\"value\":\"6925beb9c3495\",\"is_correct\":false},{\"label\":\"1\\/\\u221a3\",\"value\":\"6925beb9c3497\",\"is_correct\":false}]', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 07:53:20', '2025-11-25 09:05:37'),
(1829, 100, 'sin 90° = ?', '[{\"label\":\"0\",\"value\":\"6925beb9c56a5\",\"is_correct\":false},{\"label\":\"1\",\"value\":\"6925beb9c56a9\",\"is_correct\":true},{\"label\":\"-1\",\"value\":\"6925beb9c56ab\",\"is_correct\":false},{\"label\":\"\\u221a3\",\"value\":\"6925beb9c56ad\",\"is_correct\":false}]', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 07:53:20', '2025-11-25 09:05:37'),
(1830, 100, 'cos 0° = ?', '[{\"label\":\"0\",\"value\":\"6925beb9c6d75\",\"is_correct\":false},{\"label\":\"1\",\"value\":\"6925beb9c6d79\",\"is_correct\":true},{\"label\":\"-1\",\"value\":\"6925beb9c6d7b\",\"is_correct\":false},{\"label\":\"\\u221a2\",\"value\":\"6925beb9c6d7d\",\"is_correct\":false}]', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 07:53:20', '2025-11-25 09:05:37'),
(1831, 100, 'tan 0° = ?', '[{\"label\":\"1\",\"value\":\"6925beb9c87c8\",\"is_correct\":false},{\"label\":\"\\u221a3\",\"value\":\"6925beb9c87cd\",\"is_correct\":false},{\"label\":\"0\",\"value\":\"6925beb9c87cf\",\"is_correct\":true},{\"label\":\"Undefined\",\"value\":\"6925beb9c87d1\",\"is_correct\":false}]', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 07:53:20', '2025-11-25 09:05:37'),
(1832, 100, 'Which identity is true?', '[{\"label\":\"sin\\u00b2\\u03b8 + cos\\u00b2\\u03b8 = 1\",\"value\":\"6925beb9ca5e9\",\"is_correct\":true},{\"label\":\"sin\\u03b8 + cos\\u03b8 = 1\",\"value\":\"6925beb9ca5ed\",\"is_correct\":false},{\"label\":\"tan\\u03b8 = sin\\u03b8\",\"value\":\"6925beb9ca5f1\",\"is_correct\":false},{\"label\":\"cos\\u03b8 = 1 \\/ sin\\u03b8\",\"value\":\"6925beb9ca5f3\",\"is_correct\":false}]', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 07:53:20', '2025-11-25 09:05:37'),
(1833, 100, 'sin 0° = ?', '[{\"label\":\"1\",\"value\":\"6925beb9cbdac\",\"is_correct\":false},{\"label\":\"0\",\"value\":\"6925beb9cbdb0\",\"is_correct\":true},{\"label\":\"-1\",\"value\":\"6925beb9cbdb1\",\"is_correct\":false},{\"label\":\"\\u221a3\",\"value\":\"6925beb9cbdb3\",\"is_correct\":false}]', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 07:53:20', '2025-11-25 09:05:37'),
(1834, 100, 'cos 90° = ?', '[{\"label\":\"0\",\"value\":\"6925beb9cd67a\",\"is_correct\":true},{\"label\":\"1\",\"value\":\"6925beb9cd67e\",\"is_correct\":false},{\"label\":\"-1\",\"value\":\"6925beb9cd680\",\"is_correct\":false},{\"label\":\"Undefined\",\"value\":\"6925beb9cd681\",\"is_correct\":false}]', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 07:53:20', '2025-11-25 09:05:37'),
(1835, 100, 'tan 90° = ?', '[{\"label\":\"0\",\"value\":\"6925beb9ced15\",\"is_correct\":false},{\"label\":\"1\",\"value\":\"6925beb9ced19\",\"is_correct\":false},{\"label\":\"Undefined\",\"value\":\"6925beb9ced1c\",\"is_correct\":true},{\"label\":\"\\u221a3\",\"value\":\"6925beb9ced1d\",\"is_correct\":false}]', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 07:53:20', '2025-11-25 09:05:37'),
(1836, 101, 'sin 45° = ?', '[{\"label\":\"1\\/2\",\"value\":\"6925af3c06307\",\"is_correct\":false},{\"label\":\"1\\/\\u221a2\",\"value\":\"6925af3c0630d\",\"is_correct\":true},{\"label\":\"\\u221a3\\/2\",\"value\":\"6925af3c0630f\",\"is_correct\":false},{\"label\":\"1\",\"value\":\"6925af3c06311\",\"is_correct\":false}]', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 07:59:32', '2025-11-25 07:59:32'),
(1837, 101, 'cos 45° = ?', '[{\"label\":\"1\\/2\",\"value\":\"6925af3c0f2d5\",\"is_correct\":false},{\"label\":\"1\",\"value\":\"6925af3c0f2dd\",\"is_correct\":false},{\"label\":\"1\\/\\u221a2\",\"value\":\"6925af3c0f2df\",\"is_correct\":true},{\"label\":\"\\u221a3\\/2\",\"value\":\"6925af3c0f2e0\",\"is_correct\":false}]', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 07:59:32', '2025-11-25 07:59:32'),
(1838, 101, 'tan 30° = ?', '[{\"label\":\"1\\/\\u221a3\",\"value\":\"6925af3c10273\",\"is_correct\":true},{\"label\":\"\\u221a3\",\"value\":\"6925af3c1027b\",\"is_correct\":false},{\"label\":\"1\",\"value\":\"6925af3c1027e\",\"is_correct\":false},{\"label\":\"1\\/2\",\"value\":\"6925af3c10280\",\"is_correct\":false}]', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 07:59:32', '2025-11-25 07:59:32'),
(1839, 101, 'tan 60° = ?', '[{\"label\":\"\\u221a3\",\"value\":\"6925af3c10ecf\",\"is_correct\":true},{\"label\":\"1\\/\\u221a3\",\"value\":\"6925af3c10ed6\",\"is_correct\":false},{\"label\":\"0\",\"value\":\"6925af3c10ed8\",\"is_correct\":false},{\"label\":\"1\",\"value\":\"6925af3c10eda\",\"is_correct\":false}]', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 07:59:32', '2025-11-25 07:59:32'),
(1840, 101, 'cot 45° = ?', '[{\"label\":\"0\",\"value\":\"6925af3c11a05\",\"is_correct\":false},{\"label\":\"1\",\"value\":\"6925af3c11a09\",\"is_correct\":true},{\"label\":\"\\u221a3\",\"value\":\"6925af3c11a0b\",\"is_correct\":false},{\"label\":\"1\\/\\u221a3\",\"value\":\"6925af3c11a0d\",\"is_correct\":false}]', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 07:59:32', '2025-11-25 07:59:32'),
(1841, 101, 'sec 60° = ?', '[{\"label\":\"2\",\"value\":\"6925af3c126c8\",\"is_correct\":true},{\"label\":\"1\",\"value\":\"6925af3c126cf\",\"is_correct\":false},{\"label\":\"1\\/2\",\"value\":\"6925af3c126d1\",\"is_correct\":false},{\"label\":\"\\u221a3\",\"value\":\"6925af3c126d3\",\"is_correct\":false}]', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 07:59:32', '2025-11-25 07:59:32'),
(1842, 101, 'csc 30° = ?', '[{\"label\":\"1\",\"value\":\"6925af3c13423\",\"is_correct\":false},{\"label\":\"2\",\"value\":\"6925af3c1342b\",\"is_correct\":true},{\"label\":\"\\u221a3\",\"value\":\"6925af3c1342d\",\"is_correct\":false},{\"label\":\"1\\/2\",\"value\":\"6925af3c1342f\",\"is_correct\":false}]', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 07:59:32', '2025-11-25 07:59:32'),
(1843, 101, 'sin 180° = ?', '[{\"label\":\"0\",\"value\":\"6925af3c1438b\",\"is_correct\":true},{\"label\":\"1\",\"value\":\"6925af3c14394\",\"is_correct\":false},{\"label\":\"-1\",\"value\":\"6925af3c14396\",\"is_correct\":false},{\"label\":\"Undefined\",\"value\":\"6925af3c14398\",\"is_correct\":false}]', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 07:59:32', '2025-11-25 07:59:32'),
(1844, 101, 'cos 180° = ?', '[{\"label\":\"1\",\"value\":\"6925af3c1504e\",\"is_correct\":false},{\"label\":\"-1\",\"value\":\"6925af3c15053\",\"is_correct\":true},{\"label\":\"0\",\"value\":\"6925af3c15055\",\"is_correct\":false},{\"label\":\"Undefined\",\"value\":\"6925af3c15057\",\"is_correct\":false}]', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 07:59:32', '2025-11-25 07:59:32'),
(1845, 101, 'tan 180° = ?', '[{\"label\":\"0\",\"value\":\"6925af3c15ee3\",\"is_correct\":true},{\"label\":\"1\",\"value\":\"6925af3c15eec\",\"is_correct\":false},{\"label\":\"\\u221a3\",\"value\":\"6925af3c15eef\",\"is_correct\":false},{\"label\":\"Undefined\",\"value\":\"6925af3c15ef1\",\"is_correct\":false}]', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 07:59:32', '2025-11-25 07:59:32'),
(1846, 102, 'tanθ = ?', '[{\"label\":\"sin\\u03b8 \\/ cos\\u03b8\",\"value\":\"6925be870d96c\",\"is_correct\":true},{\"label\":\"cos\\u03b8 \\/ sin\\u03b8\",\"value\":\"6925be870d972\",\"is_correct\":false},{\"label\":\"1 \\/ sin\\u03b8\",\"value\":\"6925be870d974\",\"is_correct\":false},{\"label\":\"1 \\/ cos\\u03b8\",\"value\":\"6925be870d976\",\"is_correct\":false}]', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 08:11:04', '2025-11-25 09:04:47'),
(1847, 102, 'cotθ = ?', '[{\"label\":\"sin\\u03b8 \\/ cos\\u03b8\",\"value\":\"6925be87185e0\",\"is_correct\":false},{\"label\":\"cos\\u03b8 \\/ sin\\u03b8\",\"value\":\"6925be87185e4\",\"is_correct\":true},{\"label\":\"1 \\/ sin\\u03b8\",\"value\":\"6925be87185e7\",\"is_correct\":false},{\"label\":\"1 \\/ cos\\u03b8\",\"value\":\"6925be87185e9\",\"is_correct\":false}]', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 08:11:04', '2025-11-25 09:04:47'),
(1848, 102, 'secθ = ?', '[{\"label\":\"1 \\/ sin\\u03b8\",\"value\":\"6925be871a4f0\",\"is_correct\":false},{\"label\":\"1 \\/ cos\\u03b8\",\"value\":\"6925be871a4f6\",\"is_correct\":true},{\"label\":\"1 \\/ tan\\u03b8\",\"value\":\"6925be871a4f9\",\"is_correct\":false},{\"label\":\"1 \\/ cot\\u03b8\",\"value\":\"6925be871a4fb\",\"is_correct\":false}]', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 08:11:04', '2025-11-25 09:04:47'),
(1849, 102, 'sin²30° + cos²30° = ?', '[{\"label\":\"1\",\"value\":\"6925be871bffd\",\"is_correct\":true},{\"label\":\"0\",\"value\":\"6925be871c001\",\"is_correct\":false},{\"label\":\"1\\/2\",\"value\":\"6925be871c003\",\"is_correct\":false},{\"label\":\"3\\/4\",\"value\":\"6925be871c005\",\"is_correct\":false}]', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 08:11:04', '2025-11-25 09:04:47'),
(1850, 102, 'tan45° + cot45° = ?', '[{\"label\":\"1\",\"value\":\"6925be871dadf\",\"is_correct\":false},{\"label\":\"2\",\"value\":\"6925be871dae4\",\"is_correct\":true},{\"label\":\"\\u221a2\",\"value\":\"6925be871dae6\",\"is_correct\":false},{\"label\":\"0\",\"value\":\"6925be871dae8\",\"is_correct\":false}]', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 08:11:04', '2025-11-25 09:04:47'),
(1851, 102, 'sin90° × cos0° = ?', '[{\"label\":\"0\",\"value\":\"6925be871f141\",\"is_correct\":false},{\"label\":\"1\\/2\",\"value\":\"6925be871f145\",\"is_correct\":false},{\"label\":\"\\u221a3\\/2\",\"value\":\"6925be871f148\",\"is_correct\":false},{\"label\":\"1\",\"value\":\"6925be871f14a\",\"is_correct\":true}]', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 08:11:04', '2025-11-25 09:04:47'),
(1852, 102, '(sin45°)² = ?', '[{\"label\":\"1\\/4\",\"value\":\"6925be8721287\",\"is_correct\":false},{\"label\":\"1\\/3\",\"value\":\"6925be872128c\",\"is_correct\":false},{\"label\":\"1\\/2\",\"value\":\"6925be872128f\",\"is_correct\":true},{\"label\":\"1\",\"value\":\"6925be8721290\",\"is_correct\":false}]', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 08:11:04', '2025-11-25 09:04:47'),
(1853, 102, 'cos²90° = ?', '[{\"label\":\"0\",\"value\":\"6925be87225e5\",\"is_correct\":true},{\"label\":\"1\",\"value\":\"6925be87225e9\",\"is_correct\":false},{\"label\":\"-1\",\"value\":\"6925be87225eb\",\"is_correct\":false},{\"label\":\"Undefined\",\"value\":\"6925be87225ed\",\"is_correct\":false}]', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 08:11:04', '2025-11-25 09:04:47'),
(1854, 102, 'sinθ / cscθ = ?', '[{\"label\":\"1\\/sin\\u00b2\\u03b8\",\"value\":\"6925be8723b99\",\"is_correct\":false},{\"label\":\"1\",\"value\":\"6925be8723b9c\",\"is_correct\":false},{\"label\":\"cos\\u00b2\\u03b8\",\"value\":\"6925be8723b9e\",\"is_correct\":false},{\"label\":\"sin\\u00b2\\u03b8\",\"value\":\"6925be8723ba0\",\"is_correct\":true}]', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 08:11:04', '2025-11-25 09:04:47'),
(1855, 102, 'tanθ × cotθ = ?', '[{\"label\":\"1\",\"value\":\"6925be87251f4\",\"is_correct\":true},{\"label\":\"sin\\u03b8\",\"value\":\"6925be87251f8\",\"is_correct\":false},{\"label\":\"cos\\u03b8\",\"value\":\"6925be87251fa\",\"is_correct\":false},{\"label\":\"0\",\"value\":\"6925be87251fd\",\"is_correct\":false}]', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 08:11:04', '2025-11-25 09:04:47'),
(1856, 103, 'sin(180° − θ) = ?', '[{\"label\":\"sin\\u03b8\",\"value\":\"6925b942e1ac8\",\"is_correct\":true},{\"label\":\"\\u2212sin\\u03b8\",\"value\":\"6925b942e1ad2\",\"is_correct\":false},{\"label\":\"cos\\u03b8\",\"value\":\"6925b942e1ad5\",\"is_correct\":false},{\"label\":\"\\u2212cos\\u03b8\",\"value\":\"6925b942e1ad7\",\"is_correct\":false}]', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 08:42:18', '2025-11-25 08:42:18'),
(1857, 103, 'cos(180° − θ) = ?', '[{\"label\":\"sin\\u03b8\",\"value\":\"6925b942e5d99\",\"is_correct\":false},{\"label\":\"cos\\u03b8\",\"value\":\"6925b942e5da1\",\"is_correct\":false},{\"label\":\"\\u2212cos\\u03b8\",\"value\":\"6925b942e5da4\",\"is_correct\":true},{\"label\":\"\\u2212sin\\u03b8\",\"value\":\"6925b942e5da5\",\"is_correct\":false}]', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 08:42:18', '2025-11-25 08:42:18'),
(1858, 103, 'tan(180° + θ) = ?', '[{\"label\":\"tan\\u03b8\",\"value\":\"6925b942e6e19\",\"is_correct\":true},{\"label\":\"\\u2212tan\\u03b8\",\"value\":\"6925b942e6e20\",\"is_correct\":false},{\"label\":\"cot\\u03b8\",\"value\":\"6925b942e6e22\",\"is_correct\":false},{\"label\":\"-cot\\u03b8\",\"value\":\"6925b942e6e23\",\"is_correct\":false}]', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 08:42:18', '2025-11-25 08:42:18'),
(1859, 103, 'sin(90° − θ) = ?', '[{\"label\":\"tan\\u03b8\",\"value\":\"6925b942e7cb0\",\"is_correct\":false},{\"label\":\"cos\\u03b8\",\"value\":\"6925b942e7cb8\",\"is_correct\":true},{\"label\":\"sin\\u03b8\",\"value\":\"6925b942e7cbb\",\"is_correct\":false},{\"label\":\"-cos\\u03b8\",\"value\":\"6925b942e7cbd\",\"is_correct\":false}]', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 08:42:18', '2025-11-25 08:42:18'),
(1860, 103, 'cos(90° − θ) = ?', '[{\"label\":\"sin\\u03b8\",\"value\":\"6925b942e8e23\",\"is_correct\":true},{\"label\":\"\\u2212sin\\u03b8\",\"value\":\"6925b942e8e2a\",\"is_correct\":false},{\"label\":\"tan\\u03b8\",\"value\":\"6925b942e8e2d\",\"is_correct\":false},{\"label\":\"cos\\u03b8\",\"value\":\"6925b942e8e2e\",\"is_correct\":false}]', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 08:42:18', '2025-11-25 08:42:18'),
(1861, 103, 'sin(270° + θ) = ?', '[{\"label\":\"sin\\u03b8\",\"value\":\"6925b942e9e0d\",\"is_correct\":false},{\"label\":\"cos\\u03b8\",\"value\":\"6925b942e9e16\",\"is_correct\":false},{\"label\":\"\\u2212cos\\u03b8\",\"value\":\"6925b942e9e19\",\"is_correct\":true},{\"label\":\"-sin\\u03b8\",\"value\":\"6925b942e9e1b\",\"is_correct\":false}]', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 08:42:18', '2025-11-25 08:42:18'),
(1862, 103, 'cos(360° − θ) = ?', '[{\"label\":\"sin\\u03b8\",\"value\":\"6925b942eb0c9\",\"is_correct\":false},{\"label\":\"-sin\\u03b8\",\"value\":\"6925b942eb0d0\",\"is_correct\":false},{\"label\":\"cos\\u03b8\",\"value\":\"6925b942eb0d2\",\"is_correct\":true},{\"label\":\"-cos\\u03b8\",\"value\":\"6925b942eb0d3\",\"is_correct\":false}]', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 08:42:18', '2025-11-25 08:42:18'),
(1863, 103, 'tan(90° − θ) = ?', '[{\"label\":\"sin\\u03b8\",\"value\":\"6925b942ec1cf\",\"is_correct\":false},{\"label\":\"cos\\u03b8\",\"value\":\"6925b942ec1d8\",\"is_correct\":false},{\"label\":\"tan\\u03b8\",\"value\":\"6925b942ec1da\",\"is_correct\":false},{\"label\":\"cot\\u03b8\",\"value\":\"6925b942ec1dc\",\"is_correct\":true}]', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 08:42:18', '2025-11-25 08:42:18'),
(1864, 103, 'sin(θ + 180°) = ?', '[{\"label\":\"sin\\u03b8\",\"value\":\"6925b942ed177\",\"is_correct\":false},{\"label\":\"cos\\u03b8\",\"value\":\"6925b942ed17e\",\"is_correct\":false},{\"label\":\"-sin\\u03b8\",\"value\":\"6925b942ed180\",\"is_correct\":true},{\"label\":\"-cos\\u03b8\",\"value\":\"6925b942ed182\",\"is_correct\":false}]', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 08:42:18', '2025-11-25 08:42:18'),
(1865, 103, 'cos(θ + 90°) = ?', '[{\"label\":\"sin\\u03b8\",\"value\":\"6925b942ee0a3\",\"is_correct\":false},{\"label\":\"-sin\\u03b8\",\"value\":\"6925b942ee0aa\",\"is_correct\":true},{\"label\":\"cos\\u03b8\",\"value\":\"6925b942ee0ac\",\"is_correct\":false},{\"label\":\"-cos\\u03b8\",\"value\":\"6925b942ee0af\",\"is_correct\":false}]', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 08:42:18', '2025-11-25 08:42:18'),
(1866, 104, 'If sinθ = 1/2, then θ = ?', '[{\"label\":\"30\\u00b0\",\"value\":\"6925c7b2d6610\",\"is_correct\":true},{\"label\":\"45\\u00b0\",\"value\":\"6925c7b2d6616\",\"is_correct\":false},{\"label\":\"60\\u00b0\",\"value\":\"6925c7b2d6618\",\"is_correct\":false},{\"label\":\"90\\u00b0\",\"value\":\"6925c7b2d661a\",\"is_correct\":false}]', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 08:51:51', '2025-11-25 09:43:54'),
(1867, 104, 'If cosθ = 0, then θ = ?', '[{\"label\":\"0\\u00b0\",\"value\":\"6925c7b2d975c\",\"is_correct\":false},{\"label\":\"45\\u00b0\",\"value\":\"6925c7b2d975f\",\"is_correct\":false},{\"label\":\"90\\u00b0\",\"value\":\"6925c7b2d9760\",\"is_correct\":true},{\"label\":\"180\\u00b0\",\"value\":\"6925c7b2d9762\",\"is_correct\":false}]', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 08:51:51', '2025-11-25 09:43:54'),
(1868, 104, 'If tanθ = 1, then θ = ?', '[{\"label\":\"30\\u00b0\",\"value\":\"6925c7b2dac67\",\"is_correct\":false},{\"label\":\"45\\u00b0\",\"value\":\"6925c7b2dac6b\",\"is_correct\":true},{\"label\":\"60\\u00b0\",\"value\":\"6925c7b2dac6c\",\"is_correct\":false},{\"label\":\"90\\u00b0\",\"value\":\"6925c7b2dac6e\",\"is_correct\":false}]', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 08:51:51', '2025-11-25 09:43:54'),
(1869, 104, 'If sinθ = sin30°,  then θ = ?', '[{\"label\":\"30\\u00b0\",\"value\":\"6925c7b2dc1af\",\"is_correct\":true},{\"label\":\"45\\u00b0\",\"value\":\"6925c7b2dc1b2\",\"is_correct\":false},{\"label\":\"60\\u00b0\",\"value\":\"6925c7b2dc1b4\",\"is_correct\":false},{\"label\":\"90\\u00b0\",\"value\":\"6925c7b2dc1b6\",\"is_correct\":false}]', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 08:51:51', '2025-11-25 09:43:54'),
(1870, 104, 'If cosθ = cos60°, then θ = ?', '[{\"label\":\"60\\u00b0\",\"value\":\"6925c7b2dd18b\",\"is_correct\":true},{\"label\":\"120\\u00b0\",\"value\":\"6925c7b2dd18d\",\"is_correct\":false},{\"label\":\"30\\u00b0\",\"value\":\"6925c7b2dd18f\",\"is_correct\":false},{\"label\":\"45\\u00b0\",\"value\":\"6925c7b2dd190\",\"is_correct\":false}]', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 08:51:51', '2025-11-25 09:43:54'),
(1871, 104, 'If 2 sinθ = 1, then θ = ?', '[{\"label\":\"30\\u00b0\",\"value\":\"6925c7b2de18c\",\"is_correct\":true},{\"label\":\"45\\u00b0\",\"value\":\"6925c7b2de18f\",\"is_correct\":false},{\"label\":\"60\\u00b0\",\"value\":\"6925c7b2de190\",\"is_correct\":false},{\"label\":\"90\\u00b0\",\"value\":\"6925c7b2de191\",\"is_correct\":false}]', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 08:51:51', '2025-11-25 09:43:54'),
(1872, 104, 'If 3 cosθ = (3√3) / 2, then θ = ?', '[{\"label\":\"30\\u00b0\",\"value\":\"6925c7b2df105\",\"is_correct\":true},{\"label\":\"60\\u00b0\",\"value\":\"6925c7b2df108\",\"is_correct\":false},{\"label\":\"45\\u00b0\",\"value\":\"6925c7b2df109\",\"is_correct\":false},{\"label\":\"90\\u00b0\",\"value\":\"6925c7b2df10b\",\"is_correct\":false}]', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 08:51:51', '2025-11-25 09:43:54'),
(1873, 104, 'If tanθ = √3, then θ = ?', '[{\"label\":\"30\\u00b0\",\"value\":\"6925c7b2e02a4\",\"is_correct\":false},{\"label\":\"45\\u00b0\",\"value\":\"6925c7b2e02a7\",\"is_correct\":false},{\"label\":\"60\\u00b0\",\"value\":\"6925c7b2e02a9\",\"is_correct\":true},{\"label\":\"90\\u00b0\",\"value\":\"6925c7b2e02aa\",\"is_correct\":false}]', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 08:51:52', '2025-11-25 09:43:54'),
(1874, 104, 'If sin²θ = 1, then θ = ?', '[{\"label\":\"0\\u00b0\",\"value\":\"6925c7b2e10a5\",\"is_correct\":false},{\"label\":\"30\\u00b0\",\"value\":\"6925c7b2e10a8\",\"is_correct\":false},{\"label\":\"60\\u00b0\",\"value\":\"6925c7b2e10a9\",\"is_correct\":false},{\"label\":\"90\\u00b0\",\"value\":\"6925c7b2e10ab\",\"is_correct\":true}]', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 08:51:52', '2025-11-25 09:43:54'),
(1875, 104, 'If cos²θ = 1, then θ = ?', '[{\"label\":\"0\\u00b0\",\"value\":\"6925c7b2e206e\",\"is_correct\":true},{\"label\":\"30\\u00b0\",\"value\":\"6925c7b2e2070\",\"is_correct\":false},{\"label\":\"45\\u00b0\",\"value\":\"6925c7b2e2072\",\"is_correct\":false},{\"label\":\"60\\u00b0\",\"value\":\"6925c7b2e2073\",\"is_correct\":false}]', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 08:51:52', '2025-11-25 09:43:54'),
(1876, 105, '1 + tan²θ = ?', '[{\"label\":\"sin\\u00b2\\u03b8\",\"value\":\"6925bdf54d22d\",\"is_correct\":false},{\"label\":\"csc\\u00b2\\u03b8\",\"value\":\"6925bdf54d235\",\"is_correct\":false},{\"label\":\"sec\\u00b2\\u03b8\",\"value\":\"6925bdf54d237\",\"is_correct\":true},{\"label\":\"cot\\u00b2\\u03b8\",\"value\":\"6925bdf54d238\",\"is_correct\":false}]', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 09:02:21', '2025-11-25 09:02:21'),
(1877, 105, '1 + cot²θ = ?', '[{\"label\":\"sec\\u00b2\\u03b8\",\"value\":\"6925bdf552a3e\",\"is_correct\":false},{\"label\":\"csc\\u00b2\\u03b8\",\"value\":\"6925bdf552a45\",\"is_correct\":true},{\"label\":\"tan\\u00b2\\u03b8\",\"value\":\"6925bdf552a47\",\"is_correct\":false},{\"label\":\"sin\\u00b2\\u03b8\",\"value\":\"6925bdf552a49\",\"is_correct\":false}]', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 09:02:21', '2025-11-25 09:02:21'),
(1878, 105, 'sin(2θ) = ?', '[{\"label\":\"2 sin\\u03b8 cos\\u03b8\",\"value\":\"6925bdf553b66\",\"is_correct\":true},{\"label\":\"sin\\u00b2\\u03b8 + cos\\u00b2\\u03b8\",\"value\":\"6925bdf553b6c\",\"is_correct\":false},{\"label\":\"tan\\u03b8\",\"value\":\"6925bdf553b6f\",\"is_correct\":false},{\"label\":\"sin\\u00b2\\u03b8\",\"value\":\"6925bdf553b70\",\"is_correct\":false}]', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 09:02:21', '2025-11-25 09:02:21'),
(1879, 105, 'cos(2θ) = ?', '[{\"label\":\"1 \\u2212 sin\\u00b2\\u03b8\",\"value\":\"6925bdf554b6d\",\"is_correct\":false},{\"label\":\"sin\\u00b2\\u03b8 \\u2212 cos\\u00b2\\u03b8\",\"value\":\"6925bdf554b76\",\"is_correct\":false},{\"label\":\"cos\\u00b2\\u03b8 \\u2212 sin\\u00b2\\u03b8\",\"value\":\"6925bdf554b78\",\"is_correct\":true},{\"label\":\"2 cos\\u03b8\",\"value\":\"6925bdf554b7a\",\"is_correct\":false}]', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 09:02:21', '2025-11-25 09:02:21'),
(1880, 105, 'tan(2θ) = ?', '[{\"label\":\"(2 tan\\u03b8) \\/ (1 \\u2212 tan\\u00b2\\u03b8)\",\"value\":\"6925bdf555bd1\",\"is_correct\":true},{\"label\":\"tan\\u00b2\\u03b8 \\u2212 1\",\"value\":\"6925bdf555bd8\",\"is_correct\":false},{\"label\":\"tan\\u03b8 \\/ 2\",\"value\":\"6925bdf555bd9\",\"is_correct\":false},{\"label\":\"1 \\/ tan\\u03b8\",\"value\":\"6925bdf555bdb\",\"is_correct\":false}]', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 09:02:21', '2025-11-25 09:02:21'),
(1881, 105, 'sin(3θ) = ?', '[{\"label\":\"4 sin\\u00b3\\u03b8 \\u2212 3 sin\\u03b8\",\"value\":\"6925bdf556d87\",\"is_correct\":false},{\"label\":\"sin\\u03b8 + sin2\\u03b8\",\"value\":\"6925bdf556d91\",\"is_correct\":false},{\"label\":\"2 sin\\u03b8 cos\\u03b8\",\"value\":\"6925bdf556d94\",\"is_correct\":false},{\"label\":\"3 sin\\u03b8 \\u2212 4 sin\\u00b3\\u03b8\",\"value\":\"6925bdf556d96\",\"is_correct\":true}]', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 09:02:21', '2025-11-25 09:02:21'),
(1882, 105, 'cos(3θ) = ?', '[{\"label\":\"4 cos\\u00b3\\u03b8 \\u2212 3 cos\\u03b8\",\"value\":\"6925bdf557ff5\",\"is_correct\":true},{\"label\":\"cos\\u03b8 + cos2\\u03b8\",\"value\":\"6925bdf557ffd\",\"is_correct\":false},{\"label\":\"3 cos\\u03b8 \\u2212 4 cos\\u00b3\\u03b8\",\"value\":\"6925bdf558000\",\"is_correct\":false},{\"label\":\"2 cos\\u00b2\\u03b8 \\u2212 1\",\"value\":\"6925bdf558001\",\"is_correct\":false}]', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 09:02:21', '2025-11-25 09:02:21'),
(1883, 105, 'tan(θ + 45°) = ?', '[{\"label\":\"tan\\u03b8 \\u2212 1\",\"value\":\"6925bdf558f89\",\"is_correct\":false},{\"label\":\"tan\\u03b8 + 1\",\"value\":\"6925bdf558f91\",\"is_correct\":false},{\"label\":\"(tan\\u03b8 + 1) \\/ (1 \\u2212 tan\\u03b8)\",\"value\":\"6925bdf558f93\",\"is_correct\":true},{\"label\":\"(tan\\u03b8 \\u2212 1) \\/ (1 + tan\\u03b8)\",\"value\":\"6925bdf558f95\",\"is_correct\":false}]', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 09:02:21', '2025-11-25 09:02:21'),
(1884, 105, 'If sinA = 3/5, then cosA = ?', '[{\"label\":\"3\\/4\",\"value\":\"6925bdf559d40\",\"is_correct\":false},{\"label\":\"5\\/4\",\"value\":\"6925bdf559d47\",\"is_correct\":false},{\"label\":\"3\\/5\",\"value\":\"6925bdf559d49\",\"is_correct\":false},{\"label\":\"4\\/5\",\"value\":\"6925bdf559d4b\",\"is_correct\":true}]', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 09:02:21', '2025-11-25 09:02:21'),
(1885, 105, 'If cosA = 5/13, then sinA = ?', '[{\"label\":\"12\\/13\",\"value\":\"6925bdf55aa7f\",\"is_correct\":true},{\"label\":\"5\\/12\",\"value\":\"6925bdf55aa87\",\"is_correct\":false},{\"label\":\"13\\/5\",\"value\":\"6925bdf55aa89\",\"is_correct\":false},{\"label\":\"1\\/5\",\"value\":\"6925bdf55aa8b\",\"is_correct\":false}]', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 09:02:21', '2025-11-25 09:02:21'),
(1886, 106, 'If sinθ = √3/2, then θ = ?', '[{\"label\":\"30\\u00b0\",\"value\":\"6925c0784297b\",\"is_correct\":false},{\"label\":\"45\\u00b0\",\"value\":\"6925c07842984\",\"is_correct\":false},{\"label\":\"60\\u00b0\",\"value\":\"6925c07842986\",\"is_correct\":true},{\"label\":\"90\\u00b0\",\"value\":\"6925c07842988\",\"is_correct\":false}]', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 09:13:04', '2025-11-25 09:13:04'),
(1887, 106, 'If cosθ = −1/2, then θ = ?', '[{\"label\":\"60\\u00b0\",\"value\":\"6925c078471e4\",\"is_correct\":false},{\"label\":\"120\\u00b0\",\"value\":\"6925c078471eb\",\"is_correct\":true},{\"label\":\"30\\u00b0\",\"value\":\"6925c078471ed\",\"is_correct\":false},{\"label\":\"45\\u00b0\",\"value\":\"6925c078471ef\",\"is_correct\":false}]', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 09:13:04', '2025-11-25 09:13:04'),
(1888, 106, 'If tanθ = −1, then θ = ?', '[{\"label\":\"45\\u00b0\",\"value\":\"6925c078483d4\",\"is_correct\":false},{\"label\":\"90\\u00b0\",\"value\":\"6925c078483da\",\"is_correct\":false},{\"label\":\"135\\u00b0\",\"value\":\"6925c078483dc\",\"is_correct\":true},{\"label\":\"225\\u00b0\",\"value\":\"6925c078483dd\",\"is_correct\":false}]', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 09:13:04', '2025-11-25 09:13:04'),
(1889, 106, 'If sin(2θ) = 1, then θ = ?', '[{\"label\":\"45\\u00b0\",\"value\":\"6925c078494af\",\"is_correct\":true},{\"label\":\"90\\u00b0\",\"value\":\"6925c078494b6\",\"is_correct\":false},{\"label\":\"60\\u00b0\",\"value\":\"6925c078494b8\",\"is_correct\":false},{\"label\":\"30\\u00b0\",\"value\":\"6925c078494ba\",\"is_correct\":false}]', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 09:13:04', '2025-11-25 09:13:04'),
(1890, 106, 'If cos(2θ) = 0, then θ = ?', '[{\"label\":\"45\\u00b0\",\"value\":\"6925c0784a3f0\",\"is_correct\":true},{\"label\":\"90\\u00b0\",\"value\":\"6925c0784a3f7\",\"is_correct\":false},{\"label\":\"30\\u00b0\",\"value\":\"6925c0784a3f9\",\"is_correct\":false},{\"label\":\"0\\u00b0\",\"value\":\"6925c0784a3fb\",\"is_correct\":false}]', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 09:13:04', '2025-11-25 09:13:04'),
(1891, 106, 'If tan(2θ) = √3, then θ = ?', '[{\"label\":\"15\\u00b0\",\"value\":\"6925c0784b3c1\",\"is_correct\":false},{\"label\":\"30\\u00b0\",\"value\":\"6925c0784b3c8\",\"is_correct\":true},{\"label\":\"45\\u00b0\",\"value\":\"6925c0784b3ca\",\"is_correct\":false},{\"label\":\"60\\u00b0\",\"value\":\"6925c0784b3cc\",\"is_correct\":false}]', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 09:13:04', '2025-11-25 09:13:04'),
(1892, 106, 'If sin(θ + 30°) = 1/2, then θ = ?', '[{\"label\":\"0\\u00b0\",\"value\":\"6925c0784c4fd\",\"is_correct\":true},{\"label\":\"30\\u00b0\",\"value\":\"6925c0784c504\",\"is_correct\":false},{\"label\":\"60\\u00b0\",\"value\":\"6925c0784c506\",\"is_correct\":false},{\"label\":\"90\\u00b0\",\"value\":\"6925c0784c508\",\"is_correct\":false}]', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 09:13:04', '2025-11-25 09:13:04'),
(1893, 106, 'If cos(θ − 60°) = 1/2, then θ = ?', '[{\"label\":\"0\\u00b0\",\"value\":\"6925c0784d10c\",\"is_correct\":false},{\"label\":\"120\\u00b0\",\"value\":\"6925c0784d112\",\"is_correct\":true},{\"label\":\"60\\u00b0\",\"value\":\"6925c0784d114\",\"is_correct\":false},{\"label\":\"45\\u00b0\",\"value\":\"6925c0784d116\",\"is_correct\":false}]', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 09:13:04', '2025-11-25 09:13:04'),
(1894, 106, 'If 2 sinθ = √2, then θ = ?', '[{\"label\":\"30\\u00b0\",\"value\":\"6925c0784dd64\",\"is_correct\":false},{\"label\":\"60\\u00b0\",\"value\":\"6925c0784dd6c\",\"is_correct\":false},{\"label\":\"45\\u00b0\",\"value\":\"6925c0784dd6e\",\"is_correct\":true},{\"label\":\"90\\u00b0\",\"value\":\"6925c0784dd70\",\"is_correct\":false}]', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 09:13:04', '2025-11-25 09:13:04'),
(1895, 106, 'If 3 cosθ = 3/2, then θ = ?', '[{\"label\":\"30\\u00b0\",\"value\":\"6925c0784eb33\",\"is_correct\":false},{\"label\":\"45\\u00b0\",\"value\":\"6925c0784eb3a\",\"is_correct\":false},{\"label\":\"60\\u00b0\",\"value\":\"6925c0784eb3d\",\"is_correct\":true},{\"label\":\"90\\u00b0\",\"value\":\"6925c0784eb3f\",\"is_correct\":false}]', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 09:13:04', '2025-11-25 09:13:04'),
(1896, 107, 'In a right triangle, tanθ = 3/4. What is sinθ?', '[{\"label\":\"3\\/5\",\"value\":\"6925c8495fb02\",\"is_correct\":true},{\"label\":\"4\\/5\",\"value\":\"6925c8495fb06\",\"is_correct\":false},{\"label\":\"5\\/3\",\"value\":\"6925c8495fb08\",\"is_correct\":false},{\"label\":\"4\\/3\",\"value\":\"6925c8495fb09\",\"is_correct\":false}]', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 09:22:28', '2025-11-25 09:46:25'),
(1897, 107, 'If sinθ = 5/13, then θ ≈ ?', '[{\"label\":\"23\\u00b0\",\"value\":\"6925c84962a1a\",\"is_correct\":true},{\"label\":\"45\\u00b0\",\"value\":\"6925c84962a1d\",\"is_correct\":false},{\"label\":\"60\\u00b0\",\"value\":\"6925c84962a1e\",\"is_correct\":false},{\"label\":\"75\\u00b0\",\"value\":\"6925c84962a1f\",\"is_correct\":false}]', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 09:22:28', '2025-11-25 09:46:25'),
(1898, 107, 'If cosθ = 12/13, then opposite = ?', '[{\"label\":\"12\",\"value\":\"6925c84963a4e\",\"is_correct\":false},{\"label\":\"5\",\"value\":\"6925c84963a51\",\"is_correct\":true},{\"label\":\"13\",\"value\":\"6925c84963a53\",\"is_correct\":false},{\"label\":\"17\",\"value\":\"6925c84963a54\",\"is_correct\":false}]', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 09:22:28', '2025-11-25 09:46:25'),
(1899, 107, 'If sin30° = opposite/hyp, then opposite = 10, hyp = ?', '[{\"label\":\"5\",\"value\":\"6925c84964915\",\"is_correct\":false},{\"label\":\"10\",\"value\":\"6925c84964917\",\"is_correct\":false},{\"label\":\"15\",\"value\":\"6925c84964918\",\"is_correct\":false},{\"label\":\"20\",\"value\":\"6925c84964919\",\"is_correct\":true}]', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 09:22:28', '2025-11-25 09:46:25'),
(1900, 107, 'If tanθ = 7/24, then hypotenuse = ?', '[{\"label\":\"25\",\"value\":\"6925c84965a21\",\"is_correct\":true},{\"label\":\"24\",\"value\":\"6925c84965a2b\",\"is_correct\":false},{\"label\":\"7\",\"value\":\"6925c84965a2d\",\"is_correct\":false},{\"label\":\"26\",\"value\":\"6925c84965a2e\",\"is_correct\":false}]', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 09:22:28', '2025-11-25 09:46:25'),
(1901, 107, 'If sinθ = √3/2, then θ = ?', '[{\"label\":\"30\\u00b0\",\"value\":\"6925c84966aca\",\"is_correct\":false},{\"label\":\"45\\u00b0\",\"value\":\"6925c84966acc\",\"is_correct\":false},{\"label\":\"60\\u00b0\",\"value\":\"6925c84966acd\",\"is_correct\":true},{\"label\":\"90\\u00b0\",\"value\":\"6925c84966ace\",\"is_correct\":false}]', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 09:22:28', '2025-11-25 09:46:25'),
(1902, 107, 'A 10 m ladder leans against a wall making a 60° angle with the ground. How high up the wall does it reach?', '[{\"label\":\"5 m\",\"value\":\"6925c84967c31\",\"is_correct\":false},{\"label\":\"5\\u221a3 m\",\"value\":\"6925c84967c33\",\"is_correct\":true},{\"label\":\"10 m\",\"value\":\"6925c84967c35\",\"is_correct\":false},{\"label\":\"10\\u221a3 m\",\"value\":\"6925c84967c36\",\"is_correct\":false}]', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 09:22:28', '2025-11-25 09:46:25'),
(1903, 107, 'Height = base × tan60°. If base = 5 m, then height = ?', '[{\"label\":\"5\",\"value\":\"6925c8496899e\",\"is_correct\":false},{\"label\":\"5\\u221a2\",\"value\":\"6925c849689a0\",\"is_correct\":false},{\"label\":\"5\\u221a3\",\"value\":\"6925c849689a1\",\"is_correct\":true},{\"label\":\"10\",\"value\":\"6925c849689a2\",\"is_correct\":false}]', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 09:22:28', '2025-11-25 09:46:25'),
(1904, 107, 'If cosθ = 4/5, then sinθ = ?', '[{\"label\":\"3\\/5\",\"value\":\"6925c84969816\",\"is_correct\":true},{\"label\":\"4\\/3\",\"value\":\"6925c84969819\",\"is_correct\":false},{\"label\":\"5\\/4\",\"value\":\"6925c8496981a\",\"is_correct\":false},{\"label\":\"\\u221a3\",\"value\":\"6925c8496981b\",\"is_correct\":false}]', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 09:22:28', '2025-11-25 09:46:25'),
(1905, 107, 'Optimal projectile angle = ?', '[{\"label\":\"30\\u00b0\",\"value\":\"6925c8496a835\",\"is_correct\":false},{\"label\":\"60\\u00b0\",\"value\":\"6925c8496a837\",\"is_correct\":false},{\"label\":\"75\\u00b0\",\"value\":\"6925c8496a838\",\"is_correct\":false},{\"label\":\"45\\u00b0\",\"value\":\"6925c8496a839\",\"is_correct\":true}]', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 09:22:28', '2025-11-25 09:46:25'),
(1906, 108, 'sinA cosB + cosA sinB = ?', '[{\"label\":\"cos(A+B)\",\"value\":\"6925c4e71f319\",\"is_correct\":false},{\"label\":\"cos(A\\u2212B)\",\"value\":\"6925c4e71f31d\",\"is_correct\":false},{\"label\":\"sin(A+B)\",\"value\":\"6925c4e71f31f\",\"is_correct\":true},{\"label\":\"sin(A\\u2212B)\",\"value\":\"6925c4e71f320\",\"is_correct\":false}]', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 09:31:59', '2025-11-25 09:31:59'),
(1907, 108, 'cosA cosB − sinA sinB = ?', '[{\"label\":\"cos(A+B)\",\"value\":\"6925c4e72185f\",\"is_correct\":true},{\"label\":\"sin(A+B)\",\"value\":\"6925c4e721865\",\"is_correct\":false},{\"label\":\"tan(A+B)\",\"value\":\"6925c4e721866\",\"is_correct\":false},{\"label\":\"sin(A\\u2212B)\",\"value\":\"6925c4e721867\",\"is_correct\":false}]', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 09:31:59', '2025-11-25 09:31:59'),
(1908, 108, 'sin(A−B) = ?', '[{\"label\":\"sinA cosB + cosA sinB\",\"value\":\"6925c4e722340\",\"is_correct\":false},{\"label\":\"sinA cosB \\u2212 cosA sinB\",\"value\":\"6925c4e722344\",\"is_correct\":true},{\"label\":\"cosA cosB \\u2212 sinA sinB\",\"value\":\"6925c4e722345\",\"is_correct\":false},{\"label\":\"sinA \\u2212 sinB\",\"value\":\"6925c4e722346\",\"is_correct\":false}]', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 09:31:59', '2025-11-25 09:31:59'),
(1909, 108, 'tan(A+B) = ?', '[{\"label\":\"tanA \\u00d7 tanB\",\"value\":\"6925c4e722c0f\",\"is_correct\":false},{\"label\":\"tanA \\u2212 tanB\",\"value\":\"6925c4e722c12\",\"is_correct\":false},{\"label\":\"(tanA + tanB) \\/ (1 \\u2212 tanA tanB)\",\"value\":\"6925c4e722c14\",\"is_correct\":true},{\"label\":\"(tanA \\u2212 tanB) \\/ (1 + tanA tanB)\",\"value\":\"6925c4e722c15\",\"is_correct\":false}]', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 09:31:59', '2025-11-25 09:31:59'),
(1910, 108, 'sin²θ − cos²θ = ?', '[{\"label\":\"cos2\\u03b8\",\"value\":\"6925c4e7237cd\",\"is_correct\":false},{\"label\":\"\\u2212cos2\\u03b8\",\"value\":\"6925c4e7237d1\",\"is_correct\":true},{\"label\":\"sin2\\u03b8\",\"value\":\"6925c4e7237d2\",\"is_correct\":false},{\"label\":\"tan2\\u03b8\",\"value\":\"6925c4e7237d3\",\"is_correct\":false}]', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 09:31:59', '2025-11-25 09:31:59'),
(1911, 108, '2 cos²θ − 1 = ?', '[{\"label\":\"cos2\\u03b8\",\"value\":\"6925c4e723fc0\",\"is_correct\":true},{\"label\":\"sin2\\u03b8\",\"value\":\"6925c4e723fc3\",\"is_correct\":false},{\"label\":\"tan2\\u03b8\",\"value\":\"6925c4e723fc4\",\"is_correct\":false},{\"label\":\"-sin2\\u03b8\",\"value\":\"6925c4e723fc5\",\"is_correct\":false}]', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 09:31:59', '2025-11-25 09:31:59'),
(1912, 108, '1 − 2 sin²θ = ?', '[{\"label\":\"cos2\\u03b8\",\"value\":\"6925c4e724e2c\",\"is_correct\":true},{\"label\":\"sin2\\u03b8\",\"value\":\"6925c4e724e2f\",\"is_correct\":false},{\"label\":\"\\u2212cos2\\u03b8\",\"value\":\"6925c4e724e31\",\"is_correct\":false},{\"label\":\"tan2\\u03b8\",\"value\":\"6925c4e724e32\",\"is_correct\":false}]', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 09:31:59', '2025-11-25 09:31:59'),
(1913, 108, 'If A + B = 90°, then tanA × tanB = ?', '[{\"label\":\"0\",\"value\":\"6925c4e7255ea\",\"is_correct\":false},{\"label\":\"2\",\"value\":\"6925c4e7255ee\",\"is_correct\":false},{\"label\":\"tan\\u00b2A\",\"value\":\"6925c4e7255ef\",\"is_correct\":false},{\"label\":\"1\",\"value\":\"6925c4e7255f0\",\"is_correct\":true}]', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 09:31:59', '2025-11-25 09:31:59'),
(1914, 108, 'If sin(A + B) = 1, then A + B = ?', '[{\"label\":\"0\\u00b0\",\"value\":\"6925c4e725ffd\",\"is_correct\":false},{\"label\":\"30\\u00b0\",\"value\":\"6925c4e726001\",\"is_correct\":false},{\"label\":\"90\\u00b0\",\"value\":\"6925c4e726002\",\"is_correct\":true},{\"label\":\"180\\u00b0\",\"value\":\"6925c4e726003\",\"is_correct\":false}]', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 09:31:59', '2025-11-25 09:31:59'),
(1915, 108, 'If cos(A − B) = 1, then A − B = ?', '[{\"label\":\"45\\u00b0\",\"value\":\"6925c4e7268db\",\"is_correct\":false},{\"label\":\"0\\u00b0\",\"value\":\"6925c4e7268df\",\"is_correct\":true},{\"label\":\"90\\u00b0\",\"value\":\"6925c4e7268e0\",\"is_correct\":false},{\"label\":\"180\\u00b0\",\"value\":\"6925c4e7268e1\",\"is_correct\":false}]', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 09:31:59', '2025-11-25 09:31:59'),
(1916, 109, 'sin⁻¹(1/2) = ?', '[{\"label\":\"30\\u00b0\",\"value\":\"6925c6559b694\",\"is_correct\":true},{\"label\":\"45\\u00b0\",\"value\":\"6925c6559b699\",\"is_correct\":false},{\"label\":\"60\\u00b0\",\"value\":\"6925c6559b69a\",\"is_correct\":false},{\"label\":\"90\\u00b0\",\"value\":\"6925c6559b69c\",\"is_correct\":false}]', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 09:38:05', '2025-11-25 09:38:05'),
(1917, 109, 'cos⁻¹(0) = ?', '[{\"label\":\"0\\u00b0\",\"value\":\"6925c6559e0a9\",\"is_correct\":false},{\"label\":\"30\\u00b0\",\"value\":\"6925c6559e0af\",\"is_correct\":false},{\"label\":\"60\\u00b0\",\"value\":\"6925c6559e0b0\",\"is_correct\":false},{\"label\":\"90\\u00b0\",\"value\":\"6925c6559e0b2\",\"is_correct\":true}]', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 09:38:05', '2025-11-25 09:38:05'),
(1918, 109, 'tan⁻¹(1) = ?', '[{\"label\":\"30\\u00b0\",\"value\":\"6925c6559f17d\",\"is_correct\":false},{\"label\":\"45\\u00b0\",\"value\":\"6925c6559f182\",\"is_correct\":true},{\"label\":\"60\\u00b0\",\"value\":\"6925c6559f183\",\"is_correct\":false},{\"label\":\"90\\u00b0\",\"value\":\"6925c6559f185\",\"is_correct\":false}]', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 09:38:05', '2025-11-25 09:38:05'),
(1919, 109, 'If sinθ = sin120°, then θ = ?', '[{\"label\":\"30\\u00b0\",\"value\":\"6925c6559fc71\",\"is_correct\":false},{\"label\":\"45\\u00b0\",\"value\":\"6925c6559fc76\",\"is_correct\":false},{\"label\":\"60\\u00b0\",\"value\":\"6925c6559fc77\",\"is_correct\":true},{\"label\":\"90\\u00b0\",\"value\":\"6925c6559fc78\",\"is_correct\":false}]', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 09:38:05', '2025-11-25 09:38:05'),
(1920, 109, 'If cosθ = cos240°, then θ = ?', '[{\"label\":\"30\\u00b0\",\"value\":\"6925c655a063f\",\"is_correct\":false},{\"label\":\"120\\u00b0\",\"value\":\"6925c655a0643\",\"is_correct\":true},{\"label\":\"60\\u00b0\",\"value\":\"6925c655a0644\",\"is_correct\":false},{\"label\":\"90\\u00b0\",\"value\":\"6925c655a0645\",\"is_correct\":false}]', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 09:38:05', '2025-11-25 09:38:05'),
(1921, 109, 'If sin(2θ) = √3/2, then θ = ?', '[{\"label\":\"30\\u00b0\",\"value\":\"6925c655a10e2\",\"is_correct\":true},{\"label\":\"45\\u00b0\",\"value\":\"6925c655a10e5\",\"is_correct\":false},{\"label\":\"15\\u00b0\",\"value\":\"6925c655a10e6\",\"is_correct\":false},{\"label\":\"60\\u00b0\",\"value\":\"6925c655a10e8\",\"is_correct\":false}]', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 09:38:05', '2025-11-25 09:38:05'),
(1922, 109, 'If cos(2θ) = −1/2, then θ = ?', '[{\"label\":\"15\\u00b0\",\"value\":\"6925c655a1879\",\"is_correct\":false},{\"label\":\"30\\u00b0\",\"value\":\"6925c655a187c\",\"is_correct\":false},{\"label\":\"45\\u00b0\",\"value\":\"6925c655a187d\",\"is_correct\":false},{\"label\":\"60\\u00b0\",\"value\":\"6925c655a187e\",\"is_correct\":true}]', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 09:38:05', '2025-11-25 09:38:05'),
(1923, 109, 'If tan(3θ) = √3, then θ = ?', '[{\"label\":\"10\\u00b0\",\"value\":\"6925c655a1fdf\",\"is_correct\":false},{\"label\":\"15\\u00b0\",\"value\":\"6925c655a1fe3\",\"is_correct\":false},{\"label\":\"20\\u00b0\",\"value\":\"6925c655a1fe4\",\"is_correct\":true},{\"label\":\"30\\u00b0\",\"value\":\"6925c655a1fe5\",\"is_correct\":false}]', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 09:38:05', '2025-11-25 09:38:05'),
(1924, 109, 'If sin(θ + 45°) = 1, then θ = ?', '[{\"label\":\"30\\u00b0\",\"value\":\"6925c655a271a\",\"is_correct\":false},{\"label\":\"45\\u00b0\",\"value\":\"6925c655a271d\",\"is_correct\":true},{\"label\":\"60\\u00b0\",\"value\":\"6925c655a271e\",\"is_correct\":false},{\"label\":\"90\\u00b0\",\"value\":\"6925c655a271f\",\"is_correct\":false}]', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 09:38:05', '2025-11-25 09:38:05'),
(1925, 109, 'If cos(2θ − 30°) = 1, then θ = ?', '[{\"label\":\"15\\u00b0\",\"value\":\"6925c655a2e5e\",\"is_correct\":true},{\"label\":\"30\\u00b0\",\"value\":\"6925c655a2e61\",\"is_correct\":false},{\"label\":\"45\\u00b0\",\"value\":\"6925c655a2e62\",\"is_correct\":false},{\"label\":\"60\\u00b0\",\"value\":\"6925c655a2e63\",\"is_correct\":false}]', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 09:38:05', '2025-11-25 09:38:05'),
(1926, 110, 'King', '{\"hint\":null,\"answer\":\"King\",\"extra_match\":null,\"extra_hint\":null}', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 09:57:58', '2025-11-25 09:57:58'),
(1927, 110, 'Queen', '{\"hint\":null,\"answer\":\"Queen\",\"extra_match\":null,\"extra_hint\":null}', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 09:57:58', '2025-11-25 09:57:58'),
(1928, 110, 'Rook', '{\"hint\":null,\"answer\":\"Rook\",\"extra_match\":null,\"extra_hint\":null}', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 09:57:58', '2025-11-25 09:57:58'),
(1929, 110, 'Bishop', '{\"hint\":null,\"answer\":\"Bishop\",\"extra_match\":null,\"extra_hint\":null}', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 09:57:58', '2025-11-25 09:57:58'),
(1930, 110, 'Knight', '{\"hint\":null,\"answer\":\"Knight\",\"extra_match\":null,\"extra_hint\":null}', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 09:57:58', '2025-11-25 09:57:58'),
(1931, 110, 'Pawn', '{\"hint\":null,\"answer\":\"Pawn\",\"extra_match\":null,\"extra_hint\":null}', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 09:57:58', '2025-11-25 09:57:58'),
(1932, 111, 'Circulatory system', '{\"hint\":\"Moves blood, oxygen, and nutrients through the body\",\"answer\":\"Circulatory system\",\"extra_match\":\"Circulatory\",\"extra_hint\":null}', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 10:09:35', '2025-11-25 10:09:35'),
(1933, 111, 'Respiratory system', '{\"hint\":\"Handles breathing and gas exchange\",\"answer\":\"Respiratory system\",\"extra_match\":\"Respiratory\",\"extra_hint\":null}', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 10:09:35', '2025-11-25 10:09:35'),
(1934, 111, 'Nervous system', '{\"hint\":\"Controls thoughts, movement, and body responses\",\"answer\":\"Nervous system\",\"extra_match\":\"Nervous\",\"extra_hint\":null}', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 10:09:35', '2025-11-25 10:09:35'),
(1935, 111, 'Digestive system', '{\"hint\":\"Breaks down food and absorbs nutrients\",\"answer\":\"Digestive system\",\"extra_match\":\"Digestive\",\"extra_hint\":null}', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 10:09:35', '2025-11-25 10:09:35'),
(1936, 111, 'Urinary system', '{\"hint\":\"Removes liquid waste from the body\",\"answer\":\"Urinary system\",\"extra_match\":\"Urinary\",\"extra_hint\":null}', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 10:09:35', '2025-11-25 10:09:35'),
(1937, 111, 'Endocrine system', '{\"hint\":\"Uses hormones to regulate body processes\",\"answer\":\"Endocrine system\",\"extra_match\":\"Endocrine\",\"extra_hint\":null}', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 10:09:35', '2025-11-25 10:09:35'),
(1938, 111, 'Skeletal system', '{\"hint\":\"Provides structure and protects organs\",\"answer\":\"Skeletal system\",\"extra_match\":\"Skeletal\",\"extra_hint\":null}', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 10:09:35', '2025-11-25 10:09:35'),
(1939, 111, 'Muscular system', '{\"hint\":\"Allows movement and maintains posture\",\"answer\":\"Muscular system\",\"extra_match\":\"Muscular\",\"extra_hint\":null}', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 10:09:35', '2025-11-25 10:09:35'),
(1940, 111, 'Integumentary system', '{\"hint\":\"Protects the body (skin, hair, nails)\",\"answer\":\"Integumentary system\",\"extra_match\":\"Integumentary\",\"extra_hint\":null}', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 10:09:35', '2025-11-25 10:09:35'),
(1941, 111, 'Immune system', '{\"hint\":\"Defends against infections and diseases\",\"answer\":\"Immune system\",\"extra_match\":\"Immune\",\"extra_hint\":null}', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 10:09:35', '2025-11-25 10:09:35');
INSERT INTO `questions` (`id`, `quiz_id`, `title`, `content`, `display_order`, `total_attempts`, `correct_attempts`, `total_attempts_level_one`, `correct_attempts_level_one`, `total_attempts_level_two`, `correct_attempts_level_two`, `total_attempts_level_three`, `correct_attempts_level_three`, `total_attempts_level_four`, `correct_attempts_level_four`, `created_at`, `updated_at`) VALUES
(1942, 111, 'Reproductive system', '{\"hint\":\"Enables reproduction and produces sex cells\",\"answer\":\"Reproductive system\",\"extra_match\":\"Reproductive\",\"extra_hint\":null}', 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 10:09:35', '2025-11-25 10:09:35'),
(1943, 112, 'Helium', '{\"hint\":\"He\",\"answer\":\"Helium\",\"extra_match\":null,\"extra_hint\":null}', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 10:15:51', '2025-11-25 10:15:51'),
(1944, 112, 'Neon', '{\"hint\":\"Ne\",\"answer\":\"Neon\",\"extra_match\":null,\"extra_hint\":null}', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 10:15:51', '2025-11-25 10:15:51'),
(1945, 112, 'Argon', '{\"hint\":\"Ar\",\"answer\":\"Argon\",\"extra_match\":null,\"extra_hint\":null}', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 10:15:51', '2025-11-25 10:15:51'),
(1946, 112, 'Krypton', '{\"hint\":\"Kr\",\"answer\":\"Krypton\",\"extra_match\":null,\"extra_hint\":null}', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 10:15:51', '2025-11-25 10:15:51'),
(1947, 112, 'Xenon', '{\"hint\":\"Xe\",\"answer\":\"Xenon\",\"extra_match\":null,\"extra_hint\":null}', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 10:15:51', '2025-11-25 10:15:51'),
(1948, 112, 'Radon', '{\"hint\":\"Rn\",\"answer\":\"Radon\",\"extra_match\":null,\"extra_hint\":null}', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 10:15:51', '2025-11-25 10:15:51'),
(1949, 113, 'Fluorine', '{\"hint\":\"F\",\"answer\":\"Fluorine\",\"extra_match\":null,\"extra_hint\":null}', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 10:45:41', '2025-11-25 10:45:41'),
(1950, 113, 'Chlorine', '{\"hint\":\"Cl\",\"answer\":\"Chlorine\",\"extra_match\":null,\"extra_hint\":null}', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 10:45:41', '2025-11-25 10:45:41'),
(1951, 113, 'Bromine', '{\"hint\":\"Br\",\"answer\":\"Bromine\",\"extra_match\":null,\"extra_hint\":null}', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 10:45:41', '2025-11-25 10:45:41'),
(1952, 113, 'Iodine', '{\"hint\":\"I\",\"answer\":\"Iodine\",\"extra_match\":null,\"extra_hint\":null}', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 10:45:41', '2025-11-25 10:45:41'),
(1953, 113, 'Astatine', '{\"hint\":\"At\",\"answer\":\"Astatine\",\"extra_match\":null,\"extra_hint\":null}', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 10:45:41', '2025-11-25 10:45:41'),
(1954, 114, 'Lithium', '{\"hint\":\"Li\",\"answer\":\"Lithium\",\"extra_match\":null,\"extra_hint\":null}', 1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 10:48:31', '2025-11-26 09:40:29'),
(1955, 114, 'Sodium', '{\"hint\":\"Na\",\"answer\":\"Sodium\",\"extra_match\":null,\"extra_hint\":null}', 2, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 10:48:31', '2025-11-26 09:40:29'),
(1956, 114, 'Potassium', '{\"hint\":\"K\",\"answer\":\"Potassium\",\"extra_match\":null,\"extra_hint\":null}', 3, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 10:48:31', '2025-11-26 09:40:29'),
(1957, 114, 'Rubidium', '{\"hint\":\"Rb\",\"answer\":\"Rubidium\",\"extra_match\":null,\"extra_hint\":null}', 4, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 10:48:31', '2025-11-26 09:40:29'),
(1958, 114, 'Cesium', '{\"hint\":\"Cs\",\"answer\":\"Cesium\",\"extra_match\":null,\"extra_hint\":null}', 5, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 10:48:31', '2025-11-26 09:40:29'),
(1959, 114, 'Francium', '{\"hint\":\"Fr\",\"answer\":\"Francium\",\"extra_match\":null,\"extra_hint\":null}', 6, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 10:48:31', '2025-11-26 09:40:29'),
(1960, 115, 'Canada', '{\"hint\":\"Second-largest country in the world by land area\",\"answer\":\"Canada\",\"extra_match\":null,\"extra_hint\":null}', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 10:56:13', '2025-11-25 10:56:13'),
(1961, 115, 'France', '{\"hint\":\"Famous for the Eiffel Tower and French cuisine\",\"answer\":\"France\",\"extra_match\":null,\"extra_hint\":null}', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 10:56:13', '2025-11-25 10:56:13'),
(1962, 115, 'Germany', '{\"hint\":\"Known for its engineering, cars, and Oktoberfest\",\"answer\":\"Germany\",\"extra_match\":null,\"extra_hint\":null}', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 10:56:13', '2025-11-25 10:56:13'),
(1963, 115, 'Italy', '{\"hint\":\"Home of Rome, pasta, and Renaissance art\",\"answer\":\"Italy\",\"extra_match\":null,\"extra_hint\":null}', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 10:56:13', '2025-11-25 10:56:13'),
(1964, 115, 'Japan', '{\"hint\":\"An island nation in East Asia known for technology and sushi\",\"answer\":\"Japan\",\"extra_match\":null,\"extra_hint\":null}', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 10:56:13', '2025-11-25 10:56:13'),
(1965, 115, 'United Kingdom', '{\"hint\":\"Includes England, Scotland, Wales, and Northern Ireland\",\"answer\":\"United Kingdom\",\"extra_match\":\"UK\",\"extra_hint\":null}', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 10:56:13', '2025-11-25 10:56:13'),
(1966, 115, 'United States', '{\"hint\":\"Largest economy in the G7, located in North America\",\"answer\":\"United States\",\"extra_match\":\"US\",\"extra_hint\":null}', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 10:56:13', '2025-11-25 10:56:13'),
(1967, 116, 'Red', '{\"hint\":\"Primary\",\"answer\":\"Red\",\"extra_match\":null,\"extra_hint\":null}', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 11:13:05', '2025-11-25 11:13:05'),
(1968, 116, 'Blue', '{\"hint\":\"Primary\",\"answer\":\"Blue\",\"extra_match\":null,\"extra_hint\":null}', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 11:13:05', '2025-11-25 11:13:05'),
(1969, 116, 'Yellow', '{\"hint\":\"Primary\",\"answer\":\"Yellow\",\"extra_match\":null,\"extra_hint\":null}', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 11:13:05', '2025-11-25 11:13:05'),
(1970, 116, 'Green', '{\"hint\":\"Secondary\",\"answer\":\"Green\",\"extra_match\":null,\"extra_hint\":null}', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 11:13:05', '2025-11-25 11:13:05'),
(1971, 116, 'Orange', '{\"hint\":\"Secondary\",\"answer\":\"Orange\",\"extra_match\":null,\"extra_hint\":null}', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 11:13:05', '2025-11-25 11:13:05'),
(1972, 116, 'Purple', '{\"hint\":\"Secondary\",\"answer\":\"Purple\",\"extra_match\":null,\"extra_hint\":null}', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 11:13:05', '2025-11-25 11:13:05'),
(1973, 117, 'Meter (m)', '{\"hint\":\"The SI unit of length; roughly the distance light travels in 1\\/299,792,458 seconds\",\"answer\":\"Meter (m)\",\"extra_match\":\"Meter\",\"extra_hint\":null}', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 11:23:31', '2025-11-25 11:23:31'),
(1974, 117, 'Kilogram (kg)', '{\"hint\":\"The SI unit of mass; originally defined by a platinum-iridium cylinder\",\"answer\":\"Kilogram (kg)\",\"extra_match\":\"Kilogram\",\"extra_hint\":null}', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 11:23:31', '2025-11-25 11:23:31'),
(1975, 117, 'Second (s)', '{\"hint\":\"The SI unit of time; based on the vibrations of cesium atoms\",\"answer\":\"Second (s)\",\"extra_match\":\"Second\",\"extra_hint\":null}', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 11:23:31', '2025-11-25 11:23:31'),
(1976, 117, 'Ampere (A)', '{\"hint\":\"The SI unit of electric current\",\"answer\":\"Ampere (A)\",\"extra_match\":\"Ampere\",\"extra_hint\":null}', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 11:23:31', '2025-11-25 11:23:31'),
(1977, 117, 'Kelvin (K)', '{\"hint\":\"The SI unit of temperature; absolute zero is 0 K\",\"answer\":\"Kelvin (K)\",\"extra_match\":\"Kelvin\",\"extra_hint\":null}', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 11:23:31', '2025-11-25 11:23:31'),
(1978, 117, 'Mole (mol)', '{\"hint\":\"The SI unit of amount of substance; 1 mole contains Avogadro\\u2019s number of particles\",\"answer\":\"Mole (mol)\",\"extra_match\":\"Mole\",\"extra_hint\":null}', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 11:23:31', '2025-11-25 11:23:31'),
(1979, 117, 'Candela (cd)', '{\"hint\":\"The SI unit of luminous intensity; measures brightness of light\",\"answer\":\"Candela (cd)\",\"extra_match\":\"Candela\",\"extra_hint\":null}', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 11:23:31', '2025-11-25 11:23:31'),
(1980, 118, 'Solid', '{\"hint\":\"Has a fixed shape and volume; particles are tightly packed and vibrate in place\",\"answer\":\"Solid\",\"extra_match\":null,\"extra_hint\":null}', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 11:29:48', '2025-11-25 11:29:48'),
(1981, 118, 'Liquid', '{\"hint\":\"Has a fixed volume but takes the shape of its container; particles are close but can move past each other\",\"answer\":\"Liquid\",\"extra_match\":null,\"extra_hint\":null}', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 11:29:48', '2025-11-25 11:29:48'),
(1982, 118, 'Gas', '{\"hint\":\"Has neither fixed shape nor fixed volume; particles move freely and spread out to fill any container\",\"answer\":\"Gas\",\"extra_match\":null,\"extra_hint\":null}', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 11:29:48', '2025-11-25 11:29:48'),
(1983, 118, 'Plasma', '{\"hint\":\"An ionized gas found in stars and neon lights; particles carry electric charge and move very fast\",\"answer\":\"Plasma\",\"extra_match\":null,\"extra_hint\":null}', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 11:29:48', '2025-11-25 11:29:48'),
(1984, 119, 'Andorra', '{\"hint\":\"A tiny country in the Pyrenees mountains between France and Spain\",\"answer\":\"Andorra\",\"extra_match\":null,\"extra_hint\":null}', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 12:20:49', '2025-11-25 12:20:49'),
(1985, 119, 'Austria', '{\"hint\":\"Famous for Vienna and alpine skiing\",\"answer\":\"Austria\",\"extra_match\":null,\"extra_hint\":null}', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 12:20:49', '2025-11-25 12:20:49'),
(1986, 119, 'Belarus', '{\"hint\":\"Located east of Poland, known for its forests and Minsk\",\"answer\":\"Belarus\",\"extra_match\":null,\"extra_hint\":null}', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 12:20:49', '2025-11-25 12:20:49'),
(1987, 119, 'Czech Republic', '{\"hint\":\"Home of Prague and historic Bohemia\",\"answer\":\"Czech Republic\",\"extra_match\":\"Czechia\",\"extra_hint\":null}', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 12:20:49', '2025-11-25 12:20:49'),
(1988, 119, 'Hungary', '{\"hint\":\"Famous for Budapest and Lake Balaton\",\"answer\":\"Hungary\",\"extra_match\":null,\"extra_hint\":null}', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 12:20:49', '2025-11-25 12:20:49'),
(1989, 119, 'Liechtenstein', '{\"hint\":\"A very small country between Switzerland and Austria\",\"answer\":\"Liechtenstein\",\"extra_match\":null,\"extra_hint\":null}', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 12:20:49', '2025-11-25 12:20:49'),
(1990, 119, 'Luxembourg', '{\"hint\":\"Small wealthy nation bordered by Belgium, France, and Germany\",\"answer\":\"Luxembourg\",\"extra_match\":null,\"extra_hint\":null}', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 12:20:49', '2025-11-25 12:20:49'),
(1991, 119, 'North Macedonia', '{\"hint\":\"Located in the Balkans, with Skopje as its capital\",\"answer\":\"North Macedonia\",\"extra_match\":null,\"extra_hint\":null}', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 12:20:49', '2025-11-25 12:20:49'),
(1992, 119, 'San Marino', '{\"hint\":\"Enclosed within Italy; one of the world\\u2019s oldest republics\",\"answer\":\"San Marino\",\"extra_match\":null,\"extra_hint\":null}', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 12:20:49', '2025-11-25 12:20:49'),
(1993, 119, 'Serbia', '{\"hint\":\"Balkan country with Belgrade as its capital\",\"answer\":\"Serbia\",\"extra_match\":null,\"extra_hint\":null}', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 12:20:49', '2025-11-25 12:20:49'),
(1994, 119, 'Slovakia', '{\"hint\":\"Landlocked country with Bratislava and the Tatra mountains\",\"answer\":\"Slovakia\",\"extra_match\":null,\"extra_hint\":null}', 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 12:20:49', '2025-11-25 12:20:49'),
(1995, 119, 'Switzerland', '{\"hint\":\"Famous for Alps, chocolate, and banking\",\"answer\":\"Switzerland\",\"extra_match\":null,\"extra_hint\":null}', 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 12:20:49', '2025-11-25 12:20:49'),
(1996, 119, 'Kosovo', '{\"hint\":\"Declared independence from Serbia in 2008; landlocked in the Balkans\",\"answer\":\"Kosovo\",\"extra_match\":null,\"extra_hint\":null}', 13, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-25 12:20:49', '2025-11-25 12:20:49'),
(1997, 120, 'Brunei Darussalam', '{\"hint\":\"Known for its wealth and the long-reigning Sultan\",\"answer\":\"Brunei Darussalam\",\"extra_match\":null,\"extra_hint\":null}', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 03:00:22', '2025-11-26 03:00:22'),
(1998, 120, 'Cambodia', '{\"hint\":\"Home to Angkor Wat, one of the largest religious monuments in the world\",\"answer\":\"Cambodia\",\"extra_match\":null,\"extra_hint\":null}', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 03:00:22', '2025-11-26 03:00:22'),
(1999, 120, 'Indonesia', '{\"hint\":\"Its main island of Java is the most populous island on Earth\",\"answer\":\"Indonesia\",\"extra_match\":null,\"extra_hint\":null}', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 03:00:22', '2025-11-26 03:00:22'),
(2000, 120, 'Lao People’s Democratic Republic', '{\"hint\":\"The only landlocked country in Southeast Asia\",\"answer\":\"Lao People\\u2019s Democratic Republic\",\"extra_match\":\"Laos\",\"extra_hint\":null}', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 03:00:22', '2025-11-26 03:00:22'),
(2001, 120, 'Malaysia', '{\"hint\":\"Known for the Petronas Twin Towers\",\"answer\":\"Malaysia\",\"extra_match\":null,\"extra_hint\":null}', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 03:04:20', '2025-11-26 03:04:20'),
(2002, 120, 'Myanmar', '{\"hint\":\"Formerly known as Burma\",\"answer\":\"Myanmar\",\"extra_match\":null,\"extra_hint\":null}', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 03:04:20', '2025-11-26 03:04:20'),
(2003, 120, 'Philippines', '{\"hint\":\"Known for its beaches, jeepneys, and the capital city, Manila\",\"answer\":\"Philippines\",\"extra_match\":null,\"extra_hint\":null}', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 03:04:20', '2025-11-26 03:04:20'),
(2004, 120, 'Singapore', '{\"hint\":\"Known for its strict cleanliness, modern skyline, and Merlion statue\",\"answer\":\"Singapore\",\"extra_match\":null,\"extra_hint\":null}', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 03:04:20', '2025-11-26 03:04:20'),
(2005, 120, 'Thailand', '{\"hint\":\"Known for Bangkok, beautiful temples, and spicy cuisine\",\"answer\":\"Thailand\",\"extra_match\":null,\"extra_hint\":null}', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 03:04:20', '2025-11-26 03:04:20'),
(2006, 120, 'Vietnam', '{\"hint\":\"Famous for Ha Long Bay and its long S-shaped coastline\",\"answer\":\"Vietnam\",\"extra_match\":null,\"extra_hint\":null}', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 03:04:20', '2025-11-26 03:04:20'),
(2007, 121, 'Argentina', '{\"hint\":\"Home of tango, Patagonia, and the Pampas\",\"answer\":\"Argentina\",\"extra_match\":null,\"extra_hint\":null}', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 11:00:39', '2025-11-26 11:00:39'),
(2008, 121, 'Bolivia', '{\"hint\":\"Landlocked nation with Lake Titicaca and the Uyuni salt flats\",\"answer\":\"Bolivia\",\"extra_match\":null,\"extra_hint\":null}', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 11:03:33', '2025-11-26 11:03:33'),
(2009, 121, 'Brazil', '{\"hint\":\"Largest country in South America; famous for the Amazon and Carnival\",\"answer\":\"Brazil\",\"extra_match\":null,\"extra_hint\":null}', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 11:03:33', '2025-11-26 11:03:33'),
(2010, 121, 'Chile', '{\"hint\":\"Long, narrow country stretching along the Andes and the Pacific\",\"answer\":\"Chile\",\"extra_match\":null,\"extra_hint\":null}', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 11:03:33', '2025-11-26 11:03:33'),
(2011, 121, 'Colombia', '{\"hint\":\"The only South American country with coasts on both the Pacific and Caribbean\",\"answer\":\"Colombia\",\"extra_match\":null,\"extra_hint\":null}', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 11:03:33', '2025-11-26 11:03:33'),
(2012, 121, 'Ecuador', '{\"hint\":\"Named for the equator; gateway to the Gal\\u00e1pagos Islands\",\"answer\":\"Ecuador\",\"extra_match\":null,\"extra_hint\":null}', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 11:03:33', '2025-11-26 11:03:33'),
(2013, 121, 'Guyana', '{\"hint\":\"English-speaking nation known for rainforests and Kaieteur Falls\",\"answer\":\"Guyana\",\"extra_match\":null,\"extra_hint\":null}', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 11:03:33', '2025-11-26 11:03:33'),
(2014, 121, 'Paraguay', '{\"hint\":\"Landlocked country where Guaran\\u00ed is widely spoken\",\"answer\":\"Paraguay\",\"extra_match\":null,\"extra_hint\":null}', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 11:03:33', '2025-11-26 11:03:33'),
(2015, 121, 'Peru', '{\"hint\":\"Home of Machu Picchu and ancient Inca civilization\",\"answer\":\"Peru\",\"extra_match\":null,\"extra_hint\":null}', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 11:03:33', '2025-11-26 11:03:33'),
(2016, 121, 'Suriname', '{\"hint\":\"Small Dutch-speaking country with dense jungle and diverse culture\",\"answer\":\"Suriname\",\"extra_match\":null,\"extra_hint\":null}', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 11:03:33', '2025-11-26 11:03:33'),
(2017, 121, 'Uruguay', '{\"hint\":\"Known for beaches, mate culture, and high quality of life\",\"answer\":\"Uruguay\",\"extra_match\":null,\"extra_hint\":null}', 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 11:03:33', '2025-11-26 11:03:33'),
(2018, 121, 'Venezuela', '{\"hint\":\"Home to Angel Falls, the world\\u2019s tallest waterfall\",\"answer\":\"Venezuela\",\"extra_match\":null,\"extra_hint\":null}', 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 11:03:33', '2025-11-26 11:03:33'),
(2019, 122, 'Russia', '{\"hint\":\"The largest country in the world, spanning Eastern Europe and northern Asia\",\"answer\":\"Russia\",\"extra_match\":null,\"extra_hint\":null}', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 11:14:44', '2025-11-26 11:14:44'),
(2020, 122, 'Canada', '{\"hint\":\"Second largest, known for its immense wilderness and countless lakes\",\"answer\":\"Canada\",\"extra_match\":null,\"extra_hint\":null}', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 11:14:44', '2025-11-26 11:14:44'),
(2021, 122, 'China', '{\"hint\":\"The biggest country in East Asia with diverse landscapes and climates\",\"answer\":\"China\",\"extra_match\":null,\"extra_hint\":null}', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 11:14:44', '2025-11-26 11:14:44'),
(2022, 122, 'United States', '{\"hint\":\"Includes the mainland plus Alaska, one of the most expansive regions on Earth\",\"answer\":\"United States\",\"extra_match\":\"US\",\"extra_hint\":null}', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 11:14:44', '2025-11-26 11:14:44'),
(2023, 122, 'Brazil', '{\"hint\":\"The largest country in South America and home to most of the Amazon Rainforest\",\"answer\":\"Brazil\",\"extra_match\":null,\"extra_hint\":null}', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 11:14:44', '2025-11-26 11:14:44'),
(2024, 122, 'Australia', '{\"hint\":\"A country and continent known for deserts, reefs, and unique wildlife\",\"answer\":\"Australia\",\"extra_match\":null,\"extra_hint\":null}', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 11:14:44', '2025-11-26 11:14:44'),
(2025, 122, 'India', '{\"hint\":\"One of the largest and most populous countries, stretching from the Himalayas to coastal plains\",\"answer\":\"India\",\"extra_match\":null,\"extra_hint\":null}', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 11:14:44', '2025-11-26 11:14:44'),
(2026, 122, 'Argentina', '{\"hint\":\"Second largest in South America, featuring Patagonia and the Pampas\",\"answer\":\"Argentina\",\"extra_match\":null,\"extra_hint\":null}', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 11:14:44', '2025-11-26 11:14:44'),
(2027, 122, 'Kazakhstan', '{\"hint\":\"A vast landlocked country in Central Asia and part of Eastern Europe\",\"answer\":\"Kazakhstan\",\"extra_match\":null,\"extra_hint\":null}', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 11:14:44', '2025-11-26 11:14:44'),
(2028, 122, 'Algeria', '{\"hint\":\"Africa\\u2019s largest country, dominated by the Sahara Desert\",\"answer\":\"Algeria\",\"extra_match\":null,\"extra_hint\":null}', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 11:14:44', '2025-11-26 11:14:44'),
(2029, 123, 'New moon', '{\"hint\":\"The Moon is between Earth and the Sun; its illuminated side faces away from us.\",\"answer\":\"New moon\",\"extra_match\":null,\"extra_hint\":null}', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 11:20:23', '2025-11-26 11:20:23'),
(2030, 123, 'Waxing crescent', '{\"hint\":\"A small sliver of the Moon becomes visible on the right side.\",\"answer\":\"Waxing crescent\",\"extra_match\":null,\"extra_hint\":null}', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 11:20:24', '2025-11-26 11:20:24'),
(2031, 123, 'First quarter', '{\"hint\":\"Half of the Moon\\u2019s disk is illuminated on the right.\",\"answer\":\"First quarter\",\"extra_match\":null,\"extra_hint\":null}', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 11:20:24', '2025-11-26 11:20:24'),
(2032, 123, 'Waxing gibbous', '{\"hint\":\"More than half of the Moon is illuminated as it approaches full.\",\"answer\":\"Waxing gibbous\",\"extra_match\":null,\"extra_hint\":null}', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 11:20:24', '2025-11-26 11:20:24'),
(2033, 123, 'Full moon', '{\"hint\":\"The entire face of the Moon is illuminated and fully visible.\",\"answer\":\"Full moon\",\"extra_match\":null,\"extra_hint\":null}', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 11:20:24', '2025-11-26 11:20:24'),
(2034, 123, 'Waning gibbous', '{\"hint\":\"The illumination decreases, starting from the right side.\",\"answer\":\"Waning gibbous\",\"extra_match\":null,\"extra_hint\":null}', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 11:20:24', '2025-11-26 11:20:24'),
(2035, 123, 'Last quarter', '{\"hint\":\"Half of the Moon is lit on the left side.\",\"answer\":\"Last quarter\",\"extra_match\":null,\"extra_hint\":null}', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 11:20:24', '2025-11-26 11:20:24'),
(2036, 123, 'Waning crescent', '{\"hint\":\"Only a thin crescent on the left side remains before returning to New Moon.\",\"answer\":\"Waning crescent\",\"extra_match\":null,\"extra_hint\":null}', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 11:20:24', '2025-11-26 11:20:24'),
(2037, 124, 'Circle', '{\"hint\":\"A perfectly round shape with no edges or corners.\",\"answer\":\"Circle\",\"extra_match\":null,\"extra_hint\":null}', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 11:24:50', '2025-11-26 11:24:50'),
(2038, 124, 'Square', '{\"hint\":\"Four equal sides and four right angles.\",\"answer\":\"Square\",\"extra_match\":null,\"extra_hint\":null}', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 11:24:50', '2025-11-26 11:24:50'),
(2039, 124, 'Rectangle', '{\"hint\":\"Opposite sides equal with four right angles.\",\"answer\":\"Rectangle\",\"extra_match\":null,\"extra_hint\":null}', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 11:24:50', '2025-11-26 11:24:50'),
(2040, 124, 'Triangle', '{\"hint\":\"Three sides and three angles.\",\"answer\":\"Triangle\",\"extra_match\":null,\"extra_hint\":null}', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 11:24:50', '2025-11-26 11:24:50'),
(2041, 124, 'Pentagon', '{\"hint\":\"Five-sided polygon.\",\"answer\":\"Pentagon\",\"extra_match\":null,\"extra_hint\":null}', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 11:24:50', '2025-11-26 11:24:50'),
(2042, 124, 'Hexagon', '{\"hint\":\"Six-sided polygon.\",\"answer\":\"Hexagon\",\"extra_match\":null,\"extra_hint\":null}', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 11:24:50', '2025-11-26 11:24:50'),
(2043, 124, 'Octagon', '{\"hint\":\"Eight-sided polygon, often seen on stop signs.\",\"answer\":\"Octagon\",\"extra_match\":null,\"extra_hint\":null}', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 11:24:50', '2025-11-26 11:24:50'),
(2044, 124, 'Oval', '{\"hint\":\"A stretched circle with two focal points.\",\"answer\":\"Oval\",\"extra_match\":\"Ellipse\",\"extra_hint\":null}', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 11:24:50', '2025-11-26 11:24:50'),
(2045, 124, 'Parallelogram', '{\"hint\":\"Opposite sides parallel and equal in length.\",\"answer\":\"Parallelogram\",\"extra_match\":null,\"extra_hint\":null}', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 11:24:50', '2025-11-26 11:24:50'),
(2046, 124, 'Trapezoid', '{\"hint\":\"A quadrilateral with at least one pair of parallel sides.\",\"answer\":\"Trapezoid\",\"extra_match\":\"Trapezium\",\"extra_hint\":null}', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 11:24:50', '2025-11-26 11:24:50'),
(2047, 125, 'Bahamas', '{\"hint\":\"amous for its islands and pink sand beaches; Nassau is the capital.\",\"answer\":\"Bahamas\",\"extra_match\":null,\"extra_hint\":null}', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 11:36:50', '2025-11-26 11:36:50'),
(2048, 125, 'Barbados', '{\"hint\":\"The easternmost island in the Caribbean, known for its beautiful beaches and historic Bridgetown.\",\"answer\":\"Barbados\",\"extra_match\":null,\"extra_hint\":null}', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 11:36:50', '2025-11-26 11:36:50'),
(2049, 125, 'Cuba', '{\"hint\":\"The largest Caribbean island; Havana is the capital.\",\"answer\":\"Cuba\",\"extra_match\":null,\"extra_hint\":null}', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 11:36:50', '2025-11-26 11:36:50'),
(2050, 125, 'Jamaica', '{\"hint\":\"An island nation famous for its Blue Mountains, lush rainforests, and tropical climate.\",\"answer\":\"Jamaica\",\"extra_match\":null,\"extra_hint\":null}', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 11:36:50', '2025-11-26 11:36:50'),
(2051, 125, 'Haiti', '{\"hint\":\"Shares the island of Hispaniola with the Dominican Republic; Port-au-Prince is the capital.\",\"answer\":\"Haiti\",\"extra_match\":null,\"extra_hint\":null}', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 11:36:50', '2025-11-26 11:36:50'),
(2052, 125, 'Dominican Republic', '{\"hint\":\"Shares Hispaniola with Haiti; famous for Punta Cana and baseball.\",\"answer\":\"Dominican Republic\",\"extra_match\":null,\"extra_hint\":null}', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 11:36:50', '2025-11-26 11:36:50'),
(2053, 125, 'Trinidad and Tobago', '{\"hint\":\"A twin-island nation located near Venezuela, known for its diverse wildlife and tropical beaches.\",\"answer\":\"Trinidad and Tobago\",\"extra_match\":null,\"extra_hint\":null}', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 11:36:50', '2025-11-26 11:36:50'),
(2054, 125, 'Saint Lucia', '{\"hint\":\"Famous for the Pitons mountains and tropical beaches.\",\"answer\":\"Saint Lucia\",\"extra_match\":null,\"extra_hint\":null}', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 11:36:50', '2025-11-26 11:36:50'),
(2055, 125, 'Grenada', '{\"hint\":\"Known as the \\u201cIsland of Spice\\u201d for its nutmeg production.\",\"answer\":\"Grenada\",\"extra_match\":null,\"extra_hint\":null}', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 11:36:50', '2025-11-26 11:36:50'),
(2056, 125, 'Saint Kitts and Nevis', '{\"hint\":\"The smallest sovereign state in the Western Hemisphere.\",\"answer\":\"Saint Kitts and Nevis\",\"extra_match\":null,\"extra_hint\":null}', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 11:36:50', '2025-11-26 11:36:50'),
(2057, 125, 'Antigua and Barbuda', '{\"hint\":\"365 beaches \\u2014 one for each day of the year!\",\"answer\":\"Antigua and Barbuda\",\"extra_match\":null,\"extra_hint\":null}', 11, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 11:36:50', '2025-11-26 11:36:50'),
(2058, 125, 'Saint Vincent and the Grenadines', '{\"hint\":\"Popular sailing destination, includes hundreds of small islands.\",\"answer\":\"Saint Vincent and the Grenadines\",\"extra_match\":null,\"extra_hint\":null}', 12, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 11:36:50', '2025-11-26 11:36:50'),
(2059, 126, '<p>What does JavaScript primarily add to a web page?</p>', '[{\"label\":\"Structure\",\"value\":\"6927f439a430f\",\"is_correct\":false},{\"label\":\"Style and Layout\",\"value\":\"6927f439a431a\",\"is_correct\":false},{\"label\":\"Interactivity and Behavior\",\"value\":\"6927f439a431c\",\"is_correct\":true},{\"label\":\"Metadata\",\"value\":\"6927f439a431f\",\"is_correct\":false}]', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-27 00:46:41', '2025-11-27 01:18:25'),
(2060, 126, '<p>How do you write a single-line comment in JavaScript?</p>', '[{\"label\":\"<code>\\/\\/ This is a comment<\\/code>\",\"value\":\"6927f439a9d90\",\"is_correct\":true},{\"label\":\"<code># This is a comment<\\/code>\",\"value\":\"6927f439a9d94\",\"is_correct\":false},{\"label\":\"<code>\\/* This is a comment *\\/<\\/code>\",\"value\":\"6927f439a9d96\",\"is_correct\":false},{\"label\":\"None of the above\",\"value\":\"6927f439a9d98\",\"is_correct\":false}]', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-27 00:46:41', '2025-11-27 01:18:25'),
(2061, 126, '<p>Which keyword is used to declare a variable in modern JavaScript?</p>', '[{\"label\":\"<code>var<\\/code>\",\"value\":\"6927f439abb1e\",\"is_correct\":false},{\"label\":\"<code>let<\\/code>\",\"value\":\"6927f439abb22\",\"is_correct\":true},{\"label\":\"<code>variable<\\/code>\",\"value\":\"6927f439abb24\",\"is_correct\":false},{\"label\":\"<code>create<\\/code>\",\"value\":\"6927f439abb26\",\"is_correct\":false}]', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-27 00:46:41', '2025-11-27 01:18:25'),
(2062, 126, '<p>What is the result of <code>typeof 42</code></p>', '[{\"label\":\"<code>\\\"number\\\"<\\/code>\",\"value\":\"6927f439ada9c\",\"is_correct\":true},{\"label\":\"<code>\\\"string\\\"<\\/code>\",\"value\":\"6927f439adaa5\",\"is_correct\":false},{\"label\":\"<code>\\\"integer\\\"<\\/code>\",\"value\":\"6927f439adaac\",\"is_correct\":false},{\"label\":\"<code>\\\"value\\\"<\\/code>\",\"value\":\"6927f439adab1\",\"is_correct\":false}]', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-27 00:46:41', '2025-11-27 01:18:25'),
(2063, 126, '<p>Which of these is a Boolean value?</p>', '[{\"label\":\"<code>\\\"true\\\"<\\/code>\",\"value\":\"6927f439b00ad\",\"is_correct\":false},{\"label\":\"<code>42<\\/code>\",\"value\":\"6927f439b00b2\",\"is_correct\":false},{\"label\":\"<code>true<\\/code>\",\"value\":\"6927f439b00b4\",\"is_correct\":true},{\"label\":\"<code>\\\"false\\\"<\\/code>\",\"value\":\"6927f439b00b7\",\"is_correct\":false}]', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-27 00:58:13', '2025-11-27 01:18:25'),
(2064, 126, '<p>What is the purpose of the <code>if</code> statement?</p>', '[{\"label\":\"To declare a function\",\"value\":\"6927f439b1f38\",\"is_correct\":false},{\"label\":\"To loop through code\",\"value\":\"6927f439b1f3c\",\"is_correct\":false},{\"label\":\"To execute code based on a condition\",\"value\":\"6927f439b1f3e\",\"is_correct\":true},{\"label\":\"To define an object\",\"value\":\"6927f439b1f40\",\"is_correct\":false}]', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-27 00:58:13', '2025-11-27 01:18:25'),
(2065, 126, '<p>What is an Array in JavaScript?</p>', '[{\"label\":\"A single value\",\"value\":\"6927f439b3a6d\",\"is_correct\":false},{\"label\":\"A function that returns multiple values\",\"value\":\"6927f439b3a71\",\"is_correct\":false},{\"label\":\"A collection of key-value pairs\",\"value\":\"6927f439b3a73\",\"is_correct\":false},{\"label\":\"An ordered list of values\",\"value\":\"6927f439b3a75\",\"is_correct\":true}]', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-27 00:58:13', '2025-11-27 01:18:25'),
(2066, 126, '<p>Which operator is used for assignment?</p>', '[{\"label\":\"<code>==<\\/code>\",\"value\":\"6927f439b55f4\",\"is_correct\":false},{\"label\":\"<code>=<\\/code>\",\"value\":\"6927f439b55f9\",\"is_correct\":true},{\"label\":\"<code>===<\\/code>\",\"value\":\"6927f439b55fc\",\"is_correct\":false},{\"label\":\"<code>:=<\\/code>\",\"value\":\"6927f439b55fd\",\"is_correct\":false}]', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-27 00:58:13', '2025-11-27 01:18:25'),
(2067, 126, '<p>What is the file extension for a JavaScript file?</p>', '[{\"label\":\"<code>.java<\\/code>\",\"value\":\"6927f439b7428\",\"is_correct\":false},{\"label\":\"<code>.js<\\/code>\",\"value\":\"6927f439b742c\",\"is_correct\":true},{\"label\":\"<code>.html<\\/code>\",\"value\":\"6927f439b742e\",\"is_correct\":false},{\"label\":\"<code>.css<\\/code>\",\"value\":\"6927f439b7430\",\"is_correct\":false}]', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-27 00:58:13', '2025-11-27 01:18:25'),
(2068, 126, '<p>Which built-in object is used to output data to the browser\'s console?</p>', '[{\"label\":\"<code>window<\\/code>\",\"value\":\"6927f439b8e7d\",\"is_correct\":false},{\"label\":\"<code>document<\\/code>\",\"value\":\"6927f439b8e82\",\"is_correct\":false},{\"label\":\"<code>console<\\/code>\",\"value\":\"6927f439b8e85\",\"is_correct\":true},{\"label\":\"<code>browser<\\/code>\",\"value\":\"6927f439b8e87\",\"is_correct\":false}]', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-27 00:58:13', '2025-11-27 01:18:25'),
(2069, 127, '<p>What is the main difference between <code>let</code> and <code>const</code>?</p>', '[{\"label\":\"<code>let<\\/code> is for numbers, <code>const<\\/code> is for strings.\",\"value\":\"6927f483ace21\",\"is_correct\":false},{\"label\":\"<code>let<\\/code> can be reassigned, <code>const<\\/code> cannot be reassigned.\",\"value\":\"6927f483ace28\",\"is_correct\":true},{\"label\":\"<code>const<\\/code> is hoisted, <code>let<\\/code> is not.\",\"value\":\"6927f483ace2a\",\"is_correct\":false},{\"label\":\"There is no difference.\",\"value\":\"6927f483ace2c\",\"is_correct\":false}]', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-27 01:08:37', '2025-11-27 01:19:39'),
(2070, 127, '<p>What is the value of a variable that has been declared but not assigned?</p>', '[{\"label\":\"<code>0<\\/code>\",\"value\":\"6927f483b22a3\",\"is_correct\":false},{\"label\":\"<code>\\\"\\\"<\\/code>\",\"value\":\"6927f483b22a8\",\"is_correct\":false},{\"label\":\"<code>null<\\/code>\",\"value\":\"6927f483b22a9\",\"is_correct\":false},{\"label\":\"<code>undefined<\\/code>\",\"value\":\"6927f483b22aa\",\"is_correct\":true}]', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-27 01:08:37', '2025-11-27 01:19:39'),
(2071, 127, '<p>Which of the following is a primitive data type in JavaScript?</p>', '[{\"label\":\"<code>Object<\\/code>\",\"value\":\"6927f483b41b3\",\"is_correct\":false},{\"label\":\"<code>Array<\\/code>\",\"value\":\"6927f483b41b7\",\"is_correct\":false},{\"label\":\"<code>Symbol<\\/code>\",\"value\":\"6927f483b41b9\",\"is_correct\":true},{\"label\":\"<code>Function<\\/code>\",\"value\":\"6927f483b41bb\",\"is_correct\":false}]', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-27 01:08:37', '2025-11-27 01:19:39'),
(2072, 127, '<p>What is the result of <code>\"5\" + 2</code>?</p>', '[{\"label\":\"<code>7<\\/code>\",\"value\":\"6927f483b5ecb\",\"is_correct\":false},{\"label\":\"<code>52<\\/code>\",\"value\":\"6927f483b5ecf\",\"is_correct\":true},{\"label\":\"<code>Error<\\/code>\",\"value\":\"6927f483b5ed1\",\"is_correct\":false},{\"label\":\"<code>\\\"7\\\"<\\/code>\",\"value\":\"6927f483b5ed3\",\"is_correct\":false}]', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-27 01:08:37', '2025-11-27 01:19:39'),
(2073, 127, '<p>What does <code>null</code> represent?</p>', '[{\"label\":\"An undefined variable\",\"value\":\"6927f483b78fd\",\"is_correct\":false},{\"label\":\"An intentional absence of any object value\",\"value\":\"6927f483b7901\",\"is_correct\":true},{\"label\":\"An error in code\",\"value\":\"6927f483b7903\",\"is_correct\":false},{\"label\":\"A zero value\",\"value\":\"6927f483b7905\",\"is_correct\":false}]', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-27 01:08:37', '2025-11-27 01:19:39'),
(2074, 127, '<p>Which method is used to convert a string to a floating-point number?</p>', '[{\"label\":\"<code>Number.parseInt()<\\/code>\",\"value\":\"6927f483b90ca\",\"is_correct\":false},{\"label\":\"<code>Number.toFixed()<\\/code>\",\"value\":\"6927f483b90ce\",\"is_correct\":false},{\"label\":\"<code>Number.parseFloat()<\\/code>\",\"value\":\"6927f483b90d0\",\"is_correct\":true},{\"label\":\"<code>String.toNumber()<\\/code>\",\"value\":\"6927f483b90d1\",\"is_correct\":false}]', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-27 01:08:37', '2025-11-27 01:19:39'),
(2075, 127, '<p>What is the data type of <code>NaN</code>?</p>', '[{\"label\":\"<code>\\\"undefined\\\"<\\/code>\",\"value\":\"6927f483bac48\",\"is_correct\":false},{\"label\":\"<code>\\\"null\\\"<\\/code>\",\"value\":\"6927f483bac4d\",\"is_correct\":false},{\"label\":\"<code>\\\"number\\\"<\\/code>\",\"value\":\"6927f483bac4f\",\"is_correct\":true},{\"label\":\"<code>\\\"error\\\"<\\/code>\",\"value\":\"6927f483bac51\",\"is_correct\":false}]', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-27 01:11:45', '2025-11-27 01:19:39'),
(2076, 127, '<p>What is the purpose of the <code>typeof</code> operator?</p>', '[{\"label\":\"To check if a variable is defined\",\"value\":\"6927f483bcbcf\",\"is_correct\":false},{\"label\":\"To change the type of a value\",\"value\":\"6927f483bcbd4\",\"is_correct\":false},{\"label\":\"To return a string indicating the type of a value\",\"value\":\"6927f483bcbd6\",\"is_correct\":true},{\"label\":\"To compare two types\",\"value\":\"6927f483bcbd8\",\"is_correct\":false}]', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-27 01:11:45', '2025-11-27 01:19:39'),
(2077, 127, '<p>Which of the following is a complex (reference) data type?</p>', '[{\"label\":\"<code>Boolean<\\/code>\",\"value\":\"6927f483be70d\",\"is_correct\":false},{\"label\":\"<code>Number<\\/code>\",\"value\":\"6927f483be712\",\"is_correct\":false},{\"label\":\"<code>Object<\\/code>\",\"value\":\"6927f483be714\",\"is_correct\":true},{\"label\":\"<code>undefined<\\/code>\",\"value\":\"6927f483be717\",\"is_correct\":false}]', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-27 01:11:45', '2025-11-27 01:19:39'),
(2078, 127, '<p>What concept describes how JavaScript automatically converts types during operation?</p>', '[{\"label\":\"Type Coercion\",\"value\":\"6927f483c0501\",\"is_correct\":true},{\"label\":\"Type Safety\",\"value\":\"6927f483c0505\",\"is_correct\":false},{\"label\":\"Type Declaration\",\"value\":\"6927f483c0508\",\"is_correct\":false},{\"label\":\"Type Checking\",\"value\":\"6927f483c050a\",\"is_correct\":false}]', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-27 01:11:45', '2025-11-27 01:19:39'),
(2079, 128, '<p>What is a function in JavaScript?</p>', '[{\"label\":\"A variable that holds a value\",\"value\":\"6927f6594a1f6\",\"is_correct\":false},{\"label\":\"A block of code designed to perform a particular task\",\"value\":\"6927f6594a1fe\",\"is_correct\":true},{\"label\":\"A conditional statement\",\"value\":\"6927f6594a200\",\"is_correct\":false},{\"label\":\"An HTML element\",\"value\":\"6927f6594a202\",\"is_correct\":false}]', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-27 01:27:29', '2025-11-27 01:27:29'),
(2080, 128, '<p>Which of the following is a correct way to define a function?</p>', '[{\"label\":\"<code>function = myFunction() {}<\\/code>\",\"value\":\"6927f6594f5bb\",\"is_correct\":false},{\"label\":\"<code>function myFunction() {}<\\/code>\",\"value\":\"6927f6594f5c4\",\"is_correct\":true},{\"label\":\"<code>def myFunction() {}<\\/code>\",\"value\":\"6927f6594f5c6\",\"is_correct\":false},{\"label\":\"<code>myFunction(): function {}<\\/code>\",\"value\":\"6927f6594f5c8\",\"is_correct\":false}]', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-27 01:27:29', '2025-11-27 01:27:29'),
(2081, 128, '<p>What is the purpose of the <code>return</code> statement in a function?</p>', '[{\"label\":\"To stop the function\'s execution\",\"value\":\"6927f659506bb\",\"is_correct\":false},{\"label\":\"To print a value to the console\",\"value\":\"6927f659506c3\",\"is_correct\":false},{\"label\":\"To specify the value to be returned by the function\",\"value\":\"6927f659506c4\",\"is_correct\":true},{\"label\":\"To declare a variable\",\"value\":\"6927f659506c6\",\"is_correct\":false}]', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-27 01:27:29', '2025-11-27 01:27:29'),
(2082, 128, '<p>What is \"Scope\" in JavaScript?</p>', '[{\"label\":\"The current object being used\",\"value\":\"6927f65951bfa\",\"is_correct\":false},{\"label\":\"The list of parameters a function accepts\",\"value\":\"6927f65951c04\",\"is_correct\":false},{\"label\":\"The accessibility\\/visibility of variables\",\"value\":\"6927f65951c06\",\"is_correct\":true},{\"label\":\"The return type of a function\",\"value\":\"6927f65951c18\",\"is_correct\":false}]', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-27 01:27:29', '2025-11-27 01:27:29'),
(2083, 128, '<p>Variables declared with <code>let</code> inside a block <code>{}</code> are:</p>', '[{\"label\":\"Accessible anywhere in the function\",\"value\":\"6927f65952d84\",\"is_correct\":false},{\"label\":\"Accessible anywhere in the script\",\"value\":\"6927f65952d8c\",\"is_correct\":false},{\"label\":\"Accessible only within that block\",\"value\":\"6927f65952d8d\",\"is_correct\":true},{\"label\":\"Hoisted to the global scope\",\"value\":\"6927f65952d8f\",\"is_correct\":false}]', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-27 01:27:29', '2025-11-27 01:27:29'),
(2084, 128, '<p>What is a \"callback function\"?</p>', '[{\"label\":\"A function that calls another function\",\"value\":\"6927f65954a4b\",\"is_correct\":false},{\"label\":\"A function that is passed as an argument to another function\",\"value\":\"6927f65954a54\",\"is_correct\":true},{\"label\":\"A function that returns another function\",\"value\":\"6927f65954a57\",\"is_correct\":false},{\"label\":\"A function with no name\",\"value\":\"6927f65954a59\",\"is_correct\":false}]', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-27 01:27:29', '2025-11-27 01:27:29'),
(2085, 128, '<p>What is an Immediately Invoked Function Expression (IIFE)?</p>', '[{\"label\":\"A function that is called immediately after it is defined\",\"value\":\"6927f659562a9\",\"is_correct\":true},{\"label\":\"A function that is invoked by an event listener\",\"value\":\"6927f659562b1\",\"is_correct\":false},{\"label\":\"A function that calls itself recursively\",\"value\":\"6927f659562b4\",\"is_correct\":false},{\"label\":\"A function that is stored in a variable\",\"value\":\"6927f659562b6\",\"is_correct\":false}]', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-27 01:27:29', '2025-11-27 01:27:29'),
(2086, 128, '<p>What is the main difference between <code>function foo() {}</code> and <code>const foo = function() {}</code> in terms of hoisting?</p>', '[{\"label\":\"Both are hoisted the same way\",\"value\":\"6927f659573e3\",\"is_correct\":false},{\"label\":\"Only <code>const foo<\\/code> is hoisted\",\"value\":\"6927f659573eb\",\"is_correct\":false},{\"label\":\"The function declaration <code>function foo() {}<\\/code> is fully hoisted, while the function expression <code>const foo<\\/code>is not\",\"value\":\"6927f659573ed\",\"is_correct\":true},{\"label\":\"Neither is hoisted\",\"value\":\"6927f659573ef\",\"is_correct\":false}]', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-27 01:27:29', '2025-11-27 01:27:29'),
(2087, 128, '<p>What is a \"pure function\"?</p>', '[{\"label\":\"A function that has no parameters\",\"value\":\"6927f6595849a\",\"is_correct\":false},{\"label\":\"A function that always returns <code>undefined<\\/code>\",\"value\":\"6927f659584a4\",\"is_correct\":false},{\"label\":\"A function that, given the same inputs, always returns the same output and has no side effects\",\"value\":\"6927f659584a7\",\"is_correct\":true},{\"label\":\"A function that uses only <code>let<\\/code> and <code>const<\\/code>\",\"value\":\"6927f659584a9\",\"is_correct\":false}]', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-27 01:27:29', '2025-11-27 01:27:29'),
(2088, 128, '<p>What is a \"higher-order function\"?</p>', '[{\"label\":\"A function that is defined in a higher scope\",\"value\":\"6927f659598d7\",\"is_correct\":false},{\"label\":\"A function that takes another function as an argument and\\/or returns a function\",\"value\":\"6927f659598e4\",\"is_correct\":true},{\"label\":\"A function that uses advanced JavaScript features\",\"value\":\"6927f659598e8\",\"is_correct\":false},{\"label\":\"A function that is defined inside another function\",\"value\":\"6927f659598ea\",\"is_correct\":false}]', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-27 01:27:29', '2025-11-27 01:27:29'),
(2089, 129, '<p>How do you create an empty object in JavaScript?</p>', '[{\"label\":\"<code>let obj = [];<\\/code>\",\"value\":\"6927fa3832955\",\"is_correct\":false},{\"label\":\"<code>let obj = {};<\\/code>\",\"value\":\"6927fa383295e\",\"is_correct\":false},{\"label\":\"<code>let obj = new Object;<\\/code>\",\"value\":\"6927fa3832962\",\"is_correct\":false},{\"label\":\"Both b and c\",\"value\":\"6927fa3832964\",\"is_correct\":true}]', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-27 01:44:00'),
(2090, 129, '<p>How do you access the property <code>name</code> from an object <code>person</code>?</p>', '[{\"label\":\"<code>person.name<\\/code>\",\"value\":\"6927fa38394aa\",\"is_correct\":false},{\"label\":\"<code>person[\\\"name\\\"]<\\/code>\",\"value\":\"6927fa38394af\",\"is_correct\":false},{\"label\":\"<code>person-&gt;name<\\/code>\",\"value\":\"6927fa38394b1\",\"is_correct\":false},{\"label\":\"Both a and b\",\"value\":\"6927fa38394b2\",\"is_correct\":true}]', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-27 01:44:00'),
(2091, 129, '<p>What is the <code>length</code> property of an array?</p>', '[{\"label\":\"The number of elements in the array\",\"value\":\"6927fa383bd0a\",\"is_correct\":true},{\"label\":\"The index of the last element\",\"value\":\"6927fa383bd15\",\"is_correct\":false},{\"label\":\"The amount of memory the array uses\",\"value\":\"6927fa383bd18\",\"is_correct\":false},{\"label\":\"The data type of the array elements\",\"value\":\"6927fa383bd1c\",\"is_correct\":false}]', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-27 01:44:00'),
(2092, 129, '<p>Which method is used to add one or more elements to the end of an array?</p>', '[{\"label\":\"<code>array.push()<\\/code>\",\"value\":\"6927fa383e1cb\",\"is_correct\":true},{\"label\":\"<code>array.pop()<\\/code>\",\"value\":\"6927fa383e1d0\",\"is_correct\":false},{\"label\":\"<code>array.shift()<\\/code>\",\"value\":\"6927fa383e1d3\",\"is_correct\":false},{\"label\":\"<code>array.unshift()<\\/code>\",\"value\":\"6927fa383e1d5\",\"is_correct\":false}]', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-27 01:44:00'),
(2093, 129, '<p>What is a \"method\" in the context of an object?</p>', '[{\"label\":\"A special type of variable\",\"value\":\"6927fa3840144\",\"is_correct\":false},{\"label\":\"A function that is a property of an object\",\"value\":\"6927fa3840149\",\"is_correct\":true},{\"label\":\"The way an object is created\",\"value\":\"6927fa384014b\",\"is_correct\":false},{\"label\":\"The constructor of an object\",\"value\":\"6927fa384014d\",\"is_correct\":false}]', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-27 01:44:00'),
(2094, 129, '<p>What is the purpose of the <code>this</code> keyword inside an object method?</p>', '[{\"label\":\"It refers to the global window object\",\"value\":\"6927fa3841b58\",\"is_correct\":false},{\"label\":\"It refers to the function itself\",\"value\":\"6927fa3841b5d\",\"is_correct\":false},{\"label\":\"It refers to the object that is executing the current function\",\"value\":\"6927fa3841b5f\",\"is_correct\":true},{\"label\":\"It is a placeholder for a future value\",\"value\":\"6927fa3841b61\",\"is_correct\":false}]', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-27 01:44:00'),
(2095, 129, '<p>What is the main difference between the <code>map()</code> and <code>forEach()</code> array methods?</p>', '[{\"label\":\"<code>map()<\\/code> mutates the original array, <code>forEach()<\\/code> does not\",\"value\":\"6927fa3843c22\",\"is_correct\":false},{\"label\":\"<code>forEach()<\\/code> returns a new array, <code>map()<\\/code> does not\",\"value\":\"6927fa3843c27\",\"is_correct\":false},{\"label\":\"<code>map()<\\/code> returns a new array, <code>forEach()<\\/code> does not\",\"value\":\"6927fa3843c2a\",\"is_correct\":true},{\"label\":\"There is no difference\",\"value\":\"6927fa3843c2d\",\"is_correct\":false}]', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-27 01:44:00'),
(2096, 129, '<p>What is a \"shallow copy\" of an object?</p>', '[{\"label\":\"A copy that shares the same memory address as the original\",\"value\":\"6927fa38457ae\",\"is_correct\":false},{\"label\":\"A copy where only the top-level properties are duplicated, but nested objects are still shared by reference\",\"value\":\"6927fa38457b3\",\"is_correct\":true},{\"label\":\"A complete, deep duplicate of the object and all nested objects\",\"value\":\"6927fa38457b6\",\"is_correct\":false},{\"label\":\"A copy that is read-only\",\"value\":\"6927fa38457b7\",\"is_correct\":false}]', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-27 01:44:00'),
(2097, 129, '<p>What is the purpose of the <code>JSON.stringify()</code> method?</p>', '[{\"label\":\"To convert a JavaScript object into a JSON string\",\"value\":\"6927fa3847517\",\"is_correct\":true},{\"label\":\"To parse a JSON string into a JavaScript object\",\"value\":\"6927fa384751b\",\"is_correct\":false},{\"label\":\"To check if a string is valid JSON\",\"value\":\"6927fa384751e\",\"is_correct\":false},{\"label\":\"To make a deep copy of any object\",\"value\":\"6927fa3847520\",\"is_correct\":false}]', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-27 01:44:00');
INSERT INTO `questions` (`id`, `quiz_id`, `title`, `content`, `display_order`, `total_attempts`, `correct_attempts`, `total_attempts_level_one`, `correct_attempts_level_one`, `total_attempts_level_two`, `correct_attempts_level_two`, `total_attempts_level_three`, `correct_attempts_level_three`, `total_attempts_level_four`, `correct_attempts_level_four`, `created_at`, `updated_at`) VALUES
(2098, 129, '<p>What is \"destructuring assignment\"?</p>', '[{\"label\":\"A way to break down an object or array into individual variables\",\"value\":\"6927fa384973f\",\"is_correct\":true},{\"label\":\"A way to delete properties from an object\",\"value\":\"6927fa3849744\",\"is_correct\":false},{\"label\":\"A way to loop through an array\",\"value\":\"6927fa3849747\",\"is_correct\":false},{\"label\":\"A way to check an object\'s type\",\"value\":\"6927fa3849749\",\"is_correct\":false}]', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-27 01:44:00'),
(2099, 130, '<p>What does DOM stand for?</p>', '[{\"label\":\"Data Object Model\",\"value\":\"6927f659653d7\",\"is_correct\":false},{\"label\":\"Document Object Model\",\"value\":\"6927f659653df\",\"is_correct\":true},{\"label\":\"Digital Output Management\",\"value\":\"6927f659653e1\",\"is_correct\":false},{\"label\":\"Document Order Model\",\"value\":\"6927f659653e3\",\"is_correct\":false}]', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-26 19:57:29'),
(2100, 130, '<p>What is the root object of the DOM tree?</p>', '[{\"label\":\"<code>window</code>\",\"value\":\"6927f659664ee\",\"is_correct\":false},{\"label\":\"<code>document</code>\",\"value\":\"6927f659664f6\",\"is_correct\":true},{\"label\":\"<code>html</code>\",\"value\":\"6927f659664f8\",\"is_correct\":false},{\"label\":\"<code>body</code>\",\"value\":\"6927f659664fa\",\"is_correct\":false}]', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-26 19:57:29'),
(2101, 130, '<p>Which method is used to select an element by its ID?</p>', '[{\"label\":\"<code>document.querySelector()</code>\",\"value\":\"6927f65967605\",\"is_correct\":false},{\"label\":\"<code>document.getElementsByClassName()</code>\",\"value\":\"6927f6596760d\",\"is_correct\":false},{\"label\":\"<code>document.getElementById()</code>\",\"value\":\"6927f6596760f\",\"is_correct\":true},{\"label\":\"<code>document.getElementsByTagName()</code>\",\"value\":\"6927f65967611\",\"is_correct\":false}]', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-26 19:57:29'),
(2102, 130, '<p>What is \"event bubbling\" in the DOM?</p>', '[{\"label\":\"An event starts from the target element and flows upwards to its parents\",\"value\":\"6927f6596871c\",\"is_correct\":true},{\"label\":\"An event starts from the document root and flows down to the target element\",\"value\":\"6927f65968724\",\"is_correct\":false},{\"label\":\"An event that only triggers once\",\"value\":\"6927f65968726\",\"is_correct\":false},{\"label\":\"An event that is triggered by the browser, not the user\",\"value\":\"6927f65968728\",\"is_correct\":false}]', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-26 19:57:29'),
(2103, 130, '<p>How do you change the text content of an HTML element with the ID \"title\"?</p>', '[{\"label\":\"Using textContent property\",\"value\":\"6927f65969833\",\"is_correct\":false},{\"label\":\"Using innerHTML property\",\"value\":\"6927f6596983b\",\"is_correct\":false},{\"label\":\"Using value property\",\"value\":\"6927f6596983d\",\"is_correct\":false},{\"label\":\"Both textContent and innerHTML\",\"value\":\"6927f6596983f\",\"is_correct\":true}]', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-26 19:57:29'),
(2104, 130, '<p>What is the purpose of the <code>addEventListener</code> method?</p>', '[{\"label\":\"To create a new event\",\"value\":\"6927f6596a94a\",\"is_correct\":false},{\"label\":\"To attach an event handler function to an element\",\"value\":\"6927f6596a952\",\"is_correct\":true},{\"label\":\"To remove an event from an element\",\"value\":\"6927f6596a954\",\"is_correct\":false},{\"label\":\"To trigger an event programmatically\",\"value\":\"6927f6596a956\",\"is_correct\":false}]', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-26 19:57:29'),
(2105, 130, '<p>What does <code>event.preventDefault()</code> do?</p>', '[{\"label\":\"Stops the event from bubbling up the DOM tree\",\"value\":\"6927f6596ba61\",\"is_correct\":false},{\"label\":\"Prevents the default browser behavior for that event (e.g., form submission, link navigation)\",\"value\":\"6927f6596ba69\",\"is_correct\":true},{\"label\":\"Removes the event listener from the element\",\"value\":\"6927f6596ba6b\",\"is_correct\":false},{\"label\":\"Prevents the event from being triggered\",\"value\":\"6927f6596ba6d\",\"is_correct\":false}]', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-26 19:57:29'),
(2106, 130, '<p>What is the difference between <code>innerHTML</code> and <code>textContent</code>?</p>', '[{\"label\":\"<code>innerHTML</code> gets only text, while <code>textContent</code> gets HTML\",\"value\":\"6927f6596cb78\",\"is_correct\":false},{\"label\":\"<code>innerHTML</code> parses and renders HTML, while <code>textContent</code> treats content as raw text\",\"value\":\"6927f6596cb80\",\"is_correct\":true},{\"label\":\"<code>textContent</code> is faster but only works for <code>div</code> elements\",\"value\":\"6927f6596cb82\",\"is_correct\":false},{\"label\":\"There is no significant difference\",\"value\":\"6927f6596cb84\",\"is_correct\":false}]', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-26 19:57:29'),
(2107, 130, '<p>Which property would you use to get the element that initially dispatched an event?</p>', '[{\"label\":\"<code>event.target</code>\",\"value\":\"6927f6596dc8f\",\"is_correct\":true},{\"label\":\"<code>event.currentTarget</code>\",\"value\":\"6927f6596dc97\",\"is_correct\":false},{\"label\":\"<code>event.source</code>\",\"value\":\"6927f6596dc99\",\"is_correct\":false},{\"label\":\"<code>event.origin</code>\",\"value\":\"6927f6596dc9b\",\"is_correct\":false}]', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-26 19:57:29'),
(2108, 130, '<p>What is the purpose of the <code>dataset</code> property on an HTML element?</p>', '[{\"label\":\"To store large amounts of data\",\"value\":\"6927f6596eda6\",\"is_correct\":false},{\"label\":\"To provide access to custom data attributes (data-*)\",\"value\":\"6927f6596edae\",\"is_correct\":true},{\"label\":\"To connect to an external database\",\"value\":\"6927f6596edb0\",\"is_correct\":false},{\"label\":\"To define the element\'s data type\",\"value\":\"6927f6596edb2\",\"is_correct\":false}]', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-26 19:57:29'),
(2109, 131, '<p>What is a \"constructor function\" in JavaScript?</p>', '[{\"label\":\"A function that builds the DOM\",\"value\":\"6927f6596febd\",\"is_correct\":false},{\"label\":\"A function that is used to create and initialize objects\",\"value\":\"6927f6596fec5\",\"is_correct\":true},{\"label\":\"A function that destroys objects\",\"value\":\"6927f6596fec7\",\"is_correct\":false},{\"label\":\"A function that is called when an error occurs\",\"value\":\"6927f6596fec9\",\"is_correct\":false}]', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-26 19:57:29'),
(2110, 131, '<p>What is the <code>new</code> keyword used for?</p>', '[{\"label\":\"To create a new variable\",\"value\":\"6927f65970fd4\",\"is_correct\":false},{\"label\":\"To create a new instance of an object from a constructor function\",\"value\":\"6927f65970fdc\",\"is_correct\":true},{\"label\":\"To define a new data type\",\"value\":\"6927f65970fde\",\"is_correct\":false},{\"label\":\"To update an existing object\",\"value\":\"6927f65970fe0\",\"is_correct\":false}]', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-26 19:57:29'),
(2111, 131, '<p>What is the \"prototype\" in JavaScript?</p>', '[{\"label\":\"An object from which other objects inherit properties and methods\",\"value\":\"6927f659720eb\",\"is_correct\":true},{\"label\":\"The first version of a function\",\"value\":\"6927f659720f3\",\"is_correct\":false},{\"label\":\"A property that defines an object\'s type\",\"value\":\"6927f659720f5\",\"is_correct\":false},{\"label\":\"A built-in method for all functions\",\"value\":\"6927f659720f7\",\"is_correct\":false}]', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-26 19:57:29'),
(2112, 131, '<p>How does prototypal inheritance work?</p>', '[{\"label\":\"An object can inherit properties and methods from another object (its prototype)\",\"value\":\"6927f65973202\",\"is_correct\":true},{\"label\":\"A class can extend another class\",\"value\":\"6927f6597320a\",\"is_correct\":false},{\"label\":\"Objects are copied in their entirety\",\"value\":\"6927f6597320c\",\"is_correct\":false},{\"label\":\"Inheritance is not supported in JavaScript\",\"value\":\"6927f6597320e\",\"is_correct\":false}]', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-26 19:57:29'),
(2113, 131, '<p>What is the purpose of the <code>class</code> keyword in modern JavaScript (ES6)?</p>', '[{\"label\":\"It introduces a new object-oriented inheritance model that is entirely different from prototypes\",\"value\":\"6927f65974319\",\"is_correct\":false},{\"label\":\"It is just syntactic sugar over JavaScript\'s existing prototype-based inheritance\",\"value\":\"6927f65974321\",\"is_correct\":true},{\"label\":\"It is used to define CSS classes\",\"value\":\"6927f65974323\",\"is_correct\":false},{\"label\":\"It creates a private scope for variables\",\"value\":\"6927f65974325\",\"is_correct\":false}]', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-26 19:57:29'),
(2114, 131, '<p>What is the difference between <code>__proto__</code> and <code>prototype</code>?</p>', '[{\"label\":\"They are the same thing\",\"value\":\"6927f65975430\",\"is_correct\":false},{\"label\":\"<code>__proto__</code> is a property of an instance pointing to its prototype object, while <code>prototype</code> is a property of a constructor function\",\"value\":\"6927f65975438\",\"is_correct\":true},{\"label\":\"<code>prototype</code> is a property of an instance, while <code>__proto__</code> is a property of a constructor\",\"value\":\"6927f6597543a\",\"is_correct\":false},{\"label\":\"<code>__proto__</code> is used only in classes, <code>prototype</code> is used only in functions\",\"value\":\"6927f6597543c\",\"is_correct\":false}]', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-26 19:57:29'),
(2115, 131, '<p>What does the <code>instanceof</code> operator do?</p>', '[{\"label\":\"Checks if a property exists in an object\",\"value\":\"6927f65976547\",\"is_correct\":false},{\"label\":\"Checks the type of a primitive value\",\"value\":\"6927f6597654f\",\"is_correct\":false},{\"label\":\"Checks if an object is an instance of a particular constructor or class\",\"value\":\"6927f65976551\",\"is_correct\":true},{\"label\":\"Checks if two objects are equal\",\"value\":\"6927f65976553\",\"is_correct\":false}]', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-26 19:57:29'),
(2116, 131, '<p>What is a \"static\" method in a class?</p>', '[{\"label\":\"A method that is called on an instance of the class\",\"value\":\"6927f6597755e\",\"is_correct\":false},{\"label\":\"A method that does not change the object\'s state\",\"value\":\"6927f65977566\",\"is_correct\":false},{\"label\":\"A method that is called on the class itself, not on instances\",\"value\":\"6927f65977568\",\"is_correct\":true},{\"label\":\"A method that is automatically called when an object is created\",\"value\":\"6927f6597756a\",\"is_correct\":false}]', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-26 19:57:29'),
(2117, 131, '<p>What is method \"overriding\" in inheritance?</p>', '[{\"label\":\"A child class providing its own implementation of a method that is already defined in the parent class\",\"value\":\"6927f65978675\",\"is_correct\":true},{\"label\":\"Using the same method name for different purposes in the same class\",\"value\":\"6927f6597867d\",\"is_correct\":false},{\"label\":\"Deleting a method from the parent class\",\"value\":\"6927f6597867f\",\"is_correct\":false},{\"label\":\"Making a method private\",\"value\":\"6927f65978681\",\"is_correct\":false}]', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-26 19:57:29'),
(2118, 131, '<p>What is the primary purpose of the <code>super</code> keyword in a class?</p>', '[{\"label\":\"To call the functions in the parent class (constructor or methods)\",\"value\":\"6927f6597978c\",\"is_correct\":true},{\"label\":\"To refer to the current instance\",\"value\":\"6927f65979794\",\"is_correct\":false},{\"label\":\"To create a superclass\",\"value\":\"6927f65979796\",\"is_correct\":false},{\"label\":\"To make a class abstract\",\"value\":\"6927f65979798\",\"is_correct\":false}]', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-26 19:57:29'),
(2119, 132, '<p>What is the main thread in JavaScript, and why is it important?</p>', '[{\"label\":\"A thread that runs in the background; not important\",\"value\":\"6927f6597a89f\",\"is_correct\":false},{\"label\":\"Thread where DOM is rendered and most code executes; blocking it makes page unresponsive\",\"value\":\"6927f6597a8a7\",\"is_correct\":true},{\"label\":\"Thread dedicated to network requests\",\"value\":\"6927f6597a8a9\",\"is_correct\":false},{\"label\":\"Thread for handling Web APIs\",\"value\":\"6927f6597a8ab\",\"is_correct\":false}]', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-26 19:57:29'),
(2120, 132, '<p>What is a \"callback hell\" or \"pyramid of doom\"?</p>', '[{\"label\":\"Situation with too many event listeners\",\"value\":\"6927f6597b9b2\",\"is_correct\":false},{\"label\":\"Code structure with many nested callbacks, hard to read and maintain\",\"value\":\"6927f6597b9ba\",\"is_correct\":true},{\"label\":\"Error when a callback is missing\",\"value\":\"6927f6597b9bc\",\"is_correct\":false},{\"label\":\"Pattern for optimizing callback performance\",\"value\":\"6927f6597b9be\",\"is_correct\":false}]', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-26 19:57:29'),
(2121, 132, '<p>What is a Promise in JavaScript?</p>', '[{\"label\":\"Function called asynchronously\",\"value\":\"6927f6597cac5\",\"is_correct\":false},{\"label\":\"Guarantee that code will run faster\",\"value\":\"6927f6597cacd\",\"is_correct\":false},{\"label\":\"Object representing eventual completion or failure of async operation\",\"value\":\"6927f6597cacf\",\"is_correct\":true},{\"label\":\"Built-in method for looping\",\"value\":\"6927f6597cad1\",\"is_correct\":false}]', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-26 19:57:29'),
(2122, 132, '<p>What are the three possible states of a Promise?</p>', '[{\"label\":\"success, failure, pending\",\"value\":\"6927f6597dbd8\",\"is_correct\":false},{\"label\":\"fulfilled, rejected, pending\",\"value\":\"6927f6597dbe0\",\"is_correct\":true},{\"label\":\"done, error, waiting\",\"value\":\"6927f6597dbe2\",\"is_correct\":false},{\"label\":\"resolved, broken, initializing\",\"value\":\"6927f6597dbe4\",\"is_correct\":false}]', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-26 19:57:29'),
(2123, 132, '<p>Which method is called on a Promise when it is successfully fulfilled?</p>', '[{\"label\":\".catch()\",\"value\":\"6927f6597eceb\",\"is_correct\":false},{\"label\":\".finally()\",\"value\":\"6927f6597ecf3\",\"is_correct\":false},{\"label\":\".then()\",\"value\":\"6927f6597ecf5\",\"is_correct\":true},{\"label\":\".done()\",\"value\":\"6927f6597ecf7\",\"is_correct\":false}]', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-26 19:57:29'),
(2124, 132, '<p>What is the primary advantage of async/await over raw Promises?</p>', '[{\"label\":\"Makes async code look more like synchronous code, improving readability\",\"value\":\"6927f6597fdfe\",\"is_correct\":true},{\"label\":\"Makes asynchronous code run faster\",\"value\":\"6927f6597fe06\",\"is_correct\":false},{\"label\":\"Eliminates the need for error handling\",\"value\":\"6927f6597fe08\",\"is_correct\":false},{\"label\":\"Allows multiple threads to run in parallel\",\"value\":\"6927f6597fe0a\",\"is_correct\":false}]', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-26 19:57:29'),
(2125, 132, '<p>What does the await keyword do?</p>', '[{\"label\":\"Pauses execution of async function until Promise is settled\",\"value\":\"6927f65980f11\",\"is_correct\":true},{\"label\":\"Throws error if Promise fails\",\"value\":\"6927f65980f19\",\"is_correct\":false},{\"label\":\"Creates a new Promise\",\"value\":\"6927f65980f1b\",\"is_correct\":false},{\"label\":\"Runs function in background\",\"value\":\"6927f65980f1d\",\"is_correct\":false}]', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-26 19:57:29'),
(2126, 132, '<p>How do you handle errors in an async function?</p>', '[{\"label\":\"Using .catch() block on function call\",\"value\":\"6927f65982024\",\"is_correct\":false},{\"label\":\"Using try...catch block inside function\",\"value\":\"6927f6598202c\",\"is_correct\":true},{\"label\":\"Using .error() method\",\"value\":\"6927f6598202e\",\"is_correct\":false},{\"label\":\"Errors cannot be handled in async functions\",\"value\":\"6927f65982030\",\"is_correct\":false}]', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-26 19:57:29'),
(2127, 132, '<p>What is the purpose of Promise.all()?</p>', '[{\"label\":\"Run Promises in parallel, wait for first to settle\",\"value\":\"6927f65983137\",\"is_correct\":false},{\"label\":\"Run Promises in parallel, wait for all to fulfill or any to reject\",\"value\":\"6927f6598313f\",\"is_correct\":true},{\"label\":\"Convert callback functions to Promises\",\"value\":\"6927f65983141\",\"is_correct\":false},{\"label\":\"Handle errors for multiple Promises\",\"value\":\"6927f65983143\",\"is_correct\":false}]', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-26 19:57:29'),
(2128, 132, '<p>In the context of the event loop, what is a \"microtask\"?</p>', '[{\"label\":\"Task with low priority like setTimeout callback\",\"value\":\"6927f6598424a\",\"is_correct\":false},{\"label\":\"Task with high priority like Promise reactions, executed after current script\",\"value\":\"6927f65984252\",\"is_correct\":true},{\"label\":\"Task executed by Web Worker\",\"value\":\"6927f65984254\",\"is_correct\":false},{\"label\":\"Task part of browser rendering process\",\"value\":\"6927f65984256\",\"is_correct\":false}]', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-26 19:57:29'),
(2129, 133, '<p>What is the main purpose of using modules in JavaScript?</p>', '[{\"label\":\"Make code run faster\",\"value\":\"6927f6598535d\",\"is_correct\":false},{\"label\":\"Break large codebase into smaller, reusable files\",\"value\":\"6927f65985365\",\"is_correct\":true},{\"label\":\"Hide code from users\",\"value\":\"6927f65985367\",\"is_correct\":false},{\"label\":\"Automatically minify code\",\"value\":\"6927f65985369\",\"is_correct\":false}]', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-26 19:57:29'),
(2130, 133, '<p>What is the keyword used to export a function from a module in ES6?</p>', '[{\"label\":\"export\",\"value\":\"6927f65986470\",\"is_correct\":true},{\"label\":\"module.exports\",\"value\":\"6927f65986478\",\"is_correct\":false},{\"label\":\"exports\",\"value\":\"6927f6598647a\",\"is_correct\":false},{\"label\":\"public\",\"value\":\"6927f6598647c\",\"is_correct\":false}]', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-26 19:57:29'),
(2131, 133, '<p>What is the keyword used to import bindings from another module?</p>', '[{\"label\":\"include\",\"value\":\"6927f65987583\",\"is_correct\":false},{\"label\":\"require\",\"value\":\"6927f6598758b\",\"is_correct\":false},{\"label\":\"import\",\"value\":\"6927f6598758d\",\"is_correct\":true},{\"label\":\"use\",\"value\":\"6927f6598758f\",\"is_correct\":false}]', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-26 19:57:29'),
(2132, 133, '<p>What is the difference between a \"default\" export and a \"named\" export?</p>', '[{\"label\":\"Module can have multiple default exports but only one named export\",\"value\":\"6927f65988696\",\"is_correct\":false},{\"label\":\"Module can have multiple named exports but only one default export\",\"value\":\"6927f6598869e\",\"is_correct\":true},{\"label\":\"There is no difference\",\"value\":\"6927f659886a0\",\"is_correct\":false},{\"label\":\"Named exports are private, default exports are public\",\"value\":\"6927f659886a2\",\"is_correct\":false}]', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-26 19:57:29'),
(2133, 133, '<p>What is a \"bundler\" like Webpack or Vite used for?</p>', '[{\"label\":\"Run tests on code\",\"value\":\"6927f659897a9\",\"is_correct\":false},{\"label\":\"Combine multiple modules into single files for browser\",\"value\":\"6927f659897b1\",\"is_correct\":true},{\"label\":\"Write CSS inside JavaScript files\",\"value\":\"6927f659897b3\",\"is_correct\":false},{\"label\":\"Deploy code to server\",\"value\":\"6927f659897b5\",\"is_correct\":false}]', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-26 19:57:29'),
(2134, 133, '<p>What is \"tree shaking\"?</p>', '[{\"label\":\"Process that removes unused code from final bundle\",\"value\":\"6927f6598a8bc\",\"is_correct\":true},{\"label\":\"Process that optimizes images\",\"value\":\"6927f6598a8c4\",\"is_correct\":false},{\"label\":\"Process that converts ES6+ code to older JavaScript\",\"value\":\"6927f6598a8c6\",\"is_correct\":false},{\"label\":\"Process that organizes file structure\",\"value\":\"6927f6598a8c8\",\"is_correct\":false}]', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-26 19:57:29'),
(2135, 133, '<p>What is a \"transpiler\" like Babel used for?</p>', '[{\"label\":\"Minify JavaScript code\",\"value\":\"6927f6598b9cf\",\"is_correct\":false},{\"label\":\"Convert modern JavaScript to backwards-compatible version\",\"value\":\"6927f6598b9d7\",\"is_correct\":true},{\"label\":\"Convert JavaScript to TypeScript\",\"value\":\"6927f6598b9d9\",\"is_correct\":false},{\"label\":\"Bundle modules together\",\"value\":\"6927f6598b9db\",\"is_correct\":false}]', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-26 19:57:29'),
(2136, 133, '<p>What is the purpose of the \"use strict\" directive?</p>', '[{\"label\":\"Enable stricter mode of parsing and error handling\",\"value\":\"6927f6598cae2\",\"is_correct\":true},{\"label\":\"Enforce use of TypeScript\",\"value\":\"6927f6598caea\",\"is_correct\":false},{\"label\":\"Allow use of experimental features\",\"value\":\"6927f6598caec\",\"is_correct\":false},{\"label\":\"Make all variables constant\",\"value\":\"6927f6598caee\",\"is_correct\":false}]', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-26 19:57:29'),
(2137, 133, '<p>In Node.js environment, which syntax was traditionally used for importing modules?</p>', '[{\"label\":\"import\",\"value\":\"6927f6598dbf5\",\"is_correct\":false},{\"label\":\"include\",\"value\":\"6927f6598dbfd\",\"is_correct\":false},{\"label\":\"require()\",\"value\":\"6927f6598dbff\",\"is_correct\":true},{\"label\":\"use()\",\"value\":\"6927f6598dc01\",\"is_correct\":false}]', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-26 19:57:29'),
(2138, 133, '<p>What is a \"polyfill\"?</p>', '[{\"label\":\"Code providing modern functionality on older browsers\",\"value\":\"6927f6598ed08\",\"is_correct\":true},{\"label\":\"Tool for styling web pages\",\"value\":\"6927f6598ed10\",\"is_correct\":false},{\"label\":\"Type of JavaScript framework\",\"value\":\"6927f6598ed12\",\"is_correct\":false},{\"label\":\"Security feature for web applications\",\"value\":\"6927f6598ed14\",\"is_correct\":false}]', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-26 19:57:29'),
(2139, 134, '<p>What is a \"closure\" in JavaScript?</p>', '[{\"label\":\"Function passed as argument\",\"value\":\"6927f6598fe1b\",\"is_correct\":false},{\"label\":\"Function bundled with lexical environment that remembers outer scope variables\",\"value\":\"6927f6598fe23\",\"is_correct\":true},{\"label\":\"Built-in method for closing files\",\"value\":\"6927f6598fe25\",\"is_correct\":false},{\"label\":\"End of code block\",\"value\":\"6927f6598fe27\",\"is_correct\":false}]', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-26 19:57:29'),
(2140, 134, '<p>What is the \"event loop\"?</p>', '[{\"label\":\"Loop that runs all event listeners\",\"value\":\"6927f65990f2e\",\"is_correct\":false},{\"label\":\"Mechanism handling execution of code chunks over time, managing call stack\",\"value\":\"6927f65990f36\",\"is_correct\":true},{\"label\":\"For loop inside event handler\",\"value\":\"6927f65990f38\",\"is_correct\":false},{\"label\":\"Feature for looping through DOM elements\",\"value\":\"6927f65990f3a\",\"is_correct\":false}]', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-26 19:57:29'),
(2141, 134, '<p>What is the difference between \"call stack\" and \"task queue\"?</p>', '[{\"label\":\"Call stack stores async callbacks, task queue stores sync calls\",\"value\":\"6927f65992041\",\"is_correct\":false},{\"label\":\"Call stack stores sync function calls, task queue stores async callbacks\",\"value\":\"6927f65992049\",\"is_correct\":true},{\"label\":\"They are the same thing\",\"value\":\"6927f6599204b\",\"is_correct\":false},{\"label\":\"Call stack in browser, task queue in JavaScript engine\",\"value\":\"6927f6599204d\",\"is_correct\":false}]', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-26 19:57:29'),
(2142, 134, '<p>What is \"garbage collection\"?</p>', '[{\"label\":\"Process deleting unused files from project\",\"value\":\"6927f65993154\",\"is_correct\":false},{\"label\":\"Process removing comments from code\",\"value\":\"6927f6599315c\",\"is_correct\":false},{\"label\":\"Automatic memory management freeing memory from unreachable objects\",\"value\":\"6927f6599315e\",\"is_correct\":true},{\"label\":\"Process cleaning up event listeners\",\"value\":\"6927f65993160\",\"is_correct\":false}]', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-26 19:57:29'),
(2143, 134, '<p>What is a common cause of memory leaks in JavaScript?</p>', '[{\"label\":\"Using too many variables\",\"value\":\"6927f65994267\",\"is_correct\":false},{\"label\":\"Accidentally keeping global variables referencing unneeded DOM elements\",\"value\":\"6927f6599426f\",\"is_correct\":true},{\"label\":\"Using let and const instead of var\",\"value\":\"6927f65994271\",\"is_correct\":false},{\"label\":\"Using strict mode\",\"value\":\"6927f65994273\",\"is_correct\":false}]', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-26 19:57:29'),
(2144, 134, '<p>What is the purpose of WeakMap or WeakSet?</p>', '[{\"label\":\"Create maps and sets with weaker encryption\",\"value\":\"6927f6599537a\",\"is_correct\":false},{\"label\":\"Store data without allowing garbage collection of keys\",\"value\":\"6927f65995382\",\"is_correct\":false},{\"label\":\"Store weak references that don\'t prevent garbage collection\",\"value\":\"6927f65995384\",\"is_correct\":true},{\"label\":\"Slower versions of Map and Set\",\"value\":\"6927f65995386\",\"is_correct\":false}]', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-26 19:57:29'),
(2145, 134, '<p>What does it mean that JavaScript is \"single-threaded\"?</p>', '[{\"label\":\"Can only run one script at a time per tab\",\"value\":\"6927f6599648d\",\"is_correct\":false},{\"label\":\"Has one call stack and executes one command at a time\",\"value\":\"6927f65996495\",\"is_correct\":true},{\"label\":\"Cannot handle asynchronous operations\",\"value\":\"6927f65996497\",\"is_correct\":false},{\"label\":\"Only uses one CPU core\",\"value\":\"6927f65996499\",\"is_correct\":false}]', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-26 19:57:29'),
(2146, 134, '<p>What are Web Workers?</p>', '[{\"label\":\"JavaScript library for building UIs\",\"value\":\"6927f659975a0\",\"is_correct\":false},{\"label\":\"Way to run scripts in background threads separate from main thread\",\"value\":\"6927f659975a8\",\"is_correct\":true},{\"label\":\"Tool for optimizing website performance\",\"value\":\"6927f659975aa\",\"is_correct\":false},{\"label\":\"Type of service worker for caching\",\"value\":\"6927f659975ac\",\"is_correct\":false}]', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-26 19:57:29'),
(2147, 134, '<p>What is the Temporal Dead Zone (TDZ)?</p>', '[{\"label\":\"Time period where event listeners inactive\",\"value\":\"6927f659986b3\",\"is_correct\":false},{\"label\":\"Period between callback queued and executed\",\"value\":\"6927f659986bb\",\"is_correct\":false},{\"label\":\"Time between script start and DOMContentLoaded\",\"value\":\"6927f659986bd\",\"is_correct\":false},{\"label\":\"Period between scope entry and let/const declaration, accessing causes error\",\"value\":\"6927f659986bf\",\"is_correct\":true}]', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-26 19:57:29'),
(2148, 134, '<p>What is \"currying\" in functional programming?</p>', '[{\"label\":\"Converting multi-arg function to sequence of single-arg functions\",\"value\":\"6927f659997c6\",\"is_correct\":true},{\"label\":\"Technique optimizing recursive functions\",\"value\":\"6927f659997ce\",\"is_correct\":false},{\"label\":\"Method of handling errors\",\"value\":\"6927f659997d0\",\"is_correct\":false},{\"label\":\"Way to create private variables\",\"value\":\"6927f659997d2\",\"is_correct\":false}]', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-26 19:57:29'),
(2149, 135, '<p>In the event loop, what is the correct order of priority for task sources?</p>', '[{\"label\":\"Microtasks (Promises) > Macrotasks (setTimeout) > Animation Frames\",\"value\":\"6927f6599a8d9\",\"is_correct\":true},{\"label\":\"Macrotasks (setTimeout) > Microtasks (Promises) > Animation Frames\",\"value\":\"6927f6599a8e1\",\"is_correct\":false},{\"label\":\"Animation Frames > Microtasks > Macrotasks\",\"value\":\"6927f6599a8e3\",\"is_correct\":false},{\"label\":\"They all have same priority\",\"value\":\"6927f6599a8e5\",\"is_correct\":false}]', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-26 19:57:29'),
(2150, 135, '<p>What is the difference between Object.seal() and Object.freeze()?</p>', '[{\"label\":\"freeze() prevents adding/modifying properties, seal() prevents adding/removing but allows modifying\",\"value\":\"6927f6599b9ec\",\"is_correct\":true},{\"label\":\"seal() is stronger than freeze()\",\"value\":\"6927f6599b9f4\",\"is_correct\":false},{\"label\":\"They do the same thing\",\"value\":\"6927f6599b9f6\",\"is_correct\":false},{\"label\":\"freeze() only works on arrays, seal() only on objects\",\"value\":\"6927f6599b9f8\",\"is_correct\":false}]', 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-26 19:57:29'),
(2151, 135, '<p>What is a \"thunk\" in the context of Redux middleware?</p>', '[{\"label\":\"Function wrapping expression to delay evaluation\",\"value\":\"6927f6599caff\",\"is_correct\":false},{\"label\":\"Special type of action creator\",\"value\":\"6927f6599cb07\",\"is_correct\":false},{\"label\":\"Function handling side effects like async logic in Redux\",\"value\":\"6927f6599cb09\",\"is_correct\":false},{\"label\":\"Both a and c\",\"value\":\"6927f6599cb0b\",\"is_correct\":true}]', 3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-26 19:57:29'),
(2152, 135, '<p>What is the \"Revealing Module Pattern\"?</p>', '[{\"label\":\"Design pattern using IIFE for private variables and public members\",\"value\":\"6927f6599dc12\",\"is_correct\":true},{\"label\":\"Pattern for revealing DOM elements\",\"value\":\"6927f6599dc1a\",\"is_correct\":false},{\"label\":\"Pattern used by ES6 modules\",\"value\":\"6927f6599dc1c\",\"is_correct\":false},{\"label\":\"Pattern for handling asynchronous events\",\"value\":\"6927f6599dc1e\",\"is_correct\":false}]', 4, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-26 19:57:29'),
(2153, 135, '<p>How does the instanceof operator traverse the prototype chain?</p>', '[{\"label\":\"Checks only object\'s own properties\",\"value\":\"6927f6599ed25\",\"is_correct\":false},{\"label\":\"Checks object\'s __proto__ and continues up chain until match or null\",\"value\":\"6927f6599ed2d\",\"is_correct\":true},{\"label\":\"Only works with classes, not constructor functions\",\"value\":\"6927f6599ed2f\",\"is_correct\":false},{\"label\":\"Uses cache for faster lookups\",\"value\":\"6927f6599ed31\",\"is_correct\":false}]', 5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-26 19:57:29'),
(2154, 135, '<p>What is \"tail call optimization\" (TCO) and does JavaScript fully support it?</p>', '[{\"label\":\"Optimization for recursive functions where last action is recursive call; in ES6 spec but not implemented in most engines\",\"value\":\"6927f6599fe38\",\"is_correct\":true},{\"label\":\"Optimization for all function calls; fully supported\",\"value\":\"6927f6599fe40\",\"is_correct\":false},{\"label\":\"Optimization for loop iterations; fully supported\",\"value\":\"6927f6599fe42\",\"is_correct\":false},{\"label\":\"Optimization for async functions; not in spec\",\"value\":\"6927f6599fe44\",\"is_correct\":false}]', 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-26 19:57:29'),
(2155, 135, '<p>What is the fundamental difference between class-based inheritance and JavaScript\'s prototypal inheritance?</p>', '[{\"label\":\"Class-based works with blueprints creating instances, prototypal works with objects inheriting from objects\",\"value\":\"6927f659a0f4b\",\"is_correct\":true},{\"label\":\"No difference; JavaScript classes identical to Java classes\",\"value\":\"6927f659a0f53\",\"is_correct\":false},{\"label\":\"Prototypal inheritance is slower\",\"value\":\"6927f659a0f55\",\"is_correct\":false},{\"label\":\"Class-based inheritance is more dynamic\",\"value\":\"6927f659a0f57\",\"is_correct\":false}]', 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-26 19:57:29'),
(2156, 135, '<p>What is the \"publish-subscribe\" (pub/sub) pattern?</p>', '[{\"label\":\"Object maintains list of dependents and notifies them of changes\",\"value\":\"6927f659a205e\",\"is_correct\":false},{\"label\":\"Messaging pattern where senders categorize messages without knowing receivers\",\"value\":\"6927f659a2066\",\"is_correct\":true},{\"label\":\"Pattern for subscribing to DOM events\",\"value\":\"6927f659a2068\",\"is_correct\":false},{\"label\":\"Pattern for importing and exporting modules\",\"value\":\"6927f659a206a\",\"is_correct\":false}]', 8, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-26 19:57:29'),
(2157, 135, '<p>In a Proxy object, what is a \"trap\"?</p>', '[{\"label\":\"Mechanism for catching errors\",\"value\":\"6927f659a3171\",\"is_correct\":false},{\"label\":\"Function defining behavior for fundamental operation like get, set\",\"value\":\"6927f659a3179\",\"is_correct\":true},{\"label\":\"Way to prevent garbage collection\",\"value\":\"6927f659a317b\",\"is_correct\":false},{\"label\":\"Security feature\",\"value\":\"6927f659a317d\",\"is_correct\":false}]', 9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-26 19:57:29'),
(2158, 135, '<p>What is the primary mechanism by which async/await is implemented under the hood?</p>', '[{\"label\":\"Web Workers\",\"value\":\"6927f659a4284\",\"is_correct\":false},{\"label\":\"Generators and Promises\",\"value\":\"6927f659a428c\",\"is_correct\":true},{\"label\":\"The callback function\",\"value\":\"6927f659a428e\",\"is_correct\":false},{\"label\":\"The event object\",\"value\":\"6927f659a4290\",\"is_correct\":false}]', 10, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-26 19:57:29', '2025-11-26 19:57:29');

-- --------------------------------------------------------

--
-- Table structure for table `quizzes`
--

CREATE TABLE `quizzes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `display_id` int(10) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` varchar(1000) NOT NULL,
  `type` varchar(30) NOT NULL,
  `options_count` tinyint(4) NOT NULL,
  `max_attempts` tinyint(4) NOT NULL,
  `time` varchar(10) NOT NULL,
  `rich_question` tinyint(1) NOT NULL,
  `shuffle_question` tinyint(1) NOT NULL,
  `level_one` tinyint(1) NOT NULL,
  `level_two` tinyint(1) NOT NULL,
  `level_three` tinyint(1) NOT NULL,
  `level_four` tinyint(1) NOT NULL,
  `points_eligibility` tinyint(1) NOT NULL,
  `points_level_one` tinyint(4) NOT NULL,
  `points_level_two` tinyint(4) NOT NULL,
  `points_level_three` tinyint(4) NOT NULL,
  `points_level_four` tinyint(4) NOT NULL,
  `points_drop_percentage` tinyint(4) NOT NULL,
  `featured` tinyint(1) NOT NULL,
  `private` tinyint(1) NOT NULL,
  `hide_results` tinyint(1) NOT NULL,
  `locked` tinyint(1) NOT NULL,
  `plays` int(11) NOT NULL,
  `status` varchar(10) NOT NULL,
  `configuration` text DEFAULT NULL,
  `tags` varchar(400) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `quizzes`
--

INSERT INTO `quizzes` (`id`, `display_id`, `user_id`, `category_id`, `title`, `description`, `type`, `options_count`, `max_attempts`, `time`, `rich_question`, `shuffle_question`, `level_one`, `level_two`, `level_three`, `level_four`, `points_eligibility`, `points_level_one`, `points_level_two`, `points_level_three`, `points_level_four`, `points_drop_percentage`, `featured`, `private`, `hide_results`, `locked`, `plays`, `status`, `configuration`, `tags`, `created_at`, `updated_at`) VALUES
(43, 916081, 14, 15, 'Colors of the rainbow', 'Name the seven colors of the rainbow', 'guess_and_type', 4, -1, '30', 0, 0, 1, 1, 1, 1, 0, 6, 7, 9, 10, 100, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":true,\"answer_hint_title\":\"Code\",\"answer_title\":\"Color\",\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'rainbow | color | colors | colour | colours', '2025-11-20 11:34:24', '2025-11-21 09:12:04'),
(44, 475031, 14, 15, 'Days of the week', 'Name the seven days of the week', 'guess_and_type', 4, -1, '30', 0, 0, 1, 1, 1, 1, 0, 6, 7, 9, 10, 100, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":true,\"answer_hint_title\":\"Code\",\"answer_title\":\"Day\",\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'day | days | week | weeks', '2025-11-20 12:00:02', '2025-11-21 09:12:41'),
(45, 277350, 14, 15, 'Months of the year', 'Name the twelve months of the year', 'guess_and_type', 4, -1, '30', 0, 0, 1, 1, 1, 1, 0, 6, 7, 9, 10, 100, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":true,\"answer_hint_title\":\"Number\",\"answer_title\":\"Name\",\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'months | years', '2025-11-20 12:04:12', '2025-11-21 09:08:47'),
(46, 574449, 14, 7, 'Continents of the world', 'Name the seven continents of the world', 'guess_and_type', 4, -1, '10', 0, 0, 1, 0, 0, 0, 0, 6, 7, 9, 10, 100, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":false,\"answer_hint_title\":null,\"answer_title\":\"Continent\",\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'continent | continents', '2025-11-21 08:44:03', '2025-11-21 09:13:59'),
(47, 224807, 14, 7, 'Oceans of the world', 'Name the five oceans of the world', 'guess_and_type', 4, -1, '10', 0, 0, 1, 0, 0, 0, 0, 6, 7, 9, 10, 100, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":false,\"answer_hint_title\":null,\"answer_title\":\"Ocean\",\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'oceans | seas', '2025-11-21 08:47:05', '2025-11-21 09:09:49'),
(48, 739901, 14, 7, 'Planets in the solar system', 'Name the eight planets in the solar system', 'guess_and_type', 4, -1, '10', 0, 0, 1, 1, 1, 1, 0, 6, 7, 9, 10, 100, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":true,\"answer_hint_title\":\"Position\",\"answer_title\":\"Planet\",\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'planets | solar | universe', '2025-11-21 08:57:07', '2025-11-21 09:09:32'),
(49, 118846, 14, 13, 'Internet slang decoder - Part 1', 'A fun and challenging series where you decode popular and modern internet slang, from everyday abbreviations to deep-cut Gen-Z shorthand. Each part gets progressively tougher—how far can you go?', 'guess_and_type', 4, -1, '60', 0, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":true,\"answer_hint_title\":\"Shorthand\",\"answer_title\":\"Meaning\",\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'internet | slang | internet slang | genz | gen z | gen-z | shorthand', '2025-11-21 09:26:40', '2025-11-21 09:35:26'),
(50, 509080, 14, 13, 'Internet slang decoder - Part 2', 'A fun and challenging series where you decode popular and modern internet slang, from everyday abbreviations to deep-cut Gen-Z shorthand. Each part gets progressively tougher—how far can you go?', 'guess_and_type', 4, -1, '60', 0, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":true,\"answer_hint_title\":\"Shorthand\",\"answer_title\":\"Meaning\",\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'internet | slang | internet slang | genz | gen z | gen-z | shorthand', '2025-11-21 09:35:45', '2025-11-21 09:40:46'),
(51, 461005, 14, 13, 'Internet slang decoder - Part 3', 'A fun and challenging series where you decode popular and modern internet slang, from everyday abbreviations to deep-cut Gen-Z shorthand. Each part gets progressively tougher—how far can you go?', 'guess_and_type', 4, -1, '60', 0, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":true,\"answer_hint_title\":\"Shorthand\",\"answer_title\":\"Meaning\",\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'internet | slang | internet slang | genz | gen z | gen-z | shorthand', '2025-11-21 09:41:00', '2025-11-21 09:50:23'),
(52, 840338, 14, 13, 'Internet slang decoder - Part 4', 'A fun and challenging series where you decode popular and modern internet slang, from everyday abbreviations to deep-cut Gen-Z shorthand. Each part gets progressively tougher—how far can you go?', 'guess_and_type', 4, -1, '60', 0, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":true,\"answer_hint_title\":\"Shorthand\",\"answer_title\":\"Meaning\",\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'internet | slang | internet slang | genz | gen z | gen-z | shorthand', '2025-11-21 09:52:04', '2025-11-21 10:04:55'),
(53, 911874, 14, 13, 'Internet slang decoder - Part 5', 'A fun and challenging series where you decode popular and modern internet slang, from everyday abbreviations to deep-cut Gen-Z shorthand. Each part gets progressively tougher—how far can you go?', 'guess_and_type', 4, -1, '60', 0, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":true,\"answer_hint_title\":\"Shorthand\",\"answer_title\":\"Meaning\",\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'internet | slang | internet slang | genz | gen z | gen-z | shorthand', '2025-11-21 10:11:11', '2025-11-21 10:27:33'),
(54, 992288, 14, 9, 'FIFA world cup champions', 'Put your football history knowledge to the test with past world cup champions', 'guess_and_type', 4, -1, '120', 0, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":true,\"answer_hint_title\":\"Year\",\"answer_title\":\"Country\",\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'football | final | finals | finalist | finalists | champion | champions | winner | winners | soccer | fifa', '2025-11-22 00:32:37', '2025-11-22 11:15:15'),
(55, 547274, 14, 9, 'FIFA world cup runner-ups', 'Put your football history knowledge to the test with past world cup runner-ups', 'guess_and_type', 4, -1, '120', 0, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":false,\"answer_hint_title\":\"Year\",\"answer_title\":\"Country\",\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'football | final | finals | finalist | finalists | runner up | runner-up | runner ups | runner-ups | soccer | fifa', '2025-11-22 00:40:21', '2025-11-22 00:52:47'),
(56, 739579, 14, 9, 'FIFA world cup final host countries', 'Put your football history knowledge to the test with past world cup final host countries', 'guess_and_type', 4, -1, '120', 0, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":true,\"answer_hint_title\":\"Year\",\"answer_title\":\"Country\",\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'football | final | finals | soccer | fifa | host | hosts | country | countries | nation | nations | location | locations', '2025-11-22 00:47:01', '2025-11-22 00:52:31'),
(57, 172714, 14, 9, 'FIFA world cup final host cities', 'Put your football history knowledge to the test with past world cup final host cities', 'guess_and_type', 4, -1, '120', 0, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":true,\"answer_hint_title\":\"Year\",\"answer_title\":\"City\",\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'football | final | finals | soccer | fifa | host | hosts | city | cities | location | locations', '2025-11-22 00:53:34', '2025-11-22 00:58:59'),
(58, 185241, 14, 7, 'States of the United States (US)', 'Test your knowledge of all fifty states of the United States (US)', 'guess_and_type', 4, -1, '240', 0, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":true,\"answer_hint_title\":\"Code\",\"answer_title\":\"State\",\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'state | states | us | usa | america | fifty | 50', '2025-11-22 01:22:34', '2025-11-22 01:31:51'),
(59, 911782, 14, 4, 'Elements of the periodic table', 'Sharpen your chemistry skills by recalling the names and symbols of all elements', 'guess_and_type', 4, -1, '360', 0, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":true,\"answer_hint_title\":\"Symbol\",\"answer_title\":\"Name\",\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'element | elements | periodic | periodic table | periodic tables', '2025-11-22 01:33:52', '2025-11-22 01:49:42'),
(60, 912281, 14, 10, 'Programming language keywords - Python', 'Test your knowledge of the reserved keywords used in python', 'guess_and_type', 4, -1, '150', 0, 0, 1, 0, 0, 0, 1, 6, 7, 9, 10, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":false,\"answer_hint_title\":null,\"answer_title\":\"Keyword\",\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'keyword | keywords | programming | program | coding | code | reserved | python | development | web development | software development | software', '2025-11-22 07:54:46', '2025-11-22 08:37:44'),
(61, 255117, 14, 10, 'Programming language keywords - Java', 'Test your knowledge of the reserved keywords used in java', 'guess_and_type', 4, -1, '150', 0, 0, 1, 0, 0, 0, 1, 6, 7, 9, 10, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":false,\"answer_hint_title\":null,\"answer_title\":\"Keyword\",\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'keyword | keywords | programming | program | coding | code | reserved | java | development | web development | software development | software', '2025-11-22 08:00:31', '2025-11-22 08:37:30'),
(62, 809854, 14, 10, 'Programming language keywords - JavaScript', 'Test your knowledge of the reserved keywords used in javascript', 'guess_and_type', 4, -1, '180', 0, 0, 1, 0, 0, 0, 1, 6, 7, 9, 10, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":false,\"answer_hint_title\":null,\"answer_title\":\"Keyword\",\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'keyword | keywords | programming | program | coding | code | reserved | javascript | development | web development | software development | software', '2025-11-22 08:07:37', '2025-11-22 08:37:19'),
(63, 804358, 14, 10, 'Programming language keywords - PHP', 'Test your knowledge of the reserved keywords used in PHP', 'guess_and_type', 4, -1, '180', 0, 0, 1, 0, 0, 0, 1, 6, 7, 9, 10, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":false,\"answer_hint_title\":null,\"answer_title\":\"Keyword\",\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'keyword | keywords | programming | program | coding | code | reserved | php | development | web development | software development | software', '2025-11-22 08:18:59', '2025-11-22 08:37:05'),
(64, 718314, 14, 10, 'Programming language keywords - C', 'Test your knowledge of the reserved keywords used in C', 'guess_and_type', 4, -1, '180', 0, 0, 1, 0, 0, 0, 1, 6, 7, 9, 10, 50, 0, 0, 0, 0, 1, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":false,\"answer_hint_title\":null,\"answer_title\":\"Keyword\",\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'keyword | keywords | programming | program | coding | code | reserved | c | development | web development | software development | software', '2025-11-22 08:25:33', '2025-11-23 05:58:17'),
(65, 267524, 14, 10, 'Programming language keywords - C++', 'Test your knowledge of the reserved keywords used in C++', 'guess_and_type', 4, -1, '180', 0, 0, 1, 0, 0, 0, 1, 6, 7, 9, 10, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":false,\"answer_hint_title\":null,\"answer_title\":\"Keyword\",\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'keyword | keywords | programming | program | coding | code | reserved | cpp | c++ | development | web development | software development | software', '2025-11-22 08:28:59', '2025-11-22 08:36:39'),
(66, 510862, 14, 10, 'Programming language keywords - Ruby', 'Test your knowledge of the reserved keywords used in ruby', 'guess_and_type', 4, -1, '180', 0, 0, 1, 0, 0, 0, 1, 6, 7, 9, 10, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":false,\"answer_hint_title\":null,\"answer_title\":\"Keyword\",\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'keyword | keywords | programming | program | coding | code | reserved | ruby | development | web development | software development | software', '2025-11-22 08:39:19', '2025-11-22 08:53:16'),
(67, 336655, 14, 10, 'Programming language keywords - Go', 'Test your knowledge of the reserved keywords used in Go', 'guess_and_type', 4, -1, '120', 0, 0, 1, 0, 0, 0, 1, 6, 7, 9, 10, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":false,\"answer_hint_title\":null,\"answer_title\":\"Keyword\",\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'keyword | keywords | programming | program | coding | code | reserved | go | development | web development | software development | software', '2025-11-22 08:45:32', '2025-11-22 08:52:11'),
(68, 721693, 14, 10, 'HTML Tags', 'Test your knowledge of essential HTML tags in structuring web pages', 'guess_and_type', 4, -1, '600', 0, 0, 1, 0, 0, 0, 1, 6, 7, 9, 10, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":true,\"answer_hint_title\":\"Section\",\"answer_title\":\"Tag\",\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'tag | tags | programming | program | coding | code | html | development | web development | software development | software', '2025-11-22 10:28:16', '2025-11-22 10:59:26'),
(69, 732565, 14, 15, 'A to Z speed test', 'Type the english alphabet from A to Z in order within 15 seconds', 'guess_and_type', 4, -1, '15', 0, 0, 0, 0, 1, 0, 0, 6, 7, 9, 10, 100, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":false,\"answer_hint_title\":null,\"answer_title\":\"Letter\",\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'alphabet | alphabets | letter | letters | typing | fast | speed | test', '2025-11-22 11:01:17', '2025-11-24 02:27:02'),
(70, 240095, 14, 15, 'Z to A speed test', 'Type the english alphabet from Z to A in order within 15 seconds', 'guess_and_type', 4, -1, '15', 0, 0, 0, 0, 1, 0, 0, 6, 7, 9, 10, 100, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":false,\"answer_hint_title\":null,\"answer_title\":\"Letter\",\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'alphabet | alphabets | letter | letters | typing | fast | speed | test', '2025-11-22 11:06:39', '2025-11-24 02:27:16'),
(71, 793750, 14, 9, 'UEFA champions league winners', 'Put your football history knowledge to the test with past UEFA champions league winners', 'guess_and_type', 4, -1, '480', 0, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":true,\"answer_hint_title\":\"Season\",\"answer_title\":\"Team\",\"is_answer_extra_hint_visible\":true,\"answer_extra_hint_title\":\"Country\"}', 'football | final | finals | finalist | finalists | champion | champions | winner | winners | soccer | uefa | europe | europian', '2025-11-22 11:12:58', '2025-11-22 11:39:04'),
(72, 220030, 14, 9, 'UEFA champions league runner-ups', 'Put your football history knowledge to the test with past UEFA champions league runner-ups', 'guess_and_type', 4, -1, '480', 0, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":true,\"answer_hint_title\":\"Season\",\"answer_title\":\"Team\",\"is_answer_extra_hint_visible\":true,\"answer_extra_hint_title\":\"Country\"}', 'football | final | finals | finalist | finalists | runner up | runner-up | runner ups | runner-ups | soccer | uefa | europe | europian', '2025-11-22 11:52:43', '2025-11-22 12:18:05'),
(73, 638673, 14, 9, 'UEFA champions league final host countries', 'Put your football history knowledge to the test with past UEFA champions league final host countries', 'guess_and_type', 4, -1, '480', 0, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":true,\"answer_hint_title\":\"Season\",\"answer_title\":\"Country\",\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'football | final | finals | soccer | uefa | host | hosts | country | countries | nation | nations | location | locations', '2025-11-23 00:01:01', '2025-11-23 00:41:18'),
(74, 213027, 14, 9, 'UEFA champions league final host cities', 'Put your football history knowledge to the test with past UEFA champions league final host cities', 'guess_and_type', 4, -1, '480', 0, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":true,\"answer_hint_title\":\"Season\",\"answer_title\":\"City\",\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'football | final | finals | soccer | uefa | host | hosts | city | cities | location | locations', '2025-11-23 00:42:01', '2025-11-23 00:55:25'),
(75, 430989, 14, 15, 'Car brands by model - Part 1', 'From classics to modern icons—see how well you can pair each car model with its proper brand', 'multiple_options', 4, -1, '45', 0, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":false,\"answer_hint_title\":null,\"answer_title\":null,\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'car | cars | model | models | brand | brands | manufacturer | manufacturers', '2025-11-23 01:08:53', '2025-11-23 05:12:05'),
(76, 815521, 14, 15, 'Car brands by model - Part 2', 'From classics to modern icons—see how well you can pair each car model with its proper brand', 'multiple_options', 4, -1, '45', 0, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":false,\"answer_hint_title\":null,\"answer_title\":null,\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'car | cars | model | models | brand | brands | manufacturer | manufacturers', '2025-11-23 02:43:03', '2025-11-23 05:25:13'),
(77, 723416, 14, 15, 'Car brands by model - Part 3', 'From classics to modern icons—see how well you can pair each car model with its proper brand', 'multiple_options', 4, -1, '45', 0, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":false,\"answer_hint_title\":null,\"answer_title\":null,\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'car | cars | model | models | brand | brands | manufacturer | manufacturers', '2025-11-23 05:26:06', '2025-11-23 05:43:00'),
(78, 976876, 14, 15, 'Car brands by model - Part 4', 'From classics to modern icons—see how well you can pair each car model with its proper brand', 'multiple_options', 4, -1, '45', 0, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":false,\"answer_hint_title\":null,\"answer_title\":null,\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'car | cars | model | models | brand | brands | manufacturer | manufacturers', '2025-11-23 07:27:58', '2025-11-23 07:46:53'),
(79, 195758, 14, 15, 'Car brands by model - Part 5', 'From classics to modern icons—see how well you can pair each car model with its proper brand', 'multiple_options', 4, -1, '45', 0, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":false,\"answer_hint_title\":null,\"answer_title\":null,\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'car | cars | model | models | brand | brands | manufacturer | manufacturers', '2025-11-23 07:47:05', '2025-11-23 08:09:38'),
(80, 861820, 14, 15, 'Car brands by model - Part 6', 'From classics to modern icons—see how well you can pair each car model with its proper brand', 'multiple_options', 4, -1, '45', 0, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":false,\"answer_hint_title\":null,\"answer_title\":null,\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'car | cars | model | models | brand | brands | manufacturer | manufacturers', '2025-11-23 08:09:51', '2025-11-23 08:25:25'),
(81, 836953, 14, 15, 'Car brands by model - Part 7', 'From classics to modern icons—see how well you can pair each car model with its proper brand', 'multiple_options', 4, -1, '45', 0, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":false,\"answer_hint_title\":null,\"answer_title\":null,\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'car | cars | model | models | brand | brands | manufacturer | manufacturers', '2025-11-23 11:23:32', '2025-11-23 11:39:09'),
(82, 216231, 14, 15, 'Car brands by model - Part 8', 'From classics to modern icons—see how well you can pair each car model with its proper brand', 'multiple_options', 4, -1, '45', 0, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":false,\"answer_hint_title\":null,\"answer_title\":null,\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'car | cars | model | models | brand | brands | manufacturer | manufacturers', '2025-11-23 11:39:24', '2025-11-23 12:01:31'),
(83, 239596, 14, 15, 'Car brands by model - Part 9', 'From classics to modern icons—see how well you can pair each car model with its proper brand', 'multiple_options', 4, -1, '45', 0, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":false,\"answer_hint_title\":null,\"answer_title\":null,\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'car | cars | model | models | brand | brands | manufacturer | manufacturers', '2025-11-23 12:01:46', '2025-11-23 12:28:42'),
(84, 156914, 14, 15, 'Car brands by model - Part 10', 'From classics to modern icons—see how well you can pair each car model with its proper brand', 'multiple_options', 4, -1, '45', 0, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":false,\"answer_hint_title\":null,\"answer_title\":null,\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'car | cars | model | models | brand | brands | manufacturer | manufacturers', '2025-11-23 12:29:57', '2025-11-23 12:51:51'),
(85, 743852, 14, 13, 'Roman numerals 1 to 50', 'Discover the world of Roman numerals! Test your ability to read, write, and recognize Roman numerals up to 50', 'guess_and_type', 4, -1, '30', 0, 0, 1, 1, 1, 1, 0, 6, 7, 9, 10, 100, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":true,\"answer_hint_title\":\"Number\",\"answer_title\":\"Roman numeral\",\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'roman | numeral | numerals | typing | fast | speed | test', '2025-11-24 02:25:10', '2025-11-24 11:07:35'),
(86, 228060, 14, 5, 'Prime numbers up to 50 speed test', 'Type the prime numbers up to 50 in just fifteen seconds. See how many you can get right before the timer runs out', 'guess_and_type', 4, -1, '15', 0, 0, 0, 0, 1, 0, 0, 6, 7, 9, 10, 100, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":false,\"answer_hint_title\":null,\"answer_title\":\"Number\",\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'prime number | prime numbers | prime | number | numbers | pattern | patterns | sequence | series | up to 50', '2025-11-24 11:00:37', '2025-11-25 00:18:02'),
(87, 135809, 14, 5, 'Fibonacci series first 15 speed test', 'Type the first fifteen Fibonacci series numbers in just thirty seconds. See how many you can get right before the timer runs out', 'guess_and_type', 4, -1, '30', 0, 0, 0, 0, 1, 0, 0, 6, 7, 9, 10, 100, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":false,\"answer_hint_title\":null,\"answer_title\":\"Number\",\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'fibonacci | fibonacci series | number | numbers | pattern | patterns | sequence | series | first 15', '2025-11-24 23:48:32', '2025-11-25 00:17:46'),
(88, 126046, 14, 5, 'Square numbers up to 20²', 'Explore perfect squares! This quiz helps you identify numbers that are the result of multiplying a number by itself', 'guess_and_type', 4, -1, '45', 0, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":true,\"answer_hint_title\":\"Number\",\"answer_title\":\"Square\",\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'square number | square numbers | square | squares | number | numbers | sequence | series | up to 20', '2025-11-24 23:58:17', '2025-11-25 00:03:30'),
(89, 683204, 14, 5, 'Cube numbers up to 10³', 'Learn cube numbers created by multiplying a number by itself three times. This quiz helps build understanding of exponents and number growth patterns', 'guess_and_type', 4, -1, '45', 0, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":true,\"answer_hint_title\":\"Number\",\"answer_title\":\"Cube\",\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'cube number | cube numbers | cube | cubes | number | numbers | pattern | patterns | sequence | series | up to 10', '2025-11-25 00:04:19', '2025-11-25 00:18:31'),
(90, 351739, 14, 5, 'Basic mathematics challenge - Part 1', 'Sharpen your fundamental math skills with this progressive quiz series! Each part includes 10 questions covering arithmetic, number patterns, percentages, roots, squares, cubes, and more.', 'multiple_options', 4, -1, '30', 0, 0, 1, 1, 1, 1, 0, 6, 7, 9, 10, 100, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":false,\"answer_hint_title\":null,\"answer_title\":null,\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'basic | basics | basic math | basic maths | number | numbers | arithmetic | pattern | patterns | sequence | percentage | percentages | root | roots | square | squares | cube | cubes', '2025-11-25 00:14:12', '2025-11-25 00:25:52'),
(91, 561608, 14, 5, 'Basic mathematics challenge - Part 2', 'Sharpen your fundamental math skills with this progressive quiz series! Each part includes 10 questions covering arithmetic, number patterns, percentages, roots, squares, cubes, and more.', 'multiple_options', 4, -1, '30', 0, 0, 1, 1, 1, 1, 0, 6, 7, 9, 10, 100, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":false,\"answer_hint_title\":null,\"answer_title\":null,\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'basic | basics | basic math | basic maths | number | numbers | arithmetic | pattern | patterns | sequence | percentage | percentages | root | roots | square | squares | cube | cubes', '2025-11-25 00:25:06', '2025-11-25 00:29:47'),
(92, 367764, 14, 5, 'Basic mathematics challenge - Part 3', 'Sharpen your fundamental math skills with this progressive quiz series! Each part includes 10 questions covering arithmetic, number patterns, percentages, roots, squares, cubes, and more.', 'multiple_options', 4, -1, '30', 0, 0, 1, 1, 1, 1, 0, 6, 7, 9, 10, 100, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":false,\"answer_hint_title\":null,\"answer_title\":null,\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'basic | basics | basic math | basic maths | number | numbers | arithmetic | pattern | patterns | sequence | percentage | percentages | root | roots | square | squares | cube | cubes', '2025-11-25 00:30:06', '2025-11-25 01:27:46'),
(93, 193961, 14, 5, 'Basic mathematics challenge - Part 4', 'Sharpen your fundamental math skills with this progressive quiz series! Each part includes 10 questions covering arithmetic, number patterns, percentages, roots, squares, cubes, and more.', 'multiple_options', 4, -1, '30', 0, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":false,\"answer_hint_title\":null,\"answer_title\":null,\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'basic | basics | basic math | basic maths | number | numbers | arithmetic | pattern | patterns | sequence | percentage | percentages | root | roots | square | squares | cube | cubes', '2025-11-25 00:41:59', '2025-11-25 01:29:23'),
(94, 260394, 14, 5, 'Basic mathematics challenge - Part 5', 'Sharpen your fundamental math skills with this progressive quiz series! Each part includes 10 questions covering arithmetic, number patterns, percentages, roots, squares, cubes, and more.', 'multiple_options', 4, -1, '30', 0, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":false,\"answer_hint_title\":null,\"answer_title\":null,\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'basic | basics | basic math | basic maths | number | numbers | arithmetic | pattern | patterns | sequence | percentage | percentages | root | roots | square | squares | cube | cubes', '2025-11-25 00:48:56', '2025-11-25 01:31:32'),
(95, 753521, 14, 5, 'Basic mathematics challenge - Part 6', 'Sharpen your fundamental math skills with this progressive quiz series! Each part includes 10 questions covering arithmetic, number patterns, percentages, roots, squares, cubes, and more.', 'multiple_options', 4, -1, '30', 0, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":false,\"answer_hint_title\":null,\"answer_title\":null,\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'basic | basics | basic math | basic maths | number | numbers | arithmetic | pattern | patterns | sequence | percentage | percentages | root | roots | square | squares | cube | cubes', '2025-11-25 01:17:07', '2025-11-25 01:34:43'),
(96, 113568, 14, 5, 'Basic mathematics challenge - Part 7', 'Sharpen your fundamental math skills with this progressive quiz series! Each part includes 10 questions covering arithmetic, number patterns, percentages, roots, squares, cubes, and more.', 'multiple_options', 4, -1, '30', 0, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":false,\"answer_hint_title\":null,\"answer_title\":null,\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'basic | basics | basic math | basic maths | number | numbers | arithmetic | pattern | patterns | sequence | percentage | percentages | root | roots | square | squares | cube | cubes', '2025-11-25 01:35:01', '2025-11-25 01:43:29'),
(97, 445333, 14, 5, 'Basic mathematics challenge - Part 8', 'Sharpen your fundamental math skills with this progressive quiz series! Each part includes 10 questions covering arithmetic, number patterns, percentages, roots, squares, cubes, and more.', 'multiple_options', 4, -1, '30', 0, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":false,\"answer_hint_title\":null,\"answer_title\":null,\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'basic | basics | basic math | basic maths | number | numbers | arithmetic | pattern | patterns | sequence | percentage | percentages | root | roots | square | squares | cube | cubes', '2025-11-25 01:43:44', '2025-11-25 01:50:19'),
(98, 117646, 14, 5, 'Basic mathematics challenge - Part 9', 'Sharpen your fundamental math skills with this progressive quiz series! Each part includes 10 questions covering arithmetic, number patterns, percentages, roots, squares, cubes, and more.', 'multiple_options', 4, -1, '30', 0, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":false,\"answer_hint_title\":null,\"answer_title\":null,\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'basic | basics | basic math | basic maths | number | numbers | arithmetic | pattern | patterns | sequence | percentage | percentages | root | roots | square | squares | cube | cubes', '2025-11-25 01:50:39', '2025-11-25 01:56:36'),
(99, 402472, 14, 5, 'Basic mathematics challenge - Part 10', 'Sharpen your fundamental math skills with this progressive quiz series! Each part includes 10 questions covering arithmetic, number patterns, percentages, roots, squares, cubes, and more.', 'multiple_options', 4, -1, '30', 0, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":false,\"answer_hint_title\":null,\"answer_title\":null,\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'basic | basics | basic math | basic maths | number | numbers | arithmetic | pattern | patterns | sequence | percentage | percentages | root | roots | square | squares | cube | cubes', '2025-11-25 01:56:53', '2025-11-25 02:03:04'),
(100, 394028, 14, 5, 'Trigonometry challenge - Part 1', 'A structured and progressive trigonometry quiz series designed to take learners from foundational trigonometric ratios and identities to advanced applications involving equations, transformations, and inverse trigonometry', 'multiple_options', 4, -1, '45', 0, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":false,\"answer_hint_title\":null,\"answer_title\":null,\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'trigonometry | angle | math | maths | basic | basics | advanced | sin | cos | tan', '2025-11-25 07:47:25', '2025-11-25 09:05:37'),
(101, 663209, 14, 5, 'Trigonometry challenge - Part 2', 'A structured and progressive trigonometry quiz series designed to take learners from foundational trigonometric ratios and identities to advanced applications involving equations, transformations, and inverse trigonometry', 'multiple_options', 4, -1, '45', 0, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":false,\"answer_hint_title\":null,\"answer_title\":null,\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'trigonometry | angle | math | maths | basic | basics | advanced | sin | cos | tan', '2025-11-25 07:54:17', '2025-11-25 07:59:31'),
(102, 912565, 14, 5, 'Trigonometry challenge - Part 3', 'A structured and progressive trigonometry quiz series designed to take learners from foundational trigonometric ratios and identities to advanced applications involving equations, transformations, and inverse trigonometry', 'multiple_options', 4, -1, '45', 0, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":false,\"answer_hint_title\":null,\"answer_title\":null,\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'trigonometry | angle | math | maths | basic | basics | advanced | sin | cos | tan', '2025-11-25 07:59:49', '2025-11-25 09:04:47'),
(103, 193832, 14, 5, 'Trigonometry challenge - Part 4', 'A structured and progressive trigonometry quiz series designed to take learners from foundational trigonometric ratios and identities to advanced applications involving equations, transformations, and inverse trigonometry', 'multiple_options', 4, -1, '45', 0, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":false,\"answer_hint_title\":null,\"answer_title\":null,\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'trigonometry | angle | math | maths | basic | basics | advanced | sin | cos | tan', '2025-11-25 08:14:12', '2025-11-25 08:42:18'),
(104, 208961, 14, 5, 'Trigonometry challenge - Part 5', 'A structured and progressive trigonometry quiz series designed to take learners from foundational trigonometric ratios and identities to advanced applications involving equations, transformations, and inverse trigonometry', 'multiple_options', 4, -1, '45', 0, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":false,\"answer_hint_title\":null,\"answer_title\":null,\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'trigonometry | angle | math | maths | basic | basics | advanced | sin | cos | tan', '2025-11-25 08:42:37', '2025-11-25 09:43:54'),
(105, 915649, 14, 5, 'Trigonometry challenge - Part 6', 'A structured and progressive trigonometry quiz series designed to take learners from foundational trigonometric ratios and identities to advanced applications involving equations, transformations, and inverse trigonometry', 'multiple_options', 4, -1, '45', 0, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":false,\"answer_hint_title\":null,\"answer_title\":null,\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'trigonometry | angle | math | maths | basic | basics | advanced | sin | cos | tan', '2025-11-25 08:52:35', '2025-11-25 09:02:21'),
(106, 358273, 14, 5, 'Trigonometry challenge - Part 7', 'A structured and progressive trigonometry quiz series designed to take learners from foundational trigonometric ratios and identities to advanced applications involving equations, transformations, and inverse trigonometry', 'multiple_options', 4, -1, '60', 0, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":false,\"answer_hint_title\":null,\"answer_title\":null,\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'trigonometry | angle | math | maths | basic | basics | advanced | sin | cos | tan', '2025-11-25 09:05:55', '2025-11-25 09:13:04'),
(107, 420788, 14, 5, 'Trigonometry challenge - Part 8', 'A structured and progressive trigonometry quiz series designed to take learners from foundational trigonometric ratios and identities to advanced applications involving equations, transformations, and inverse trigonometry', 'multiple_options', 4, -1, '60', 0, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":false,\"answer_hint_title\":null,\"answer_title\":null,\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'trigonometry | angle | math | maths | basic | basics | advanced | sin | cos | tan', '2025-11-25 09:13:38', '2025-11-25 09:46:25'),
(108, 942779, 14, 5, 'Trigonometry challenge - Part 9', 'A structured and progressive trigonometry quiz series designed to take learners from foundational trigonometric ratios and identities to advanced applications involving equations, transformations, and inverse trigonometry', 'multiple_options', 4, -1, '60', 0, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":false,\"answer_hint_title\":null,\"answer_title\":null,\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'trigonometry | angle | math | maths | basic | basics | advanced | sin | cos | tan', '2025-11-25 09:25:09', '2025-11-25 09:31:59'),
(109, 131295, 14, 5, 'Trigonometry challenge - Part 10', 'A structured and progressive trigonometry quiz series designed to take learners from foundational trigonometric ratios and identities to advanced applications involving equations, transformations, and inverse trigonometry', 'multiple_options', 4, -1, '60', 0, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":false,\"answer_hint_title\":null,\"answer_title\":null,\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'trigonometry | angle | math | maths | basic | basics | advanced | sin | cos | tan', '2025-11-25 09:32:20', '2025-11-25 09:38:05'),
(110, 570536, 14, 3, 'Standard chess pieces', 'Name the six standard chess pieces', 'guess_and_type', 4, -1, '10', 0, 0, 1, 1, 1, 1, 0, 6, 7, 9, 10, 100, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":false,\"answer_hint_title\":null,\"answer_title\":\"Piece\",\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'chess | piece | pieces', '2025-11-25 09:56:02', '2025-11-25 09:57:58'),
(111, 841021, 14, 4, 'Organ systems of the human body', 'Identify the major organ systems that work together to keep the human body functioning', 'guess_and_type', 4, -1, '90', 0, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 100, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":true,\"answer_hint_title\":\"Function\",\"answer_title\":\"Organ system\",\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'body | human | human body | organ | organs | organ system | organs system', '2025-11-25 09:59:41', '2025-11-25 10:10:29'),
(112, 489059, 14, 4, 'Noble gases of the periodic table', 'Identify the six noble gases, known for being extremely stable and non-reactive', 'guess_and_type', 4, -1, '15', 0, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 100, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":true,\"answer_hint_title\":\"Symbol\",\"answer_title\":\"Name\",\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'periodic table | periodic | element | elements | gas | gases | noble', '2025-11-25 10:13:27', '2025-11-25 10:15:51'),
(113, 619075, 14, 4, 'Halogens of the periodic table', 'Identify the five halogens — reactive non-metal elements in the same column of the periodic table', 'guess_and_type', 4, -1, '15', 0, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 100, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":true,\"answer_hint_title\":\"Symbol\",\"answer_title\":\"Name\",\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'periodic table | periodic | element | elements | halogen | halogens', '2025-11-25 10:42:57', '2025-11-25 10:45:41'),
(114, 686741, 14, 4, 'Alkali metals of the periodic table', 'Identify the six soft, highly reactive metals known as alkali metals', 'guess_and_type', 4, -1, '15', 0, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 100, 0, 0, 0, 0, 1, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":true,\"answer_hint_title\":\"Symbol\",\"answer_title\":\"Name\",\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'periodic table | periodic | element | elements | alkali | alkali metal | alkali metals | metal | metals', '2025-11-25 10:46:03', '2025-11-26 09:40:29'),
(115, 151705, 14, 3, 'G7 Countries', 'Identify the seven major advanced economies that form the Group of Seven (G7)', 'guess_and_type', 4, -1, '15', 0, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 100, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":true,\"answer_hint_title\":\"Clue\",\"answer_title\":\"Country\",\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'country | countries | g7 | global | economy | global economy', '2025-11-25 10:50:18', '2025-11-25 10:56:13'),
(116, 807302, 14, 15, 'Primary and secondary colors', 'Test your knowledge of the basic colors from which all other colors are made, including both primary and secondary colors', 'guess_and_type', 4, -1, '10', 0, 0, 1, 0, 0, 0, 0, 6, 7, 9, 10, 100, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":true,\"answer_hint_title\":\"Type\",\"answer_title\":\"Color\",\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'primary | secondary | color | colors | colour | colours', '2025-11-25 11:10:27', '2025-11-25 11:13:05');
INSERT INTO `quizzes` (`id`, `display_id`, `user_id`, `category_id`, `title`, `description`, `type`, `options_count`, `max_attempts`, `time`, `rich_question`, `shuffle_question`, `level_one`, `level_two`, `level_three`, `level_four`, `points_eligibility`, `points_level_one`, `points_level_two`, `points_level_three`, `points_level_four`, `points_drop_percentage`, `featured`, `private`, `hide_results`, `locked`, `plays`, `status`, `configuration`, `tags`, `created_at`, `updated_at`) VALUES
(117, 261594, 14, 4, 'The seven SI base units', 'Identify the seven fundamental units of measurement in the International System of Units (SI), which form the foundation for all other measurements in science and engineering.', 'guess_and_type', 4, -1, '30', 0, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 100, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":true,\"answer_hint_title\":\"Description\",\"answer_title\":\"Unit\",\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'si unit | si units | unit | units | measurment | measurments | instrument | instruments | physics | physical science | science | chemistry', '2025-11-25 11:18:08', '2025-11-25 11:23:31'),
(118, 949506, 14, 4, 'Fundamental states of matter', 'List out the four fundamental states of matter within five seconds', 'guess_and_type', 4, -1, '5', 0, 0, 1, 1, 1, 1, 0, 6, 7, 9, 10, 100, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":true,\"answer_hint_title\":\"Description\",\"answer_title\":\"State\",\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'solid | liquid | gas | plasma', '2025-11-25 11:26:04', '2025-11-25 11:29:48'),
(119, 100503, 14, 7, 'Landlocked countries of Europe', 'Identify the European countries that are completely surrounded by land, with no access to the ocean or sea', 'guess_and_type', 4, -1, '120', 0, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 100, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":true,\"answer_hint_title\":\"Clue\",\"answer_title\":\"Country\",\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'country | countries | europe', '2025-11-25 12:13:44', '2025-11-25 12:20:49'),
(120, 391843, 14, 3, 'ASEAN member countries', 'Test your knowledge of the ten Association of Southeast Asian Nations (ASEAN) member countries', 'guess_and_type', 4, -1, '45', 0, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 100, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":true,\"answer_hint_title\":\"Clue\",\"answer_title\":\"Country\",\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'country | countries | asean | nation | nations | member | members | asia | asian | association | associations | southeast', '2025-11-26 02:55:05', '2025-11-26 03:04:20'),
(121, 827226, 14, 7, 'South American countries', 'Think you can name every country in South America? Put your memory to the test in this quick geography challenge', 'guess_and_type', 4, -1, '60', 0, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 100, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":true,\"answer_hint_title\":\"Clue\",\"answer_title\":\"Country\",\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'america | american | south america | south american | country | countries', '2025-11-26 10:57:30', '2025-11-26 11:04:10'),
(122, 436342, 14, 7, 'Largest countries by area', 'Test your geography knowledge by identifying the world’s largest countries by total area', 'guess_and_type', 4, -1, '60', 0, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 100, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":true,\"answer_hint_title\":\"Clue\",\"answer_title\":\"Country\",\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'country | countries | big | biggest | large | largest | area | world', '2025-11-26 11:11:52', '2025-11-26 11:14:44'),
(123, 694726, 14, 4, 'Phases of the Moon', 'Learn the eight primary phases of the Moon as it orbits Earth. Test your ability to recognize each phase and understand how the Moon’s appearance changes over a full lunar cycle.', 'guess_and_type', 4, -1, '60', 0, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 100, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":true,\"answer_hint_title\":\"Description\",\"answer_title\":\"Phase\",\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'moon | solar | solar system | satellite | satellites | natural satellite | natural satellites | phase | phases | lunar | cycle | lunar cycle | crescent', '2025-11-26 11:15:32', '2025-11-26 11:20:23'),
(124, 240256, 14, 5, 'Basic geometric shapes', 'Learn to identify the most common geometric shapes used in everyday math and design. Test your ability to recognize each shape by its properties and form.', 'guess_and_type', 4, -1, '60', 0, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 100, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":true,\"answer_hint_title\":\"Clue\",\"answer_title\":\"Shape\",\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'math | maths | shape | shapes | geometry | design', '2025-11-26 11:22:04', '2025-11-26 11:24:50'),
(125, 331643, 14, 7, 'Caribbean countries and territories', 'Can you identify these islands based on hints about their culture, landmarks, and famous features?', 'guess_and_type', 4, -1, '120', 0, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 100, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":true,\"answer_hint_title\":\"Clue\",\"answer_title\":\"Country\",\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'country | countries | island | islands | caribbean | caribbeans | america | american | americas | south america | south american | south americans | latin america | latin american | latin americans', '2025-11-26 11:27:23', '2025-11-26 11:36:50'),
(126, 948260, 14, 10, 'JavaScript technical challenge - Part 1', 'A hands-on series of JavaScript challenges that push your understanding of functions, arrays, objects, algorithms, and modern ES features.', 'multiple_options', 4, -1, '90', 1, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":false,\"answer_hint_title\":null,\"answer_title\":null,\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'javascript | development | web development | frontend | frontend development | backend | backend development | full stack | full stack development | web | web technology | web technologies | program | programming | code | coding', '2025-11-27 00:36:22', '2025-11-27 01:18:25'),
(127, 614856, 14, 10, 'JavaScript technical challenge - Part 2', 'A hands-on series of JavaScript challenges that push your understanding of functions, arrays, objects, algorithms, and modern ES features.', 'multiple_options', 4, -1, '90', 1, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":false,\"answer_hint_title\":null,\"answer_title\":null,\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'javascript | development | web development | frontend | frontend development | backend | backend development | full stack | full stack development | web | web technology | web technologies | program | programming | code | coding', '2025-11-27 00:59:11', '2025-11-27 01:19:39'),
(128, 622661, 14, 10, 'JavaScript technical challenge - Part 3', 'A hands-on series of JavaScript challenges that push your understanding of functions, arrays, objects, algorithms, and modern ES features.', 'multiple_options', 4, -1, '90', 1, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":false,\"answer_hint_title\":null,\"answer_title\":null,\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'javascript | development | web development | frontend | frontend development | backend | backend development | full stack | full stack development | web | web technology | web technologies | program | programming | code | coding', '2025-11-27 01:12:02', '2025-11-27 01:27:29'),
(129, 876604, 14, 10, 'JavaScript technical challenge - Part 4', 'A hands-on series of JavaScript challenges that push your understanding of functions, arrays, objects, algorithms, and modern ES features.', 'multiple_options', 4, -1, '90', 1, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":false,\"answer_hint_title\":null,\"answer_title\":null,\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'javascript | development | web development | frontend | frontend development | backend | backend development | full stack | full stack development | web | web technology | web technologies | program | programming | code | coding', '2025-11-27 01:30:32', '2025-11-27 01:44:00'),
(130, 876605, 14, 10, 'JavaScript technical challenge - Part 5', 'Master DOM manipulation, event handling, and browser APIs with this intermediate-level JavaScript quiz.', 'multiple_options', 4, -1, '90', 1, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":false,\"answer_hint_title\":null,\"answer_title\":null,\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'javascript | dom | events | browser | web development | frontend | event handling | dom manipulation', '2025-11-27 02:00:32', '2025-11-27 02:00:32'),
(131, 876606, 14, 10, 'JavaScript technical challenge - Part 6', 'Dive deep into JavaScript\'s object-oriented programming, prototypes, inheritance, and class-based syntax.', 'multiple_options', 4, -1, '120', 1, 0, 1, 1, 1, 1, 1, 7, 8, 10, 12, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":false,\"answer_hint_title\":null,\"answer_title\":null,\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'javascript | oop | object oriented | prototypes | inheritance | classes | constructor | es6', '2025-11-27 02:09:32', '2025-11-27 02:09:32'),
(132, 876607, 14, 10, 'JavaScript technical challenge - Part 7', 'Master asynchronous JavaScript concepts including Promises, async/await, event loop, and callback patterns.', 'multiple_options', 4, -1, '120', 1, 0, 1, 1, 1, 1, 1, 7, 8, 10, 12, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":false,\"answer_hint_title\":null,\"answer_title\":null,\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'javascript | asynchronous | promises | async await | event loop | callbacks | es6', '2025-11-27 02:15:32', '2025-11-27 02:15:32'),
(133, 876608, 14, 10, 'JavaScript technical challenge - Part 8', 'Explore JavaScript modules, modern build tools, bundlers, and development workflows for professional applications.', 'multiple_options', 4, -1, '120', 1, 0, 1, 1, 1, 1, 1, 8, 9, 11, 13, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":false,\"answer_hint_title\":null,\"answer_title\":null,\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'javascript | modules | es6 | webpack | babel | tooling | bundling | modern javascript', '2025-11-27 02:17:32', '2025-11-27 02:18:00'),
(134, 876609, 14, 10, 'JavaScript technical challenge - Part 9', 'Advanced JavaScript concepts including closures, memory management, event loop, and performance optimization techniques.', 'multiple_options', 4, -1, '150', 1, 0, 1, 1, 1, 1, 1, 9, 10, 12, 14, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":false,\"answer_hint_title\":null,\"answer_title\":null,\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'javascript | advanced | closures | memory | event loop | performance | optimization | garbage collection', '2025-11-27 02:20:32', '2025-11-27 02:21:00'),
(135, 876610, 14, 10, 'JavaScript technical challenge - Part 10', 'Expert-level JavaScript concepts covering advanced patterns, performance optimization, and deep language internals for senior developers.', 'multiple_options', 4, -1, '180', 1, 0, 1, 1, 1, 1, 1, 10, 12, 14, 16, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":false,\"answer_hint_title\":null,\"answer_title\":null,\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'javascript | expert | advanced | performance | patterns | internals | senior | optimization', '2025-11-27 02:23:32', '2025-11-27 02:26:00');

-- --------------------------------------------------------

--
-- Table structure for table `quiz_subcategory`
--

CREATE TABLE `quiz_subcategory` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `quiz_id` bigint(20) UNSIGNED NOT NULL,
  `subcategory_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `quiz_subcategory`
--

INSERT INTO `quiz_subcategory` (`id`, `quiz_id`, `subcategory_id`) VALUES
(12, 46, 45),
(13, 47, 45),
(14, 48, 144),
(15, 49, 80),
(16, 50, 80),
(17, 51, 80),
(18, 52, 80),
(19, 53, 80),
(20, 54, 67),
(21, 54, 8),
(22, 55, 67),
(23, 56, 67),
(24, 56, 1),
(25, 57, 67),
(26, 57, 1),
(27, 58, 46),
(28, 59, 13),
(29, 60, 78),
(30, 61, 78),
(31, 62, 78),
(32, 63, 78),
(33, 64, 78),
(34, 65, 78),
(35, 66, 78),
(36, 67, 78),
(37, 68, 78),
(38, 69, 141),
(39, 69, 121),
(40, 70, 141),
(41, 70, 121),
(42, 71, 67),
(43, 71, 8),
(44, 72, 67),
(45, 72, 8),
(46, 73, 67),
(47, 73, 1),
(48, 74, 67),
(49, 74, 1),
(50, 85, 121),
(51, 86, 31),
(52, 86, 138),
(53, 87, 31),
(54, 87, 138),
(55, 88, 31),
(56, 88, 138),
(57, 89, 31),
(58, 89, 138),
(59, 90, 31),
(60, 90, 138),
(61, 91, 31),
(62, 91, 138),
(63, 92, 31),
(64, 92, 138),
(65, 93, 31),
(66, 93, 138),
(67, 94, 31),
(68, 94, 138),
(69, 95, 31),
(70, 95, 138),
(71, 96, 31),
(72, 96, 138),
(73, 97, 31),
(74, 97, 138),
(75, 98, 31),
(76, 98, 138),
(77, 99, 31),
(78, 99, 138),
(79, 100, 33),
(80, 100, 138),
(81, 101, 33),
(82, 101, 138),
(83, 102, 33),
(84, 102, 138),
(85, 103, 33),
(86, 103, 138),
(87, 104, 33),
(88, 104, 138),
(89, 105, 33),
(90, 105, 138),
(91, 106, 33),
(92, 106, 138),
(93, 107, 33),
(94, 107, 138),
(95, 108, 33),
(96, 108, 138),
(97, 109, 33),
(98, 109, 138),
(99, 110, 140),
(100, 111, 17),
(101, 111, 14),
(102, 112, 13),
(103, 113, 13),
(104, 114, 13),
(105, 115, 46),
(106, 116, 136),
(107, 117, 12),
(108, 117, 21),
(109, 117, 13),
(110, 118, 13),
(111, 118, 12),
(112, 119, 46),
(113, 121, 46),
(114, 121, 47),
(115, 121, 1),
(116, 122, 46),
(117, 122, 1),
(118, 122, 47),
(119, 123, 144),
(120, 124, 138),
(121, 124, 136),
(122, 124, 25),
(123, 125, 46),
(124, 125, 47),
(125, 126, 78),
(126, 127, 78),
(127, 128, 78),
(128, 129, 78);

-- --------------------------------------------------------

--
-- Table structure for table `ratings`
--

CREATE TABLE `ratings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `quiz_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `rating` tinyint(4) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `reactions`
--

CREATE TABLE `reactions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `quiz_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `reaction` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
('5zXmvAseYp8xS6kfU3SUTAoESW8tDASVjDpz5n17', 14, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoiUUNuZUhVWUFBRUE2ZDdmZVlQNjF4TnR4eHh5dVJZUFNYU2ZjVXllUCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NzA6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMS8ud2VsbC1rbm93bi9hcHBzcGVjaWZpYy9jb20uY2hyb21lLmRldnRvb2xzLmpzb24iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX1zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToxNDtzOjE3OiJwYXNzd29yZF9oYXNoX3dlYiI7czo2MDoiJDJ5JDEyJDFrRDZNZktqRncvRmE5THY4OG1DcS5nQ21xOC40SHVKOUFhUlEwNVl5SjBxNHNJbzBlRmphIjt9', 1764231141),
('Vw2t5kzV1RN5Hfl8YMnGnb42WP5JZU2b596kCDUk', 14, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoiQzlLbTExS0hjS2hob3dGaHgwRDAwSFp4RloxVTBqbERyUEllbGM2cCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mzg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMS9xdWl6L2VkaXQvODc2NjA4Ijt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTQ7czoxNzoicGFzc3dvcmRfaGFzaF93ZWIiO3M6NjA6IiQyeSQxMiQxa0Q2TWZLakZ3L0ZhOUx2ODhtQ3EuZ0NtcTguNEh1SjlBYVJRMDVZeUowcTRzSW8wZUZqYSI7fQ==', 1764231103);

-- --------------------------------------------------------

--
-- Table structure for table `subcategories`
--

CREATE TABLE `subcategories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(80) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `subcategories`
--

INSERT INTO `subcategories` (`id`, `category_id`, `title`) VALUES
(1, 3, 'World Facts'),
(2, 3, 'Famous Personalities'),
(3, 3, 'Inventions & Discoveries'),
(5, 3, 'Important Dates'),
(6, 3, 'Cultural Trivia'),
(7, 3, 'Nobel Prize Winners'),
(8, 3, 'World Records'),
(9, 3, 'Currencies'),
(10, 3, 'General Trivia'),
(11, 3, 'UN & International Organizations'),
(12, 4, 'Physics'),
(13, 4, 'Chemistry'),
(14, 4, 'Biology'),
(15, 4, 'Astronomy'),
(16, 4, 'Earth Science'),
(17, 4, 'Human Body'),
(18, 4, 'Botany'),
(19, 4, 'Zoology'),
(20, 4, 'Environmental Science'),
(21, 4, 'Scientific Instruments'),
(22, 4, 'Scientific Discoveries'),
(23, 5, 'Arithmetic'),
(24, 5, 'Algebra'),
(25, 5, 'Geometry'),
(26, 5, 'Trigonometry'),
(27, 5, 'Calculus'),
(28, 5, 'Number Systems'),
(29, 5, 'Logic & Reasoning'),
(30, 5, 'Statistics & Probability'),
(31, 5, 'Math Puzzles'),
(32, 5, 'Math History'),
(33, 5, 'Mental Math'),
(34, 6, 'World Wars'),
(35, 6, 'Ancient Civilizations'),
(36, 6, 'Medieval History'),
(37, 6, 'Modern History'),
(38, 6, 'Indian History'),
(39, 6, 'US History'),
(40, 6, 'European History'),
(41, 6, 'Historical Leaders'),
(42, 6, 'Revolutions'),
(43, 6, 'Important Treaties'),
(44, 6, 'Famous Battles'),
(45, 7, 'Continents & Oceans'),
(46, 7, 'Countries & Capitals'),
(47, 7, 'World Maps'),
(48, 7, 'Mountains & Ranges'),
(49, 7, 'Rivers & Lakes'),
(50, 7, 'Deserts'),
(51, 7, 'Cities of the World'),
(52, 7, 'Flags'),
(53, 7, 'Time Zones'),
(54, 7, 'Natural Disasters'),
(55, 7, 'Geographic Records'),
(56, 8, 'World Literature'),
(57, 8, 'Famous Authors'),
(58, 8, 'Classic Novels'),
(59, 8, 'Poetry'),
(60, 8, 'Shakespeare'),
(61, 8, 'Literary Terms'),
(62, 8, 'Children’s Books'),
(63, 8, 'Pulitzer & Booker Prizes'),
(64, 8, 'Indian Literature'),
(65, 8, 'Biographies & Memoirs'),
(66, 8, 'Modern Fiction'),
(67, 9, 'Football (Soccer)'),
(68, 9, 'Cricket'),
(69, 9, 'Olympics'),
(70, 9, 'Tennis'),
(71, 9, 'Basketball'),
(72, 9, 'Athletics'),
(73, 9, 'Hockey'),
(74, 9, 'Wrestling & Combat Sports'),
(75, 9, 'Motorsports'),
(76, 9, 'Golf'),
(77, 9, 'Sports Records'),
(78, 10, 'Programming Languages'),
(79, 10, 'Computer Basics'),
(80, 10, 'Internet & Web'),
(81, 10, 'Hardware & Devices'),
(82, 10, 'Software & Operating Systems'),
(83, 10, 'Cybersecurity'),
(84, 10, 'Tech History'),
(85, 10, 'Mobile Technology'),
(86, 10, 'Artificial Intelligence'),
(87, 10, 'Cloud Computing'),
(88, 10, 'Tech Companies'),
(90, 11, 'Riddles'),
(91, 11, 'Pattern Recognition'),
(92, 11, 'Sequence Solving'),
(93, 11, 'Visual Puzzles'),
(94, 11, 'Brain Teasers'),
(95, 11, 'Cryptic Logic'),
(96, 11, 'Sudoku & Grid Puzzles'),
(97, 11, 'Lateral Thinking'),
(98, 11, 'Deductive Reasoning'),
(99, 11, 'Critical Thinking'),
(100, 12, 'International News'),
(101, 12, 'National News'),
(102, 12, 'Business News'),
(103, 12, 'Science & Tech News'),
(104, 12, 'Sports News'),
(105, 12, 'Awards & Honors'),
(106, 12, 'Government Policies'),
(107, 12, 'Environment News'),
(108, 12, 'Recent Events'),
(109, 12, 'Political Leaders'),
(110, 12, 'Economic Developments'),
(111, 13, 'English Grammar'),
(112, 13, 'Vocabulary Building'),
(113, 13, 'Synonyms & Antonyms'),
(114, 13, 'Idioms & Phrases'),
(115, 13, 'Spelling & Usage'),
(116, 13, 'Foreign Languages'),
(117, 13, 'Word Origins'),
(118, 13, 'Phrasal Verbs'),
(119, 13, 'Common Mistakes'),
(120, 13, 'Proverbs & Sayings'),
(121, 13, 'Language Trivia'),
(122, 14, 'Business Terms'),
(123, 14, 'Finance Basics'),
(124, 14, 'Marketing'),
(125, 14, 'Entrepreneurs'),
(126, 14, 'Stock Market'),
(127, 14, 'Banking'),
(128, 14, 'Startups'),
(129, 14, 'E-commerce'),
(130, 14, 'Accounting'),
(131, 14, 'Economics'),
(132, 14, 'Corporate History'),
(133, 15, 'Cartoons'),
(134, 15, 'Fairy Tales'),
(135, 15, 'Animals'),
(136, 15, 'Colors & Shapes'),
(137, 15, 'Fruits & Vegetables'),
(138, 15, 'Basic Math'),
(139, 15, 'Nursery Rhymes'),
(140, 15, 'Toys & Games'),
(141, 15, 'Alphabet & Spelling'),
(142, 15, 'Famous Characters'),
(143, 15, 'Fun Facts'),
(144, 7, 'The Universe');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `display_id` int(10) UNSIGNED NOT NULL,
  `username` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `two_factor_secret` text DEFAULT NULL,
  `two_factor_recovery_codes` text DEFAULT NULL,
  `admin` tinyint(1) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `display_id`, `username`, `email`, `email_verified_at`, `password`, `two_factor_secret`, `two_factor_recovery_codes`, `admin`, `remember_token`, `created_at`, `updated_at`) VALUES
(14, 716495, 'qzadmin', 'qzadmin@yopmail.com', NULL, '$2y$12$1kD6MfKjFw/Fa9Lv88mCq.gCmq8.4HuJ9AaRQ05YyJ0q4sIo0eFja', NULL, NULL, 1, NULL, '2025-11-20 11:32:44', '2025-11-20 11:32:44');

-- --------------------------------------------------------

--
-- Table structure for table `user_details`
--

CREATE TABLE `user_details` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `description` varchar(400) DEFAULT NULL,
  `gender` varchar(10) NOT NULL,
  `dob_year` varchar(5) NOT NULL,
  `city` varchar(50) NOT NULL,
  `country` varchar(50) NOT NULL,
  `preference` varchar(1000) NOT NULL,
  `points` double NOT NULL,
  `level` smallint(6) NOT NULL,
  `activity_points` smallint(6) NOT NULL,
  `grade` smallint(6) NOT NULL,
  `image` varchar(255) NOT NULL,
  `status` varchar(20) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_details`
--

INSERT INTO `user_details` (`id`, `user_id`, `description`, `gender`, `dob_year`, `city`, `country`, `preference`, `points`, `level`, `activity_points`, `grade`, `image`, `status`, `created_at`, `updated_at`) VALUES
(13, 14, '', 'male', '1995', 'Calicut', 'IN', '{\"categories\":[3,7,11,15],\"contribution_stats\":true,\"participation_stats\":true}', 0, 1, 436, 7, '/images/avatars/user.png', 'Active', '2025-11-20 11:33:04', '2025-11-27 01:30:32');

-- --------------------------------------------------------

--
-- Table structure for table `user_quiz_attempts`
--

CREATE TABLE `user_quiz_attempts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `quiz_id` bigint(20) UNSIGNED NOT NULL,
  `attempts` int(11) NOT NULL,
  `points_credited_attempts` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `answers`
--
ALTER TABLE `answers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `blogs`
--
ALTER TABLE `blogs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `blogs_display_id_unique` (`display_id`);

--
-- Indexes for table `blog_comments`
--
ALTER TABLE `blog_comments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `blog_comments_blog_id_foreign` (`blog_id`),
  ADD KEY `blog_comments_user_id_foreign` (`user_id`);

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
-- Indexes for table `comments`
--
ALTER TABLE `comments`
  ADD PRIMARY KEY (`id`);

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
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `questions`
--
ALTER TABLE `questions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `quizzes`
--
ALTER TABLE `quizzes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `quizzes_display_id_unique` (`display_id`);

--
-- Indexes for table `quiz_subcategory`
--
ALTER TABLE `quiz_subcategory`
  ADD PRIMARY KEY (`id`),
  ADD KEY `quiz_subcategory_quiz_id_foreign` (`quiz_id`),
  ADD KEY `quiz_subcategory_subcategory_id_foreign` (`subcategory_id`);

--
-- Indexes for table `ratings`
--
ALTER TABLE `ratings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ratings_quiz_id_foreign` (`quiz_id`),
  ADD KEY `ratings_user_id_foreign` (`user_id`);

--
-- Indexes for table `reactions`
--
ALTER TABLE `reactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `reactions_quiz_id_foreign` (`quiz_id`),
  ADD KEY `reactions_user_id_foreign` (`user_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `subcategories`
--
ALTER TABLE `subcategories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_username_unique` (`username`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD UNIQUE KEY `users_display_id_unique` (`display_id`);

--
-- Indexes for table `user_details`
--
ALTER TABLE `user_details`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user_quiz_attempts`
--
ALTER TABLE `user_quiz_attempts`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `answers`
--
ALTER TABLE `answers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=389;

--
-- AUTO_INCREMENT for table `blogs`
--
ALTER TABLE `blogs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `blog_comments`
--
ALTER TABLE `blog_comments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `comments`
--
ALTER TABLE `comments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `contacts`
--
ALTER TABLE `contacts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `questions`
--
ALTER TABLE `questions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2159;

--
-- AUTO_INCREMENT for table `quizzes`
--
ALTER TABLE `quizzes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=136;

--
-- AUTO_INCREMENT for table `quiz_subcategory`
--
ALTER TABLE `quiz_subcategory`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=129;

--
-- AUTO_INCREMENT for table `ratings`
--
ALTER TABLE `ratings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `reactions`
--
ALTER TABLE `reactions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT for table `subcategories`
--
ALTER TABLE `subcategories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=145;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `user_details`
--
ALTER TABLE `user_details`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `user_quiz_attempts`
--
ALTER TABLE `user_quiz_attempts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=61;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `blog_comments`
--
ALTER TABLE `blog_comments`
  ADD CONSTRAINT `blog_comments_blog_id_foreign` FOREIGN KEY (`blog_id`) REFERENCES `blogs` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `blog_comments_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `quiz_subcategory`
--
ALTER TABLE `quiz_subcategory`
  ADD CONSTRAINT `quiz_subcategory_quiz_id_foreign` FOREIGN KEY (`quiz_id`) REFERENCES `quizzes` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `quiz_subcategory_subcategory_id_foreign` FOREIGN KEY (`subcategory_id`) REFERENCES `subcategories` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `ratings`
--
ALTER TABLE `ratings`
  ADD CONSTRAINT `ratings_quiz_id_foreign` FOREIGN KEY (`quiz_id`) REFERENCES `quizzes` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `ratings_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `reactions`
--
ALTER TABLE `reactions`
  ADD CONSTRAINT `reactions_quiz_id_foreign` FOREIGN KEY (`quiz_id`) REFERENCES `quizzes` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `reactions_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
