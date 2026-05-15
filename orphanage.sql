-- MySQL dump 10.13  Distrib 9.6.0, for Win64 (x86_64)
--
-- Host: localhost    Database: orphanage
-- ------------------------------------------------------
-- Server version	9.6.0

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
SET @MYSQLDUMP_TEMP_LOG_BIN = @@SESSION.SQL_LOG_BIN;
SET @@SESSION.SQL_LOG_BIN= 0;

--
-- GTID state at the beginning of the backup 
--

SET @@GLOBAL.GTID_PURGED=/*!80000 '+'*/ 'ce94f514-28da-11f1-a84a-3003c800c8ca:1-273';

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
INSERT INTO `admin` VALUES (3,'admin1','5fTUhHCBmJuBVsmPrhXp4q8hzrqQTYYNQsw=','2026-05-01 06:07:55');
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
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `donations`
--

LOCK TABLES `donations` WRITE;
/*!40000 ALTER TABLE `donations` DISABLE KEYS */;
INSERT INTO `donations` VALUES (1,31,1,'Srivallika',' 9133897449 ','MONEY',2000.00,'Money Donation','Online Payment',0,'','qwret','SUCCESS','2026-05-14 12:26:02'),(2,32,1,'Srivallika',' 9133897449 ','MONEY',50000.00,'Money Donation','Online Payment',0,'','123qweqwer','SUCCESS','2026-05-14 12:26:56'),(3,33,1,'Srivallika',' 9133897449 ','MONEY',34000.00,'Money Donation','Online Payment',0,'','jsdnvjnsdnv ksdkvj','SUCCESS','2026-05-14 12:27:33'),(4,35,1,'Srivallika',' 9133897449 ','ITEM',0.00,'Money Donation','Online Payment',12,'123, abc, hfn, jfnj, tg','ITEM','SUCCESS','2026-05-14 12:28:26'),(5,31,3,'Srivallika',' 9133897449 ','MONEY',123.00,'Money Donation','Online Payment',0,'','sdn','SUCCESS','2026-05-14 12:30:09'),(6,31,3,'Srivallika',' 9133897449 ','MONEY',321.00,'Money Donation','Online Payment',0,'','hjshdf ','SUCCESS','2026-05-14 12:30:38'),(7,32,3,'Srivallika',' 9133897449 ','MONEY',7889.00,'Money Donation','Online Payment',0,'','nhnnn','SUCCESS','2026-05-14 12:31:12'),(8,32,1,'Srivallika',' 9133897449 ','MONEY',0.00,'Money Donation','Online Payment',0,'','123','SUCCESS','2026-05-14 13:06:07'),(9,32,1,'Srivallika',' 9133897449 ','MONEY',0.00,'Money Donation','Online Payment',0,'','123','SUCCESS','2026-05-14 13:06:07'),(10,32,1,'Srivallika',' 9133897449 ','MONEY',0.00,'Money Donation','Online Payment',0,'','123','SUCCESS','2026-05-14 13:06:07'),(11,31,1,'Srivallika',' 9133897449 ','MONEY',12000.00,'Money Donation','Online Payment',0,'','abcd','SUCCESS','2026-05-14 13:08:12'),(12,31,1,'Srivallika',' 9133897449 ','MONEY',0.00,'Money Donation','Online Payment',0,'','1234abc','SUCCESS','2026-05-14 13:14:03'),(13,31,1,'Srivallika',' 9133897449 ','MONEY',0.00,'Money Donation','Online Payment',0,'','xyz','SUCCESS','2026-05-14 13:15:55'),(14,31,1,'null',' null ','MONEY',35000.00,'Money Donation','Online Payment',0,'','12312','Pending','2026-05-14 13:34:48'),(15,33,1,'Srividhya',' 6281591038 ','MONEY',50000.00,'Money Donation','Online Payment',0,'','123gfdsa','Pending','2026-05-14 13:46:44'),(16,31,1,'Srividhya',' 6281591038 ','MONEY',6000.00,'Money Donation','Online Payment',0,'','srividhya','Pending','2026-05-14 16:53:36'),(17,32,1,'Srividhya',' 6281591038 ','ITEM',0.00,'Money Donation','Online Payment',30,'2-256, naminager, hmnk, rangareddy, Telangana ','ITEM','Pending','2026-05-14 16:56:02'),(18,33,1,'Srividhya',' 6281591038 ','MONEY',10000.00,'Money Donation','Online Payment',0,'','123','Pending','2026-05-14 17:04:14'),(19,31,1,'Srividhya',' 6281591038 ','MONEY',12000.00,'Money Donation','Online Payment',0,'','xzy','Pending','2026-05-15 06:45:44'),(20,32,1,'Srividhya',' 6281591038 ','MONEY',52.00,'Money Donation','Online Payment',0,'','xzy','Pending','2026-05-15 09:22:33');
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
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `event`
--

LOCK TABLES `event` WRITE;
/*!40000 ALTER TABLE `event` DISABLE KEYS */;
INSERT INTO `event` VALUES (31,'Food Donation','Food Donation Camp',20000.00,0.00,'2026-05-09 12:10:00','Hanmankonda','UPCOMING',1,'Images/download.png',3,'2026-05-08 01:10:24'),(32,'Midday Meals','Midday meals Donation',30000.00,0.00,'2026-05-10 13:11:00','Warangal','UPCOMING',1,'Images/QR.png',3,'2026-05-08 01:11:01'),(33,'Food','Food Donation camp',40000.00,0.00,'2026-05-08 16:15:00','Hyderabad','UPCOMING',1,'Images/download (1).png',3,'2026-05-08 01:11:52'),(35,'Food Meals','Food Donation',50000.00,0.00,'2026-05-08 12:16:00','KNR','ONGOING',0,'Images/download (1).png',3,'2026-05-08 01:16:56'),(37,'Orphans','Orphange food donation',50000.00,0.00,'2026-05-12 17:30:00','WGL','UPCOMING',1,'Images/download (1).png',3,'2026-05-11 06:31:12'),(38,'Hope for Every Child','Providing food, clothes, and educational support for orphan children to build a brighter future.',10000.00,0.00,'2026-05-11 20:38:00','Warangal','UPCOMING',1,'Images/download.png',3,'2026-05-11 06:36:11'),(39,'Feed the Future','A food donation campaign organized to provide healthy meals for children living in orphanages.',30000.00,0.00,'2026-05-15 09:30:00','Hyd','UPCOMING',1,'Images/QR.png',3,'2026-05-11 06:37:10'),(40,'Smile Donation Drive','Collecting donations to support orphan children with daily essentials, education, and healthcare.',10000.00,0.00,'2026-05-11 17:37:00','India','ONGOING',1,'Images/download.png',3,'2026-05-11 06:38:00');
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
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user`
--

LOCK TABLES `user` WRITE;
/*!40000 ALTER TABLE `user` DISABLE KEYS */;
INSERT INTO `user` VALUES (1,'Srividhya','reddysrividhya29@gmail.com','6281591031','09876','Hyderabad','2026-04-27 10:13:00'),(3,'Srivallika','reddysrivalili414@gmail.com','9133897449','12345678','Hnk','2026-04-27 10:21:03'),(5,'Srikanth','srikanth23@gmail.com','5686948639','1234','knr','2026-04-27 11:00:00'),(7,'sandeep','sandeep23@gmail.com','9325353576','1234','hnk','2026-04-28 12:23:41'),(8,'sri ','sri123@gamil.com','9754254567','1234567','hyd','2026-05-01 06:33:44'),(9,'asd','asd@gmail.com','12345678098','1234','sdfgh','2026-05-01 07:34:04'),(10,'sai','sai126@gmail.com','6587658765','123','hyd','2026-05-07 10:16:46'),(11,'sindhu ','sindhu2345@gmail.com','98365782975','123456','hyd','2026-05-11 12:28:38'),(12,'sindhu ','sindhu23453@gmail.com','983657829753','123456','hyd','2026-05-11 12:30:36');
/*!40000 ALTER TABLE `user` ENABLE KEYS */;
UNLOCK TABLES;
SET @@SESSION.SQL_LOG_BIN = @MYSQLDUMP_TEMP_LOG_BIN;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-05-15 15:29:16
