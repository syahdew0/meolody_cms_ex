-- MySQL dump 10.13  Distrib 9.4.0, for macos14.7 (x86_64)
--
-- Host: localhost    Database: psg_1
-- ------------------------------------------------------
-- Server version	9.4.0

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `about_preview`
--

DROP TABLE IF EXISTS `about_preview`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `about_preview` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `link` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `about_preview`
--

LOCK TABLES `about_preview` WRITE;
/*!40000 ALTER TABLE `about_preview` DISABLE KEYS */;
/*!40000 ALTER TABLE `about_preview` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `website_id` int DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `slug` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (1,'careers','careers','',NULL,'2025-08-18 09:24:06','2025-08-18 09:24:06'),(2,'post','post','',NULL,'2025-08-18 09:25:30','2025-08-18 09:25:30'),(3,'karir','karir','',NULL,'2025-08-18 09:25:51','2025-08-18 09:25:51');
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contact_infos`
--

DROP TABLE IF EXISTS `contact_infos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `contact_infos` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `items` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin,
  `address` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `createdAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `description` text COLLATE utf8mb4_unicode_ci,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `contact_infos_chk_1` CHECK (json_valid(`items`))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contact_infos`
--

LOCK TABLES `contact_infos` WRITE;
/*!40000 ALTER TABLE `contact_infos` DISABLE KEYS */;
/*!40000 ALTER TABLE `contact_infos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contact_messages`
--

DROP TABLE IF EXISTS `contact_messages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `contact_messages` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `subject` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `message` text COLLATE utf8mb4_unicode_ci,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contact_messages`
--

LOCK TABLES `contact_messages` WRITE;
/*!40000 ALTER TABLE `contact_messages` DISABLE KEYS */;
/*!40000 ALTER TABLE `contact_messages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ContactHeroes`
--

DROP TABLE IF EXISTS `ContactHeroes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ContactHeroes` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `subtitle` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `cta1Text` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cta1Link` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cta2Text` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cta2Path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `createdAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ContactHeroes`
--

LOCK TABLES `ContactHeroes` WRITE;
/*!40000 ALTER TABLE `ContactHeroes` DISABLE KEYS */;
/*!40000 ALTER TABLE `ContactHeroes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ContactHeros`
--

DROP TABLE IF EXISTS `ContactHeros`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ContactHeros` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `subtitle` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `cta1Text` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cta1Link` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cta2Text` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cta2Path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ContactHeros`
--

LOCK TABLES `ContactHeros` WRITE;
/*!40000 ALTER TABLE `ContactHeros` DISABLE KEYS */;
/*!40000 ALTER TABLE `ContactHeros` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `CtaSections`
--

DROP TABLE IF EXISTS `CtaSections`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `CtaSections` (
  `id` int NOT NULL AUTO_INCREMENT,
  `badgeText` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mainTitle1` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mainTitle2` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `subtitle` text COLLATE utf8mb4_unicode_ci,
  `whatsappNumber` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `portfolioButtonText` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `portfolioLink` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `whatsappButtonText` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cta1Label` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cta1Link` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cta2Label` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cta2Path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `CtaSections`
--

LOCK TABLES `CtaSections` WRITE;
/*!40000 ALTER TABLE `CtaSections` DISABLE KEYS */;
/*!40000 ALTER TABLE `CtaSections` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `custom_pages`
--

DROP TABLE IF EXISTS `custom_pages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `custom_pages` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `tag` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `page` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `theme_id` int DEFAULT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT NULL,
  `created_by` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `updated_by` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `parent_id` int DEFAULT NULL,
  `items` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `theme_id` (`theme_id`),
  CONSTRAINT `custom_pages_ibfk_1` FOREIGN KEY (`theme_id`) REFERENCES `themes` (`id`) ON UPDATE CASCADE,
  CONSTRAINT `custom_pages_chk_1` CHECK (json_valid(`items`))
) ENGINE=InnoDB AUTO_INCREMENT=92 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `custom_pages`
--

LOCK TABLES `custom_pages` WRITE;
/*!40000 ALTER TABLE `custom_pages` DISABLE KEYS */;
INSERT INTO `custom_pages` VALUES (1,'test static title','','home-static',NULL,NULL,NULL,1,'admin',NULL,NULL,'\"{\\\"title\\\":\\\"test static title\\\",\\\"content\\\":\\\"test static content\\\"}\"','2025-07-09 10:09:23','2025-07-09 10:09:23'),(6,'Bersama Membangun Masa Depan Lewat Inovasi Teknologi & Solusi Nyata.','','home-slider_home','home',1,'https://api.psggroup.id/uploads/1752111228427-Group 1.png',1,'admin',NULL,NULL,'\"{\\\"title\\\":\\\"Bersama Membangun Masa Depan Lewat Inovasi Teknologi & Solusi Nyata.\\\",\\\"content\\\":\\\"<p>Temukan ragam produk dan layanan dari anak perusahaan kami, dirancang untuk menjawab kebutuhan masa kini dan masa depan</p>\\\",\\\"image\\\":\\\"https://api.psggroup.id/uploads/1752111228427-Group 1.png\\\",\\\"icon\\\":\\\"\\\",\\\"link\\\":\\\"\\\"}\"','2025-07-11 08:47:18','2025-07-11 10:32:36'),(8,'Tentang PSG','','home-badge_about','home',1,NULL,1,'admin',NULL,NULL,'\"{\\\"title\\\":\\\"Tentang PSG\\\",\\\"content\\\":\\\"\\\",\\\"image\\\":\\\"\\\",\\\"icon\\\":\\\"\\\",\\\"link\\\":\\\"\\\"}\"','2025-07-11 08:49:04','2025-07-14 03:11:53'),(10,'Visi Kami','','home-about_visi','home',1,NULL,1,'admin',NULL,NULL,'\"{\\\"title\\\":\\\"Visi Kami\\\",\\\"content\\\":\\\"<p><em>“Memberikan pelayanan jasa terbaik yang terintegrasi antar departemen melalui pengembangan sumber daya manusia, manajemen teknologi, dan tata kelola perusahaan yang baik, serta menjadi perusahaan multicompany terbesar di Indonesia”</em></p>\\\",\\\"image\\\":\\\"\\\",\\\"icon\\\":\\\"\\\",\\\"link\\\":\\\"\\\"}\"','2025-07-11 08:50:12','2025-07-14 03:12:06'),(11,'Mengenal PSG Group Lebih Dekat ','','home-About_PSG','home',1,'https://api.psggroup.id/uploads/1752309076516-Group 2.png',1,'admin',NULL,NULL,'\"{\\\"title\\\":\\\"Mengenal PSG Group Lebih Dekat\\\\t \\\",\\\"content\\\":\\\"Pasifik Sukses Gemilang Group (PSG Group) merupakan Holding Company yang telah berdiri sejak tahun 2007. Bergerak di bidang penyedia jasa dan pengembangan solusi digital, PSG Group berkomitmen untuk membantu perusahaan-perusahaan di Indonesia meningkatkan kualitas dan efisiensi bisnis mereka.\\\",\\\"image\\\":\\\"https://api.psggroup.id/uploads/1752309076516-Group 2.png\\\"}\"','2025-07-11 08:51:28','2025-07-12 08:31:19'),(12,'Tiga Pilar PSG Group','','home-pilar_badge','home',1,NULL,1,'admin',NULL,NULL,'\"{\\\"title\\\":\\\"Tiga Pilar PSG Group\\\"}\"','2025-07-11 09:03:46','2025-07-14 03:18:06'),(13,'Fondasi Kuat untuk Masa Depan Bisnis','','home-pilar','home',1,NULL,1,'admin',NULL,NULL,'\"{\\\"title\\\":\\\"Fondasi Kuat untuk Masa Depan Bisnis\\\",\\\"content\\\":\\\"Sinergi teknologi, layanan, dan kreativitas dalam satu ekosistem terpadu\\\"}\"','2025-07-11 09:04:33','2025-07-11 09:04:33'),(14,'Inovasi Teknologi','','home-pilar_items','home',1,NULL,1,'admin',NULL,NULL,'\"{\\\"content\\\":\\\"Solusi digital modern untuk efisiensi dan otomatisasi bisnis\\\",\\\"title\\\":\\\"Inovasi Teknologi\\\"}\"','2025-07-11 09:04:50','2025-07-11 09:04:50'),(15,'Transformasi Layanan','','home-pilar_items','home',1,NULL,1,'admin',NULL,NULL,'\"{\\\"content\\\":\\\"Layanan terintegrasi untuk pengalaman pelanggan yang optimal\\\",\\\"title\\\":\\\"Transformasi Layanan\\\"}\"','2025-07-11 09:05:11','2025-07-11 09:05:11'),(16,'Kreativitas & Kolaborasi','','home-pilar_items','home',1,NULL,1,'admin',NULL,NULL,'\"{\\\"content\\\":\\\"Kolaborasi lintas tim untuk menciptakan ide dan produk inovatif\\\",\\\"title\\\":\\\"Kreativitas & Kolaborasi\\\"}\"','2025-07-11 09:05:34','2025-07-11 09:05:34'),(20,'Anak Perusahaan Kami','','home-anak_perusahaan_badge','home',1,NULL,1,'admin',NULL,NULL,'\"{\\\"title\\\":\\\"Anak Perusahaan Kami\\\"}\"','2025-07-11 09:13:53','2025-07-11 09:13:53'),(21,'Satu Visi, Beragam Inovasi','','home-anak_perusahaan_title','home',1,NULL,1,'admin',NULL,NULL,'\"{\\\"content\\\":\\\"Masing - masing anak perusahaan berfokus pada solusi berbeda, namun terhubung dalam satu tujuan: menciptakan layanan terbaik dan inovasi tanpa batas\\\",\\\"title\\\":\\\"Satu Visi, Beragam Inovasi\\\"}\"','2025-07-11 09:15:20','2025-07-11 09:15:20'),(22,'PT Pasifik Hoki Indonesia','','home-anak_perusahaan','home',1,'http://api.psggroup.id/uploads/1754880048752-Phisoft.png',1,'admin',NULL,NULL,'\"{\\\"title\\\":\\\"PT Pasifik Hoki Indonesia\\\",\\\"content\\\":\\\"Spesialis software bisnis & HR\\\",\\\"image\\\":\\\"http://api.psggroup.id/uploads/1754880048752-Phisoft.png\\\"}\"','2025-07-11 09:18:07','2025-08-11 02:41:57'),(23,'Ontime Payroll','','home-anak_perusahaan_product','home',1,'https://api.psggroup.id/uploads/1752224944202-logo.png',1,'admin',NULL,NULL,'\"{\\\"title\\\":\\\"Ontime Payroll\\\",\\\"image\\\":\\\"https://api.psggroup.id/uploads/1752224944202-logo.png\\\"}\"','2025-07-11 09:18:34','2025-07-11 09:18:34'),(24,'Ontime Payrollll','','home-anak_perusahaan_product_1','home',1,'http://api.psggroup.id/uploads/1754880063956-OTP.png',1,'admin',NULL,NULL,'\"{\\\"title\\\":\\\"Ontime Payrollll\\\",\\\"image\\\":\\\"http://api.psggroup.id/uploads/1754880063956-OTP.png\\\",\\\"link\\\":\\\"https://www.programgaji.com/\\\"}\"','2025-07-11 09:19:49','2025-08-11 02:42:46'),(27,'1','','home-gallery_grid','home',1,'https://api.psggroup.id/uploads/1752306421817-Rectangle 28.png',1,'admin',NULL,NULL,'\"{\\\"image\\\":\\\"https://api.psggroup.id/uploads/1752306421817-Rectangle 28.png\\\",\\\"title\\\":\\\"1\\\"}\"','2025-07-11 09:24:42','2025-08-11 02:58:10'),(28,'Untitled','','home-gallery_grid','home',1,'https://api.psggroup.id/uploads/1752306416543-Rectangle 27.png',1,'admin',NULL,NULL,'\"{\\\"image\\\":\\\"https://api.psggroup.id/uploads/1752306416543-Rectangle 27.png\\\"}\"','2025-07-11 09:24:59','2025-07-12 07:47:30'),(29,'Untitled','','home-gallery_grid','home',1,'https://api.psggroup.id/uploads/1752306409852-Rectangle 26.png',1,'admin',NULL,NULL,'\"{\\\"image\\\":\\\"https://api.psggroup.id/uploads/1752306409852-Rectangle 26.png\\\"}\"','2025-07-11 09:25:19','2025-07-12 07:47:38'),(30,'Hubungi Kami','','home-contact_info_badge','home',1,'https://api.psggroup.id/uploads/1752226516608-Group 4.png',1,'admin',NULL,NULL,'\"{\\\"title\\\":\\\"Hubungi Kami\\\",\\\"content\\\":\\\"\\\",\\\"image\\\":\\\"https://api.psggroup.id/uploads/1752226516608-Group 4.png\\\"}\"','2025-07-11 09:35:18','2025-07-11 09:35:57'),(31,'Mari Terhubung Lebih Dekat','','home-contact_info_main','home',1,'https://api.psggroup.id/uploads/1752306050639-Rectangle 8 (1).png',1,'admin',NULL,NULL,'\"{\\\"title\\\":\\\"Mari Terhubung Lebih Dekat\\\",\\\"content\\\":\\\"Kami dengan senang hati akan mendengar dan membantu Anda.\\\",\\\"image\\\":\\\"https://api.psggroup.id/uploads/1752306050639-Rectangle 8 (1).png\\\"}\"','2025-07-11 09:36:14','2025-07-12 07:42:10'),(32,'Operational Hours','','home-contact_info_hours','home',1,NULL,1,'admin',NULL,NULL,'\"{\\\"title\\\":\\\"Operational Hours\\\",\\\"content\\\":\\\"<p>Monday - Friday</p><p>09.00 - 17.00 Wib</p>\\\",\\\"icon\\\":\\\"https://api.psggroup.id/uploads/1752306795759-clock.png\\\"}\"','2025-07-11 09:37:48','2025-07-12 07:53:20'),(34,'Support','','home-contact_info_support','home',1,NULL,1,'admin',NULL,NULL,'\"{\\\"title\\\":\\\"Support\\\",\\\"content\\\":\\\"<p>halo@pasifik.co</p>\\\",\\\"icon\\\":\\\"https://api.psggroup.id/uploads/1752309592678-support.png\\\"}\"','2025-07-11 10:15:15','2025-07-21 06:09:42'),(38,'Untitled','','home-contact_form_button','home',1,NULL,1,'admin',NULL,NULL,'\"{\\\"content\\\":\\\"Send Message\\\"}\"','2025-07-11 10:19:51','2025-07-11 10:19:51'),(39,'Kembangkan Bisnis Mu ke Level yang Lebih Tinggi!','','home-cta_section','home',1,'https://api.psggroup.id/uploads/1752225897603-a.jpg',1,'admin',NULL,NULL,'\"{\\\"content\\\":\\\"Hubungi Kami\\\",\\\"title\\\":\\\"Kembangkan Bisnis Mu ke Level yang Lebih Tinggi!\\\",\\\"image\\\":\\\"https://api.psggroup.id/uploads/1752225897603-a.jpg\\\"}\"','2025-07-11 10:20:15','2025-07-11 10:20:49'),(40,'Addres','','home-contact_info_address','home',1,NULL,1,'admin',NULL,NULL,'\"{\\\"content\\\":\\\"<p>Gold Coast Office, Liberty Tower Lantai 20 Unit B PIK, Kota Jakarta Utara, Daerah Khusus Ibukota Jakarta, 14470 - Indonesia</p>\\\",\\\"title\\\":\\\"Addres\\\",\\\"icon\\\":\\\"https://api.psggroup.id/uploads/1752306882357-address.png\\\"}\"','2025-07-11 10:25:40','2025-07-21 06:38:51'),(43,'Pasifik Sukses Gemilang Group','','home-footer','home',1,'https://api.psggroup.id/uploads/1752224959541-Logo_PSG.png',1,'admin',NULL,NULL,'\"{\\\"content\\\":\\\"A Property and AI Technology Company\\\",\\\"title\\\":\\\"Pasifik Sukses Gemilang Group\\\",\\\"image\\\":\\\"https://api.psggroup.id/uploads/1752224959541-Logo_PSG.png\\\"}\"','2025-07-12 03:27:31','2025-07-12 06:25:16'),(44,'Hubungi Kami','','home-slider_primary_button','home',1,NULL,1,'admin',NULL,NULL,'\"{\\\"content\\\":\\\"\\\",\\\"title\\\":\\\"Hubungi Kami\\\",\\\"link\\\":\\\"#contactpage\\\"}\"','2025-07-12 06:21:04','2025-07-21 06:19:42'),(45,'Pelajari Selengkapnya','','home-slider_secondary_button','home',1,NULL,1,'admin',NULL,NULL,'\"{\\\"content\\\":\\\"\\\",\\\"title\\\":\\\"Pelajari Selengkapnya\\\",\\\"link\\\":\\\"#AboutPSG\\\"}\"','2025-07-12 06:24:11','2025-07-12 06:52:58'),(51,'Operational Hours : Monday - Friday (09:00 - 16:00)','','home-footer_info_hours','home',1,NULL,1,'admin',NULL,NULL,'\"{\\\"content\\\":\\\"\\\",\\\"title\\\":\\\"Operational Hours : Monday - Friday (09:00 - 16:00)\\\",\\\"icon\\\":\\\"https://api.psggroup.id/uploads/1752306795759-clock.png\\\"}\"','2025-07-12 06:35:46','2025-07-12 08:42:05'),(52,'© 2025 Pasifik Sukses Gemilang Group. All Rights Reserved','','home-footer_bottom','home',1,NULL,1,'admin',NULL,NULL,'\"{\\\"content\\\":\\\"\\\",\\\"title\\\":\\\"© 2025 Pasifik Sukses Gemilang Group. All Rights Reserved\\\"}\"','2025-07-12 06:36:00','2025-07-12 06:36:00'),(53,'halo@pasifik.co','','home-footer_info','home',1,NULL,1,'admin',NULL,NULL,'\"{\\\"content\\\":\\\"\\\",\\\"title\\\":\\\"halo@pasifik.co\\\",\\\"icon\\\":\\\"http://api.psggroup.id/uploads/1754878237941-dashicons_email-alt.png\\\"}\"','2025-07-12 06:36:23','2025-08-11 02:10:41'),(55,'Gold Coast Office, Liberty Tower Lantai 20 Unit B PIK, Kota Jakarta Utara, Daerah Khusus Ibukota Jakarta, 14470 - Indonesia','','home-footer_info','home',1,NULL,1,'admin',NULL,NULL,'\"{\\\"content\\\":\\\"\\\",\\\"title\\\":\\\"Gold Coast Office, Liberty Tower Lantai 20 Unit B PIK, Kota Jakarta Utara, Daerah Khusus Ibukota Jakarta, 14470 - Indonesia\\\",\\\"icon\\\":\\\"https://api.psggroup.id/uploads/1752306882357-address.png\\\"}\"','2025-07-12 06:36:48','2025-07-12 08:43:02'),(69,'Untitled','','home-gallery_grid','home',1,'https://api.psggroup.id/uploads/1752306404098-Rectangle 24.png',1,'admin',NULL,NULL,'\"{\\\"image\\\":\\\"https://api.psggroup.id/uploads/1752306404098-Rectangle 24.png\\\"}\"','2025-07-12 07:47:46','2025-07-12 07:47:46'),(70,'Untitled','','home-gallery_grid','home',1,'https://api.psggroup.id/uploads/1752306398138-Rectangle 23.png',1,'admin',NULL,NULL,'\"{\\\"image\\\":\\\"https://api.psggroup.id/uploads/1752306398138-Rectangle 23.png\\\"}\"','2025-07-12 07:47:59','2025-07-12 07:47:59'),(71,'Untitled','','home-gallery_grid','home',1,'https://api.psggroup.id/uploads/1752306392797-Rectangle 22.png',1,'admin',NULL,NULL,'\"{\\\"image\\\":\\\"https://api.psggroup.id/uploads/1752306392797-Rectangle 22.png\\\"}\"','2025-07-12 07:48:08','2025-07-12 07:48:08'),(72,'Untitled','','home-gallery_grid','home',1,'https://api.psggroup.id/uploads/1752306372339-Rectangle 21.png',1,'admin',NULL,NULL,'\"{\\\"image\\\":\\\"https://api.psggroup.id/uploads/1752306372339-Rectangle 21.png\\\"}\"','2025-07-12 07:48:16','2025-07-12 07:48:16'),(73,'Untitled','','home-gallery_grid','home',1,'https://api.psggroup.id/uploads/1752306367757-Rectangle 20.png',1,'admin',NULL,NULL,'\"{\\\"image\\\":\\\"https://api.psggroup.id/uploads/1752306367757-Rectangle 20.png\\\"}\"','2025-07-12 07:48:27','2025-07-12 07:48:27'),(74,'Untitled','','home-gallery_grid','home',1,'https://api.psggroup.id/uploads/1752306363196-Rectangle 19.png',1,'admin',NULL,NULL,'\"{\\\"image\\\":\\\"https://api.psggroup.id/uploads/1752306363196-Rectangle 19.png\\\"}\"','2025-07-12 07:48:41','2025-07-12 07:48:41'),(75,'Untitled','','home-gallery_grid','home',1,'https://api.psggroup.id/uploads/1752306359119-Rectangle 18.png',1,'admin',NULL,NULL,'\"{\\\"image\\\":\\\"https://api.psggroup.id/uploads/1752306359119-Rectangle 18.png\\\"}\"','2025-07-12 07:48:51','2025-07-12 07:48:51'),(76,'Untitled','','home-gallery_grid','home',1,'https://api.psggroup.id/uploads/1752306355048-Rectangle 17.png',1,'admin',NULL,NULL,'\"{\\\"image\\\":\\\"https://api.psggroup.id/uploads/1752306355048-Rectangle 17.png\\\"}\"','2025-07-12 07:49:06','2025-07-12 07:49:06'),(78,'Untitled','','home-gallery_grid','home',1,'https://api.psggroup.id/uploads/1752306624873-Rectangle 25.png',1,'admin',NULL,NULL,'\"{\\\"image\\\":\\\"https://api.psggroup.id/uploads/1752306624873-Rectangle 25.png\\\"}\"','2025-07-12 08:31:59','2025-07-12 08:31:59'),(79,'instagram','','home-footer_social','home',1,NULL,1,'admin',NULL,NULL,'\"{\\\"content\\\":\\\"\\\",\\\"icon\\\":\\\"https://api.psggroup.id/uploads/1752309690060-ig.png\\\",\\\"link\\\":\\\"https://www.instagram.com/psggroup.id?utm_source=ig_web_button_share_sheet&igsh=ZDNlZDc0MzIxNw==\\\",\\\"title\\\":\\\"instagram\\\"}\"','2025-07-12 08:43:18','2025-08-11 02:15:27'),(80,'linkeind','','home-footer_social','home',1,NULL,1,'admin',NULL,NULL,'\"{\\\"content\\\":\\\"\\\",\\\"icon\\\":\\\"https://api.psggroup.id/uploads/1752309696344-linkedin.png\\\",\\\"link\\\":\\\"https://www.linkedin.com/company/pasifik-sukses-gemilang-group/?originalSubdomain=id\\\",\\\"title\\\":\\\"linkeind\\\"}\"','2025-07-12 08:43:30','2025-08-11 02:15:11'),(81,'Bis Accounting','','home-anak_perusahaan_product_1','home',1,'http://api.psggroup.id/uploads/1754879993050-BIS.png',1,'admin',NULL,NULL,'\"{\\\"title\\\":\\\"Bis Accounting\\\",\\\"image\\\":\\\"http://api.psggroup.id/uploads/1754879993050-BIS.png\\\",\\\"link\\\":\\\"https://www.bisaccounting.com/\\\"}\"','2025-07-16 15:49:10','2025-08-11 02:42:59'),(82,'phiPOS','','home-anak_perusahaan_product_1','home',1,'http://api.psggroup.id/uploads/1754880070771-PhiPOS.png',1,'admin',NULL,NULL,'\"{\\\"title\\\":\\\"phiPOS\\\",\\\"image\\\":\\\"http://api.psggroup.id/uploads/1754880070771-PhiPOS.png\\\",\\\"link\\\":\\\"https://v.phisoft.co.id\\\"}\"','2025-07-16 15:49:39','2025-08-11 02:43:09'),(83,'Cloudhomes','','home-anak_perusahaan_product_1','home',1,'http://api.psggroup.id/uploads/1754880030815-Cloudhomes.png',1,'admin',NULL,NULL,'\"{\\\"title\\\":\\\"Cloudhomes\\\",\\\"image\\\":\\\"http://api.psggroup.id/uploads/1754880030815-Cloudhomes.png\\\"}\"','2025-07-16 15:50:04','2025-08-11 02:43:23'),(85,'PT Digital Pasifik Indonesia','','home-anak_perusahaan','home',1,'http://api.psggroup.id/uploads/1754880007664-Digita.png',1,'admin',NULL,NULL,'\"{\\\"title\\\":\\\"PT Digital Pasifik Indonesia\\\",\\\"content\\\":\\\"Perusahaan digital advertising dan media\\\",\\\"image\\\":\\\"http://api.psggroup.id/uploads/1754880007664-Digita.png\\\"}\"','2025-07-16 15:51:46','2025-08-11 02:42:10'),(86,'PT Kaizenesia Pasifik Indonesia','','home-anak_perusahaan','home',1,'http://api.psggroup.id/uploads/1754880022279-Kaizen.png',1,'admin',NULL,NULL,'\"{\\\"title\\\":\\\"PT Kaizenesia Pasifik Indonesia\\\",\\\"content\\\":\\\"Platform pencarian kerja dan pengembangan karier\\\",\\\"image\\\":\\\"http://api.psggroup.id/uploads/1754880022279-Kaizen.png\\\"}\"','2025-07-16 15:52:46','2025-08-11 02:42:22'),(87,'KAizenesia','','home-anak_perusahaan_product_3','home',1,'http://api.psggroup.id/uploads/1754880022279-Kaizen.png',1,'admin',NULL,NULL,'\"{\\\"content\\\":\\\"\\\",\\\"title\\\":\\\"KAizenesia\\\",\\\"image\\\":\\\"http://api.psggroup.id/uploads/1754880022279-Kaizen.png\\\",\\\"link\\\":\\\"https://kaizenesia.com/\\\"}\"','2025-07-16 15:54:33','2025-08-11 02:43:45'),(88,'Senyaman','','home-anak_perusahaan_product_4','home',1,'http://api.psggroup.id/uploads/1754880038038-Senyaman.png',1,'admin',NULL,NULL,'\"{\\\"content\\\":\\\"\\\",\\\"title\\\":\\\"Senyaman\\\",\\\"image\\\":\\\"http://api.psggroup.id/uploads/1754880038038-Senyaman.png\\\",\\\"link\\\":\\\"https://\\\"}\"','2025-07-16 15:55:08','2025-08-11 02:43:55'),(90,'Senyaman','','home-anak_perusahaan','home',1,'http://api.psggroup.id/uploads/1754880038038-Senyaman.png',1,'admin',NULL,NULL,'\"{\\\"title\\\":\\\"Senyaman\\\",\\\"image\\\":\\\"http://api.psggroup.id/uploads/1754880038038-Senyaman.png\\\"}\"','2025-07-21 06:13:01','2025-08-11 02:42:33'),(91,'Dear Life','','home-anak_perusahaan_product_2','home',1,'http://api.psggroup.id/uploads/1754877485784-yt.png',1,'admin',NULL,NULL,'\"{\\\"link\\\":\\\"https://youtube.com/@dearlifestory?si=mywAalYh7qjdkdB5\\\",\\\"image\\\":\\\"http://api.psggroup.id/uploads/1754877485784-yt.png\\\",\\\"title\\\":\\\"Dear Life\\\"}\"','2025-08-11 01:58:11','2025-08-11 01:59:02');
/*!40000 ALTER TABLE `custom_pages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Faqs`
--

DROP TABLE IF EXISTS `Faqs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Faqs` (
  `id` int NOT NULL AUTO_INCREMENT,
  `question` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `answer` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Faqs`
--

LOCK TABLES `Faqs` WRITE;
/*!40000 ALTER TABLE `Faqs` DISABLE KEYS */;
/*!40000 ALTER TABLE `Faqs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `FaqSections`
--

DROP TABLE IF EXISTS `FaqSections`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `FaqSections` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `subtitle` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ctaText` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ctaLink` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `faqs` text COLLATE utf8mb4_unicode_ci,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `FaqSections`
--

LOCK TABLES `FaqSections` WRITE;
/*!40000 ALTER TABLE `FaqSections` DISABLE KEYS */;
/*!40000 ALTER TABLE `FaqSections` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `FooterSettings`
--

DROP TABLE IF EXISTS `FooterSettings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `FooterSettings` (
  `id` int NOT NULL AUTO_INCREMENT,
  `logo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `brand` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `navigation` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin,
  `contact` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin,
  `socials` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin,
  `layoutOptions` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `footersettings_chk_1` CHECK (json_valid(`navigation`)),
  CONSTRAINT `footersettings_chk_2` CHECK (json_valid(`contact`)),
  CONSTRAINT `footersettings_chk_3` CHECK (json_valid(`socials`)),
  CONSTRAINT `footersettings_chk_4` CHECK (json_valid(`layoutOptions`))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `FooterSettings`
--

LOCK TABLES `FooterSettings` WRITE;
/*!40000 ALTER TABLE `FooterSettings` DISABLE KEYS */;
/*!40000 ALTER TABLE `FooterSettings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `FormSettings`
--

DROP TABLE IF EXISTS `FormSettings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `FormSettings` (
  `id` int NOT NULL AUTO_INCREMENT,
  `formHeader` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `formLabels` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin,
  `formPlaceholders` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin,
  `subjects` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `formsettings_chk_1` CHECK (json_valid(`formLabels`)),
  CONSTRAINT `formsettings_chk_2` CHECK (json_valid(`formPlaceholders`)),
  CONSTRAINT `formsettings_chk_3` CHECK (json_valid(`subjects`))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `FormSettings`
--

LOCK TABLES `FormSettings` WRITE;
/*!40000 ALTER TABLE `FormSettings` DISABLE KEYS */;
/*!40000 ALTER TABLE `FormSettings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `hero_about`
--

DROP TABLE IF EXISTS `hero_about`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hero_about` (
  `id` int NOT NULL AUTO_INCREMENT,
  `header` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hero_about`
--

LOCK TABLES `hero_about` WRITE;
/*!40000 ALTER TABLE `hero_about` DISABLE KEYS */;
/*!40000 ALTER TABLE `hero_about` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `HeroHomes`
--

DROP TABLE IF EXISTS `HeroHomes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `HeroHomes` (
  `id` int NOT NULL DEFAULT '1',
  `type` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT 'static',
  `title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `subtitle` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `highlight` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `imageUrl` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ctaText` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ctaLink` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `slides` text COLLATE utf8mb4_unicode_ci,
  `isActive` tinyint(1) DEFAULT '1',
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `HeroHomes`
--

LOCK TABLES `HeroHomes` WRITE;
/*!40000 ALTER TABLE `HeroHomes` DISABLE KEYS */;
/*!40000 ALTER TABLE `HeroHomes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `HeroServices`
--

DROP TABLE IF EXISTS `HeroServices`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `HeroServices` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `headingTitle` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `headingSubtitle` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cta1Label` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cta1Link` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cta2Label` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cta2Path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `HeroServices`
--

LOCK TABLES `HeroServices` WRITE;
/*!40000 ALTER TABLE `HeroServices` DISABLE KEYS */;
/*!40000 ALTER TABLE `HeroServices` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `icons`
--

DROP TABLE IF EXISTS `icons`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `icons` (
  `id` int NOT NULL AUTO_INCREMENT,
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `key` (`key`),
  UNIQUE KEY `key_2` (`key`),
  UNIQUE KEY `key_3` (`key`),
  UNIQUE KEY `key_4` (`key`),
  UNIQUE KEY `key_5` (`key`),
  UNIQUE KEY `key_6` (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `icons`
--

LOCK TABLES `icons` WRITE;
/*!40000 ALTER TABLE `icons` DISABLE KEYS */;
/*!40000 ALTER TABLE `icons` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `layouts`
--

DROP TABLE IF EXISTS `layouts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `layouts` (
  `id` int NOT NULL AUTO_INCREMENT,
  `layout_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `isActive` tinyint(1) DEFAULT '1',
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `layouts`
--

LOCK TABLES `layouts` WRITE;
/*!40000 ALTER TABLE `layouts` DISABLE KEYS */;
/*!40000 ALTER TABLE `layouts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `location`
--

DROP TABLE IF EXISTS `location`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `location` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `address` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `latitude` float DEFAULT NULL,
  `longitude` float DEFAULT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `location`
--

LOCK TABLES `location` WRITE;
/*!40000 ALTER TABLE `location` DISABLE KEYS */;
/*!40000 ALTER TABLE `location` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `MapsSections`
--

DROP TABLE IF EXISTS `MapsSections`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `MapsSections` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `mapUrl` text COLLATE utf8mb4_unicode_ci,
  `mapEmbedUrl` text COLLATE utf8mb4_unicode_ci,
  `buttonMapText` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `buttonShareText` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `MapsSections`
--

LOCK TABLES `MapsSections` WRITE;
/*!40000 ALTER TABLE `MapsSections` DISABLE KEYS */;
INSERT INTO `MapsSections` VALUES (1,'','','','','','','2025-07-16 13:13:51','2025-07-16 13:13:51');
/*!40000 ALTER TABLE `MapsSections` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Media`
--

DROP TABLE IF EXISTS `Media`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Media` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `url` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Media`
--

LOCK TABLES `Media` WRITE;
/*!40000 ALTER TABLE `Media` DISABLE KEYS */;
INSERT INTO `Media` VALUES (14,'Rectangle 9.png','http://api.psggroup.id/uploads/1752732761402-Rectangle 9.png','','2025-07-17 06:12:41','2025-07-17 06:12:41'),(15,'logo phisoft.png','http://api.psggroup.id/uploads/1752768091591-logo phisoft.png','','2025-07-17 16:01:31','2025-07-17 16:01:31'),(16,'Favicon.ico.png','http://api.psggroup.id/uploads/1753078404385-Favicon.ico.png','','2025-07-21 06:13:24','2025-07-21 06:13:24'),(17,'yt.png','http://api.psggroup.id/uploads/1754877485784-yt.png','','2025-08-11 01:58:05','2025-08-11 01:58:05'),(18,'dashicons_email-alt.png','http://api.psggroup.id/uploads/1754878237941-dashicons_email-alt.png','','2025-08-11 02:10:37','2025-08-11 02:10:37'),(19,'BIS.png','http://api.psggroup.id/uploads/1754879993050-BIS.png','','2025-08-11 02:39:53','2025-08-11 02:39:53'),(20,'DearLife.png','http://api.psggroup.id/uploads/1754880000469-DearLife.png','','2025-08-11 02:40:00','2025-08-11 02:40:00'),(21,'Digita.png','http://api.psggroup.id/uploads/1754880007664-Digita.png','','2025-08-11 02:40:07','2025-08-11 02:40:07'),(22,'Peta360.png','http://api.psggroup.id/uploads/1754880014949-Peta360.png','','2025-08-11 02:40:14','2025-08-11 02:40:14'),(23,'Kaizen.png','http://api.psggroup.id/uploads/1754880022279-Kaizen.png','','2025-08-11 02:40:22','2025-08-11 02:40:22'),(24,'Cloudhomes.png','http://api.psggroup.id/uploads/1754880030815-Cloudhomes.png','','2025-08-11 02:40:30','2025-08-11 02:40:30'),(25,'Senyaman.png','http://api.psggroup.id/uploads/1754880038038-Senyaman.png','','2025-08-11 02:40:38','2025-08-11 02:40:38'),(26,'Phisoft.png','http://api.psggroup.id/uploads/1754880048752-Phisoft.png','','2025-08-11 02:40:48','2025-08-11 02:40:48'),(27,'PSG.png','http://api.psggroup.id/uploads/1754880056491-PSG.png','','2025-08-11 02:40:56','2025-08-11 02:40:56'),(28,'OTP.png','http://api.psggroup.id/uploads/1754880063956-OTP.png','','2025-08-11 02:41:03','2025-08-11 02:41:03'),(29,'PhiPOS.png','http://api.psggroup.id/uploads/1754880070771-PhiPOS.png','','2025-08-11 02:41:10','2025-08-11 02:41:10'),(31,'11. Cover (New).png','http://api.psggroup.id/uploads/1755509088296-11. Cover (New).png','','2025-08-18 09:24:48','2025-08-18 09:24:48'),(32,'11. Cover (New).png','http://api.psggroup.id/uploads/1755511793299-11. Cover (New).png','','2025-08-18 10:09:53','2025-08-18 10:09:53');
/*!40000 ALTER TABLE `Media` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `menu_groups`
--

DROP TABLE IF EXISTS `menu_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `menu_groups` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_top` tinyint(1) DEFAULT '0',
  `is_main` tinyint(1) DEFAULT '0',
  `is_footer` tinyint(1) DEFAULT '0',
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menu_groups`
--

LOCK TABLES `menu_groups` WRITE;
/*!40000 ALTER TABLE `menu_groups` DISABLE KEYS */;
/*!40000 ALTER TABLE `menu_groups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `menu_items`
--

DROP TABLE IF EXISTS `menu_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `menu_items` (
  `id` int NOT NULL AUTO_INCREMENT,
  `menu_group_id` int DEFAULT NULL,
  `parent_id` int DEFAULT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `order` int DEFAULT '0',
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `menu_group_id` (`menu_group_id`),
  KEY `parent_id` (`parent_id`),
  CONSTRAINT `menu_items_ibfk_31` FOREIGN KEY (`menu_group_id`) REFERENCES `menu_groups` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `menu_items_ibfk_32` FOREIGN KEY (`parent_id`) REFERENCES `menu_items` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menu_items`
--

LOCK TABLES `menu_items` WRITE;
/*!40000 ALTER TABLE `menu_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `menu_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `menus`
--

DROP TABLE IF EXISTS `menus`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `menus` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `parent_id` int DEFAULT NULL,
  `order` int DEFAULT '0',
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `parent_id` (`parent_id`),
  CONSTRAINT `menus_ibfk_1` FOREIGN KEY (`parent_id`) REFERENCES `menus` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `menus`
--

LOCK TABLES `menus` WRITE;
/*!40000 ALTER TABLE `menus` DISABLE KEYS */;
/*!40000 ALTER TABLE `menus` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `newsletter_settings`
--

DROP TABLE IF EXISTS `newsletter_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `newsletter_settings` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `placeholder` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `button` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `submitting` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `newsletter_settings`
--

LOCK TABLES `newsletter_settings` WRITE;
/*!40000 ALTER TABLE `newsletter_settings` DISABLE KEYS */;
/*!40000 ALTER TABLE `newsletter_settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `newsletter_subscribers`
--

DROP TABLE IF EXISTS `newsletter_subscribers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `newsletter_subscribers` (
  `id` int NOT NULL AUTO_INCREMENT,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`),
  UNIQUE KEY `email_2` (`email`),
  UNIQUE KEY `email_3` (`email`),
  UNIQUE KEY `email_4` (`email`),
  UNIQUE KEY `email_5` (`email`),
  UNIQUE KEY `email_6` (`email`),
  UNIQUE KEY `email_7` (`email`),
  UNIQUE KEY `email_8` (`email`),
  UNIQUE KEY `email_9` (`email`),
  UNIQUE KEY `email_10` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `newsletter_subscribers`
--

LOCK TABLES `newsletter_subscribers` WRITE;
/*!40000 ALTER TABLE `newsletter_subscribers` DISABLE KEYS */;
/*!40000 ALTER TABLE `newsletter_subscribers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `our_services`
--

DROP TABLE IF EXISTS `our_services`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `our_services` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `icon` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `createdAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `our_services`
--

LOCK TABLES `our_services` WRITE;
/*!40000 ALTER TABLE `our_services` DISABLE KEYS */;
/*!40000 ALTER TABLE `our_services` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `PortfolioPreviews`
--

DROP TABLE IF EXISTS `PortfolioPreviews`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `PortfolioPreviews` (
  `id` int NOT NULL AUTO_INCREMENT,
  `hero` text COLLATE utf8mb4_unicode_ci,
  `cta` text COLLATE utf8mb4_unicode_ci,
  `projects` text COLLATE utf8mb4_unicode_ci,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `PortfolioPreviews`
--

LOCK TABLES `PortfolioPreviews` WRITE;
/*!40000 ALTER TABLE `PortfolioPreviews` DISABLE KEYS */;
/*!40000 ALTER TABLE `PortfolioPreviews` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Portfolios`
--

DROP TABLE IF EXISTS `Portfolios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Portfolios` (
  `id` int NOT NULL AUTO_INCREMENT,
  `heading` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `subheading` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `height` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Portfolios`
--

LOCK TABLES `Portfolios` WRITE;
/*!40000 ALTER TABLE `Portfolios` DISABLE KEYS */;
/*!40000 ALTER TABLE `Portfolios` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `post_categories`
--

DROP TABLE IF EXISTS `post_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `post_categories` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `post_id` int unsigned NOT NULL,
  `category_id` int unsigned NOT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `post_id` (`post_id`),
  KEY `category_id` (`category_id`),
  CONSTRAINT `post_categories_ibfk_33` FOREIGN KEY (`post_id`) REFERENCES `posts` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `post_categories_ibfk_34` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `post_categories`
--

LOCK TABLES `post_categories` WRITE;
/*!40000 ALTER TABLE `post_categories` DISABLE KEYS */;
INSERT INTO `post_categories` VALUES (1,1,3,'2025-08-18 10:06:43','2025-08-18 10:06:43'),(2,2,2,'2025-08-18 12:12:43','2025-08-18 12:12:43');
/*!40000 ALTER TABLE `post_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `postmeta`
--

DROP TABLE IF EXISTS `postmeta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `postmeta` (
  `id` int NOT NULL AUTO_INCREMENT,
  `post_id` int unsigned DEFAULT NULL,
  `meta_key` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `meta_value` text COLLATE utf8mb4_unicode_ci,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `post_id` (`post_id`),
  CONSTRAINT `postmeta_ibfk_1` FOREIGN KEY (`post_id`) REFERENCES `posts` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `postmeta`
--

LOCK TABLES `postmeta` WRITE;
/*!40000 ALTER TABLE `postmeta` DISABLE KEYS */;
INSERT INTO `postmeta` VALUES (3,1,'meta_title','','2025-08-18 10:06:51','2025-08-18 10:06:51'),(4,1,'meta_description','','2025-08-18 10:06:51','2025-08-18 10:06:51'),(7,2,'meta_title','','2025-08-18 12:21:38','2025-08-18 12:21:38'),(8,2,'meta_description','','2025-08-18 12:21:38','2025-08-18 12:21:38');
/*!40000 ALTER TABLE `postmeta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `posts`
--

DROP TABLE IF EXISTS `posts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `posts` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `website_id` int NOT NULL,
  `user_id` int NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `content` text COLLATE utf8mb4_unicode_ci,
  `excerpt` text COLLATE utf8mb4_unicode_ci,
  `thumbnail_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` enum('post','page','product','testimonial') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('draft','published','trash') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `template` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `parent_id` int DEFAULT NULL,
  `published_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `slug` (`slug`),
  KEY `website_id` (`website_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `posts_ibfk_31` FOREIGN KEY (`website_id`) REFERENCES `websites` (`id`) ON UPDATE CASCADE,
  CONSTRAINT `posts_ibfk_32` FOREIGN KEY (`user_id`) REFERENCES `Users` (`id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `posts`
--

LOCK TABLES `posts` WRITE;
/*!40000 ALTER TABLE `posts` DISABLE KEYS */;
INSERT INTO `posts` VALUES (1,1,1,'loker IT','loker-it','','','http://api.psggroup.id/uploads/1755509088296-11. Cover (New).png','post','published',NULL,NULL,'2025-08-18 10:06:51','2025-08-18 10:06:43','2025-08-18 10:06:51'),(2,1,1,'Pasifik Sukses Gemilang Group (PSG Group)','pasifik-sukses-gemilang-group-psg-group','<p>Berdiri sejak tahun 2007, <strong>Pasifik Sukses Gemilang Group (PSG Group)</strong> adalah sebuah holding company yang spesialis dalam penyediaan layanan dan solusi digital modern. Komitmen utamanya adalah mendukung bisnis di Indonesia untuk meningkatkan kualitas operasional sekaligus meningkatkan efisiensi secara menyeluruh <a href=\"https://id.linkedin.com/company/pasifik-sukses-gemilang-group?utm_source=chatgpt.com\" rel=\"noopener noreferrer\" target=\"_blank\">LinkedIn</a></p><p>.</p><h3><strong>Anak Perusahaan</strong></h3><p>PSG Group mengelola beberapa anak perusahaan yang memainkan peranan penting dalam pengembangan layanan digital dan solusi bisnis, yakni:</p><ul><li><strong>PT Pasifik Hoki Indonesia (PHISOFT)</strong></li><li><strong>PT Kaizenesia Pasifik Indonesia</strong></li><li><strong>PT Digita Pasifik Indonesia</strong></li><li><strong>PT Sinar Matahari Semesta</strong> </li></ul><p><br></p><h3><strong>Bidang Industri dan Layanan Utama</strong></h3><p>Sebagai bagian dari upaya transformasi digital, PSG Group membantu perusahaan-perusahaan di berbagai sektor melalui:</p><ul><li><strong>Pengembangan solusi digital</strong>, seperti platform internal dan aplikasi.</li><li><strong>Pelatihan internal dan pengembangan kompetensi</strong>, yang ditujukan untuk meningkatkan kapabilitas tim.</li><li><strong>Konsultasi manajerial</strong> yang membantu optimasi proses dan peningkatan efisiensi bisnis secara menyeluruh </li></ul><p><br></p><h3><strong>Lokasi Kantor Pusat</strong></h3><p>Berbasis di Jakarta Barat, kantor pusat PSG Group berlokasi strategis di <strong>Jalan Aren No. 29, Kelurahan Jati Pulo, Kecamatan Palmerah, Jakarta Barat, DKI Jakarta</strong></p>','','http://api.psggroup.id/uploads/1752732761402-Rectangle 9.png','post','published',NULL,NULL,'2025-08-18 12:12:43','2025-08-18 12:12:43','2025-08-18 12:21:38');
/*!40000 ALTER TABLE `posts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ProcessSections`
--

DROP TABLE IF EXISTS `ProcessSections`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ProcessSections` (
  `id` int NOT NULL AUTO_INCREMENT,
  `badgeText` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mainTitle` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `subtitle` text COLLATE utf8mb4_unicode_ci,
  `ctaText` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ctaLink` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `steps` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `processsections_chk_1` CHECK (json_valid(`steps`))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ProcessSections`
--

LOCK TABLES `ProcessSections` WRITE;
/*!40000 ALTER TABLE `ProcessSections` DISABLE KEYS */;
/*!40000 ALTER TABLE `ProcessSections` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_details`
--

DROP TABLE IF EXISTS `product_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_details` (
  `id` int NOT NULL AUTO_INCREMENT,
  `post_id` int unsigned NOT NULL,
  `price` decimal(10,0) DEFAULT NULL,
  `discount_price` decimal(10,0) DEFAULT NULL,
  `discount_until` datetime DEFAULT NULL,
  `weight` decimal(10,0) DEFAULT NULL,
  `unit_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `purchase_price` decimal(10,0) DEFAULT NULL,
  `admin_info` text COLLATE utf8mb4_unicode_ci,
  `formula_price` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_preorder` tinyint(1) DEFAULT NULL,
  `product_type_id` int DEFAULT NULL,
  `minimum_qty` int DEFAULT NULL,
  `stock_integrated` tinyint(1) DEFAULT NULL,
  `stock` int DEFAULT NULL,
  `initial_stock` int DEFAULT NULL,
  `dp_percentage` decimal(10,0) DEFAULT NULL,
  `minimum_order` int DEFAULT NULL,
  `dimension` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `post_id` (`post_id`),
  CONSTRAINT `product_details_ibfk_1` FOREIGN KEY (`post_id`) REFERENCES `posts` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_details`
--

LOCK TABLES `product_details` WRITE;
/*!40000 ALTER TABLE `product_details` DISABLE KEYS */;
/*!40000 ALTER TABLE `product_details` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `SequelizeMeta`
--

DROP TABLE IF EXISTS `SequelizeMeta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `SequelizeMeta` (
  `name` varchar(255) COLLATE utf8mb3_unicode_ci NOT NULL,
  PRIMARY KEY (`name`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `SequelizeMeta`
--

LOCK TABLES `SequelizeMeta` WRITE;
/*!40000 ALTER TABLE `SequelizeMeta` DISABLE KEYS */;
INSERT INTO `SequelizeMeta` VALUES ('20250610014823-create-portfolio.js'),('20250610023835-create-team-members.js'),('20250610023857-create-faqs.js'),('20250610031615-create-about-preview.js'),('20250610031727-create-why-choose.js'),('20250610035636-create-our-services.js'),('20250610062633-create-location.js'),('20250610062728-create-contact-info.js'),('20250611032231-create-menu.js'),('20250611032300-create-sub-menu.js'),('20250613022258-create-hero_about.js'),('20250613040909-create-cta-section.js'),('20250613073208-create-portfolio-preview.js'),('20250613092422-create-hero-services.js'),('20250614023256-create-service-list.js'),('20250614043321-create-value-item.js'),('20250614063048-create-process-section.js'),('20250614081735-create-service-section.js'),('20250616062111-create-hero-home.js'),('20250616072337-create-faq-section.js'),('20250616093514-create-maps-section.js'),('20250616095645-create-contact-hero.js'),('20250617063628-create-user.js'),('20250618082212-create-form-setting.js'),('20250618091859-create-contact-messages.js'),('20250618095258-create-newsletter-settings.js'),('20250618095321-create-newsletter-subscribers.js'),('20250619025242-create-contact-info.js'),('20250619070149-create-media.js'),('20250620030357-create-footer-setting.js'),('20250620072617-create-visi-misi.js'),('20250625070332-add-isSuperAdmin-to-users.js'),('20250628044627-create-SettingLogo.js'),('20250630030808-add-stats-to-visimisis.js'),('20250630094512-create-custom-pages.js'),('20250701021952-create-websites.js'),('20250701033920-create-post.js'),('20250701065414-create-create-categories.js'),('20250701065556-create-post-categories.js'),('20250702034913-create-product-details.js'),('20250704075502-update-posts-type-enum.js'),('20250705035337-create-post-meta.js'),('20250708034735-create-themes.js'),('20250710094421-add-page-themeid-to-custompages.js'),('20250715040417-add-site-settings-to-websites.js'),('20250715073301-create-menu-groups.js'),('20250715073317-create-menu_items.js'),('20250717024521-create-icon.js'),('20250719043850-add-is-active-to-menu-items.js'),('20250719104534-add-menu-position-columns.js'),('20250721090518-add-title-to-websites.js');
/*!40000 ALTER TABLE `SequelizeMeta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ServiceLists`
--

DROP TABLE IF EXISTS `ServiceLists`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ServiceLists` (
  `id` int NOT NULL AUTO_INCREMENT,
  `type` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `title2` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `ctaNote` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ctaLabel1` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ctaPath1` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ctaLabel2` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ctaPath2` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `icon` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `createdAt` datetime DEFAULT NULL,
  `updatedAt` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ServiceLists`
--

LOCK TABLES `ServiceLists` WRITE;
/*!40000 ALTER TABLE `ServiceLists` DISABLE KEYS */;
/*!40000 ALTER TABLE `ServiceLists` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ServiceSections`
--

DROP TABLE IF EXISTS `ServiceSections`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ServiceSections` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title1` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `title2` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `ctaNote` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `services` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `servicesections_chk_1` CHECK (json_valid(`services`))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ServiceSections`
--

LOCK TABLES `ServiceSections` WRITE;
/*!40000 ALTER TABLE `ServiceSections` DISABLE KEYS */;
/*!40000 ALTER TABLE `ServiceSections` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Settings`
--

DROP TABLE IF EXISTS `Settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Settings` (
  `id` int NOT NULL AUTO_INCREMENT,
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` text COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Settings`
--

LOCK TABLES `Settings` WRITE;
/*!40000 ALTER TABLE `Settings` DISABLE KEYS */;
INSERT INTO `Settings` VALUES (1,'logo','http://api.psggroup.id/uploads/1752768091591-logo phisoft.png');
/*!40000 ALTER TABLE `Settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `SubMenus`
--

DROP TABLE IF EXISTS `SubMenus`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `SubMenus` (
  `id` int NOT NULL AUTO_INCREMENT,
  `menuId` int DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `route` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `menuId` (`menuId`),
  CONSTRAINT `SubMenus_ibfk_1` FOREIGN KEY (`menuId`) REFERENCES `menus` (`id`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `SubMenus`
--

LOCK TABLES `SubMenus` WRITE;
/*!40000 ALTER TABLE `SubMenus` DISABLE KEYS */;
/*!40000 ALTER TABLE `SubMenus` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `TeamSections`
--

DROP TABLE IF EXISTS `TeamSections`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `TeamSections` (
  `id` int NOT NULL AUTO_INCREMENT,
  `type` enum('header','member') COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `subtitle` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `TeamSections`
--

LOCK TABLES `TeamSections` WRITE;
/*!40000 ALTER TABLE `TeamSections` DISABLE KEYS */;
/*!40000 ALTER TABLE `TeamSections` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `themes`
--

DROP TABLE IF EXISTS `themes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `themes` (
  `id` int NOT NULL AUTO_INCREMENT,
  `website_id` int NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `schema` text COLLATE utf8mb4_unicode_ci,
  `is_active` tinyint(1) DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `slug` (`slug`),
  KEY `website_id` (`website_id`),
  CONSTRAINT `themes_ibfk_1` FOREIGN KEY (`website_id`) REFERENCES `websites` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `themes`
--

LOCK TABLES `themes` WRITE;
/*!40000 ALTER TABLE `themes` DISABLE KEYS */;
INSERT INTO `themes` VALUES (1,1,'psg','psg',NULL,'{\"custom_page\":{\"home\":{\"slider_home\":{\"title\":{\"required\":true,\"type\":\"text\",\"content\":\"\"},\"content\":{\"required\":true,\"type\":\"html\",\"content\":\"\"},\"image\":{\"required\":false,\"type\":\"image\",\"content\":\"\"},\"icon\":{\"required\":false,\"type\":\"image\",\"content\":\"\"},\"link\":{\"required\":false,\"type\":\"url\",\"content\":\"\"}},\"badge_about\":{\"title\":{\"required\":true,\"type\":\"text\",\"content\":\"\"},\"content\":{\"required\":false,\"type\":\"html\",\"content\":\"\"},\"image\":{\"required\":false,\"type\":\"image\",\"content\":\"\"},\"icon\":{\"required\":false,\"type\":\"image\",\"content\":\"\"},\"link\":{\"required\":false,\"type\":\"url\",\"content\":\"\"}},\"about_PSG\":{\"title\":{\"required\":true,\"type\":\"text\",\"content\":\"\"},\"content\":{\"required\":true,\"type\":\"html\",\"content\":\"\"},\"image\":{\"required\":true,\"type\":\"image\",\"content\":\"\"},\"icon\":{\"required\":false,\"type\":\"image\",\"content\":\"\"},\"link\":{\"required\":false,\"type\":\"url\",\"content\":\"\"}},\"about_visi\":{\"title\":{\"required\":true,\"type\":\"text\",\"content\":\"\"},\"content\":{\"required\":true,\"type\":\"html\",\"content\":\"\"},\"image\":{\"required\":false,\"type\":\"image\",\"content\":\"\"},\"icon\":{\"required\":false,\"type\":\"image\",\"content\":\"\"},\"link\":{\"required\":false,\"type\":\"url\",\"content\":\"\"}},\"About_PSG\":{},\"pilar_badge\":{},\"pilar\":{},\"pilar_items\":{},\"client_title\":{},\"client_image\":{},\"anak_perusahaan_badge\":{},\"anak_perusahaan_title\":{},\"anak_perusahaan\":{},\"anak_perusahaan_product_1\":{},\"anak_perusahaan_product_2\":{},\"gallery_grid\":{},\"contact_info_badge\":{},\"contact_info_main\":{},\"contact_form_badge\":{\"content\":{\"type\":\"text\",\"required\":true}},\"contact_form_title\":{\"content\":{\"type\":\"text\",\"required\":true}},\"contact_form_button\":{\"content\":{\"type\":\"text\",\"required\":true}},\"cta_section\":{\"content\":{\"type\":\"text\",\"required\":true}},\"contact_info_address\":{\"content\":{\"type\":\"html\",\"required\":true}},\"contact_info_hours\":{\"content\":{\"type\":\"html\",\"required\":true}},\"footer\":{\"content\":{\"type\":\"text\",\"required\":true}},\"slider_primary_button\":{\"content\":{\"type\":\"text\",\"required\":true}},\"slider_secondary_button\":{\"content\":{\"type\":\"text\",\"required\":true}},\"stats\":{\"content\":{\"type\":\"text\",\"required\":true}},\"footer_1\":{\"content\":{\"type\":\"text\",\"required\":true}},\"footer_info\":{\"content\":{\"type\":\"text\",\"required\":true}},\"footer_social\":{\"content\":{\"type\":\"text\",\"required\":true}},\"footer_bottom\":{\"content\":{\"type\":\"text\",\"required\":true}},\"footer_info_hours\":{\"content\":{\"type\":\"text\",\"required\":true}},\"contact_info_support\":{\"content\":{\"type\":\"html\",\"required\":true}},\"anak_perusahaan_product_3\":{\"content\":{\"type\":\"text\",\"required\":true}},\"anak_perusahaan_product_4\":{\"content\":{\"type\":\"text\",\"required\":true}},\"stats_bg\":{\"content\":{\"type\":\"text\",\"required\":true}}},\"about\":{}}}',1,'2025-07-16 13:17:09','2025-07-17 06:24:50');
/*!40000 ALTER TABLE `themes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `Users`
--

DROP TABLE IF EXISTS `Users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `username` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'user',
  `avatar` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'https://i.pravatar.cc/100',
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  `isSuperAdmin` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `Users`
--

LOCK TABLES `Users` WRITE;
/*!40000 ALTER TABLE `Users` DISABLE KEYS */;
INSERT INTO `Users` VALUES (1,'admin','admin','admin@psggroup.id','$2b$10$ufhyw.PzKVhfEXKyQgiu3u6sUtJIvOM2jVWq./NNMy0S33vBaBTke','admin','https://i.pravatar.cc/100','2025-07-16 14:46:03','2025-07-16 14:46:03',1);
/*!40000 ALTER TABLE `Users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ValueItems`
--

DROP TABLE IF EXISTS `ValueItems`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ValueItems` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `label` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ValueItems`
--

LOCK TABLES `ValueItems` WRITE;
/*!40000 ALTER TABLE `ValueItems` DISABLE KEYS */;
/*!40000 ALTER TABLE `ValueItems` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `VisiMisis`
--

DROP TABLE IF EXISTS `VisiMisis`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `VisiMisis` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `subtitle` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `visi` text COLLATE utf8mb4_unicode_ci,
  `misi` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  `stats` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin,
  PRIMARY KEY (`id`),
  CONSTRAINT `visimisis_chk_1` CHECK (json_valid(`misi`)),
  CONSTRAINT `visimisis_chk_2` CHECK (json_valid(`stats`))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `VisiMisis`
--

LOCK TABLES `VisiMisis` WRITE;
/*!40000 ALTER TABLE `VisiMisis` DISABLE KEYS */;
/*!40000 ALTER TABLE `VisiMisis` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `websites`
--

DROP TABLE IF EXISTS `websites`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `websites` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_id` int DEFAULT NULL,
  `subdomain` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `site_title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `site_description` text COLLATE utf8mb4_unicode_ci,
  `admin_email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `logo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `seo_keywords` text COLLATE utf8mb4_unicode_ci,
  `seo_description` text COLLATE utf8mb4_unicode_ci,
  `rate` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `websites`
--

LOCK TABLES `websites` WRITE;
/*!40000 ALTER TABLE `websites` DISABLE KEYS */;
INSERT INTO `websites` VALUES (1,'psg',1,NULL,'PSG Group',NULL,'A Property and AI Technology Company\n',NULL,NULL,NULL,NULL,NULL,'2025-07-16 13:16:02','2025-08-18 09:41:34');
/*!40000 ALTER TABLE `websites` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `WhyChooseUs`
--

DROP TABLE IF EXISTS `WhyChooseUs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `WhyChooseUs` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `subtitle` text COLLATE utf8mb4_unicode_ci,
  `desc` text COLLATE utf8mb4_unicode_ci,
  `icon` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `type` enum('header','benefit') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `WhyChooseUs`
--

LOCK TABLES `WhyChooseUs` WRITE;
/*!40000 ALTER TABLE `WhyChooseUs` DISABLE KEYS */;
/*!40000 ALTER TABLE `WhyChooseUs` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-10-18 10:45:37
