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
-- Dumping data for table `cars`
--

LOCK TABLES `cars` WRITE;
/*!40000 ALTER TABLE `cars` DISABLE KEYS */;
INSERT INTO `cars` VALUES (1,'AO1111AA',2020,'Чорний','Чудовий',45000,1),(2,'AO2222BB',2021,'Білий','Чудовий',30000,2),(3,'AO3333CC',2018,'Синій','Гарний',85000,3),(4,'AO4444DD',2022,'Червоний','Чудовий',15000,4),(5,'AO5555EE',2019,'Сріблястий','Гарний',70000,5),(6,'AO6666FF',2021,'Сірий','В ремонті',40000,6),(7,'AO7777GG',2017,'Чорний','Гарний',110000,7),(8,'AO8888HH',2020,'Білий','Чудовий',55000,8),(9,'AO9999II',2023,'Синій','Чудовий',5000,9),(10,'AO0000JJ',2019,'Червоний','Гарний',60000,10),(11,'AO1112AA',2021,'Сріблястий','Чудовий',25000,1),(12,'AO1113AA',2019,'Чорний','Гарний',60000,1),(13,'AO2223BB',2022,'Чорний','Чудовий',12000,2);
/*!40000 ALTER TABLE `cars` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `clients`
--

LOCK TABLES `clients` WRITE;
/*!40000 ALTER TABLE `clients` DISABLE KEYS */;
INSERT INTO `clients` VALUES (1,'Олександр','Мельник','Іванович','BXT123456','2023-05-20'),(2,'Марія','Коваленко','Василівна','BXT654321','2021-11-12'),(3,'Іван','Гончар',NULL,'AO9876543','2022-08-30'),(4,'Олена','Бойко','Петрівна','AO1122334','2020-02-15'),(5,'Дмитро','Шевченко','Олександрович','AO5566778','2019-07-22'),(6,'Анна','Ткаченко','Андріївна','AO9988776','2021-03-10'),(7,'Сергій','Кравченко','Вікторович','AO2233445','2021-09-05'),(8,'Наталія','Олійник',NULL,'AO6677889','2022-12-01'),(9,'Василь','Поліщук','Степанович','AO3344556','2021-04-18'),(10,'Юлія','Лисенко','Володимирівна','AO7788990','2022-01-25');
/*!40000 ALTER TABLE `clients` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `models`
--

LOCK TABLES `models` WRITE;
/*!40000 ALTER TABLE `models` DISABLE KEYS */;
INSERT INTO `models` VALUES (1,'Camry','Toyota',5,1200.00,'sedan'),(2,'Corolla','Toyota',5,900.00,'sedan'),(3,'RAV4','Toyota',5,1400.00,'suv'),(4,'Yaris Cross','Toyota',5,1100.00,'suv'),(5,'X5','BMW',5,2500.00,'suv'),(6,'X3','BMW',5,2000.00,'suv'),(7,'M4','BMW',4,2800.00,'coupe'),(8,'Golf','Volkswagen',5,900.00,'hatchback'),(9,'Passat','Volkswagen',5,1200.00,'sedan'),(10,'ID.4','Volkswagen',5,1000.00,'suv'),(11,'Mustang','Ford',4,2000.00,'coupe'),(12,'Focus','Ford',5,850.00,'hatchback'),(13,'A6','Audi',5,2000.00,'sedan'),(14,'911','Porsche',2,4500.00,'coupe'),(15,'718 Cayman','Porsche',2,3200.00,'sedan');
/*!40000 ALTER TABLE `models` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `rental_agreements`
--

LOCK TABLES `rental_agreements` WRITE;
/*!40000 ALTER TABLE `rental_agreements` DISABLE KEYS */;
INSERT INTO `rental_agreements` VALUES (1,1,1,'2026-10-01',5,6000.00,'2026-10-06'),(2,2,2,'2026-10-02',3,7500.00,'2026-10-05'),(3,3,3,'2026-10-05',7,6300.00,'2026-10-12'),(4,4,4,'2026-10-10',2,4000.00,NULL),(5,5,5,'2026-10-15',10,10000.00,NULL),(6,6,7,'2026-10-18',4,3400.00,'2026-10-22'),(7,2,8,'2026-10-20',5,5500.00,'2026-10-25'),(8,8,9,'2026-10-25',1,1400.00,'2026-10-26'),(9,9,10,'2026-10-28',3,2850.00,'2026-10-31'),(10,10,1,'2026-11-01',14,16800.00,NULL),(11,3,1,'2026-10-10',5,6000.00,'2026-10-15'),(12,3,11,'2026-11-05',2,2400.00,'2026-11-07'),(13,1,2,'2026-11-15',3,7500.00,'2026-11-18'),(14,8,3,'2026-11-01',4,3600.00,'2026-11-05'),(15,9,3,'2026-11-10',2,1800.00,NULL);
/*!40000 ALTER TABLE `rental_agreements` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-07 22:10:02
