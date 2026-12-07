-- MySQL dump 10.13  Distrib 9.7.2, for Linux (aarch64)
--
-- Host: localhost    Database: car_rental
-- ------------------------------------------------------
-- Server version	9.7.2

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
-- Table structure for table `cars`
--

DROP TABLE IF EXISTS `cars`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cars` (
  `car_id` int NOT NULL AUTO_INCREMENT,
  `registration_plate` varchar(10) NOT NULL,
  `year_of_manufacture` smallint unsigned NOT NULL,
  `colour` varchar(20) NOT NULL,
  `car_condition` enum('Чудовий','Гарний','В ремонті') NOT NULL DEFAULT 'Чудовий',
  `mileage` mediumint unsigned NOT NULL,
  `model_id` int DEFAULT NULL,
  PRIMARY KEY (`car_id`),
  UNIQUE KEY `registration_plate` (`registration_plate`),
  KEY `fk_cars_models` (`model_id`),
  CONSTRAINT `fk_cars_models` FOREIGN KEY (`model_id`) REFERENCES `models` (`model_id`) ON DELETE RESTRICT,
  CONSTRAINT `cars_chk_1` CHECK (((`year_of_manufacture` > 1900) and (`year_of_manufacture` < 2100)))
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cars`
--

LOCK TABLES `cars` WRITE;
/*!40000 ALTER TABLE `cars` DISABLE KEYS */;
INSERT INTO `cars` VALUES (1,'AO1111AA',2020,'Чорний','Чудовий',45000,1),(2,'AO2222BB',2021,'Білий','Чудовий',30000,2),(3,'AO3333CC',2018,'Синій','Гарний',85000,3),(4,'AO4444DD',2022,'Червоний','Чудовий',15000,4),(5,'AO5555EE',2019,'Сріблястий','Гарний',70000,5),(6,'AO6666FF',2021,'Сірий','В ремонті',40000,6),(7,'AO7777GG',2017,'Чорний','Гарний',110000,7),(8,'AO8888HH',2020,'Білий','Чудовий',55000,8),(9,'AO9999II',2023,'Синій','Чудовий',5000,9),(10,'AO0000JJ',2019,'Червоний','Гарний',60000,10),(11,'AO1112AA',2021,'Сріблястий','Чудовий',25000,1),(12,'AO1113AA',2019,'Чорний','Гарний',60000,1),(13,'AO2223BB',2022,'Чорний','Чудовий',12000,2);
/*!40000 ALTER TABLE `cars` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `clients`
--

DROP TABLE IF EXISTS `clients`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `clients` (
  `client_id` int NOT NULL AUTO_INCREMENT,
  `first_name` varchar(20) NOT NULL,
  `last_name` varchar(20) NOT NULL,
  `patronymic` varchar(20) DEFAULT NULL,
  `driving_licence_number` varchar(10) NOT NULL,
  `driving_licence_date_of_issue` date NOT NULL,
  PRIMARY KEY (`client_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `clients`
--

LOCK TABLES `clients` WRITE;
/*!40000 ALTER TABLE `clients` DISABLE KEYS */;
INSERT INTO `clients` VALUES (1,'Олександр','Мельник','Іванович','BXT123456','2023-05-20'),(2,'Марія','Коваленко','Василівна','BXT654321','2021-11-12'),(3,'Іван','Гончар',NULL,'AO9876543','2022-08-30'),(4,'Олена','Бойко','Петрівна','AO1122334','2020-02-15'),(5,'Дмитро','Шевченко','Олександрович','AO5566778','2019-07-22'),(6,'Анна','Ткаченко','Андріївна','AO9988776','2021-03-10'),(7,'Сергій','Кравченко','Вікторович','AO2233445','2021-09-05'),(8,'Наталія','Олійник',NULL,'AO6677889','2022-12-01'),(9,'Василь','Поліщук','Степанович','AO3344556','2021-04-18'),(10,'Юлія','Лисенко','Володимирівна','AO7788990','2022-01-25');
/*!40000 ALTER TABLE `clients` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `ended_agreement`
--

DROP TABLE IF EXISTS `ended_agreement`;
/*!50001 DROP VIEW IF EXISTS `ended_agreement`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `ended_agreement` AS SELECT 
 1 AS `agreement_date`,
 1 AS `agreement_duration_days`,
 1 AS `agreement_cost`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `models`
--

DROP TABLE IF EXISTS `models`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `models` (
  `model_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(20) NOT NULL,
  `make` varchar(20) NOT NULL,
  `capacity` smallint unsigned NOT NULL,
  `price_per_day` decimal(10,2) unsigned NOT NULL DEFAULT '1000.00',
  `body` varchar(20) NOT NULL,
  PRIMARY KEY (`model_id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `models`
--

LOCK TABLES `models` WRITE;
/*!40000 ALTER TABLE `models` DISABLE KEYS */;
INSERT INTO `models` VALUES (1,'Camry','Toyota',5,1200.00,'sedan'),(2,'Corolla','Toyota',5,900.00,'sedan'),(3,'RAV4','Toyota',5,1400.00,'suv'),(4,'Yaris Cross','Toyota',5,1100.00,'suv'),(5,'X5','BMW',5,2500.00,'suv'),(6,'X3','BMW',5,2000.00,'suv'),(7,'M4','BMW',4,2800.00,'coupe'),(8,'Golf','Volkswagen',5,900.00,'hatchback'),(9,'Passat','Volkswagen',5,1200.00,'sedan'),(10,'ID.4','Volkswagen',5,1000.00,'suv'),(11,'Mustang','Ford',4,2000.00,'coupe'),(12,'Focus','Ford',5,850.00,'hatchback'),(13,'A6','Audi',5,2000.00,'sedan'),(14,'911','Porsche',2,4500.00,'coupe'),(15,'718 Cayman','Porsche',2,3200.00,'sedan');
/*!40000 ALTER TABLE `models` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rental_agreements`
--

DROP TABLE IF EXISTS `rental_agreements`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rental_agreements` (
  `rental_agreement_id` int NOT NULL AUTO_INCREMENT,
  `client_id` int NOT NULL,
  `car_id` int NOT NULL,
  `agreement_date` date NOT NULL,
  `agreement_duration_days` smallint unsigned NOT NULL,
  `agreement_cost` decimal(10,2) unsigned NOT NULL,
  `return_date` date DEFAULT NULL,
  PRIMARY KEY (`rental_agreement_id`),
  KEY `fk_rental_agreements_clients` (`client_id`),
  KEY `fk_rental_agreements_cars` (`car_id`),
  CONSTRAINT `fk_rental_agreements_cars` FOREIGN KEY (`car_id`) REFERENCES `cars` (`car_id`) ON DELETE RESTRICT,
  CONSTRAINT `fk_rental_agreements_clients` FOREIGN KEY (`client_id`) REFERENCES `clients` (`client_id`) ON DELETE RESTRICT,
  CONSTRAINT `rental_agreements_chk_1` CHECK ((`agreement_duration_days` < 366))
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rental_agreements`
--

LOCK TABLES `rental_agreements` WRITE;
/*!40000 ALTER TABLE `rental_agreements` DISABLE KEYS */;
INSERT INTO `rental_agreements` VALUES (1,1,1,'2026-10-01',5,1000.00,'2026-10-06'),(2,2,2,'2026-10-02',3,7500.00,'2026-10-05'),(3,3,3,'2026-10-05',7,6300.00,'2026-10-12'),(4,4,4,'2026-10-10',2,4000.00,NULL),(5,5,5,'2026-10-15',10,10000.00,NULL),(6,6,7,'2026-10-18',4,3400.00,'2026-10-22'),(7,2,8,'2026-10-20',5,5500.00,'2026-10-25'),(8,8,9,'2026-10-25',1,1400.00,'2026-10-26'),(9,9,10,'2026-10-28',3,2850.00,'2026-10-31'),(10,10,1,'2026-11-01',14,16800.00,NULL),(11,3,1,'2026-10-10',5,6000.00,'2026-10-15'),(12,3,11,'2026-11-05',2,2400.00,'2026-11-07'),(13,1,2,'2026-11-15',3,7500.00,'2026-11-18'),(14,8,3,'2026-11-01',4,3600.00,'2026-11-05'),(15,9,3,'2026-11-10',2,1800.00,NULL);
/*!40000 ALTER TABLE `rental_agreements` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Final view structure for view `ended_agreement`
--

/*!50001 DROP VIEW IF EXISTS `ended_agreement`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`%` SQL SECURITY DEFINER */
/*!50001 VIEW `ended_agreement` AS select `rental_agreements`.`agreement_date` AS `agreement_date`,`rental_agreements`.`agreement_duration_days` AS `agreement_duration_days`,`rental_agreements`.`agreement_cost` AS `agreement_cost` from `rental_agreements` where (`rental_agreements`.`return_date` is not null) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-09 10:20:33
