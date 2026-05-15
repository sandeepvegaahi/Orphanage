CREATE DATABASE  IF NOT EXISTS `orphanage` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `orphanage`;
-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: orphanage
-- ------------------------------------------------------
-- Server version	8.0.37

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
  `admin_id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`admin_id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admin`
--

LOCK TABLES `admin` WRITE;
/*!40000 ALTER TABLE `admin` DISABLE KEYS */;
INSERT INTO `admin` VALUES (3,'admin1','5fTUhHCBmJuBVsmPrhXp4q8hzrqQTYYNQsw=','2026-05-01 11:37:55');
/*!40000 ALTER TABLE `admin` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `donations`
--

DROP TABLE IF EXISTS `donations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `donations` (
  `donation_id` int NOT NULL AUTO_INCREMENT,
  `event_id` int NOT NULL,
  `user_id` int DEFAULT NULL,
  `donor_name` varchar(100) DEFAULT NULL,
  `mobile` varchar(15) DEFAULT NULL,
  `donation_type` enum('MONEY','ITEM') NOT NULL,
  `amount` decimal(12,2) DEFAULT NULL,
  `item_category` varchar(50) DEFAULT NULL,
  `item_description` text,
  `quantity` int DEFAULT NULL,
  `address` text,
  `payment_proof` varchar(255) DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`donation_id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `donations`
--

LOCK TABLES `donations` WRITE;
/*!40000 ALTER TABLE `donations` DISABLE KEYS */;
INSERT INTO `donations` VALUES (1,31,1,'Srivallika',' 9133897449 ','MONEY',2000.00,'Money Donation','Online Payment',0,'','qwret','PENDING','2026-05-14 06:56:02'),(2,32,1,'Srivallika',' 9133897449 ','MONEY',50000.00,'Money Donation','Online Payment',0,'','123qweqwer','PENDING','2026-05-14 06:56:56'),(3,33,1,'Srivallika',' 9133897449 ','MONEY',34000.00,'Money Donation','Online Payment',0,'','jsdnvjnsdnv ksdkvj','PENDING','2026-05-14 06:57:33'),(4,35,1,'Srivallika',' 9133897449 ','ITEM',0.00,'Money Donation','Online Payment',12,'123, abc, hfn, jfnj, tg','ITEM','PENDING','2026-05-14 06:58:26'),(5,31,3,'Srivallika',' 9133897449 ','MONEY',123.00,'Money Donation','Online Payment',0,'','sdn','SUCCESS','2026-05-14 07:00:09'),(6,31,3,'Srivallika',' 9133897449 ','MONEY',321.00,'Money Donation','Online Payment',0,'','hjshdf ','REJECT','2026-05-14 07:00:38'),(7,32,3,'Srivallika',' 9133897449 ','MONEY',7889.00,'Money Donation','Online Payment',0,'','nhnnn','SUCCESS','2026-05-14 07:01:12'),(10,1,1,'Srivallika',' 9133897449 ','MONEY',2000.00,'Money Donation','Online Payment',0,'','qwret','SUCCESS','2026-05-14 06:56:02'),(12,32,1,'Srivallika',' 9133897449 ','MONEY',50000.00,'Money Donation','Online Payment',0,'','123qweqwer','SUCCESS','2026-05-14 06:56:56'),(13,33,1,'Srivallika',' 9133897449 ','MONEY',34000.00,'Money Donation','Online Payment',0,'','jsdnvjnsdnv ksdkvj','SUCCESS','2026-05-14 06:57:33'),(14,35,1,'Srivallika',' 9133897449 ','ITEM',0.00,'Money Donation','Online Payment',12,'123, abc, hfn, jfnj, tg','ITEM','SUCCESS','2026-05-14 06:58:26');
/*!40000 ALTER TABLE `donations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `event`
--

DROP TABLE IF EXISTS `event`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `event` (
  `event_id` int NOT NULL AUTO_INCREMENT,
  `event_name` varchar(150) NOT NULL,
  `description` text,
  `budget` decimal(12,2) NOT NULL,
  `collected_amount` decimal(12,2) DEFAULT '0.00',
  `event_date` datetime NOT NULL,
  `location` varchar(255) DEFAULT NULL,
  `status` enum('UPCOMING','ONGOING','COMPLETED') DEFAULT 'UPCOMING',
  `is_active` tinyint(1) DEFAULT '1',
  `qr_code_path` varchar(255) DEFAULT NULL,
  `created_by` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`event_id`),
  KEY `created_by` (`created_by`),
  CONSTRAINT `event_ibfk_1` FOREIGN KEY (`created_by`) REFERENCES `admin` (`admin_id`)
) ENGINE=InnoDB AUTO_INCREMENT=52 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `event`
--

LOCK TABLES `event` WRITE;
/*!40000 ALTER TABLE `event` DISABLE KEYS */;
INSERT INTO `event` VALUES (31,'Food Donation','Food Donation Camp',20000.00,123.00,'2026-05-09 12:10:00','Hanmankonda','COMPLETED',0,'Images/download.png',3,'2026-05-08 06:40:24'),(32,'Midday Meals','Midday meals Donation',1000.00,57889.00,'2026-05-10 13:11:00','Warangal','COMPLETED',0,'Images/QR.png',3,'2026-05-08 06:41:01'),(35,'Food Meals','Food Donation',50000.00,0.00,'2026-05-08 12:16:00','KNR','COMPLETED',0,'Images/download (1).png',3,'2026-05-08 06:46:56'),(37,'Orphans','Orphange food donation',50000.00,0.00,'2026-05-12 17:30:00','WGL','COMPLETED',0,'Images/download (1).png',3,'2026-05-11 12:01:12'),(38,'Hope for Every Child','Providing food, clothes, and educational support for orphan children to build a brighter future.',10000.00,0.00,'2026-05-11 20:38:00','Warangal','COMPLETED',0,'Images/download.png',3,'2026-05-11 12:06:11'),(39,'Feed the Future','A food donation campaign organized to provide healthy meals for children living in orphanages.',30000.00,0.00,'2026-05-13 09:30:00','Hyd','COMPLETED',0,'Images/QR.png',3,'2026-05-11 12:07:10'),(40,'Smile Donation Drive','Collecting donations to support orphan children with daily essentials, education, and healthcare.',10000.00,0.00,'2026-05-11 17:37:00','India','COMPLETED',0,'Images/download.png',3,'2026-05-11 12:08:00'),(46,'Education Support Drive','fbhh',80000.00,0.00,'2026-05-14 15:42:00','Hyderabad','COMPLETED',0,'Images/download.png',3,'2026-05-14 10:12:59'),(50,'foods','bghvhjbb',90000.00,0.00,'2026-05-15 17:14:00','bhjkbh','UPCOMING',1,'Images/download.png',3,'2026-05-14 11:44:40');
/*!40000 ALTER TABLE `event` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user` (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `mobile` varchar(15) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `address` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `email` (`email`),
  UNIQUE KEY `mobile` (`mobile`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user`
--

LOCK TABLES `user` WRITE;
/*!40000 ALTER TABLE `user` DISABLE KEYS */;
INSERT INTO `user` VALUES (1,'Srividhya','reddysrividhya29@gmail.com','6281591038','12345','Hyderabad','2026-04-27 04:43:00'),(3,'Srivallika','reddysrivalili414@gmail.com','9133897449','12345678','Hnk','2026-04-27 04:51:03'),(5,'Srikanth','srikanth23@gmail.com','5686948639','1234','knr','2026-04-27 05:30:00'),(7,'sandeep','sandeep23@gmail.com','9325353576','1234','hnk','2026-04-28 06:53:41'),(8,'sri ','sri123@gamil.com','9754254567','1234567','hyd','2026-05-01 01:03:44'),(9,'asd','asd@gmail.com','12345678098','1234','sdfgh','2026-05-01 02:04:04');
/*!40000 ALTER TABLE `user` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-05-15 15:23:02
