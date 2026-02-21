-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Server version:               8.0.30 - MySQL Community Server - GPL
-- Server OS:                    Win64
-- HeidiSQL Version:             12.1.0.6537
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Dumping database structure for rbac_project
CREATE DATABASE IF NOT EXISTS `rbac_project` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `rbac_project`;

-- Dumping data for table rbac_project.cache: ~0 rows (approximately)
DELETE FROM `cache`;

-- Dumping data for table rbac_project.cache_locks: ~0 rows (approximately)
DELETE FROM `cache_locks`;

-- Dumping data for table rbac_project.failed_jobs: ~0 rows (approximately)
DELETE FROM `failed_jobs`;

-- Dumping data for table rbac_project.jobs: ~0 rows (approximately)
DELETE FROM `jobs`;

-- Dumping data for table rbac_project.job_batches: ~0 rows (approximately)
DELETE FROM `job_batches`;

-- Dumping data for table rbac_project.migrations: ~0 rows (approximately)
DELETE FROM `migrations`;
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
	(1, '0001_01_01_000000_create_users_table', 1),
	(2, '0001_01_01_000001_create_cache_table', 1),
	(3, '0001_01_01_000002_create_jobs_table', 1),
	(4, '2026_02_16_093525_create_permission_tables', 1),
	(5, '2026_02_21_020349_create_products_table', 2),
	(6, '2026_02_21_020350_create_orders_table', 2),
	(7, '2026_02_21_022442_create_personal_access_tokens_table', 3);

-- Dumping data for table rbac_project.model_has_permissions: ~0 rows (approximately)
DELETE FROM `model_has_permissions`;

-- Dumping data for table rbac_project.model_has_roles: ~3 rows (approximately)
DELETE FROM `model_has_roles`;
INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES
	(1, 'App\\Models\\User', 1),
	(3, 'App\\Models\\User', 3),
	(3, 'App\\Models\\User', 4);

-- Dumping data for table rbac_project.orders: ~0 rows (approximately)
DELETE FROM `orders`;

-- Dumping data for table rbac_project.password_reset_tokens: ~0 rows (approximately)
DELETE FROM `password_reset_tokens`;

-- Dumping data for table rbac_project.permissions: ~0 rows (approximately)
DELETE FROM `permissions`;

-- Dumping data for table rbac_project.products: ~0 rows (approximately)
DELETE FROM `products`;

-- Dumping data for table rbac_project.roles: ~2 rows (approximately)
DELETE FROM `roles`;
INSERT INTO `roles` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
	(1, 'admin', 'web', '2026-02-16 04:44:09', '2026-02-16 04:44:09'),
	(2, 'editor', 'web', '2026-02-16 04:44:09', '2026-02-16 04:44:09'),
	(3, 'user', 'web', '2026-02-16 04:44:10', '2026-02-16 04:44:10');

-- Dumping data for table rbac_project.role_has_permissions: ~0 rows (approximately)
DELETE FROM `role_has_permissions`;

-- Dumping data for table rbac_project.sessions: ~2 rows (approximately)
DELETE FROM `sessions`;
INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
	('bLb6wn7ixYEEJJcnJFvMetLFfb1h1pY2L8iNAOUn', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiS1F1WmU0bWhqWndlY3FHalBDdWp4TnlVMmtIV3NZcEcycm9XTzRoVCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzE6Imh0dHA6Ly9tdWx0aXJvbGUtYXBwLnRlc3QvbG9naW4iO3M6NToicm91dGUiO3M6NToibG9naW4iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1771336730),
	('byW8M8LcSixV2X1cpwc4QvyCpBePrMI07xJjvd8o', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/145.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoidnpUZ3JLV2ZzZktFc0xaMmRURzFCT1VnNkwxNmFOZ0ExdU9FdUowaCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MzQ6Imh0dHA6Ly9tdWx0aXJvbGUtYXBwLnRlc3QvcmVnaXN0ZXIiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fXM6NTA6ImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjtpOjM7fQ==', 1771339550);

-- Dumping data for table rbac_project.users: ~3 rows (approximately)
DELETE FROM `users`;
INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
	(1, 'Test User', 'test@example.com', '2026-02-16 04:44:09', '$2y$12$LitP/N.bOy7oyP90QSGDUOEe0cY6IykGHXzoUxNVd7lrymbKMwsqK', 'iz7XWsHrcEqnrMSDUtWHXRMvePZgXy1PyYobO9Rxps5gvDqxhWVSc8aT6Wgs', '2026-02-16 04:44:09', '2026-02-16 05:06:59'),
	(2, 'Muhammad Ismail Ali khan', 'test@examplae.com', NULL, '$2y$12$SqKp0QqE0Y8mGvL9BAhIC.frdTP.WGXSDGxWWoLdL.cEhz2fvkZuK', NULL, '2026-02-17 09:38:43', '2026-02-17 09:38:43'),
	(3, 'Muhammad Ismail Ali khan', 'tesat@example.com', NULL, '$2y$12$dljOhT6eh/N6OngjhnG/auCjfJLeZed6GxiNs711T0./AOxTWnxHS', NULL, '2026-02-17 09:39:33', '2026-02-17 09:39:33'),
	(4, 'Muhammad Ismail Ali khan', 'tesjjt@example.com', NULL, '$2y$12$7sb2NiTFtOadCao83rTlluxCwcybOhs4bfqbk78qDBJP8SENCMgYC', NULL, '2026-02-17 09:46:00', '2026-02-17 09:46:00');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
