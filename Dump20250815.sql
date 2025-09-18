-- MySQL dump 10.13  Distrib 8.0.30, for Win64 (x86_64)
--
-- Host: localhost    Database: mydb
-- ------------------------------------------------------
-- Server version	8.0.30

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
-- Table structure for table `available_times`
--

DROP TABLE IF EXISTS `available_times`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `available_times` (
  `idavailable` int NOT NULL AUTO_INCREMENT,
  `day_of_week` enum('Satrday','Sunday','Monday','Tuesday','Wednsday','Thursday') NOT NULL,
  `from_time` time NOT NULL,
  `to_time` time NOT NULL,
  `user_iduser` int NOT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`idavailable`,`user_iduser`),
  UNIQUE KEY `idavailable_UNIQUE` (`idavailable`),
  KEY `fk_available_user1_idx` (`user_iduser`),
  CONSTRAINT `fk_available_user1` FOREIGN KEY (`user_iduser`) REFERENCES `user` (`iduser`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `available_times`
--

LOCK TABLES `available_times` WRITE;
/*!40000 ALTER TABLE `available_times` DISABLE KEYS */;
INSERT INTO `available_times` VALUES (1,'Sunday','10:00:00','14:00:00',20,'2025-07-12 17:51:31','2025-07-12 17:51:31'),(2,'Sunday','10:00:00','14:00:00',20,'2025-08-03 21:08:36','2025-08-03 21:08:36'),(3,'Monday','09:00:00','14:00:00',20,'2025-08-03 21:08:36','2025-08-03 21:08:36'),(4,'Tuesday','09:00:00','14:00:00',20,'2025-08-03 21:08:36','2025-08-03 21:08:36'),(5,'Sunday','10:00:00','14:00:00',19,'2025-08-13 19:27:13','2025-08-13 19:27:13'),(6,'Monday','09:00:00','14:00:00',19,'2025-08-13 19:27:13','2025-08-13 19:27:13'),(7,'Tuesday','09:00:00','14:00:00',19,'2025-08-13 19:27:13','2025-08-13 19:27:13');
/*!40000 ALTER TABLE `available_times` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `children`
--

DROP TABLE IF EXISTS `children`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `children` (
  `idchildren` int NOT NULL,
  `first_name` varchar(45) NOT NULL,
  `last_name` varchar(45) NOT NULL,
  `birth_date` datetime NOT NULL,
  `gender` enum('Male','Female') NOT NULL,
  `parents_idparents` int DEFAULT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`idchildren`),
  UNIQUE KEY `idchildren_UNIQUE` (`idchildren`) USING BTREE,
  KEY `fk_children_parents_idx` (`parents_idparents`) USING BTREE,
  CONSTRAINT `children_ibfk_1` FOREIGN KEY (`parents_idparents`) REFERENCES `parents` (`idparents`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `children`
--

LOCK TABLES `children` WRITE;
/*!40000 ALTER TABLE `children` DISABLE KEYS */;
INSERT INTO `children` VALUES (122246789,'Dana','Ramez','2002-02-02 00:00:00','Female',2,'2025-08-04 21:50:48','2025-08-04 21:50:48'),(122256789,'Dana','Ramez','2002-02-02 00:00:00','Female',1,'2025-07-25 18:35:27','2025-07-25 18:35:27'),(123456789,'Dana','Ramez','2002-02-01 22:00:00','Female',NULL,'2025-07-25 18:06:08','2025-07-25 18:06:08');
/*!40000 ALTER TABLE `children` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `criteria`
--

DROP TABLE IF EXISTS `criteria`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `criteria` (
  `idcriteria` int unsigned NOT NULL,
  `score` int NOT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  `criteria` int NOT NULL AUTO_INCREMENT,
  `children_idchildren` int NOT NULL,
  `children_partents_idpartents` int NOT NULL,
  `children_packeges_idpackeges` int NOT NULL,
  `children_initial_assessment_idinitial_assessment` int NOT NULL,
  `children_initial_assessment_user_iduser` int NOT NULL,
  PRIMARY KEY (`idcriteria`,`children_idchildren`,`children_partents_idpartents`,`children_packeges_idpackeges`,`children_initial_assessment_idinitial_assessment`,`children_initial_assessment_user_iduser`),
  UNIQUE KEY `criteria_UNIQUE` (`criteria`),
  KEY `fk_criteria_children1_idx` (`children_idchildren`,`children_partents_idpartents`,`children_packeges_idpackeges`,`children_initial_assessment_idinitial_assessment`,`children_initial_assessment_user_iduser`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `criteria`
--

LOCK TABLES `criteria` WRITE;
/*!40000 ALTER TABLE `criteria` DISABLE KEYS */;
/*!40000 ALTER TABLE `criteria` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `initial_assessment`
--

DROP TABLE IF EXISTS `initial_assessment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `initial_assessment` (
  `idinitial_assessment` int NOT NULL AUTO_INCREMENT,
  `assement_date` datetime NOT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime DEFAULT NULL,
  `notes` longtext NOT NULL,
  `user_iduser` int NOT NULL,
  PRIMARY KEY (`idinitial_assessment`,`user_iduser`),
  UNIQUE KEY `idinitial_assessment_UNIQUE` (`idinitial_assessment`),
  KEY `fk_initial_assessment_user1_idx` (`user_iduser`),
  CONSTRAINT `fk_initial_assessment_user1` FOREIGN KEY (`user_iduser`) REFERENCES `user` (`iduser`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `initial_assessment`
--

LOCK TABLES `initial_assessment` WRITE;
/*!40000 ALTER TABLE `initial_assessment` DISABLE KEYS */;
/*!40000 ALTER TABLE `initial_assessment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `migrations` (
  `name` varchar(255) COLLATE utf8mb3_unicode_ci NOT NULL,
  PRIMARY KEY (`name`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES ('20250630192553-add-password-phone-fields.js'),('20250630192724-add-password-phone-fields.js'),('20250630194244-update-user-model.js'),('20250630194251-update-user-model.js'),('20250630195230-update-user-model.js'),('20250630195446-update-user-model.js'),('20250630195555-update-user-model.js'),('20250630195644-update-user-model.js'),('20250630201820-update-user-model.js'),('20250704173332-update-specializtion-model.js'),('20250704173553-create-specializtion.js'),('20250704173738-create-specializtion.js'),('20250704173857-create-specializtion.js'),('20250704175437-create-specializtion.js'),('20250704175515-create-specializtion.js'),('20250704180018-add-specialization-table.js'),('20250704180023-add-specialization-table.js'),('20250704180034-add-specialization-table.js'),('20250704184609-add-specialization-table.js'),('20250704184701-alter-specialization-table.js'),('20250704184824-alter-specialization-table.js'),('20250704185658-alter-specialization-table.js'),('20250704185725-alter-specialization-table.js'),('20250704191459-alter-specialization-table.js'),('20250704191747-add-specialization-table.js'),('20250704191807-update-specializtion-model.js'),('20250704191922-alter-specialization-table.js'),('20250704192007-alter-specialization-table.js'),('20250704192020-alter-user-table.js'),('20250704192156-add-user-to-specializtion.js');
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `packeges`
--

DROP TABLE IF EXISTS `packeges`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `packeges` (
  `idpackeges` int NOT NULL AUTO_INCREMENT,
  `num_of_sessions` int DEFAULT '5',
  `progress_rate` decimal(10,0) NOT NULL DEFAULT '0',
  `start_date` datetime DEFAULT NULL,
  `notes` varchar(45) DEFAULT NULL,
  `balance` int DEFAULT '-500',
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  `specializtion_idspecializtion` int NOT NULL,
  `children_idchild` int NOT NULL,
  PRIMARY KEY (`idpackeges`),
  UNIQUE KEY `idpackeges_UNIQUE` (`idpackeges`),
  KEY `packeges_ibfk_2` (`children_idchild`) USING BTREE,
  KEY `specializtion_idspecializtion` (`specializtion_idspecializtion`),
  CONSTRAINT `packeges_ibfk_77` FOREIGN KEY (`specializtion_idspecializtion`) REFERENCES `specializtion` (`idspecializtion`),
  CONSTRAINT `packeges_ibfk_78` FOREIGN KEY (`children_idchild`) REFERENCES `children` (`idchildren`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `packeges`
--

LOCK TABLES `packeges` WRITE;
/*!40000 ALTER TABLE `packeges` DISABLE KEYS */;
INSERT INTO `packeges` VALUES (9,5,0,NULL,'test test',-500,'2025-08-11 18:51:30','2025-08-11 18:51:30',1,122256789),(10,5,0,NULL,'test test',-500,'2025-08-11 18:51:41','2025-08-11 18:51:41',1,122256789),(11,5,0,NULL,'test test',-500,'2025-08-11 18:54:00','2025-08-11 18:54:00',1,122256789),(12,5,0,NULL,'test test',-500,'2025-08-11 18:54:07','2025-08-11 18:54:07',1,122256789),(13,5,0,NULL,'test test',-500,'2025-08-11 18:54:51','2025-08-11 18:54:51',1,122256789),(14,5,0,NULL,'test test',-500,'2025-08-11 18:55:01','2025-08-11 18:55:01',1,122256789),(15,5,0,NULL,'test test',-500,'2025-08-11 18:55:36','2025-08-11 18:55:36',1,122256789),(16,5,0,NULL,'test test',-500,'2025-08-11 18:56:36','2025-08-11 18:56:36',1,122256789),(17,5,0,NULL,'test test',-500,'2025-08-11 18:57:14','2025-08-11 18:57:14',1,122256789),(18,5,0,NULL,'test test',-500,'2025-08-11 18:57:20','2025-08-11 18:57:20',1,122256789),(19,5,0,NULL,'test test',0,'2025-08-11 19:19:56','2025-08-11 19:24:16',1,122256789),(20,5,0,NULL,'test test',-500,'2025-08-13 19:28:35','2025-08-13 19:28:35',1,122256789);
/*!40000 ALTER TABLE `packeges` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `parents`
--

DROP TABLE IF EXISTS `parents`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `parents` (
  `idparents` int NOT NULL AUTO_INCREMENT,
  `first_name` varchar(45) NOT NULL,
  `last_name` varchar(45) NOT NULL,
  `phone_number` int NOT NULL,
  `email` varchar(45) NOT NULL,
  `notes` varchar(45) DEFAULT NULL,
  `relationship` varchar(45) NOT NULL,
  `parent_id` int NOT NULL,
  `uodated_at` datetime DEFAULT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`idparents`),
  UNIQUE KEY `parent_id_UNIQUE` (`parent_id`),
  UNIQUE KEY `idparents_UNIQUE` (`idparents`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `parents`
--

LOCK TABLES `parents` WRITE;
/*!40000 ALTER TABLE `parents` DISABLE KEYS */;
INSERT INTO `parents` VALUES (1,'Ramez','Hajji',595123445,'dana@gmail.com',NULL,'Father',123456789,NULL,'2025-07-25 17:49:28','2025-07-25 17:49:28'),(2,'Ramez','Hajji',595120445,'dana1@gmail.com','sfdsdfdsfdfsdfsd','Father',123856789,NULL,'2025-08-04 21:50:48','2025-08-04 21:50:48');
/*!40000 ALTER TABLE `parents` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payment`
--

DROP TABLE IF EXISTS `payment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment` (
  `idpayment` int NOT NULL AUTO_INCREMENT,
  `amount` int NOT NULL,
  `packeges_idpackeges` int DEFAULT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`idpayment`),
  UNIQUE KEY `idpayment_UNIQUE` (`idpayment`),
  KEY `fk_payment_packeges1_idx` (`packeges_idpackeges`),
  CONSTRAINT `payment_ibfk_1` FOREIGN KEY (`packeges_idpackeges`) REFERENCES `packeges` (`idpackeges`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payment`
--

LOCK TABLES `payment` WRITE;
/*!40000 ALTER TABLE `payment` DISABLE KEYS */;
INSERT INTO `payment` VALUES (1,200,NULL,'2025-08-07 22:51:56','2025-08-07 22:51:56'),(2,200,NULL,'2025-08-07 22:52:16','2025-08-07 22:52:16'),(3,200,NULL,'2025-08-07 22:55:16','2025-08-07 22:55:16'),(4,200,NULL,'2025-08-07 22:59:12','2025-08-07 22:59:12'),(5,0,NULL,'2025-08-07 22:59:50','2025-08-07 22:59:50'),(6,0,NULL,'2025-08-07 23:00:13','2025-08-07 23:00:13'),(7,0,NULL,'2025-08-07 23:01:07','2025-08-07 23:01:07'),(8,0,NULL,'2025-08-07 23:03:53','2025-08-07 23:03:53'),(9,100,NULL,'2025-08-07 23:04:01','2025-08-07 23:04:01'),(10,100,NULL,'2025-08-11 18:21:32','2025-08-11 18:21:32'),(11,100,19,'2025-08-11 19:21:03','2025-08-11 19:21:03'),(12,100,19,'2025-08-11 19:24:05','2025-08-11 19:24:05'),(13,100,19,'2025-08-11 19:24:07','2025-08-11 19:24:07'),(14,100,19,'2025-08-11 19:24:08','2025-08-11 19:24:08'),(15,100,19,'2025-08-11 19:24:16','2025-08-11 19:24:16'),(16,100,19,'2025-08-11 19:26:09','2025-08-11 19:26:09'),(17,100,19,'2025-08-11 19:28:00','2025-08-11 19:28:00'),(18,100,19,'2025-08-11 19:29:02','2025-08-11 19:29:02');
/*!40000 ALTER TABLE `payment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sequelizemeta`
--

DROP TABLE IF EXISTS `sequelizemeta`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sequelizemeta` (
  `name` varchar(255) COLLATE utf8mb3_unicode_ci NOT NULL,
  PRIMARY KEY (`name`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sequelizemeta`
--

LOCK TABLES `sequelizemeta` WRITE;
/*!40000 ALTER TABLE `sequelizemeta` DISABLE KEYS */;
INSERT INTO `sequelizemeta` VALUES ('20250630192553-add-password-phone-fields.js'),('20250630192724-add-password-phone-fields.js'),('20250630194244-update-user-model.js'),('20250630194251-update-user-model.js'),('20250630195230-update-user-model.js'),('20250630195446-update-user-model.js'),('20250630195555-update-user-model.js'),('20250630195644-update-user-model.js'),('20250630201820-update-user-model.js'),('20250704173332-update-specializtion-model.js'),('20250704173553-create-specializtion.js'),('20250704173738-create-specializtion.js'),('20250704173857-create-specializtion.js');
/*!40000 ALTER TABLE `sequelizemeta` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `session`
--

DROP TABLE IF EXISTS `session`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `session` (
  `idsession` int NOT NULL AUTO_INCREMENT,
  `session_number` int NOT NULL,
  `session_date` datetime NOT NULL,
  `session_time` time NOT NULL,
  `is_done` tinyint(1) NOT NULL,
  `packeges_idpackeges` int DEFAULT NULL,
  `available_times_idavailable` int NOT NULL,
  `available_times_user_iduser` int NOT NULL,
  `is_booked` tinyint(1) NOT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  `children_idchild` int NOT NULL,
  `session_type` enum('0','1','2') NOT NULL DEFAULT '0',
  `notes` text,
  PRIMARY KEY (`idsession`),
  UNIQUE KEY `idsession_UNIQUE` (`idsession`),
  UNIQUE KEY `unique_booking` (`session_date`,`session_time`,`available_times_idavailable`,`available_times_user_iduser`,`children_idchild`),
  KEY `fk_session_packeges1_idx` (`packeges_idpackeges`),
  KEY `fk_session_available_times1_idx` (`available_times_idavailable`,`available_times_user_iduser`),
  KEY `fk_session_children_idx` (`children_idchild`) USING BTREE,
  KEY `available_times_user_iduser` (`available_times_user_iduser`),
  CONSTRAINT `session_ibfk_2921` FOREIGN KEY (`packeges_idpackeges`) REFERENCES `packeges` (`idpackeges`),
  CONSTRAINT `session_ibfk_2922` FOREIGN KEY (`available_times_idavailable`) REFERENCES `available_times` (`idavailable`),
  CONSTRAINT `session_ibfk_2923` FOREIGN KEY (`available_times_user_iduser`) REFERENCES `available_times` (`user_iduser`),
  CONSTRAINT `session_ibfk_2924` FOREIGN KEY (`children_idchild`) REFERENCES `children` (`idchildren`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=53 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `session`
--

LOCK TABLES `session` WRITE;
/*!40000 ALTER TABLE `session` DISABLE KEYS */;
INSERT INTO `session` VALUES (29,0,'2025-05-08 00:00:00','10:00:00',0,NULL,1,20,1,'2025-08-05 20:54:26','2025-08-05 20:54:26',122256789,'0',NULL),(30,0,'2025-05-06 00:00:00','10:00:00',0,NULL,4,20,1,'2025-08-07 18:51:31','2025-08-07 18:51:31',122256789,'0',NULL),(31,0,'2025-05-02 00:00:00','10:00:00',0,NULL,3,20,1,'2025-08-07 18:51:45','2025-08-07 18:51:45',122256789,'0',NULL),(32,0,'2025-08-10 00:00:00','10:00:00',0,NULL,3,20,1,'2025-08-07 18:52:34','2025-08-07 18:52:34',122256789,'0',NULL),(33,0,'2025-08-10 00:00:00','11:00:00',0,NULL,3,20,1,'2025-08-07 19:04:43','2025-08-07 19:04:43',122256789,'0',NULL),(34,0,'2025-08-10 00:00:00','12:00:00',0,NULL,3,20,1,'2025-08-07 19:05:44','2025-08-07 19:05:44',122256789,'0',NULL),(35,0,'2025-08-19 00:00:00','12:00:00',0,NULL,1,20,1,'2025-08-11 19:45:22','2025-08-11 19:45:22',122256789,'0',NULL),(36,0,'2025-08-14 00:00:00','12:00:00',0,NULL,4,20,1,'2025-08-11 19:48:33','2025-08-11 19:48:33',122256789,'0',NULL),(37,0,'2025-08-17 00:00:00','12:00:00',0,NULL,1,20,1,'2025-08-11 19:53:59','2025-08-11 19:53:59',122256789,'0',NULL),(38,0,'2025-08-17 00:00:00','10:00:00',0,NULL,1,20,1,'2025-08-11 19:54:09','2025-08-11 19:54:09',122256789,'0',NULL),(39,1,'2025-08-17 00:00:00','11:00:00',0,NULL,1,20,1,'2025-08-11 19:55:51','2025-08-11 19:55:51',122256789,'0',NULL),(40,1,'2025-08-18 00:00:00','12:00:00',0,NULL,3,20,1,'2025-08-11 19:57:57','2025-08-11 19:57:57',122256789,'0',NULL),(41,1,'2025-08-19 00:00:00','10:00:00',0,NULL,4,20,1,'2025-08-11 19:58:21','2025-08-11 19:58:21',122256789,'0',NULL),(42,1,'2025-08-19 00:00:00','11:00:00',0,NULL,4,20,1,'2025-08-11 19:58:26','2025-08-11 19:58:26',122256789,'0',NULL),(43,1,'2025-08-26 00:00:00','11:00:00',0,NULL,4,20,1,'2025-08-11 19:58:36','2025-08-11 19:58:36',122256789,'0',NULL),(44,1,'2025-08-26 00:00:00','10:00:00',0,NULL,4,20,1,'2025-08-11 19:58:48','2025-08-11 19:58:48',122256789,'0',NULL),(45,1,'2025-08-25 00:00:00','10:00:00',0,NULL,3,20,1,'2025-08-11 20:01:49','2025-08-11 20:01:49',122256789,'0',NULL),(46,1,'2025-08-25 00:00:00','11:00:00',0,NULL,3,20,1,'2025-08-11 20:02:02','2025-08-11 20:02:02',122256789,'0',NULL),(47,1,'2025-08-25 00:00:00','12:00:00',0,NULL,3,20,1,'2025-08-11 20:03:04','2025-08-11 20:03:04',122256789,'2',NULL),(48,1,'2025-09-01 00:00:00','12:00:00',0,19,3,20,1,'2025-08-11 20:07:02','2025-08-11 20:07:02',122256789,'2',NULL),(49,2,'2025-09-02 00:00:00','12:00:00',0,19,4,20,1,'2025-08-11 20:07:07','2025-08-11 20:07:07',122256789,'2',NULL),(50,3,'2025-09-02 00:00:00','11:00:00',0,19,4,20,1,'2025-08-11 20:07:13','2025-08-11 20:07:13',122256789,'2',NULL),(51,4,'2025-09-02 00:00:00','10:00:00',0,19,4,20,1,'2025-08-11 20:07:21','2025-08-11 20:07:21',122256789,'2',NULL),(52,5,'2025-09-01 00:00:00','10:00:00',0,19,3,20,1,'2025-08-11 20:07:35','2025-08-11 20:07:35',122256789,'2',NULL);
/*!40000 ALTER TABLE `session` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `specializtion`
--

DROP TABLE IF EXISTS `specializtion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `specializtion` (
  `idspecializtion` int NOT NULL AUTO_INCREMENT,
  `spe_type` varchar(45) NOT NULL,
  `is_enabled` tinyint(1) NOT NULL DEFAULT '1',
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  PRIMARY KEY (`idspecializtion`),
  UNIQUE KEY `spe_type` (`spe_type`),
  UNIQUE KEY `idspecializtion_UNIQUE` (`idspecializtion`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `specializtion`
--

LOCK TABLES `specializtion` WRITE;
/*!40000 ALTER TABLE `specializtion` DISABLE KEYS */;
INSERT INTO `specializtion` VALUES (1,'نطق',1,'2025-07-04 19:37:29','2025-07-04 19:37:29'),(2,'فرط حركة',1,'2025-07-04 20:00:29','2025-07-05 18:15:07');
/*!40000 ALTER TABLE `specializtion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user` (
  `iduser` int NOT NULL AUTO_INCREMENT,
  `first_name` varchar(45) NOT NULL,
  `last_name` varchar(45) NOT NULL,
  `role` varchar(255) NOT NULL DEFAULT 'user',
  `is_active` tinyint(1) DEFAULT '1',
  `phone_number` varchar(255) NOT NULL,
  `email` varchar(45) NOT NULL,
  `password` varchar(255) NOT NULL,
  `createdAt` datetime NOT NULL,
  `updatedAt` datetime NOT NULL,
  `specializtion_idspecializtion` int DEFAULT NULL,
  `nattionalId` int NOT NULL,
  PRIMARY KEY (`iduser`),
  UNIQUE KEY `iduser_UNIQUE` (`iduser`),
  KEY `specializtion_idspecializtion` (`specializtion_idspecializtion`),
  CONSTRAINT `user_ibfk_1` FOREIGN KEY (`specializtion_idspecializtion`) REFERENCES `specializtion` (`idspecializtion`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user`
--

LOCK TABLES `user` WRITE;
/*!40000 ALTER TABLE `user` DISABLE KEYS */;
INSERT INTO `user` VALUES (1,'Dana','Alhaji','1',1,'0599123456','dana@example.com','$2b$10$fNI/6wD76mRCVlT.1lnTrOgU4p6JdSk5I17Nk.SFJhTX/3R.9I7qu','2025-06-30 20:12:19','2025-06-30 20:12:19',NULL,0),(2,'Admin','   ','1',1,'0599123456','admin@example.com','$2b$10$pKGRfniyeY7DRKRr1YNJYO6RYtgcZE1uhNrh7EOwjFUFsRw9vJA5G','2025-06-30 20:13:01','2025-06-30 20:13:01',NULL,0),(3,'Admin','   ','user',1,'0599123456','admin2@example.com','$2b$10$U/o3.1Gk021vfirNftWuCOEYkSiGCSvoQeWPyQH2UvULM6CkI3iHS','2025-06-30 20:21:35','2025-06-30 20:21:35',NULL,0),(4,'Admin3','   ','admin',1,'0599123456','admin3@example.com','$2b$10$tgJbo..QlZJ8K7vc5UljmObF2lTHnprvX4kAckgCXYOikbZEcP2vi','2025-06-30 20:22:24','2025-06-30 20:22:24',NULL,0),(5,'user5','4554','user',1,'0599130015','auser@4example.com','$2b$10$tDuu/ql/KCIOmE37mhkKT.72H4v4aPJACiymQCqNBLzaU5bP2/m/S','2025-07-02 19:13:45','2025-07-02 19:13:45',NULL,0),(6,'user5','4554','user',1,'0599130015','auser@example.com','$2b$10$BI3Q2Ki.EGAO8A7dtFlH9e13UuwN9of0vz8YC8BUYlwYTOIoupyra','2025-07-02 19:14:32','2025-07-02 19:14:32',NULL,0),(7,'user5','4554','user',1,'0599130015','auser5@example.com','$2b$10$FBgrXdN.cRBal5h01ofAcO97avZ8n/vsHrJmOmx1BlLXR/ZdgiNj6','2025-07-02 19:15:01','2025-07-02 19:15:01',NULL,0),(8,'user5','4554','user',1,'0599130015','auser55@example.com','$2b$10$k9cvjW5GmNzSLxA4aerfA.lkOTMi3SF5SS41l0yOF7nTtKBmRCcwa','2025-07-02 19:15:06','2025-07-02 19:15:06',NULL,0),(9,'user6','4554','user',1,'0599130015','auser66@example.com','$2b$10$OcFpab6jCiKuu3q0OPlyE.wYW79H7Ht7nEV0qkK2T/W22APvPJbAi','2025-07-02 19:19:31','2025-07-02 19:19:31',NULL,0),(10,'user7','4554','user',1,'0599130015','auser67@example.com','$2b$10$cihv/XMrp.VAosL/ET0jfeXp.zkBPi2RHDgOvhv4nyWU8hhvsuHSe','2025-07-02 19:20:12','2025-07-02 19:20:12',NULL,0),(11,'user8','4554','user',1,'0599130015','auser87@example.com','$2b$10$Oje84kjVB6KY.y8J06lXB.VTGiJdXuxRk.LSNxaQmN9CSVOfVMvby','2025-07-02 19:21:51','2025-07-02 19:21:51',NULL,0),(12,'user9','888','user',1,'0599130015','auser888@example.com','$2b$10$A1TzuvKnZ8/id95OfLjiQO9R7Fe7zi1NoY9Eu9n2PYq5eqL9jmxIu','2025-07-02 19:25:00','2025-07-02 19:25:00',NULL,0),(13,'uaeser9','888','user',1,'0599130015','auser8e@example.com','$2b$10$Ne3bZqCVsC90NP8pXMRkZezSO09ms1QFjjslyqs7IZtthV/5sE5CC','2025-07-02 19:31:19','2025-07-02 19:31:19',NULL,0),(14,'uasseser9','888','user',1,'0599130015','auser8ess@example.com','$2b$10$ecq8cr8xhTAh.CL../1ZP.aKQ5PTozjLi.t91MOLoC/crhzr9W5bu','2025-07-02 19:31:33','2025-07-02 19:31:33',NULL,0),(15,'uassessser9','888','user',1,'0599130015','auserss8ess@example.com','$2b$10$WZOlQHK47241KatzgOIJkec31kaPcPHhwAyn.DDP7Ur9v5nyxPhWS','2025-07-02 19:35:25','2025-07-02 19:35:25',NULL,0),(16,'uasssessser9','888','user',1,'0599130015','auserss8esss@example.com','$2b$10$wsrptr.QYE/64lCFC83mR.d1OkXza9m81PY1G0Zh51fVIQ4TgQX0m','2025-07-02 19:39:25','2025-07-02 19:39:25',NULL,0),(17,'uassssessser9','888','user',1,'0599130015','auserss8essss@example.com','$2b$10$ahXoAYdBaQE0LMT5/uVfvOEM1MnbSaZdq5P0QbsNCtjByWJGw3trC','2025-07-02 19:40:32','2025-07-02 19:40:32',NULL,0),(18,'admin','admin','user',1,'0599130015','admin22@example.com','$2b$10$qOjbiCZNsTztK3si4QRUOebWYTO20ASOhaASOQy/0RswsLpdpv18e','2025-07-04 16:41:13','2025-07-04 16:41:13',NULL,0),(19,'admin10','admin','admin',1,'0599130015','admin10@example.com','$2b$10$Henluwv.DVPcJWFF9VGJFOUKfYwJ9itoAq7PHzM.2M1mrcO.RWuoW','2025-07-04 16:57:16','2025-07-04 16:57:16',NULL,0),(20,'دانا 2','الحجي','user',1,'0599130015','dana2@example.com','$2b$10$jq4qgI1SC0MhwJ2D7vhzIONVdgtDcAehxAbua5oBRNP9g/RAWoUV2','2025-07-04 19:44:58','2025-07-04 19:44:58',1,0),(21,'دانا 3','3الحجي','user',1,'0599130015','dan3@example.com','$2b$10$cg4CizlglxE5lawMhrcpMuYvXrHAABcv/LD94CFfwk5I2E6rWKAm.','2025-07-04 20:21:41','2025-07-04 20:21:41',1,0),(22,'دانا 4','4الحجي','user',1,'0599130015','dan4@example.com','$2b$10$y3P5Ti08ebCNcxut2PcaUOCkA91J7KMTThI7xH2VP7v.yoXzZGrwi','2025-07-05 18:49:27','2025-07-05 18:49:27',1,123456789);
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

-- Dump completed on 2025-08-15 20:17:44
