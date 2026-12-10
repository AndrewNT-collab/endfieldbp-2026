/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19  Distrib 10.11.16-MariaDB, for debian-linux-gnu (x86_64)
--
-- Host: localhost    Database: endfieldbp
-- ------------------------------------------------------
-- Server version	10.11.16-MariaDB-ubu2204-log

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `activity_log`
--

DROP TABLE IF EXISTS `activity_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `activity_log` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `log_name` varchar(255) DEFAULT NULL,
  `description` text NOT NULL,
  `subject_type` varchar(255) DEFAULT NULL,
  `event` varchar(255) DEFAULT NULL,
  `subject_id` bigint(20) unsigned DEFAULT NULL,
  `causer_type` varchar(255) DEFAULT NULL,
  `causer_id` bigint(20) unsigned DEFAULT NULL,
  `properties` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`properties`)),
  `batch_uuid` uuid DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `subject` (`subject_type`,`subject_id`),
  KEY `causer` (`causer_type`,`causer_id`),
  KEY `activity_log_log_name_index` (`log_name`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `activity_log`
--

LOCK TABLES `activity_log` WRITE;
/*!40000 ALTER TABLE `activity_log` DISABLE KEYS */;
INSERT INTO `activity_log` VALUES
(1,'Resource','User Created','App\\Models\\User','Created',1,NULL,NULL,'{\"email\":\"admin@admin.com\",\"name\":\"Super Admin\",\"updated_at\":\"2026-12-10 17:55:40\",\"created_at\":\"2026-12-10 17:55:40\",\"id\":1}',NULL,'2026-12-10 17:55:40','2026-12-10 17:55:40'),
(2,'Resource','User Created','App\\Models\\User','Created',2,NULL,NULL,'{\"email\":\"user@admin.com\",\"name\":\"User Account\",\"updated_at\":\"2026-12-10 17:55:41\",\"created_at\":\"2026-12-10 17:55:41\",\"id\":2}',NULL,'2026-12-10 17:55:41','2026-12-10 17:55:41'),
(3,'Resource','Area Created','App\\Models\\Area','Created',1,NULL,NULL,'{\"slug\":\"valley-iv\",\"name\":\"Valley IV\",\"description\":null,\"updated_at\":\"2026-12-10 17:55:41\",\"created_at\":\"2026-12-10 17:55:41\",\"id\":1}',NULL,'2026-12-10 17:55:41','2026-12-10 17:55:41'),
(4,'Resource','Area Created','App\\Models\\Area','Created',2,NULL,NULL,'{\"slug\":\"sub-pac-valley-iv\",\"name\":\"Sub PAC - Valley IV\",\"description\":null,\"updated_at\":\"2026-12-10 17:55:41\",\"created_at\":\"2026-12-10 17:55:41\",\"id\":2}',NULL,'2026-12-10 17:55:41','2026-12-10 17:55:41'),
(5,'Resource','Area Created','App\\Models\\Area','Created',3,NULL,NULL,'{\"slug\":\"wuling\",\"name\":\"Wuling\",\"description\":null,\"updated_at\":\"2026-12-10 17:55:41\",\"created_at\":\"2026-12-10 17:55:41\",\"id\":3}',NULL,'2026-12-10 17:55:41','2026-12-10 17:55:41'),
(6,'Resource','Area Created','App\\Models\\Area','Created',4,NULL,NULL,'{\"slug\":\"sub-pac-wuling\",\"name\":\"Sub PAC - Wuling\",\"description\":null,\"updated_at\":\"2026-12-10 17:55:41\",\"created_at\":\"2026-12-10 17:55:41\",\"id\":4}',NULL,'2026-12-10 17:55:41','2026-12-10 17:55:41'),
(7,'Resource','Item Created','App\\Models\\Item','Created',1,NULL,NULL,'{\"name\":\"Iron Ore\",\"description\":\"Basic raw material.\",\"updated_at\":\"2026-12-10 17:55:41\",\"created_at\":\"2026-12-10 17:55:41\",\"id\":1}',NULL,'2026-12-10 17:55:41','2026-12-10 17:55:41'),
(8,'Resource','Item Created','App\\Models\\Item','Created',2,NULL,NULL,'{\"name\":\"Iron Ingot\",\"description\":\"Processed iron material.\",\"updated_at\":\"2026-12-10 17:55:41\",\"created_at\":\"2026-12-10 17:55:41\",\"id\":2}',NULL,'2026-12-10 17:55:41','2026-12-10 17:55:41'),
(9,'Resource','Machine Created','App\\Models\\Machine','Created',1,NULL,NULL,'{\"name\":\"Smelter\",\"description\":\"Processes ore into ingots.\",\"updated_at\":\"2026-12-10 17:55:41\",\"created_at\":\"2026-12-10 17:55:41\",\"id\":1}',NULL,'2026-12-10 17:55:41','2026-12-10 17:55:41'),
(10,'Resource','Blueprint Created','App\\Models\\Blueprint','Created',1,NULL,NULL,'{\"area_id\":null,\"name\":\"Iron Ingot Production\",\"image\":null,\"notes\":\"Turns Iron Ore into Iron Ingot.\",\"result_item_id\":2,\"machine_id\":1,\"craft_time\":5,\"updated_at\":\"2026-12-10 17:55:41\",\"created_at\":\"2026-12-10 17:55:41\",\"id\":1}',NULL,'2026-12-10 17:55:41','2026-12-10 17:55:41');
/*!40000 ALTER TABLE `activity_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `areas`
--

DROP TABLE IF EXISTS `areas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `areas` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `type` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `areas_slug_unique` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `areas`
--

LOCK TABLES `areas` WRITE;
/*!40000 ALTER TABLE `areas` DISABLE KEYS */;
INSERT INTO `areas` VALUES
(1,'Valley IV','valley-iv',NULL,NULL,'2026-12-10 17:55:41','2026-12-10 17:55:41'),
(2,'Sub PAC - Valley IV','sub-pac-valley-iv',NULL,NULL,'2026-12-10 17:55:41','2026-12-10 17:55:41'),
(3,'Wuling','wuling',NULL,NULL,'2026-12-10 17:55:41','2026-12-10 17:55:41'),
(4,'Sub PAC - Wuling','sub-pac-wuling',NULL,NULL,'2026-12-10 17:55:41','2026-12-10 17:55:41');
/*!40000 ALTER TABLE `areas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `blueprint_machine`
--

DROP TABLE IF EXISTS `blueprint_machine`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `blueprint_machine` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `blueprint_id` bigint(20) unsigned NOT NULL,
  `machine_id` bigint(20) unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `blueprint_machine_blueprint_id_foreign` (`blueprint_id`),
  KEY `blueprint_machine_machine_id_foreign` (`machine_id`),
  CONSTRAINT `blueprint_machine_blueprint_id_foreign` FOREIGN KEY (`blueprint_id`) REFERENCES `blueprints` (`id`) ON DELETE CASCADE,
  CONSTRAINT `blueprint_machine_machine_id_foreign` FOREIGN KEY (`machine_id`) REFERENCES `machines` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `blueprint_machine`
--

LOCK TABLES `blueprint_machine` WRITE;
/*!40000 ALTER TABLE `blueprint_machine` DISABLE KEYS */;
/*!40000 ALTER TABLE `blueprint_machine` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `blueprint_materials`
--

DROP TABLE IF EXISTS `blueprint_materials`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `blueprint_materials` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `blueprint_id` bigint(20) unsigned NOT NULL,
  `item_id` bigint(20) unsigned NOT NULL,
  `amount` int(11) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `blueprint_materials_blueprint_id_foreign` (`blueprint_id`),
  KEY `blueprint_materials_item_id_foreign` (`item_id`),
  CONSTRAINT `blueprint_materials_blueprint_id_foreign` FOREIGN KEY (`blueprint_id`) REFERENCES `blueprints` (`id`) ON DELETE CASCADE,
  CONSTRAINT `blueprint_materials_item_id_foreign` FOREIGN KEY (`item_id`) REFERENCES `items` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `blueprint_materials`
--

LOCK TABLES `blueprint_materials` WRITE;
/*!40000 ALTER TABLE `blueprint_materials` DISABLE KEYS */;
/*!40000 ALTER TABLE `blueprint_materials` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `blueprints`
--

DROP TABLE IF EXISTS `blueprints`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `blueprints` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `area_id` bigint(20) unsigned DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `result_item_id` bigint(20) unsigned DEFAULT NULL,
  `machine_id` bigint(20) unsigned DEFAULT NULL,
  `craft_time` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `blueprints_result_item_id_foreign` (`result_item_id`),
  KEY `blueprints_machine_id_foreign` (`machine_id`),
  KEY `blueprints_area_id_foreign` (`area_id`),
  CONSTRAINT `blueprints_area_id_foreign` FOREIGN KEY (`area_id`) REFERENCES `areas` (`id`) ON DELETE SET NULL,
  CONSTRAINT `blueprints_machine_id_foreign` FOREIGN KEY (`machine_id`) REFERENCES `machines` (`id`) ON DELETE CASCADE,
  CONSTRAINT `blueprints_result_item_id_foreign` FOREIGN KEY (`result_item_id`) REFERENCES `items` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `blueprints`
--

LOCK TABLES `blueprints` WRITE;
/*!40000 ALTER TABLE `blueprints` DISABLE KEYS */;
INSERT INTO `blueprints` VALUES
(1,NULL,'Iron Ingot Production',NULL,'Turns Iron Ore into Iron Ingot.',2,1,5,'2026-12-10 17:55:41','2026-12-10 17:55:41');
/*!40000 ALTER TABLE `blueprints` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache`
--

DROP TABLE IF EXISTS `cache`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache`
--

LOCK TABLES `cache` WRITE;
/*!40000 ALTER TABLE `cache` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache_locks`
--

DROP TABLE IF EXISTS `cache_locks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache_locks`
--

LOCK TABLES `cache_locks` WRITE;
/*!40000 ALTER TABLE `cache_locks` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache_locks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `failed_jobs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `failed_jobs`
--

LOCK TABLES `failed_jobs` WRITE;
/*!40000 ALTER TABLE `failed_jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `failed_jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `items`
--

DROP TABLE IF EXISTS `items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `items` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `category` enum('raw_material','processed_material','final_product') NOT NULL,
  `source` varchar(255) DEFAULT NULL,
  `location` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `external_id` varchar(255) DEFAULT NULL,
  `slug` varchar(255) DEFAULT NULL,
  `external_category` varchar(255) DEFAULT NULL,
  `rarity` int(10) unsigned DEFAULT NULL,
  `external_url` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `items_external_id_unique` (`external_id`),
  UNIQUE KEY `items_slug_unique` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `items`
--

LOCK TABLES `items` WRITE;
/*!40000 ALTER TABLE `items` DISABLE KEYS */;
INSERT INTO `items` VALUES
(1,'Iron Ore',NULL,'Basic raw material.','raw_material',NULL,NULL,'2026-12-10 17:55:41','2026-12-10 17:55:41',NULL,NULL,NULL,NULL,NULL),
(2,'Iron Ingot',NULL,'Processed iron material.','raw_material',NULL,NULL,'2026-12-10 17:55:41','2026-12-10 17:55:41',NULL,NULL,NULL,NULL,NULL);
/*!40000 ALTER TABLE `items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `job_batches`
--

DROP TABLE IF EXISTS `job_batches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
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
  `finished_at` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `job_batches`
--

LOCK TABLES `job_batches` WRITE;
/*!40000 ALTER TABLE `job_batches` DISABLE KEYS */;
/*!40000 ALTER TABLE `job_batches` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jobs`
--

DROP TABLE IF EXISTS `jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `jobs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) unsigned NOT NULL,
  `reserved_at` int(10) unsigned DEFAULT NULL,
  `available_at` int(10) unsigned NOT NULL,
  `created_at` int(10) unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jobs`
--

LOCK TABLES `jobs` WRITE;
/*!40000 ALTER TABLE `jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `machines`
--

DROP TABLE IF EXISTS `machines`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `machines` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `external_id` varchar(255) DEFAULT NULL,
  `slug` varchar(255) DEFAULT NULL,
  `tier` int(10) unsigned DEFAULT NULL,
  `power` int(11) DEFAULT NULL,
  `footprint` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`footprint`)),
  `ports` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`ports`)),
  `recipes_count` int(10) unsigned DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `machines_external_id_unique` (`external_id`),
  UNIQUE KEY `machines_slug_unique` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `machines`
--

LOCK TABLES `machines` WRITE;
/*!40000 ALTER TABLE `machines` DISABLE KEYS */;
INSERT INTO `machines` VALUES
(1,'Smelter','Processes ore into ingots.','2026-12-10 17:55:41','2026-12-10 17:55:41',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL);
/*!40000 ALTER TABLE `machines` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `migrations` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES
(1,'0001_01_01_000000_create_users_table',1),
(2,'0001_01_01_000001_create_cache_table',1),
(3,'0001_01_01_000002_create_jobs_table',1),
(4,'2025_04_12_082932_create_permission_tables',1),
(5,'2025_04_12_083218_create_activity_log_table',1),
(6,'2025_04_12_083219_add_event_column_to_activity_log_table',1),
(7,'2025_04_12_083220_add_batch_uuid_column_to_activity_log_table',1),
(8,'2025_04_12_083341_add_themes_settings_to_users_table',1),
(9,'2026_05_14_154402_create_items_table',1),
(10,'2026_05_14_161858_create_machines_table',1),
(11,'2026_05_14_163237_create_blueprints_table',1),
(12,'2026_05_14_163825_create_blueprint_materials_table',1),
(13,'2026_05_26_132054_create_areas_table',1),
(14,'2026_05_26_132727_add_area_id_to_blueprints_table',1),
(15,'2026_05_26_141330_add_name_to_blueprints_table',1),
(16,'2026_05_26_144219_make_result_item_and_machine_nullable_in_blueprints_table',1),
(17,'2026_06_03_181510_add_image_to_items_table',1),
(18,'2026_06_22_080141_create_profiles_table',1),
(19,'2026_06_25_183551_create_blueprint_machine_table',1),
(20,'2026_07_07_171737_add_discord_fields_to_users_table',1),
(21,'2026_12_08_201227_create_personal_access_tokens_table',1),
(22,'2026_12_08_210000_add_arenyze_fields_to_machines_table',1),
(23,'2026_12_08_211310_add_arenyze_fields_to_items_table',1),
(24,'2026_12_08_212342_fix_missing_arenyze_fields_on_items_table',1);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `model_has_permissions`
--

DROP TABLE IF EXISTS `model_has_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `model_has_permissions` (
  `permission_id` bigint(20) unsigned NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) unsigned NOT NULL,
  PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`),
  CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `model_has_permissions`
--

LOCK TABLES `model_has_permissions` WRITE;
/*!40000 ALTER TABLE `model_has_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `model_has_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `model_has_roles`
--

DROP TABLE IF EXISTS `model_has_roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `model_has_roles` (
  `role_id` bigint(20) unsigned NOT NULL,
  `model_type` varchar(255) NOT NULL,
  `model_id` bigint(20) unsigned NOT NULL,
  PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`),
  CONSTRAINT `model_has_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `model_has_roles`
--

LOCK TABLES `model_has_roles` WRITE;
/*!40000 ALTER TABLE `model_has_roles` DISABLE KEYS */;
INSERT INTO `model_has_roles` VALUES
(1,'App\\Models\\User',1),
(2,'App\\Models\\User',2);
/*!40000 ALTER TABLE `model_has_roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_reset_tokens`
--

LOCK TABLES `password_reset_tokens` WRITE;
/*!40000 ALTER TABLE `password_reset_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `password_reset_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `permissions`
--

DROP TABLE IF EXISTS `permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `permissions` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`)
) ENGINE=InnoDB AUTO_INCREMENT=38 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `permissions`
--

LOCK TABLES `permissions` WRITE;
/*!40000 ALTER TABLE `permissions` DISABLE KEYS */;
INSERT INTO `permissions` VALUES
(1,'view_activity','web','2026-12-10 17:55:39','2026-12-10 17:55:39'),
(2,'view_any_activity','web','2026-12-10 17:55:39','2026-12-10 17:55:39'),
(3,'create_activity','web','2026-12-10 17:55:39','2026-12-10 17:55:39'),
(4,'update_activity','web','2026-12-10 17:55:39','2026-12-10 17:55:39'),
(5,'delete_activity','web','2026-12-10 17:55:39','2026-12-10 17:55:39'),
(6,'delete_any_activity','web','2026-12-10 17:55:40','2026-12-10 17:55:40'),
(7,'view_area','web','2026-12-10 17:55:40','2026-12-10 17:55:40'),
(8,'view_any_area','web','2026-12-10 17:55:40','2026-12-10 17:55:40'),
(9,'create_area','web','2026-12-10 17:55:40','2026-12-10 17:55:40'),
(10,'update_area','web','2026-12-10 17:55:40','2026-12-10 17:55:40'),
(11,'delete_area','web','2026-12-10 17:55:40','2026-12-10 17:55:40'),
(12,'delete_any_area','web','2026-12-10 17:55:40','2026-12-10 17:55:40'),
(13,'view_blueprint','web','2026-12-10 17:55:40','2026-12-10 17:55:40'),
(14,'view_any_blueprint','web','2026-12-10 17:55:40','2026-12-10 17:55:40'),
(15,'create_blueprint','web','2026-12-10 17:55:40','2026-12-10 17:55:40'),
(16,'update_blueprint','web','2026-12-10 17:55:40','2026-12-10 17:55:40'),
(17,'delete_blueprint','web','2026-12-10 17:55:40','2026-12-10 17:55:40'),
(18,'delete_any_blueprint','web','2026-12-10 17:55:40','2026-12-10 17:55:40'),
(19,'view_item','web','2026-12-10 17:55:40','2026-12-10 17:55:40'),
(20,'view_any_item','web','2026-12-10 17:55:40','2026-12-10 17:55:40'),
(21,'create_item','web','2026-12-10 17:55:40','2026-12-10 17:55:40'),
(22,'update_item','web','2026-12-10 17:55:40','2026-12-10 17:55:40'),
(23,'delete_item','web','2026-12-10 17:55:40','2026-12-10 17:55:40'),
(24,'delete_any_item','web','2026-12-10 17:55:40','2026-12-10 17:55:40'),
(25,'view_machine','web','2026-12-10 17:55:40','2026-12-10 17:55:40'),
(26,'view_any_machine','web','2026-12-10 17:55:40','2026-12-10 17:55:40'),
(27,'create_machine','web','2026-12-10 17:55:40','2026-12-10 17:55:40'),
(28,'update_machine','web','2026-12-10 17:55:40','2026-12-10 17:55:40'),
(29,'delete_machine','web','2026-12-10 17:55:40','2026-12-10 17:55:40'),
(30,'delete_any_machine','web','2026-12-10 17:55:40','2026-12-10 17:55:40'),
(31,'view_user','web','2026-12-10 17:55:40','2026-12-10 17:55:40'),
(32,'view_any_user','web','2026-12-10 17:55:40','2026-12-10 17:55:40'),
(33,'create_user','web','2026-12-10 17:55:40','2026-12-10 17:55:40'),
(34,'update_user','web','2026-12-10 17:55:40','2026-12-10 17:55:40'),
(35,'delete_user','web','2026-12-10 17:55:40','2026-12-10 17:55:40'),
(36,'delete_any_user','web','2026-12-10 17:55:40','2026-12-10 17:55:40'),
(37,'widget_LatestAccessLogs','web','2026-12-10 17:55:40','2026-12-10 17:55:40');
/*!40000 ALTER TABLE `permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `personal_access_tokens`
--

DROP TABLE IF EXISTS `personal_access_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) unsigned NOT NULL,
  `name` text NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  KEY `personal_access_tokens_expires_at_index` (`expires_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `personal_access_tokens`
--

LOCK TABLES `personal_access_tokens` WRITE;
/*!40000 ALTER TABLE `personal_access_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `personal_access_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `profiles`
--

DROP TABLE IF EXISTS `profiles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `profiles` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL DEFAULT 'Endministrator',
  `uid` varchar(255) NOT NULL DEFAULT '100-000-000',
  `server` varchar(255) NOT NULL DEFAULT 'Asia Server',
  `avatar` varchar(255) DEFAULT NULL,
  `tag1` varchar(255) DEFAULT NULL,
  `tag2` varchar(255) DEFAULT NULL,
  `tag3` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `profiles`
--

LOCK TABLES `profiles` WRITE;
/*!40000 ALTER TABLE `profiles` DISABLE KEYS */;
/*!40000 ALTER TABLE `profiles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `role_has_permissions`
--

DROP TABLE IF EXISTS `role_has_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `role_has_permissions` (
  `permission_id` bigint(20) unsigned NOT NULL,
  `role_id` bigint(20) unsigned NOT NULL,
  PRIMARY KEY (`permission_id`,`role_id`),
  KEY `role_has_permissions_role_id_foreign` (`role_id`),
  CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `role_has_permissions`
--

LOCK TABLES `role_has_permissions` WRITE;
/*!40000 ALTER TABLE `role_has_permissions` DISABLE KEYS */;
INSERT INTO `role_has_permissions` VALUES
(1,1),
(2,1),
(3,1),
(4,1),
(5,1),
(6,1),
(7,1),
(8,1),
(9,1),
(10,1),
(11,1),
(12,1),
(13,1),
(14,1),
(15,1),
(16,1),
(17,1),
(18,1),
(19,1),
(20,1),
(21,1),
(22,1),
(23,1),
(24,1),
(25,1),
(26,1),
(27,1),
(28,1),
(29,1),
(30,1),
(31,1),
(32,1),
(33,1),
(34,1),
(35,1),
(36,1),
(37,1);
/*!40000 ALTER TABLE `role_has_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `roles` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `guard_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `roles_name_guard_name_unique` (`name`,`guard_name`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `roles`
--

LOCK TABLES `roles` WRITE;
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
INSERT INTO `roles` VALUES
(1,'super_admin','web','2026-12-10 17:55:40','2026-12-10 17:55:40'),
(2,'user','web','2026-12-10 17:55:40','2026-12-10 17:55:40');
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) unsigned DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sessions`
--

LOCK TABLES `sessions` WRITE;
/*!40000 ALTER TABLE `sessions` DISABLE KEYS */;
INSERT INTO `sessions` VALUES
('v8zJ1SqBDC6sq7qmgWECXO9GCCe0XSrSKbAtAOMA',NULL,'172.18.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','ZXlKcGRpSTZJa0psTDFjd2REbHNSbXhrWVV4dFFVSkdjUzlZUVZFOVBTSXNJblpoYkhWbElqb2liMVl6VHpCbFdWSmpUVFJFSzJ4UlVFZE9TSGtyYjFkc1pYTllSRU5sS3pJM2RtNVdkRFJzVUhrM1ptc3lORUZLYzIxcVUyeElOVFpCWmpKSVduZ3lXV2R4VmpodVFXdEVXa2szZGs1RU4xVXhiQzlhTUhoU04yOWFaMjF3V2pCUlJpODFWa3h1VUdaR1oyRnZkVFIzTmxjd1dWcGFVMjFQT0d0bGVsSkJWbm8yY2xGeFVFVjNhVlY0V1ZOcmJrUllhbkZ6YWxkUWVESmtZMDVGYVZKQ2RsUTJiR3g1UzFsRlJXdEpjRmRWVG1FdlZHRnRUVFJQTkZsQ1ppczNiMmQ0VFZOVmFYbG5WSEZCTHpsTGFFOVJabk5WYkVOa1FrWlRVbkJLZUhsaVprTkxWR0ZTTDBaaVluRTJObXNyTDI1VGFVWnNObGxxVGxkUGJGZDFVbkJXUVNJc0ltMWhZeUk2SW1abFpUYzVOV00xWkRkaVpUVXhNR001WkRrM05XTmhNemd4WlRJMVpURTBOR1EzTjJaaFlXRTVOalEyT1RsbE5UUTBPRGN3WmpVNFpETTBNbU01Tm1VaUxDSjBZV2NpT2lJaWZRPT0=',1796900372);
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `discord_id` varchar(255) DEFAULT NULL,
  `avatar_url` varchar(255) DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `theme` varchar(255) DEFAULT 'sunset',
  `theme_color` varchar(255) DEFAULT NULL,
  `discord_username` varchar(255) DEFAULT NULL,
  `discord_avatar` varchar(255) DEFAULT NULL,
  `display_name` varchar(255) DEFAULT NULL,
  `uid` varchar(255) DEFAULT NULL,
  `server` varchar(255) DEFAULT NULL,
  `tag1` varchar(255) DEFAULT NULL,
  `tag2` varchar(255) DEFAULT NULL,
  `tag3` varchar(255) DEFAULT NULL,
  `bio` text DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`),
  UNIQUE KEY `users_discord_id_unique` (`discord_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES
(1,NULL,NULL,'Super Admin','admin@admin.com',NULL,'$2y$12$/85TrfzwwyIiVIBv78iDUOaX5hfE9BZOzGq46eBrb29UAYiTz3eZq',NULL,'2026-12-10 17:55:40','2026-12-10 17:55:40','sunset',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
(2,NULL,NULL,'User Account','user@admin.com',NULL,'$2y$12$8yCPTbsaqx9Dzi9KWoUijuV999925OOcoNbsqKyhbg8j78gIvj7be',NULL,'2026-12-10 17:55:41','2026-12-10 17:55:41','sunset',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL);
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-10 11:04:39
