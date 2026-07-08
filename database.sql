CREATE DATABASE  IF NOT EXISTS `myflat` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `myflat`;
-- MySQL dump 10.13  Distrib 8.0.42, for Win64 (x86_64)
--
-- Host: localhost    Database: myflat
-- ------------------------------------------------------
-- Server version	8.0.42

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `admin`
--

DROP TABLE IF EXISTS `admin`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admin` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `password_hash` text,
  `phone` varchar(15) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admin`
--

LOCK TABLES `admin` WRITE;
/*!40000 ALTER TABLE `admin` DISABLE KEYS */;
INSERT INTO `admin` VALUES (1,'John Doe','admin@myflat.com','$2b$10$Vxo4X43S4Wq5PLpFPTCPfOAW5i31HcseksCs3sqkwVt/HmrObP.Fu','9876543210');
/*!40000 ALTER TABLE `admin` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `announcements`
--

DROP TABLE IF EXISTS `announcements`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `announcements` (
  `id` int NOT NULL AUTO_INCREMENT,
  `poster_id` int DEFAULT NULL,
  `poster_role` enum('admin','associate') DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `message` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `name` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `announcements`
--

LOCK TABLES `announcements` WRITE;
/*!40000 ALTER TABLE `announcements` DISABLE KEYS */;
INSERT INTO `announcements` VALUES (6,1,'admin','figrjgt','dyheyh','2025-06-18 14:56:24','John Doe'),(7,1,'admin','gfm','vgj','2025-06-18 15:04:51','John Doe');
/*!40000 ALTER TABLE `announcements` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `event_participants`
--

DROP TABLE IF EXISTS `event_participants`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `event_participants` (
  `id` int NOT NULL AUTO_INCREMENT,
  `event_id` int NOT NULL,
  `resident_id` int NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `flat_no` varchar(10) DEFAULT NULL,
  `block` varchar(10) DEFAULT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `joined_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `event_id` (`event_id`),
  CONSTRAINT `event_participants_ibfk_1` FOREIGN KEY (`event_id`) REFERENCES `events` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `event_participants`
--

LOCK TABLES `event_participants` WRITE;
/*!40000 ALTER TABLE `event_participants` DISABLE KEYS */;
INSERT INTO `event_participants` VALUES (3,4,16,'vishal','B102','B','9376586555','vishal@myflat.com','2025-06-19 10:35:49'),(4,8,9,'testuser4','B12','B','5648637063','testuser4@myflat.com','2025-06-19 10:37:29'),(6,5,6,'john','A202','A','9456734893','john@myflat.com','2025-06-19 11:27:41'),(7,7,16,'vishal','B102','B','9376586555','vishal@myflat.com','2025-06-19 11:34:42'),(8,5,16,'vishal','B102','B','9376586555','vishal@myflat.com','2025-06-19 11:34:44');
/*!40000 ALTER TABLE `event_participants` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `events`
--

DROP TABLE IF EXISTS `events`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `events` (
  `id` int NOT NULL AUTO_INCREMENT,
  `poster_id` int DEFAULT NULL,
  `poster_role` enum('admin','associate') DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `message` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `event_date` date DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `events`
--

LOCK TABLES `events` WRITE;
/*!40000 ALTER TABLE `events` DISABLE KEYS */;
INSERT INTO `events` VALUES (3,1,'admin','ghdd','gggg','2025-06-18 16:10:24','2025-06-19'),(4,1,'admin','dhg','gjffj','2025-06-18 16:45:55','2025-06-28'),(5,1,'admin','rhg','tug','2025-06-18 16:46:42','2025-06-30'),(6,1,'admin','ggg','bbg','2025-06-18 18:01:08','2026-01-23'),(7,1,'admin','ghd','yhg','2025-06-18 18:01:26','2025-06-24'),(8,1,'admin','thh','futu','2025-06-18 18:02:54','2025-06-30');
/*!40000 ALTER TABLE `events` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `monthly_payments`
--

DROP TABLE IF EXISTS `monthly_payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `monthly_payments` (
  `id` int NOT NULL AUTO_INCREMENT,
  `resident_id` int DEFAULT NULL,
  `due_id` int DEFAULT NULL,
  `month` varchar(7) NOT NULL,
  `status` enum('Paid','Unpaid') DEFAULT 'Unpaid',
  `paid_on` datetime DEFAULT NULL,
  `receipt_url` text,
  `maintenance_amount` decimal(10,2) DEFAULT '0.00',
  `electricity_bill` decimal(10,2) DEFAULT '0.00',
  `water_bill` decimal(10,2) DEFAULT '0.00',
  `total` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_monthly_resident` (`resident_id`),
  KEY `fk_monthly_due` (`due_id`),
  CONSTRAINT `fk_monthly_due` FOREIGN KEY (`due_id`) REFERENCES `resident_fees` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_monthly_resident` FOREIGN KEY (`resident_id`) REFERENCES `residents` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `monthly_payments`
--

LOCK TABLES `monthly_payments` WRITE;
/*!40000 ALTER TABLE `monthly_payments` DISABLE KEYS */;
INSERT INTO `monthly_payments` VALUES (1,6,2,'2025-03','Paid','2025-06-19 14:35:45','manual-entry',800.00,1200.00,100.00,2100.00),(2,7,3,'2025-03','Unpaid',NULL,NULL,1000.00,950.00,150.00,2100.00),(3,9,4,'2025-03','Paid','2025-06-19 17:09:36','manual-entry',1290.00,1260.00,100.00,2650.00),(4,6,2,'2025-04','Paid','2025-06-19 16:57:02','manual-entry',700.00,1200.00,100.00,2000.00),(5,7,3,'2025-04','Unpaid',NULL,NULL,1000.00,950.00,150.00,2100.00),(6,9,4,'2025-04','Paid','2025-06-19 16:07:11','manual-entry',1290.00,1260.00,100.00,2650.00);
/*!40000 ALTER TABLE `monthly_payments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `monthly_tenant_payments`
--

DROP TABLE IF EXISTS `monthly_tenant_payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `monthly_tenant_payments` (
  `id` int NOT NULL AUTO_INCREMENT,
  `tenant_id` int NOT NULL,
  `resident_id` int DEFAULT NULL,
  `due_id` int DEFAULT NULL,
  `month` varchar(7) NOT NULL,
  `status` enum('Paid','Unpaid') DEFAULT 'Unpaid',
  `paid_on` datetime DEFAULT NULL,
  `receipt_url` text,
  `rent` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_mtp_tenant` (`tenant_id`),
  KEY `fk_mtp_resident` (`resident_id`),
  KEY `fk_mtp_due` (`due_id`),
  CONSTRAINT `fk_mtp_due` FOREIGN KEY (`due_id`) REFERENCES `tenant_fees` (`id`),
  CONSTRAINT `fk_mtp_resident` FOREIGN KEY (`resident_id`) REFERENCES `residents` (`id`),
  CONSTRAINT `fk_mtp_tenant` FOREIGN KEY (`tenant_id`) REFERENCES `tenant_fees` (`tenant_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `monthly_tenant_payments`
--

LOCK TABLES `monthly_tenant_payments` WRITE;
/*!40000 ALTER TABLE `monthly_tenant_payments` DISABLE KEYS */;
INSERT INTO `monthly_tenant_payments` VALUES (2,9,NULL,2,'2025-06','Paid','2025-06-19 12:36:47','manual-entry',NULL),(3,9,NULL,2,'2025-07','Paid','2025-06-19 12:34:11','manual-entry',NULL),(4,9,NULL,2,'2025-08','Paid','2025-06-19 12:33:26','manual-entry',NULL),(9,9,NULL,2,'2025-04','Paid','2025-06-19 17:13:37','manual-entry',12000.00),(10,9,NULL,2,'2025-05','Paid','2025-06-19 17:09:17','manual-entry',10000.00);
/*!40000 ALTER TABLE `monthly_tenant_payments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `request_types`
--

DROP TABLE IF EXISTS `request_types`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `request_types` (
  `id` int NOT NULL AUTO_INCREMENT,
  `category` enum('Repair','Complaint') NOT NULL,
  `name` varchar(100) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `request_types`
--

LOCK TABLES `request_types` WRITE;
/*!40000 ALTER TABLE `request_types` DISABLE KEYS */;
INSERT INTO `request_types` VALUES (1,'Repair','Wall Cracks');
/*!40000 ALTER TABLE `request_types` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `requests`
--

DROP TABLE IF EXISTS `requests`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `requests` (
  `id` int NOT NULL AUTO_INCREMENT,
  `resident_id` int DEFAULT NULL,
  `category` enum('Repair','Complaint') DEFAULT NULL,
  `description` text,
  `status` enum('Open','In Progress','Closed') DEFAULT 'Open',
  `image_url` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `type_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_requests_resident` (`resident_id`),
  KEY `fk_requests_type` (`type_id`),
  CONSTRAINT `fk_requests_resident` FOREIGN KEY (`resident_id`) REFERENCES `residents` (`id`),
  CONSTRAINT `fk_requests_type` FOREIGN KEY (`type_id`) REFERENCES `request_types` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `requests`
--

LOCK TABLES `requests` WRITE;
/*!40000 ALTER TABLE `requests` DISABLE KEYS */;
INSERT INTO `requests` VALUES (2,16,'Repair','gghth','Closed',NULL,'2025-06-19 09:59:20',1),(3,16,'Repair','fggyhy6uygghh','In Progress',NULL,'2025-06-19 09:59:39',1);
/*!40000 ALTER TABLE `requests` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `resident_fees`
--

DROP TABLE IF EXISTS `resident_fees`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `resident_fees` (
  `id` int NOT NULL AUTO_INCREMENT,
  `resident_id` int DEFAULT NULL,
  `maintenance_amount` decimal(10,2) DEFAULT '0.00',
  `electricity_bill` decimal(10,2) DEFAULT '0.00',
  `water_bill` decimal(10,2) DEFAULT '0.00',
  `total` decimal(10,2) GENERATED ALWAYS AS (((`maintenance_amount` + `electricity_bill`) + `water_bill`)) STORED,
  PRIMARY KEY (`id`),
  UNIQUE KEY `resident_id` (`resident_id`),
  CONSTRAINT `fk_fees_resident` FOREIGN KEY (`resident_id`) REFERENCES `residents` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `resident_fees`
--

LOCK TABLES `resident_fees` WRITE;
/*!40000 ALTER TABLE `resident_fees` DISABLE KEYS */;
INSERT INTO `resident_fees` (`id`, `resident_id`, `maintenance_amount`, `electricity_bill`, `water_bill`) VALUES (2,6,700.00,1200.00,100.00),(3,7,1000.00,950.00,150.00),(4,9,1290.00,1260.00,100.00),(5,16,500.00,200.00,100.00);
/*!40000 ALTER TABLE `resident_fees` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `residents`
--

DROP TABLE IF EXISTS `residents`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `residents` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL,
  `flat_no` varchar(10) DEFAULT NULL,
  `block` varchar(10) DEFAULT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `password_hash` text,
  `role` enum('resident','associate','tenant') DEFAULT 'resident',
  `owner_id` int DEFAULT NULL,
  `owner_name` varchar(255) DEFAULT NULL,
  `owner_phone` varchar(15) DEFAULT NULL,
  `owner_email` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `phone` (`phone`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `residents`
--

LOCK TABLES `residents` WRITE;
/*!40000 ALTER TABLE `residents` DISABLE KEYS */;
INSERT INTO `residents` VALUES (6,'john','A202','A','9456734893','john@myflat.com','$2b$10$/nxJLLMMPoYe6TV61V9PFuRJoVvDLCEpAvm2eBwTsjm7aKkG7oSVC','resident',NULL,NULL,NULL,NULL),(7,'mike','G10','G','6745903467','mike@myflat.com','$2b$10$W39Bph5HNx8hIGdSJXEQBuYY9IdcjcCiaJ3ZmIjg5mY3pqyvfj.si','associate',NULL,NULL,NULL,NULL),(9,'testuser4','B12','B','5648637063','testuser4@myflat.com','$2b$10$P3drXDhvyu/IDRXXcZGoX.tDKJVKY7g/q.7NM1Fp5YsvsqMa716re','tenant',7,'mike','6745903467','mike@myflat.com'),(10,'testuser5','G11','G','6844567964','testuser5@myflat.com','$2b$10$G7OaHGilcaR5CH8sagYJtudmpRUxdqjlHKKKDNRkB9DsI06xAVLh2','tenant',7,'mike','6745903467','mike@myflat.com'),(11,'testuser6','B10','B','4567234574','testuser6@myflat.com','$2b$10$7iop37yt5.SY6taIaJBgHOGSUipaPNicIGEA5VPKEYxoFjAm9Ajfq','tenant',NULL,'mike','6745903467','mike@myflat.com'),(13,'prathy','A120','A','9988776655','prathy@myflat.com','$2b$10$CNonGGufPQUzqGZ6Aj37SeVDz62rOEyMSyYwfAigE93Hy2X8jqcY2','resident',NULL,NULL,NULL,NULL),(16,'vishal','B102','B','9376586555','vishal@myflat.com','$2b$10$sw1ttC.c6dGEbr074k30cOgLYwZmd09jUkcdGWN6mB1EvxI6HgBUy','resident',NULL,NULL,NULL,NULL),(17,'hema','C10','C','9944142856','hema@myflat.com','$2b$10$sa9BmobSUCIYXcBfl8YxlOPzm1uMY9fS6d1CJDWlYeD/x1Q7JTD0G','resident',NULL,NULL,NULL,NULL),(18,'testi','101','E','1236548901','hello@gmail.com','$2b$10$76v1J3S5UooF2H.tXvSsuudl58aW5WB7Ljt5NmSN840RWYudlHcL6','tenant',NULL,'mike','6745903467','mike@myflat.com');
/*!40000 ALTER TABLE `residents` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `residents_history`
--

DROP TABLE IF EXISTS `residents_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `residents_history` (
  `id` int NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `flat_no` varchar(10) DEFAULT NULL,
  `block` varchar(10) DEFAULT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `role` enum('resident','associate','tenant') DEFAULT 'resident',
  `owner_id` int DEFAULT NULL,
  `owner_name` varchar(255) DEFAULT NULL,
  `owner_phone` varchar(15) DEFAULT NULL,
  `owner_email` varchar(255) DEFAULT NULL,
  `moved_out_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `residents_history`
--

LOCK TABLES `residents_history` WRITE;
/*!40000 ALTER TABLE `residents_history` DISABLE KEYS */;
INSERT INTO `residents_history` VALUES (1,'John Doe','A101','Block A','9876543210','john@example.com','resident',-1,NULL,NULL,NULL,'2025-06-17 20:07:06'),(2,'Hemasre E','A101','Block A','9443961576','hema@myflat.com','resident',NULL,NULL,NULL,NULL,'2025-06-17 20:17:19'),(3,'Vasudha','A102','Block A','9944142856','vasu@myflat.com','tenant',1,'eswar','8012053234','eswar@gmail.com','2025-06-17 20:35:27'),(5,'Alice','A103','Block A','9940142856','alice@myflat.com','associate',NULL,NULL,NULL,NULL,'2025-06-17 20:17:28'),(8,'testuser4','B12','B','8654389753','testuser4@myflat.com','resident',NULL,'mike','6745903467','mike@myflat.com','2025-06-17 20:43:36'),(12,'gd','gh','rr','adcdefghij','gh','resident',NULL,NULL,NULL,NULL,'2025-06-19 16:15:47');
/*!40000 ALTER TABLE `residents_history` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tenant_fees`
--

DROP TABLE IF EXISTS `tenant_fees`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tenant_fees` (
  `id` int NOT NULL AUTO_INCREMENT,
  `tenant_id` int NOT NULL,
  `resident_id` int NOT NULL,
  `rent` decimal(10,2) DEFAULT '0.00',
  PRIMARY KEY (`id`),
  UNIQUE KEY `tenant_id` (`tenant_id`),
  KEY `fk_tenant_resident` (`resident_id`),
  CONSTRAINT `fk_tenant_resident` FOREIGN KEY (`resident_id`) REFERENCES `residents` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tenant_fees`
--

LOCK TABLES `tenant_fees` WRITE;
/*!40000 ALTER TABLE `tenant_fees` DISABLE KEYS */;
INSERT INTO `tenant_fees` VALUES (2,9,7,8000.00);
/*!40000 ALTER TABLE `tenant_fees` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-06-19 17:50:58
