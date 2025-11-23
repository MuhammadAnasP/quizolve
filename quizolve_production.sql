-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3307
-- Generation Time: Nov 23, 2025 at 01:55 PM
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
(387, 0, 64, 'level_one', '{\"user_score\":0,\"total_score\":27,\"user_time\":180,\"user_time_ms\":180000,\"total_time\":\"180\",\"result\":{\"869\":\"false\",\"870\":\"false\",\"871\":\"false\",\"872\":\"false\",\"873\":\"false\",\"874\":\"false\",\"875\":\"false\",\"876\":\"false\",\"877\":\"false\",\"878\":\"false\",\"879\":\"false\",\"880\":\"false\",\"881\":\"false\",\"882\":\"false\",\"883\":\"false\",\"884\":\"false\",\"885\":\"false\",\"886\":\"false\",\"887\":\"false\",\"888\":\"false\",\"889\":\"false\",\"890\":\"false\",\"891\":\"false\",\"892\":\"false\",\"893\":\"false\",\"894\":\"false\",\"895\":\"false\"},\"display_order\":[869,870,871,872,873,874,875,876,877,878,879,880,881,882,883,884,885,886,887,888,889,890,891,892,893,894,895],\"time_increased\":false}', 0.00, '2025-11-23 05:58:17', '2025-11-23 05:58:17');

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
('313756e5199032b4f1850a42ce33d1b2', 'i:2;', 1763894198),
('313756e5199032b4f1850a42ce33d1b2:timer', 'i:1763894198;', 1763894198);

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
(1510, 77, 'Renegade', '[{\"label\":\"Honda\",\"value\":\"6922ec3d470b8\",\"is_correct\":false},{\"label\":\"Holden\",\"value\":\"6922ec3d470c1\",\"is_correct\":false},{\"label\":\"Jeep\",\"value\":\"6922ec3d470c4\",\"is_correct\":true},{\"label\":\"Renault\",\"value\":\"6922ec3d470c5\",\"is_correct\":false}]', 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '2025-11-23 05:43:01', '2025-11-23 05:43:01');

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
(69, 732565, 14, 15, 'A to Z speed test', 'Type the english alphabet from A to Z in order within 15 seconds', 'guess_and_type', 4, -1, '15', 0, 0, 0, 0, 1, 0, 0, 6, 7, 9, 10, 100, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":false,\"answer_hint_title\":null,\"answer_title\":\"Letter\",\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'alphabet | alphabets | letter | letters | typing', '2025-11-22 11:01:17', '2025-11-22 11:05:26'),
(70, 240095, 14, 15, 'Z to A speed test', 'Type the english alphabet from Z to A in order within 15 seconds', 'guess_and_type', 4, -1, '15', 0, 0, 0, 0, 1, 0, 0, 6, 7, 9, 10, 100, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":false,\"answer_hint_title\":null,\"answer_title\":\"Letter\",\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'alphabet | alphabets | letter | letters | typing', '2025-11-22 11:06:39', '2025-11-22 11:09:06'),
(71, 793750, 14, 9, 'UEFA champions league winners', 'Put your football history knowledge to the test with past UEFA champions league winners', 'guess_and_type', 4, -1, '480', 0, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":true,\"answer_hint_title\":\"Season\",\"answer_title\":\"Team\",\"is_answer_extra_hint_visible\":true,\"answer_extra_hint_title\":\"Country\"}', 'football | final | finals | finalist | finalists | champion | champions | winner | winners | soccer | uefa | europe | europian', '2025-11-22 11:12:58', '2025-11-22 11:39:04'),
(72, 220030, 14, 9, 'UEFA champions league runner-ups', 'Put your football history knowledge to the test with past UEFA champions league runner-ups', 'guess_and_type', 4, -1, '480', 0, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":true,\"answer_hint_title\":\"Season\",\"answer_title\":\"Team\",\"is_answer_extra_hint_visible\":true,\"answer_extra_hint_title\":\"Country\"}', 'football | final | finals | finalist | finalists | runner up | runner-up | runner ups | runner-ups | soccer | uefa | europe | europian', '2025-11-22 11:52:43', '2025-11-22 12:18:05'),
(73, 638673, 14, 9, 'UEFA champions league final host countries', 'Put your football history knowledge to the test with past UEFA champions league final host countries', 'guess_and_type', 4, -1, '480', 0, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":true,\"answer_hint_title\":\"Season\",\"answer_title\":\"Country\",\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'football | final | finals | soccer | uefa | host | hosts | country | countries | nation | nations | location | locations', '2025-11-23 00:01:01', '2025-11-23 00:41:18'),
(74, 213027, 14, 9, 'UEFA champions league final host cities', 'Put your football history knowledge to the test with past UEFA champions league final host cities', 'guess_and_type', 4, -1, '480', 0, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":true,\"answer_hint_title\":\"Season\",\"answer_title\":\"City\",\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'football | final | finals | soccer | uefa | host | hosts | city | cities | location | locations', '2025-11-23 00:42:01', '2025-11-23 00:55:25'),
(75, 430989, 14, 15, 'Car brands by model - Part 1', 'From classics to modern icons—see how well you can pair each car model with its proper brand', 'multiple_options', 4, -1, '45', 0, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":false,\"answer_hint_title\":null,\"answer_title\":null,\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'car | cars | model | models | brand | brands | manufacturer | manufacturers', '2025-11-23 01:08:53', '2025-11-23 05:12:05'),
(76, 815521, 14, 15, 'Car brands by model - Part 2', 'From classics to modern icons—see how well you can pair each car model with its proper brand', 'multiple_options', 4, -1, '45', 0, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":false,\"answer_hint_title\":null,\"answer_title\":null,\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'car | cars | model | models | brand | brands | manufacturer | manufacturers', '2025-11-23 02:43:03', '2025-11-23 05:25:13'),
(77, 723416, 14, 15, 'Car brands by model - Part 3', 'From classics to modern icons—see how well you can pair each car model with its proper brand', 'multiple_options', 4, -1, '45', 0, 0, 1, 1, 1, 1, 1, 6, 7, 9, 10, 50, 0, 0, 0, 0, 0, 'published', '{\"locked_message\":\"This quiz is currently not available for participation.\",\"is_answer_hint_visible\":false,\"answer_hint_title\":null,\"answer_title\":null,\"is_answer_extra_hint_visible\":false,\"answer_extra_hint_title\":null}', 'car | cars | model | models | brand | brands | manufacturer | manufacturers', '2025-11-23 05:26:06', '2025-11-23 05:43:00');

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
(49, 74, 1);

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
('FwVriHBhgbggJqeSfQWiXNWGomykS0oWmWs8f5nQ', 14, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoiQjI1amFOemlNRXBmZ2RNd08zSFo4Y0dxa2txNDVlbVcxYVFyblFYUSI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzM6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMS9xdWl6L2NyZWF0ZSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fXM6NTA6ImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtpOjE0O3M6MTc6InBhc3N3b3JkX2hhc2hfd2ViIjtzOjYwOiIkMnkkMTIkMWtENk1mS2pGdy9GYTlMdjg4bUNxLmdDbXE4LjRIdUo5QWFSUTA1WXlKMHE0c0lvMGVGamEiO30=', 1763902494),
('WvRbUPcgOwa6I61J6m8ycMM8F31FJtrmHtnMQ1aO', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWmxZYkhCbmplN3J5Y1lsUVNKRXVlTTJvZGJYSTRxS0wyOUJydEEzQiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6NDU6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMS9zZWFyY2g/a2V5d29yZD1hJnBhZ2U9MSI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1763902477);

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
(89, 11, 'Math Puzzles'),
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
(13, 14, '', 'male', '1995', 'Calicut', 'IN', '{\"categories\":[3,7,11,15],\"contribution_stats\":true,\"participation_stats\":true}', 0, 1, 176, 4, '/images/avatars/user.png', 'Active', '2025-11-20 11:33:04', '2025-11-23 05:26:06');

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=388;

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1511;

--
-- AUTO_INCREMENT for table `quizzes`
--
ALTER TABLE `quizzes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=78;

--
-- AUTO_INCREMENT for table `quiz_subcategory`
--
ALTER TABLE `quiz_subcategory`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=50;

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
