-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: localhost    Database: aparcaupn
-- ------------------------------------------------------
-- Server version	8.0.43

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
-- Table structure for table `error_log`
--

DROP TABLE IF EXISTS `error_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `error_log` (
  `id` int NOT NULL AUTO_INCREMENT,
  `error_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `procedure_name` varchar(100) DEFAULT NULL,
  `error_message` text,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `error_log`
--

LOCK TABLES `error_log` WRITE;
/*!40000 ALTER TABLE `error_log` DISABLE KEYS */;
INSERT INTO `error_log` VALUES (1,'2025-10-04 20:13:51','createBookingForUser','Duplicate entry \'EMP001\' for key \'upn_booking.people_code\''),(2,'2025-10-05 22:12:27','createBookingForUser','Column \'booking_cond_name\' cannot be null'),(3,'2025-10-05 22:16:11','createBookingForUser','Duplicate entry \'EMP004\' for key \'upn_booking.people_code\''),(4,'2025-10-05 22:16:27','createBookingForUser','Cannot add or update a child row: a foreign key constraint fails (`aparcaupn`.`upn_booking`, CONSTRAINT `upn_booking_ibfk_1` FOREIGN KEY (`people_id`) REFERENCES `upn_people` (`people_id`))'),(5,'2025-10-05 22:20:58','createBookingForUser','Duplicate entry \'EMP003\' for key \'upn_booking.people_code\''),(6,'2025-10-06 00:49:42','updateBookingForUser','Unknown column \'peopla_email_x\' in \'field list\''),(7,'2025-10-06 00:50:53','updateBookingForUser','Unknown column \'peopla_email_x\' in \'field list\''),(8,'2025-10-11 13:17:40','createBookingDetailsForUser','Column \'booking_id\' cannot be null'),(9,'2025-10-11 13:18:22','createBookingDetailsForUser','Column \'booking_id\' cannot be null'),(10,'2025-10-11 13:19:58','createBookingDetailsForUser','Column \'booking_id\' cannot be null'),(11,'2025-10-11 13:24:27','createBookingDetailsForUser','Column \'booking_id\' cannot be null'),(12,'2025-10-11 13:29:46','createBookingDetailsForUser','Column \'booking_id\' cannot be null'),(13,'2025-10-11 15:13:05','createBookingForUser','Column \'people_id\' cannot be null'),(14,'2025-10-11 15:13:05','createBookingDetailsForUser','Column \'booking_id\' cannot be null'),(15,'2025-10-11 15:35:42','usedParkingByUser','Column \'parking_lot_used\' cannot be null');
/*!40000 ALTER TABLE `error_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upn_booking`
--

DROP TABLE IF EXISTS `upn_booking`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `upn_booking` (
  `booking_id` bigint NOT NULL AUTO_INCREMENT,
  `booking_status` bit(1) NOT NULL DEFAULT b'1',
  `people_id` bigint NOT NULL,
  `people_code` varchar(50) NOT NULL,
  `people_name` varchar(100) NOT NULL,
  `people_lastname` varchar(100) NOT NULL,
  `people_email` varchar(100) NOT NULL,
  `parking_lot_id` bigint NOT NULL,
  `parking_lot_code` varchar(20) NOT NULL,
  `parking_lot_number` varchar(10) NOT NULL,
  `booking_cond_id` bigint NOT NULL,
  `booking_cond_name` varchar(50) NOT NULL,
  `booking_record_datetime` timestamp NOT NULL,
  PRIMARY KEY (`booking_id`),
  UNIQUE KEY `people_code` (`people_code`),
  KEY `people_id` (`people_id`),
  KEY `parking_lot_id` (`parking_lot_id`),
  KEY `booking_cond_id` (`booking_cond_id`),
  CONSTRAINT `upn_booking_ibfk_1` FOREIGN KEY (`people_id`) REFERENCES `upn_people` (`people_id`),
  CONSTRAINT `upn_booking_ibfk_2` FOREIGN KEY (`parking_lot_id`) REFERENCES `upn_parking_lot` (`parking_lot_id`),
  CONSTRAINT `upn_booking_ibfk_3` FOREIGN KEY (`booking_cond_id`) REFERENCES `upn_booking_condition` (`booking_cond_id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upn_booking`
--

LOCK TABLES `upn_booking` WRITE;
/*!40000 ALTER TABLE `upn_booking` DISABLE KEYS */;
INSERT INTO `upn_booking` VALUES (1,_binary '',1,'EMP001','Junior','Mendez','junior.mendez@example.com',11,'UPNPISO02','02B',1,'Reserva Realizada','2025-10-11 16:30:00'),(8,_binary '',2,'EMP002','Brandon','Casas','brandon.casas@example.com',8,'UPNPISO01','02A',1,'Reserva Realizada','2025-10-11 21:06:53'),(9,_binary '',4,'EMP004','Jonathan','Guevara','n00254701@upn.edu.pe',9,'UPNPISO01','03A',3,'Salida Confirmada','2025-10-06 02:00:00'),(12,_binary '',3,'EMP003','Carmen','Muñoz','carmen.munoz@example.com',10,'UPNPISO01','04A',3,'Salida Confirmada','2025-10-06 02:30:00'),(14,_binary '',5,'EMP005','Joao','Hernandez','joao.hernandez@example.com',11,'UPNPISO02','01B',3,'Salida Confirmada','2025-10-07 03:30:00');
/*!40000 ALTER TABLE `upn_booking` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upn_booking_condition`
--

DROP TABLE IF EXISTS `upn_booking_condition`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `upn_booking_condition` (
  `booking_cond_id` bigint NOT NULL AUTO_INCREMENT,
  `booking_cond_Status` bit(1) NOT NULL DEFAULT b'1',
  `booking_cond_name` varchar(50) NOT NULL,
  `booking_cond_description` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`booking_cond_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upn_booking_condition`
--

LOCK TABLES `upn_booking_condition` WRITE;
/*!40000 ALTER TABLE `upn_booking_condition` DISABLE KEYS */;
INSERT INTO `upn_booking_condition` VALUES (1,_binary '','Reserva Realizada','Estado asignado al realizar la reserva'),(2,_binary '','Ingreso Confirmado','Estado asignado al realizar el ingreso'),(3,_binary '','Salida Confirmada','Estado asignado al realizar la salida'),(4,_binary '','Reserva Cancelada','Estado asignado al cancelar la reserva');
/*!40000 ALTER TABLE `upn_booking_condition` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upn_booking_details`
--

DROP TABLE IF EXISTS `upn_booking_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `upn_booking_details` (
  `booking_detail_id` bigint NOT NULL AUTO_INCREMENT,
  `booking_status` bit(1) NOT NULL DEFAULT b'1',
  `booking_id` bigint NOT NULL,
  `people_id` bigint NOT NULL,
  `people_code` varchar(50) NOT NULL,
  `people_name` varchar(100) NOT NULL,
  `people_lastname` varchar(100) NOT NULL,
  `people_email` varchar(100) NOT NULL,
  `parking_lot_id` bigint NOT NULL,
  `parking_lot_code` varchar(20) NOT NULL,
  `parking_lot_number` varchar(10) NOT NULL,
  `booking_cond_id` bigint NOT NULL,
  `booking_cond_name` varchar(50) NOT NULL,
  `booking_record_datetime` timestamp NOT NULL,
  PRIMARY KEY (`booking_detail_id`),
  KEY `people_id` (`people_id`),
  KEY `parking_lot_id` (`parking_lot_id`),
  KEY `booking_cond_id` (`booking_cond_id`),
  KEY `booking_id` (`booking_id`),
  CONSTRAINT `upn_booking_details_ibfk_1` FOREIGN KEY (`people_id`) REFERENCES `upn_people` (`people_id`),
  CONSTRAINT `upn_booking_details_ibfk_2` FOREIGN KEY (`parking_lot_id`) REFERENCES `upn_parking_lot` (`parking_lot_id`),
  CONSTRAINT `upn_booking_details_ibfk_3` FOREIGN KEY (`booking_cond_id`) REFERENCES `upn_booking_condition` (`booking_cond_id`),
  CONSTRAINT `upn_booking_details_ibfk_4` FOREIGN KEY (`booking_id`) REFERENCES `upn_booking` (`booking_id`)
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upn_booking_details`
--

LOCK TABLES `upn_booking_details` WRITE;
/*!40000 ALTER TABLE `upn_booking_details` DISABLE KEYS */;
INSERT INTO `upn_booking_details` VALUES (1,_binary '',14,5,'EMP005','Joao','Hernandez','joao.hernandez@example.com',11,'UPNPISO02','01B',1,'Reserva Realizada','2025-10-06 13:30:00'),(2,_binary '',14,5,'EMP005','Joao','Hernandez','joao.hernandez@example.com',11,'UPNPISO02','01B',1,'Reserva Realizada','2025-10-06 13:30:00'),(3,_binary '',14,5,'EMP005','Joao','Hernandez','joao.hernandez@example.com',11,'UPNPISO02','01B',1,'Reserva Realizada','2025-10-06 13:30:00'),(4,_binary '',14,5,'EMP005','Joao','Hernandez','joao.hernandez@example.com',11,'UPNPISO02','01B',1,'Reserva Realizada','2025-10-07 03:30:00'),(5,_binary '',1,1,'EMP001','Junior','Mendez','junior.mendez@example.com',11,'UPNPISO02','02B',1,'Reserva Realizada','2025-10-11 16:30:00'),(6,_binary '',1,1,'EMP001','Junior','Mendez','junior.mendez@example.com',11,'UPNPISO02','02B',2,'Ingreso Confirmado','2025-10-11 18:15:25'),(7,_binary '',1,1,'EMP001','Junior','Mendez','junior.mendez@example.com',11,'UPNPISO02','02B',3,'Salida Confirmada','2025-10-11 18:15:37'),(8,_binary '',1,1,'EMP001','Junior','Mendez','junior.mendez@example.com',11,'UPNPISO02','02B',3,'Salida Confirmada','2025-10-11 18:16:02'),(9,_binary '',1,1,'EMP001','Junior','Mendez','junior.mendez@example.com',11,'UPNPISO02','02B',3,'Salida Confirmada','2025-10-11 18:16:05'),(10,_binary '',1,1,'EMP001','Junior','Mendez','junior.mendez@example.com',11,'UPNPISO02','02B',3,'Salida Confirmada','2025-10-11 18:16:06'),(11,_binary '',1,1,'EMP001','Junior','Mendez','junior.mendez@example.com',11,'UPNPISO02','02B',3,'Salida Confirmada','2025-10-11 18:22:47'),(12,_binary '',1,1,'EMP001','Junior','Mendez','junior.mendez@example.com',11,'UPNPISO02','02B',2,'Ingreso Confirmado','2025-10-11 18:31:33'),(13,_binary '',1,1,'EMP001','Junior','Mendez','junior.mendez@example.com',11,'UPNPISO02','02B',3,'Salida Confirmada','2025-10-11 18:32:56'),(14,_binary '',12,3,'EMP003','Carmen','Muñoz','carmen.munoz@example.com',10,'UPNPISO01','04A',2,'Ingreso Confirmado','2025-10-11 18:37:21'),(15,_binary '',12,3,'EMP003','Carmen','Muñoz','carmen.munoz@example.com',10,'UPNPISO01','04A',2,'Ingreso Confirmado','2025-10-11 18:37:32'),(16,_binary '',8,2,'EMP002','Brandon','Casas','brandon.casas@example.com',8,'UPNPISO01','02A',2,'Ingreso Confirmado','2025-10-11 18:49:33'),(17,_binary '',8,2,'EMP002','Brandon','Casas','brandon.casas@example.com',8,'UPNPISO01','02A',3,'Salida Confirmada','2025-10-11 18:55:25'),(18,_binary '',12,3,'EMP003','Carmen','Muñoz','carmen.munoz@example.com',10,'UPNPISO01','04A',3,'Salida Confirmada','2025-10-11 18:56:10'),(19,_binary '',9,4,'EMP004','Jonathan','Guevara','n00254701@upn.edu.pe',9,'UPNPISO01','03A',2,'Ingreso Confirmado','2025-10-11 18:56:22'),(20,_binary '',9,4,'EMP004','Jonathan','Guevara','n00254701@upn.edu.pe',9,'UPNPISO01','03A',3,'Salida Confirmada','2025-10-11 18:56:29'),(21,_binary '',14,5,'EMP005','Joao','Hernandez','joao.hernandez@example.com',11,'UPNPISO02','01B',2,'Ingreso Confirmado','2025-10-11 18:56:51'),(22,_binary '',14,5,'EMP005','Joao','Hernandez','joao.hernandez@example.com',11,'UPNPISO02','01B',3,'Salida Confirmada','2025-10-11 18:56:57'),(23,_binary '',1,1,'EMP001','Junior','Mendez','junior.mendez@example.com',11,'UPNPISO02','02B',1,'Reserva Realizada','2025-10-11 16:30:00'),(24,_binary '',8,2,'EMP002','Brandon','Casas','brandon.casas@example.com',8,'UPNPISO01','02A',1,'Reserva Realizada','2025-10-11 20:17:42'),(25,_binary '',8,2,'EMP002','Brandon','Casas','brandon.casas@example.com',9,'UPNPISO01','03A',1,'Reserva Realizada','2025-10-11 20:19:15'),(26,_binary '',8,2,'EMP002','Brandon','Casas','brandon.casas@example.com',9,'UPNPISO01','03A',1,'Reserva Realizada','2025-10-11 20:26:48'),(27,_binary '',8,2,'EMP002','Brandon','Casas','brandon.casas@example.com',8,'UPNPISO01','02A',1,'Reserva Realizada','2025-10-11 20:32:04'),(28,_binary '',8,2,'EMP002','Brandon','Casas','brandon.casas@example.com',9,'UPNPISO01','03A',1,'Reserva Realizada','2025-10-11 20:32:33'),(29,_binary '',8,2,'EMP002','Brandon','Casas','brandon.casas@example.com',9,'UPNPISO01','03A',1,'Reserva Realizada','2025-10-11 20:39:42'),(30,_binary '',8,2,'EMP002','Brandon','Casas','brandon.casas@example.com',10,'UPNPISO01','04A',1,'Reserva Realizada','2025-10-11 20:58:52'),(31,_binary '',8,2,'EMP002','Brandon','Casas','brandon.casas@example.com',8,'UPNPISO01','02A',1,'Reserva Realizada','2025-10-11 21:06:53');
/*!40000 ALTER TABLE `upn_booking_details` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upn_parking_floor`
--

DROP TABLE IF EXISTS `upn_parking_floor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `upn_parking_floor` (
  `pf_id` bigint NOT NULL AUTO_INCREMENT,
  `pf_status` bit(1) NOT NULL DEFAULT b'1',
  `pf_name` varchar(50) NOT NULL,
  `pf_description` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`pf_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upn_parking_floor`
--

LOCK TABLES `upn_parking_floor` WRITE;
/*!40000 ALTER TABLE `upn_parking_floor` DISABLE KEYS */;
INSERT INTO `upn_parking_floor` VALUES (1,_binary '','Piso 01-A','Estacionamiento del piso 01-A'),(2,_binary '','Piso 01-B','Estacionamiento del piso 01-B');
/*!40000 ALTER TABLE `upn_parking_floor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upn_parking_lot`
--

DROP TABLE IF EXISTS `upn_parking_lot`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `upn_parking_lot` (
  `parking_lot_id` bigint NOT NULL AUTO_INCREMENT,
  `parking_lot_status` bit(1) NOT NULL DEFAULT b'1',
  `pf_id` bigint NOT NULL,
  `parking_lot_code` varchar(20) NOT NULL,
  `parking_lot_number` varchar(10) NOT NULL,
  `parking_lot_used` bit(1) NOT NULL DEFAULT b'0',
  PRIMARY KEY (`parking_lot_id`),
  KEY `pf_id` (`pf_id`),
  CONSTRAINT `upn_parking_lot_ibfk_1` FOREIGN KEY (`pf_id`) REFERENCES `upn_parking_floor` (`pf_id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upn_parking_lot`
--

LOCK TABLES `upn_parking_lot` WRITE;
/*!40000 ALTER TABLE `upn_parking_lot` DISABLE KEYS */;
INSERT INTO `upn_parking_lot` VALUES (7,_binary '',1,'UPNPISO01','01A',_binary ''),(8,_binary '',1,'UPNPISO01','02A',_binary ''),(9,_binary '',1,'UPNPISO01','03A',_binary ''),(10,_binary '',1,'UPNPISO01','04A',_binary ''),(11,_binary '',2,'UPNPISO02','01B',_binary '\0'),(12,_binary '',2,'UPNPISO02','02B',_binary '\0'),(13,_binary '',2,'UPNPISO02','03B',_binary '\0'),(14,_binary '',2,'UPNPISO02','04B',_binary '\0');
/*!40000 ALTER TABLE `upn_parking_lot` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upn_people`
--

DROP TABLE IF EXISTS `upn_people`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `upn_people` (
  `people_id` bigint NOT NULL AUTO_INCREMENT,
  `people_status` bit(1) NOT NULL DEFAULT b'1',
  `people_code` varchar(50) NOT NULL,
  `people_name` varchar(100) NOT NULL,
  `people_lastname` varchar(100) NOT NULL,
  `people_email` varchar(100) NOT NULL,
  `people_phone_number` varchar(15) NOT NULL,
  `gender_id` bigint DEFAULT NULL,
  `sede_id` bigint DEFAULT NULL,
  `number_plate` varchar(10) DEFAULT NULL,
  PRIMARY KEY (`people_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upn_people`
--

LOCK TABLES `upn_people` WRITE;
/*!40000 ALTER TABLE `upn_people` DISABLE KEYS */;
INSERT INTO `upn_people` VALUES (1,_binary '','EMP001','Junior','Mendez','junior.mendez@example.com','999770284',1,1,'xxxx23s'),(2,_binary '','EMP002','Brandon','Casas','brandon.casas@example.com','987663054',1,1,'sds342c'),(3,_binary '','EMP003','Carmen','Muñoz','carmen.munoz@example.com','963771025',2,1,'wwwre455'),(4,_binary '','EMP004','Jonathan','Guevara','n00254701@upn.edu.pe','987654321',1,1,'sssc234'),(5,_binary '','EMP005','Joao','Hernandez','joao.hernandez@example.com','963722025',1,1,'xxxw21s');
/*!40000 ALTER TABLE `upn_people` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upn_people_gender`
--

DROP TABLE IF EXISTS `upn_people_gender`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `upn_people_gender` (
  `gender_id` bigint NOT NULL AUTO_INCREMENT,
  `gender_status` bit(1) NOT NULL DEFAULT b'1',
  `gender_name` varchar(50) NOT NULL DEFAULT 'No indicado',
  PRIMARY KEY (`gender_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upn_people_gender`
--

LOCK TABLES `upn_people_gender` WRITE;
/*!40000 ALTER TABLE `upn_people_gender` DISABLE KEYS */;
INSERT INTO `upn_people_gender` VALUES (1,_binary '','Masculino'),(2,_binary '','Femenino');
/*!40000 ALTER TABLE `upn_people_gender` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upn_role`
--

DROP TABLE IF EXISTS `upn_role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `upn_role` (
  `role_id` bigint NOT NULL AUTO_INCREMENT,
  `role_status` bit(1) NOT NULL DEFAULT b'1',
  `role_name` varchar(50) NOT NULL,
  `role_description` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`role_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upn_role`
--

LOCK TABLES `upn_role` WRITE;
/*!40000 ALTER TABLE `upn_role` DISABLE KEYS */;
INSERT INTO `upn_role` VALUES (1,_binary '','student','Rol de estudiante'),(2,_binary '','worker','Rol de trabajador'),(3,_binary '','security_worker','Rol de personal de seguridad');
/*!40000 ALTER TABLE `upn_role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upn_role_view`
--

DROP TABLE IF EXISTS `upn_role_view`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `upn_role_view` (
  `role_view_id` bigint NOT NULL AUTO_INCREMENT,
  `role_view_status` bit(1) NOT NULL DEFAULT b'1',
  `role_id` bigint NOT NULL,
  `view_id` bigint NOT NULL,
  PRIMARY KEY (`role_view_id`),
  KEY `role_id` (`role_id`),
  KEY `view_id` (`view_id`),
  CONSTRAINT `upn_role_view_ibfk_1` FOREIGN KEY (`role_id`) REFERENCES `upn_role` (`role_id`),
  CONSTRAINT `upn_role_view_ibfk_2` FOREIGN KEY (`view_id`) REFERENCES `upn_view` (`view_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upn_role_view`
--

LOCK TABLES `upn_role_view` WRITE;
/*!40000 ALTER TABLE `upn_role_view` DISABLE KEYS */;
INSERT INTO `upn_role_view` VALUES (1,_binary '',1,1),(2,_binary '',1,2),(3,_binary '',1,3),(4,_binary '',1,4),(5,_binary '',1,4),(6,_binary '',2,1),(7,_binary '',2,2),(8,_binary '',2,3),(9,_binary '',2,4),(10,_binary '',3,5);
/*!40000 ALTER TABLE `upn_role_view` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upn_sede`
--

DROP TABLE IF EXISTS `upn_sede`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `upn_sede` (
  `sede_id` bigint NOT NULL AUTO_INCREMENT,
  `sede_status` bit(1) NOT NULL DEFAULT b'1',
  `sede_name` varchar(50) NOT NULL,
  `sede_address` varchar(200) NOT NULL,
  PRIMARY KEY (`sede_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upn_sede`
--

LOCK TABLES `upn_sede` WRITE;
/*!40000 ALTER TABLE `upn_sede` DISABLE KEYS */;
INSERT INTO `upn_sede` VALUES (1,_binary '','Breña','Av. Tingo María 1122, Cercado de Lima'),(2,_binary '','Ate','Av. Nicolás Ayllón 3720, Ate'),(3,_binary '','Chorrillos','Av. Guardia Peruana 890, Chorrillos');
/*!40000 ALTER TABLE `upn_sede` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upn_sessions`
--

DROP TABLE IF EXISTS `upn_sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `upn_sessions` (
  `session_id` bigint NOT NULL AUTO_INCREMENT,
  `session_status` bit(1) NOT NULL DEFAULT b'1',
  `user_id` bigint NOT NULL,
  `session_token` text NOT NULL,
  `session_record_date` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`session_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upn_sessions`
--

LOCK TABLES `upn_sessions` WRITE;
/*!40000 ALTER TABLE `upn_sessions` DISABLE KEYS */;
/*!40000 ALTER TABLE `upn_sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upn_user`
--

DROP TABLE IF EXISTS `upn_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `upn_user` (
  `user_id` bigint NOT NULL AUTO_INCREMENT,
  `user_status` bit(1) NOT NULL DEFAULT b'1',
  `user_email` varchar(100) NOT NULL,
  `user_name` varchar(50) NOT NULL,
  `user_pass` varchar(50) NOT NULL,
  `people_id` bigint NOT NULL,
  `people_firstName` varchar(100) NOT NULL,
  `people_lastName` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`user_id`),
  KEY `people_id` (`people_id`),
  CONSTRAINT `upn_user_ibfk_1` FOREIGN KEY (`people_id`) REFERENCES `upn_people` (`people_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upn_user`
--

LOCK TABLES `upn_user` WRITE;
/*!40000 ALTER TABLE `upn_user` DISABLE KEYS */;
INSERT INTO `upn_user` VALUES (1,_binary '','junior.mendez@example.com','n00312702','contrasenaSegura123',1,'Junior','Mendez'),(2,_binary '','brandon.casas@example.com','n00312569','password456',2,'Brandon','Caasa'),(3,_binary '','carmen.munoz@example.com','n00452712','pwd123456789',3,'Carmen','Muñoz'),(4,_binary '','n00254701@upn.edu.pe','n00254701','miclave25',4,'Jonathan','Guevara'),(5,_binary '','joao.hernandez@example.com','n00357933','contraseña911',4,'Joao','Hernandez');
/*!40000 ALTER TABLE `upn_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upn_user_role`
--

DROP TABLE IF EXISTS `upn_user_role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `upn_user_role` (
  `user_role_id` bigint NOT NULL AUTO_INCREMENT,
  `user_role_status` bit(1) NOT NULL DEFAULT b'1',
  `role_id` bigint NOT NULL,
  `user_id` bigint NOT NULL,
  `description_user_role` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`user_role_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upn_user_role`
--

LOCK TABLES `upn_user_role` WRITE;
/*!40000 ALTER TABLE `upn_user_role` DISABLE KEYS */;
INSERT INTO `upn_user_role` VALUES (1,_binary '',1,1,'usuario con rol de estudiante'),(2,_binary '',2,2,'usuario con rol de estudiante'),(3,_binary '',3,3,'usuario con rol de estudiante');
/*!40000 ALTER TABLE `upn_user_role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `upn_view`
--

DROP TABLE IF EXISTS `upn_view`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `upn_view` (
  `view_id` bigint NOT NULL AUTO_INCREMENT,
  `view_status` bit(1) NOT NULL DEFAULT b'1',
  `view_name` varchar(50) NOT NULL,
  `view_description` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`view_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `upn_view`
--

LOCK TABLES `upn_view` WRITE;
/*!40000 ALTER TABLE `upn_view` DISABLE KEYS */;
INSERT INTO `upn_view` VALUES (1,_binary '','home','formulario inicial'),(2,_binary '','booking','formulario de reserva'),(3,_binary '','history','historial de reserva'),(4,_binary '','my_profile','perfil de usuario'),(5,_binary '','validate_booking','validación de reserva');
/*!40000 ALTER TABLE `upn_view` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'aparcaupn'
--
/*!50003 DROP PROCEDURE IF EXISTS `createBookingDetailsForUser` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `createBookingDetailsForUser`(
    IN people_id_x BIGINT, 
    IN people_code_x VARCHAR(50), 
    IN people_name_x VARCHAR(100),
    IN people_lastname_x VARCHAR(100), 
    IN people_email_x VARCHAR(100),
    IN parking_lot_id_x BIGINT, 
    IN parking_lot_code_x VARCHAR(20), 
    IN parking_lot_number_x VARCHAR(10), 
    IN booking_cond_id_x BIGINT,
    IN booking_record_datetime_x TIMESTAMP
)
BEGIN
    DECLARE v_error_message TEXT DEFAULT NULL;
	DECLARE booking_cond_name_x varchar(50);
	DECLARE booking_id_x bigint;
    
    DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
    BEGIN
        GET DIAGNOSTICS CONDITION 1 v_error_message = MESSAGE_TEXT;
        ROLLBACK;
        INSERT INTO error_log(procedure_name, error_message)
        VALUES ('createBookingDetailsForUser', v_error_message);
    END;



    START TRANSACTION;
		
        set booking_id_x = (select bo.booking_id from upn_booking as bo where bo.people_id=people_id_x and bo.people_code=people_code_x and bo.booking_status=1);
		set booking_cond_name_x = (select booking_cond_name from upn_booking_condition where booking_cond_id=booking_cond_id_x and booking_cond_Status=1);
        INSERT INTO upn_booking_details(
			booking_id,people_id, people_code, people_name, people_lastname,
            people_email, parking_lot_id, parking_lot_code, parking_lot_number,
            booking_cond_id, booking_cond_name, booking_record_datetime
        )
        VALUES (
            booking_id_x,people_id_x, people_code_x, people_name_x, people_lastname_x, 
            people_email_x,parking_lot_id_x, parking_lot_code_x, parking_lot_number_x,
            booking_cond_id_x, booking_cond_name_x, booking_record_datetime_x
        );
    COMMIT;
    
    -- Si hubo error, devolverlo como resultado
    IF v_error_message IS NOT NULL THEN
        SELECT 'ERROR' AS status, v_error_message AS message;
    ELSE
        SELECT 'OK' AS status, 'Reserva creada con éxito' AS message;
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `createBookingForUser` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `createBookingForUser`(
    IN people_id_x BIGINT, 
    IN people_code_x VARCHAR(50), 
    IN people_name_x VARCHAR(100),
    IN people_lastname_x VARCHAR(100), 
    IN people_email_x VARCHAR(100),
    IN parking_lot_id_x BIGINT, 
    IN parking_lot_code_x VARCHAR(20), 
    IN parking_lot_number_x VARCHAR(10), 
    IN booking_cond_id_x BIGINT,
    IN booking_record_datetime_x TIMESTAMP
)
BEGIN
    DECLARE v_error_message TEXT DEFAULT NULL;
	DECLARE booking_cond_name_x varchar(50);
    
    DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
    BEGIN
        GET DIAGNOSTICS CONDITION 1 v_error_message = MESSAGE_TEXT;
        ROLLBACK;
        INSERT INTO error_log(procedure_name, error_message)
        VALUES ('createBookingForUser', v_error_message);
    END;



    START TRANSACTION;
		
		set booking_cond_name_x = (select booking_cond_name from upn_booking_condition where booking_cond_id=booking_cond_id_x);
        INSERT INTO upn_booking(
            people_id, people_code, people_name, people_lastname, people_email,
            parking_lot_id, parking_lot_code, parking_lot_number,
            booking_cond_id, booking_cond_name, booking_record_datetime
        )
        VALUES (
            people_id_x, people_code_x, people_name_x, people_lastname_x, people_email_x,
            parking_lot_id_x, parking_lot_code_x, parking_lot_number_x,
            booking_cond_id_x, booking_cond_name_x, booking_record_datetime_x
        );
    COMMIT;
    
    -- Si hubo error, devolverlo como resultado
    IF v_error_message IS NOT NULL THEN
        SELECT 'ERROR' AS status, v_error_message AS message;
    ELSE
        SELECT 'OK' AS status, 'Reserva creada con éxito' AS message;
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `getAllBookingsForSecurity` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `getAllBookingsForSecurity`()
begin
	select bo.booking_id, pe.people_id,pe.people_code,bo.parking_lot_id,bo.parking_lot_code,booking_cond_id,
    bo.booking_cond_name,pe.number_plate,bo.booking_record_datetime,se.sede_name,pf.pf_name,bo.parking_lot_number,
    pe.number_plate
    from upn_booking as bo
    inner join upn_people pe on pe.people_id=bo.people_id
    inner join upn_sede as se on se.sede_id=pe.sede_id
    inner join upn_parking_lot as pl on pl.parking_lot_id = bo.parking_lot_id
    inner join upn_parking_floor as pf on pf.pf_id = pl.pf_id
    where bo.booking_status = 1;
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `getDataForUser` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `getDataForUser`(
    IN user_name VARCHAR(50),
    IN user_pass VARCHAR(50)
)
begin
	select pe.people_id,pe.people_name,pe.people_lastname,pe.people_email,
    pe.people_code,pe.people_phone_number,pg.gender_name,se.sede_name,pe.number_plate,
    ro.role_name,vi.view_id,vi.view_name
    from upn_user as us 
    inner join upn_user_role as ur
    on us.user_id=ur.user_id
    inner join upn_role as ro
    on ro.role_id=ur.role_id
    inner join upn_people as pe
    on pe.people_id=us.people_id
    inner join upn_role_view as rw
    on rw.role_id=ro.role_id
    inner join upn_view as vi 
    on vi.view_id=rw.view_id
    left join upn_people_gender as pg
    on pg.gender_id=pe.gender_id
    left join upn_sede as se
    on se.sede_id=pe.sede_id
    where ro.role_status=1 and us.user_status=1
    and ur.user_role_status=1 and 
    us.user_name=user_name and us.user_pass=user_pass;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `getFloorEnabled` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `getFloorEnabled`()
begin
	SELECT pf_id,pf_name FROM upn_parking_floor where pf_status=1;
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `getHistoryBookingByUser` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `getHistoryBookingByUser`(
in people_id_x bigint, in people_code_x VARCHAR(50)
)
begin
	select bo.booking_detail_id,bo.people_id,bo.people_code,bo.people_name,bo.people_lastname,
    bo.people_email,bo.parking_lot_id,bo.parking_lot_code,bo.parking_lot_number,bo.booking_cond_id,bo.booking_cond_name,
    bo.booking_record_datetime,pe.number_plate,se.sede_name from upn_booking_details as bo 
    inner join upn_people as pe
    on pe.people_id=bo.people_id
    inner join upn_sede as se 
    on se.sede_id = pe.sede_id
    where bo.people_id=people_id_x and bo.people_code=people_code_x
    and bo.booking_status = 1;
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `getLastBookingForUser` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `getLastBookingForUser`(
    in people_id bigint,
    in people_code varchar(50),
	IN booking_record_datetime TIMESTAMP
)
begin
	select * from upn_booking as bo where bo.people_id=people_id and bo.people_code=people_code and bo.booking_status=1
    and DATE(bo.booking_record_datetime)=DATE(booking_record_datetime);
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `getLastBookingsForUser` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `getLastBookingsForUser`(
in people_id bigint,
in people_code varchar(50),
in booking_record_datetime timestamp
)
BEGIN
    SELECT * FROM upn_booking as bo WHERE bo.booking_status = 1 and bo.people_id=people_id and bo.people_code=people_code
    and DATE(bo.booking_record_datetime)=DATE(booking_record_datetime);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `getParkingLotEnabled` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `getParkingLotEnabled`()
begin
	select pf.pf_id, pf.pf_name, pl.parking_lot_id, pl.parking_lot_code, pl.parking_lot_number, pl.parking_lot_used
	from upn_parking_floor as pf
	left join upn_parking_lot as pl
	on pf.pf_id=pl.pf_id
    where pf.pf_status=1 and pl.parking_lot_status=1;
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `identifierUser` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `identifierUser`(
    IN user_name VARCHAR(50),
    IN user_pass VARCHAR(50),
    OUT condition_query BIT
)
BEGIN
    DECLARE count_data BIGINT;

    SET count_data = (
        SELECT COUNT(user_id)
        FROM upn_user as us
        WHERE us.user_name = user_name
          AND us.user_pass = user_pass
          AND us.user_status = 1
    );

    IF count_data = 1 THEN
        SET condition_query = 1;
    ELSE
        SET condition_query = 0;
    END IF;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `orchestratorBookingForUser` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `orchestratorBookingForUser`(
    IN people_id_x BIGINT, 
    IN people_code_x VARCHAR(50), 
    IN people_name_x VARCHAR(100),
    IN people_lastname_x VARCHAR(100), 
    IN people_email_x VARCHAR(100),
    IN parking_lot_id_x BIGINT, 
    IN parking_lot_code_x VARCHAR(20), 
    IN parking_lot_number_x VARCHAR(10), 
    IN booking_cond_id_x BIGINT,
    IN booking_record_datetime_x TIMESTAMP
)
begin
	declare existsBooking bigint;
    set existsBooking=(select count(booking_id) from upn_booking as bo where bo.people_id=people_id_x and bo.people_code=people_code_x and bo.booking_status=1);
    IF existsBooking = 1 THEN
        call updateBookingForUser(people_id_x,people_code_x,people_name_x,people_lastname_x,people_email_x,
        parking_lot_id_x,parking_lot_code_x,parking_lot_number_x,booking_cond_id_x,booking_record_datetime_x);
    ELSE
        call createBookingForUser(people_id_x,people_code_x,people_name_x,people_lastname_x,people_email_x,
        parking_lot_id_x,parking_lot_code_x,parking_lot_number_x,booking_cond_id_x,booking_record_datetime_x);
    END IF;
    call createBookingDetailsForUser(people_id_x,people_code_x,people_name_x,people_lastname_x,people_email_x,
        parking_lot_id_x,parking_lot_code_x,parking_lot_number_x,booking_cond_id_x,booking_record_datetime_x);
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_close_session` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_close_session`(IN p_id BIGINT)
BEGIN
    UPDATE upn_sessions SET session_status = 0 WHERE session_id = p_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_create_booking` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_create_booking`(
    IN p_people_id BIGINT,
    IN p_parking_lot_id BIGINT,
    IN p_booking_cond_id BIGINT
)
BEGIN
    DECLARE v_code VARCHAR(50);
    DECLARE v_name VARCHAR(100);
    DECLARE v_lastname VARCHAR(100);
    DECLARE v_email VARCHAR(100);

    DECLARE v_lot_code VARCHAR(20);
    DECLARE v_lot_number VARCHAR(10);
    DECLARE v_cond_name VARCHAR(50);

    -- Datos de la persona
    SELECT people_code, people_name, people_lastname, people_email
    INTO v_code, v_name, v_lastname, v_email
    FROM upn_People WHERE people_id = p_people_id;

    -- Datos del espacio
    SELECT parking_lot_code, parking_lot_number
    INTO v_lot_code, v_lot_number
    FROM upn_parking_lot WHERE parking_lot_id = p_parking_lot_id;

    -- Datos condición
    SELECT booking_cond_name
    INTO v_cond_name
    FROM upn_booking_condition WHERE booking_cond_id = p_booking_cond_id;

    -- Insertar la reserva
    INSERT INTO upn_booking(
        people_id, people_code, people_name, people_lastname, people_email,
        parking_lot_id, parking_lot_code, parking_lot_number,
        booking_cond_id, booking_cond_name,
        booking_record_datetime
    )
    VALUES (
        p_people_id, v_code, v_name, v_lastname, v_email,
        p_parking_lot_id, v_lot_code, v_lot_number,
        p_booking_cond_id, v_cond_name,
        NOW()
    );

    -- Marcar espacio como ocupado
    UPDATE upn_parking_lot SET parking_lot_used = 1 WHERE parking_lot_id = p_parking_lot_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_create_booking_condition` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_create_booking_condition`(IN p_name VARCHAR(50), IN p_desc VARCHAR(100))
BEGIN
    INSERT INTO upn_booking_condition(booking_cond_name, booking_cond_description) VALUES (p_name, p_desc);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_create_booking_detail` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_create_booking_detail`(
    IN p_booking_id BIGINT,
    IN p_people_id BIGINT,
    IN p_parking_lot_id BIGINT,
    IN p_booking_cond_id BIGINT
)
BEGIN
    DECLARE v_code VARCHAR(50);
    DECLARE v_name VARCHAR(100);
    DECLARE v_lastname VARCHAR(100);
    DECLARE v_email VARCHAR(100);

    DECLARE v_lot_code VARCHAR(20);
    DECLARE v_lot_number VARCHAR(10);
    DECLARE v_cond_name VARCHAR(50);

    -- Datos de la persona
    SELECT people_code, people_name, people_lastname, people_email
    INTO v_code, v_name, v_lastname, v_email
    FROM upn_People WHERE people_id = p_people_id;

    -- Datos del espacio
    SELECT parking_lot_code, parking_lot_number
    INTO v_lot_code, v_lot_number
    FROM upn_parking_lot WHERE parking_lot_id = p_parking_lot_id;

    -- Datos condición
    SELECT booking_cond_name
    INTO v_cond_name
    FROM upn_booking_condition WHERE booking_cond_id = p_booking_cond_id;

    -- Insertar detalle
    INSERT INTO upn_booking_details(
        booking_id, people_id, people_code, people_name, people_lastname, people_email,
        parking_lot_id, parking_lot_code, parking_lot_number,
        booking_cond_id, booking_cond_name,
        booking_record_datetime
    )
    VALUES (
        p_booking_id, p_people_id, v_code, v_name, v_lastname, v_email,
        p_parking_lot_id, v_lot_code, v_lot_number,
        p_booking_cond_id, v_cond_name,
        NOW()
    );
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_create_floor` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_create_floor`(IN p_name VARCHAR(50), IN p_desc VARCHAR(100))
BEGIN
    INSERT INTO upn_parking_floor(pf_name, pf_description) VALUES (p_name, p_desc);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_create_parking_lot` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_create_parking_lot`(IN p_pf_id BIGINT, IN p_code VARCHAR(20), IN p_number VARCHAR(10))
BEGIN
    INSERT INTO upn_parking_lot(pf_id, parking_lot_code, parking_lot_number) VALUES (p_pf_id, p_code, p_number);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_create_people` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_create_people`(
    IN p_code VARCHAR(50),
    IN p_name VARCHAR(100),
    IN p_lastname VARCHAR(100),
    IN p_email VARCHAR(100),
    IN p_phone VARCHAR(15)
)
BEGIN
    INSERT INTO upn_people(people_code, people_name, people_lastname, people_email, people_phone_number)
    VALUES (p_code, p_name, p_lastname, p_email, p_phone);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_create_role` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_create_role`(IN p_name VARCHAR(50), IN p_desc VARCHAR(50))
BEGIN
    INSERT INTO upn_role(role_name, role_description) VALUES (p_name, p_desc);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_create_role_view` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_create_role_view`(IN p_role_id BIGINT, IN p_view_id BIGINT)
BEGIN
    INSERT INTO upn_role_view(role_id, view_id) VALUES (p_role_id, p_view_id);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_create_session` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_create_session`(IN p_user_id BIGINT, IN p_token TEXT)
BEGIN
    INSERT INTO upn_sessions(user_id, session_token, session_record_date)
    VALUES (p_user_id, p_token, NOW());
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_create_user` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_create_user`(
    IN p_email VARCHAR(100),
    IN p_name VARCHAR(50),
    IN p_pass TEXT,
    IN p_people_id BIGINT
)
BEGIN
    INSERT INTO upn_user(user_email, user_name, user_pass, people_id, people_firstName, people_lastName)
    SELECT p_email, p_name, p_pass, people_id, people_name, people_lastname
    FROM upn_People WHERE people_id = p_people_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_create_view` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_create_view`(IN p_name VARCHAR(50), IN p_desc VARCHAR(50))
BEGIN
    INSERT INTO upn_view(view_name, view_description) VALUES (p_name, p_desc);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_delete_booking_detail` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_delete_booking_detail`(IN p_detail_id BIGINT)
BEGIN
    UPDATE upn_booking_details SET booking_status = 0 WHERE booking_detail_id = p_detail_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_delete_people` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_delete_people`(IN p_id BIGINT)
BEGIN
    UPDATE upn_people SET people_status = 0 WHERE people_id = p_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_delete_role` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_delete_role`(IN p_id BIGINT)
BEGIN
    UPDATE upn_role SET role_status = 0 WHERE role_id = p_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_delete_role_view` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_delete_role_view`(IN p_id BIGINT)
BEGIN
    UPDATE upn_role_view SET role_view_status = 0 WHERE role_view_id = p_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_delete_user` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_delete_user`(IN p_id BIGINT)
BEGIN
    UPDATE upn_user SET user_status = 0 WHERE user_id = p_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_delete_view` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_delete_view`(IN p_id BIGINT)
BEGIN
    UPDATE upn_view SET view_status = 0 WHERE view_id = p_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_free_parking_lot` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_free_parking_lot`(IN p_id BIGINT)
BEGIN
    UPDATE upn_parking_lot SET parking_lot_used = 0 WHERE parking_lot_id = p_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_get_booking_conditions` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_get_booking_conditions`()
BEGIN
    SELECT * FROM upn_booking_condition WHERE booking_cond_Status = 1;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_get_booking_details` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_get_booking_details`(IN p_booking_id BIGINT)
BEGIN
    SELECT * FROM upn_booking_details WHERE booking_id = p_booking_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_get_floors` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_get_floors`()
BEGIN
    SELECT * FROM upn_parking_floor WHERE pf_status = 1;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_get_parking_lots` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_get_parking_lots`()
BEGIN
    SELECT * FROM upn_parking_lot WHERE parking_lot_status = 1;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_get_people` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_get_people`()
BEGIN
    SELECT * FROM upn_people WHERE people_status = 1;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_get_roles` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_get_roles`()
BEGIN
    SELECT * FROM upn_role WHERE role_status = 1;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_get_role_views` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_get_role_views`()
BEGIN
    SELECT rv.role_view_id, r.role_name, v.view_name
    FROM upn_role_view rv
    JOIN upn_role r ON rv.role_id = r.role_id
    JOIN upn_view v ON rv.view_id = v.view_id
    WHERE rv.role_view_status = 1;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_get_sessions` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_get_sessions`()
BEGIN
    SELECT * FROM upn_sessions WHERE session_status = 1;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_get_users` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_get_users`()
BEGIN
    SELECT * FROM upn_user WHERE user_status = 1;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_get_views` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_get_views`()
BEGIN
    SELECT * FROM upn_view WHERE view_status = 1;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_update_people` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_update_people`(
    IN p_id BIGINT,
    IN p_name VARCHAR(100),
    IN p_lastname VARCHAR(100),
    IN p_email VARCHAR(100),
    IN p_phone VARCHAR(15)
)
BEGIN
    UPDATE upn_people
    SET people_name = p_name,
        people_lastname = p_lastname,
        people_email = p_email,
        people_phone_number = p_phone
    WHERE people_id = p_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_update_role` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_update_role`(IN p_id BIGINT, IN p_name VARCHAR(50), IN p_desc VARCHAR(50))
BEGIN
    UPDATE upn_role
    SET role_name = p_name,
        role_description = p_desc
    WHERE role_id = p_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_update_user` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_update_user`(
    IN p_id BIGINT,
    IN p_name VARCHAR(50),
    IN p_pass TEXT,
    IN p_email VARCHAR(100)
)
BEGIN
    UPDATE upn_user
    SET user_name = p_name,
        user_pass = p_pass,
        user_email = p_email
    WHERE user_id = p_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_update_view` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_update_view`(IN p_id BIGINT, IN p_name VARCHAR(50), IN p_desc VARCHAR(50))
BEGIN
    UPDATE upn_view
    SET view_name = p_name,
        view_description = p_desc
    WHERE view_id = p_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `updateBookingForUser` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `updateBookingForUser`(
    IN people_id_x BIGINT, 
    IN people_code_x VARCHAR(50), 
    IN people_name_x VARCHAR(100),
    IN people_lastname_x VARCHAR(100), 
    IN people_email_x VARCHAR(100),
    IN parking_lot_id_x BIGINT, 
    IN parking_lot_code_x VARCHAR(20), 
    IN parking_lot_number_x VARCHAR(10), 
    IN booking_cond_id_x BIGINT,
    IN booking_record_datetime_x TIMESTAMP
)
begin
    DECLARE v_error_message TEXT DEFAULT NULL;
	DECLARE booking_cond_name_x varchar(50);
    
	DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
    BEGIN
        GET DIAGNOSTICS CONDITION 1 v_error_message = MESSAGE_TEXT;
        ROLLBACK;
        INSERT INTO error_log(procedure_name, error_message)
        VALUES ('updateBookingForUser', v_error_message);
    END;
		
	START TRANSACTION;
		set booking_cond_name_x = (select booking_cond_name from upn_booking_condition where booking_cond_id=booking_cond_id_x);
        	update upn_booking set people_name=people_name_x,people_lastname=people_lastname_x,people_email=people_email_x,
		parking_lot_id=parking_lot_id_x,parking_lot_code=parking_lot_code_x,parking_lot_number=parking_lot_number_x,booking_cond_id=booking_cond_id_x,
		booking_cond_name=booking_cond_name_x,booking_record_datetime=booking_record_datetime_x
        where people_id=people_id_x and people_code=people_code_x;
    COMMIT;
    
    -- Si hubo error, devolverlo como resultado
    IF v_error_message IS NOT NULL THEN
        SELECT 'ERROR' AS status, v_error_message AS message;
    ELSE
        SELECT 'OK' AS status, 'Reserva actualizada con éxito' AS message;
    END IF;

end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `usedParkingByUser` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `usedParkingByUser`(
	in parking_lot_id bigint,
    in parking_lot_code varchar(20),
    in parking_lot_used bit
)
begin
	DECLARE v_error_message TEXT DEFAULT NULL;

    DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
    BEGIN
        GET DIAGNOSTICS CONDITION 1 v_error_message = MESSAGE_TEXT;
        ROLLBACK;
        INSERT INTO error_log(procedure_name, error_message)
        VALUES ('usedParkingByUser', v_error_message);
    END;
    
    START TRANSACTION;
		update upn_parking_lot as pl set pl.parking_lot_used = parking_lot_used where pl.parking_lot_id = parking_lot_id and pl.parking_lot_code = parking_lot_code;
    COMMIT;
    
    -- Si hubo error, devolverlo como resultado
    IF v_error_message IS NOT NULL THEN
        SELECT 'ERROR' AS status, v_error_message AS message;
    ELSE
        SELECT 'OK' AS status, 'Datos actualizados con éxito' AS message;
    END IF;

end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `validateBookingBySecurity` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `validateBookingBySecurity`(
	in booking_id_x bigint,
    in people_id_x bigint,
    in people_code_x varchar(50),
    in booking_cond_id_x bigint,
    in booking_record_datetime_x TIMESTAMP
)
begin
	
    DECLARE v_error_message TEXT DEFAULT NULL;
	
    DECLARE people_name_x VARCHAR(100);
    DECLARE people_lastname_x VARCHAR(100);
    DECLARE people_email_x VARCHAR(100);
    DECLARE parking_lot_id_x BIGINT;
    DECLARE parking_lot_code_x VARCHAR(20);
    DECLARE parking_lot_number_x VARCHAR(10);
    
    DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
    BEGIN
        GET DIAGNOSTICS CONDITION 1 v_error_message = MESSAGE_TEXT;
        ROLLBACK;
        INSERT INTO error_log(procedure_name, error_message)
        VALUES ('validateBookingBySecurity', v_error_message);
    END;
	START TRANSACTION;
		update upn_booking as bo set bo.booking_cond_id = booking_cond_id_x, bo.booking_cond_name = (select bc.booking_cond_name from upn_booking_condition as bc where bc.booking_cond_id=booking_cond_id_x)
        where bo.booking_id = booking_id_x and bo.people_id = people_id_x and bo.people_code = people_code_x;
        
    SELECT 
        people_name,
        people_lastname,
        people_email,
        parking_lot_id,
        parking_lot_code,
        parking_lot_number
    INTO 
        people_name_x,
        people_lastname_x,
        people_email_x,
        parking_lot_id_x,
        parking_lot_code_x,
        parking_lot_number_x
    FROM upn_booking
    WHERE booking_id = booking_id_x;
    
        call createBookingDetailsForUser(people_id_X,people_code_x,people_name_x,people_lastname_x,people_email_x,parking_lot_id_x,
        parking_lot_code_x,parking_lot_number_x,booking_cond_id_x,booking_record_datetime_x);
        
	COMMIT;
    
    -- Si hubo error, devolverlo como resultado
    IF v_error_message IS NOT NULL THEN
        SELECT 'ERROR' AS status, v_error_message AS message;
    ELSE
        SELECT 'OK' AS status, 'Datos validados con éxito' AS message;
    END IF;
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `validateUsedParkingLot` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'STRICT_TRANS_TABLES,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `validateUsedParkingLot`(
in parking_lot_id bigint,
in parking_lot_code varchar(20)
)
begin
	select pl.parking_lot_id,pl.parking_lot_code,pl.parking_lot_used
    from upn_parking_lot as pl where pl.parking_lot_id=parking_lot_id and pl.parking_lot_code=parking_lot_code
    and pl.parking_lot_status=1;
end ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-10-11 16:10:37
