-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: localhost    Database: sales
-- ------------------------------------------------------
-- Server version	8.0.43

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
-- Table structure for table `customer`
--

DROP TABLE IF EXISTS `customer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customer` (
  `CUST_ID` int NOT NULL,
  `CUST_NAME` varchar(50) DEFAULT NULL,
  `CITY` varchar(50) DEFAULT NULL,
  `EMAIL` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`CUST_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customer`
--

LOCK TABLES `customer` WRITE;
/*!40000 ALTER TABLE `customer` DISABLE KEYS */;
INSERT INTO `customer` VALUES (101,'Priya','Chennai','priya@gmail.com'),(102,'Rahul','Bangalore','rahul@gmail.com'),(103,'Anu','Hyderabad','anu@gmail.com'),(104,'Karthik','Chennai','karthik@gmail.com'),(105,'Sneha','Mumbai','sneha@gmail.com');
/*!40000 ALTER TABLE `customer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dim_cust`
--

DROP TABLE IF EXISTS `dim_cust`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dim_cust` (
  `CUST_KEY` int NOT NULL AUTO_INCREMENT,
  `CUST_ID` int DEFAULT NULL,
  `CUST_NAME` varchar(50) DEFAULT NULL,
  `CITY` varchar(50) DEFAULT NULL,
  `EMAIL` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`CUST_KEY`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dim_cust`
--

LOCK TABLES `dim_cust` WRITE;
/*!40000 ALTER TABLE `dim_cust` DISABLE KEYS */;
INSERT INTO `dim_cust` VALUES (1,101,'Priya','Chennai','priya@gmail.com'),(2,102,'Rahul','Bangalore','rahul@gmail.com'),(3,103,'Anu','Hyderabad','anu@gmail.com'),(4,104,'Karthik','Chennai','karthik@gmail.com'),(5,105,'Sneha','Mumbai','sneha@gmail.com');
/*!40000 ALTER TABLE `dim_cust` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dim_date`
--

DROP TABLE IF EXISTS `dim_date`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dim_date` (
  `DATE_KEY` int NOT NULL,
  `FULL_DATE` date DEFAULT NULL,
  `DAY` int DEFAULT NULL,
  `MONTH` int DEFAULT NULL,
  `MONTH_NAME` varchar(20) DEFAULT NULL,
  `QUARTER` int DEFAULT NULL,
  `YEAR` int DEFAULT NULL,
  PRIMARY KEY (`DATE_KEY`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dim_date`
--

LOCK TABLES `dim_date` WRITE;
/*!40000 ALTER TABLE `dim_date` DISABLE KEYS */;
INSERT INTO `dim_date` VALUES (20261201,'2026-12-01',1,12,'December',4,2026),(20261202,'2026-12-02',2,12,'December',4,2026),(20261203,'2026-12-03',3,12,'December',4,2026),(20261204,'2026-12-04',4,12,'December',4,2026),(20261205,'2026-12-05',5,12,'December',4,2026);
/*!40000 ALTER TABLE `dim_date` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dim_product`
--

DROP TABLE IF EXISTS `dim_product`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dim_product` (
  `PRODUCT_KEY` int NOT NULL AUTO_INCREMENT,
  `PRODUCT_ID` int DEFAULT NULL,
  `PRODUCT_NAME` varchar(50) DEFAULT NULL,
  `CATEGORY` varchar(50) DEFAULT NULL,
  `PRICE` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`PRODUCT_KEY`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dim_product`
--

LOCK TABLES `dim_product` WRITE;
/*!40000 ALTER TABLE `dim_product` DISABLE KEYS */;
INSERT INTO `dim_product` VALUES (1,201,'Laptop','Electronics',55000.00),(2,202,'Mobile','Electronics',20000.00),(3,203,'Headphones','Accessories',2500.00),(4,204,'Keyboard','Accessories',1500.00),(5,205,'Chair','Furniture',5000.00);
/*!40000 ALTER TABLE `dim_product` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fact_sales`
--

DROP TABLE IF EXISTS `fact_sales`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fact_sales` (
  `SALES_KEY` int NOT NULL AUTO_INCREMENT,
  `DETAIL_ID` int DEFAULT NULL,
  `ORDER_ID` int DEFAULT NULL,
  `CUST_KEY` int DEFAULT NULL,
  `PRODUCT_KEY` int DEFAULT NULL,
  `DATE_KEY` int DEFAULT NULL,
  `QUANTITY` int DEFAULT NULL,
  `UNIT_PRICE` decimal(10,2) DEFAULT NULL,
  `SALES_AMOUNT` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`SALES_KEY`),
  KEY `CUST_KEY` (`CUST_KEY`),
  KEY `PRODUCT_KEY` (`PRODUCT_KEY`),
  KEY `DATE_KEY` (`DATE_KEY`),
  CONSTRAINT `fact_sales_ibfk_1` FOREIGN KEY (`CUST_KEY`) REFERENCES `dim_cust` (`CUST_KEY`),
  CONSTRAINT `fact_sales_ibfk_2` FOREIGN KEY (`PRODUCT_KEY`) REFERENCES `dim_product` (`PRODUCT_KEY`),
  CONSTRAINT `fact_sales_ibfk_3` FOREIGN KEY (`DATE_KEY`) REFERENCES `dim_date` (`DATE_KEY`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fact_sales`
--

LOCK TABLES `fact_sales` WRITE;
/*!40000 ALTER TABLE `fact_sales` DISABLE KEYS */;
INSERT INTO `fact_sales` VALUES (1,1,301,1,1,20261201,1,55000.00,55000.00),(2,2,302,2,2,20261202,1,20000.00,20000.00),(3,3,303,3,3,20261203,1,2500.00,2500.00),(4,4,304,1,4,20261204,1,1500.00,1500.00),(5,5,305,5,5,20261205,1,5000.00,5000.00),(8,1,301,1,1,20261201,1,55000.00,55000.00),(9,2,302,2,2,20261202,1,20000.00,20000.00),(10,3,303,3,3,20261203,1,2500.00,2500.00),(11,4,304,1,4,20261204,1,1500.00,1500.00),(12,5,305,5,5,20261205,1,5000.00,5000.00);
/*!40000 ALTER TABLE `fact_sales` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_details`
--

DROP TABLE IF EXISTS `order_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_details` (
  `DETAIL_ID` int NOT NULL,
  `ORDER_ID` int DEFAULT NULL,
  `PRODUCT_ID` int DEFAULT NULL,
  `QUANTITY` int DEFAULT NULL,
  `UNIT_PRICE` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`DETAIL_ID`),
  KEY `ORDER_ID` (`ORDER_ID`),
  KEY `PRODUCT_ID` (`PRODUCT_ID`),
  CONSTRAINT `order_details_ibfk_1` FOREIGN KEY (`ORDER_ID`) REFERENCES `orders` (`ORDER_ID`),
  CONSTRAINT `order_details_ibfk_2` FOREIGN KEY (`PRODUCT_ID`) REFERENCES `products` (`PRODUCT_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_details`
--

LOCK TABLES `order_details` WRITE;
/*!40000 ALTER TABLE `order_details` DISABLE KEYS */;
INSERT INTO `order_details` VALUES (1,301,201,1,55000.00),(2,302,202,1,20000.00),(3,303,203,1,2500.00),(4,304,204,1,1500.00),(5,305,205,1,5000.00);
/*!40000 ALTER TABLE `order_details` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `ORDER_ID` int NOT NULL,
  `CUST_ID` int DEFAULT NULL,
  `ORDER_DATE` date DEFAULT NULL,
  `TOTAL_AMOUNT` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`ORDER_ID`),
  KEY `CUST_ID` (`CUST_ID`),
  CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`CUST_ID`) REFERENCES `customer` (`CUST_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (301,101,'2026-12-01',55000.00),(302,102,'2026-12-02',20000.00),(303,103,'2026-12-03',2500.00),(304,101,'2026-12-04',1500.00),(305,105,'2026-12-05',5000.00);
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `PRODUCT_ID` int NOT NULL,
  `PRODUCT_NAME` varchar(50) DEFAULT NULL,
  `CATEGORY` varchar(50) DEFAULT NULL,
  `PRICE` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`PRODUCT_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (201,'Laptop','Electronics',55000.00),(202,'Mobile','Electronics',20000.00),(203,'Headphones','Accessories',2500.00),(204,'Keyboard','Accessories',1500.00),(205,'Chair','Furniture',5000.00);
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-17 11:16:33
-- Feature branch practice
SELECT COUNT(*) AS total_customers
FROM customer;