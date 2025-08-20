-- MySQL dump 10.13  Distrib 8.0.19, for Win64 (x86_64)
--
-- Host: localhost    Database: tienda_mario
-- ------------------------------------------------------
-- Server version	8.0.42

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
-- Table structure for table `articulo`
--

DROP TABLE IF EXISTS `articulo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `articulo` (
  `id` int NOT NULL,
  `nombre` varchar(50) DEFAULT NULL,
  `descripcion` varchar(255) DEFAULT NULL,
  `stock` int DEFAULT NULL,
  `proveedor` int DEFAULT NULL,
  `costo_compra` decimal(12,2) DEFAULT NULL,
  `costo_venta` decimal(12,2) DEFAULT NULL,
  `categoria` int DEFAULT NULL,
  `estado` tinyint DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `proveedor` (`proveedor`),
  KEY `categoria` (`categoria`),
  CONSTRAINT `articulo_ibfk_1` FOREIGN KEY (`proveedor`) REFERENCES `proveedor` (`id`),
  CONSTRAINT `articulo_ibfk_2` FOREIGN KEY (`categoria`) REFERENCES `categoria` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `articulo`
--

LOCK TABLES `articulo` WRITE;
/*!40000 ALTER TABLE `articulo` DISABLE KEYS */;
INSERT INTO `articulo` VALUES (1,'nevera','nevera',5,1,1000000.00,4000000.00,1,1),(2,'iphone','barato',3,2,1000.00,1500.00,2,1),(3,'televisor','smart tv',10,3,1500000.00,3500000.00,1,1),(4,'camisa','algodon',20,4,50000.00,90000.00,4,1),(5,'pan','pan fresco',50,5,500.00,800.00,5,1);
/*!40000 ALTER TABLE `articulo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `articulo_caracteristicas`
--

DROP TABLE IF EXISTS `articulo_caracteristicas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `articulo_caracteristicas` (
  `id` int NOT NULL,
  `articulo` int DEFAULT NULL,
  `caracteristica` int DEFAULT NULL,
  `valor` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `articulo` (`articulo`),
  CONSTRAINT `articulo_caracteristicas_ibfk_1` FOREIGN KEY (`articulo`) REFERENCES `articulo` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `articulo_caracteristicas`
--

LOCK TABLES `articulo_caracteristicas` WRITE;
/*!40000 ALTER TABLE `articulo_caracteristicas` DISABLE KEYS */;
INSERT INTO `articulo_caracteristicas` VALUES (1,1,1,'Haceb'),(2,1,2,'Gris'),(3,2,1,'Apple'),(4,3,1,'LG'),(5,4,2,'Azul');
/*!40000 ALTER TABLE `articulo_caracteristicas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `caracteristicas`
--

DROP TABLE IF EXISTS `caracteristicas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `caracteristicas` (
  `id` int NOT NULL,
  `articulos` int DEFAULT NULL,
  `marca` varchar(50) DEFAULT NULL,
  `color` varchar(50) DEFAULT NULL,
  `medidas` varchar(50) DEFAULT NULL,
  `garantia` tinyint DEFAULT NULL,
  `memoria` varchar(50) DEFAULT NULL,
  `capacidad` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_caracteristicas_articulo` (`articulos`),
  CONSTRAINT `fk_caracteristicas_articulo` FOREIGN KEY (`articulos`) REFERENCES `articulo` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `caracteristicas`
--

LOCK TABLES `caracteristicas` WRITE;
/*!40000 ALTER TABLE `caracteristicas` DISABLE KEYS */;
INSERT INTO `caracteristicas` VALUES (1,1,'Haceb','Gris','100x60',1,'','300L'),(2,2,'Apple','Verde','',0,'128GB',''),(3,3,'LG','Negro','50 pulgadas',1,'',''),(4,4,'Samsung','Blanco','60x80',1,'','200L'),(5,5,'Sony','Plateado','45x70',1,'','256L');
/*!40000 ALTER TABLE `caracteristicas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categoria`
--

DROP TABLE IF EXISTS `categoria`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categoria` (
  `id` int NOT NULL,
  `nombre` varchar(50) DEFAULT NULL,
  `descripcion` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categoria`
--

LOCK TABLES `categoria` WRITE;
/*!40000 ALTER TABLE `categoria` DISABLE KEYS */;
INSERT INTO `categoria` VALUES (1,'electrodomesticos',''),(2,'celulares',''),(3,'electronica',''),(4,'ropa',''),(5,'alimentacion','');
/*!40000 ALTER TABLE `categoria` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cliente`
--

DROP TABLE IF EXISTS `cliente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cliente` (
  `id` int NOT NULL,
  `nombre` varchar(50) DEFAULT NULL,
  `apellido` varchar(50) DEFAULT NULL,
  `correo` varchar(100) DEFAULT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `direccion` varchar(100) DEFAULT NULL,
  `fecha_nacimiento` date DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cliente`
--

LOCK TABLES `cliente` WRITE;
/*!40000 ALTER TABLE `cliente` DISABLE KEYS */;
INSERT INTO `cliente` VALUES (1,'juan','carrascal','juan@mail.com','3123456789','Calle Falsa 123','1980-01-01'),(2,'maria','lopez','maria@mail.com','3156789123','Avenida Siempre Viva 456','1990-05-12'),(3,'pedro','gomez','pedro@mail.com','3109876543','Calle Real 789','1985-09-23'),(4,'ana','martinez','ana@mail.com','3134567890','Boulevard Central 101','1992-11-30'),(5,'luis','garcia','luis@mail.com','3145678901','Plaza Principal 202','1988-07-15');
/*!40000 ALTER TABLE `cliente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `compras`
--

DROP TABLE IF EXISTS `compras`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `compras` (
  `id` int NOT NULL,
  `proveedor` int DEFAULT NULL,
  `articulo` int DEFAULT NULL,
  `cantidad` int DEFAULT NULL,
  `fecha` date DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `proveedor` (`proveedor`),
  KEY `articulo` (`articulo`),
  CONSTRAINT `compras_ibfk_1` FOREIGN KEY (`proveedor`) REFERENCES `proveedor` (`id`),
  CONSTRAINT `compras_ibfk_2` FOREIGN KEY (`articulo`) REFERENCES `articulo` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `compras`
--

LOCK TABLES `compras` WRITE;
/*!40000 ALTER TABLE `compras` DISABLE KEYS */;
INSERT INTO `compras` VALUES (1,1,1,2,'2025-08-01'),(2,2,2,3,'2025-08-02'),(3,3,3,4,'2025-08-03'),(4,4,4,5,'2025-08-04'),(5,5,5,6,'2025-08-05');
/*!40000 ALTER TABLE `compras` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `proveedor`
--

DROP TABLE IF EXISTS `proveedor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `proveedor` (
  `id` int NOT NULL,
  `nombre` varchar(50) DEFAULT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `direccion` varchar(100) DEFAULT NULL,
  `correo` varchar(100) DEFAULT NULL,
  `estado` tinyint DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `proveedor`
--

LOCK TABLES `proveedor` WRITE;
/*!40000 ALTER TABLE `proveedor` DISABLE KEYS */;
INSERT INTO `proveedor` VALUES (1,'haceb','3145278412','Calle 123','hace@gmail.com',1),(2,'temu','4524645123','Calle 456','temu@mail.com',1),(3,'lg','3123456789','Calle 789','lg@correo.com',1),(4,'samsung','3129876543','Avenida 101','samsung@correo.com',1),(5,'sony','3151234567','Boulevard 202','sony@correo.com',1);
/*!40000 ALTER TABLE `proveedor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ventas`
--

DROP TABLE IF EXISTS `ventas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ventas` (
  `id` int NOT NULL,
  `referencia` varchar(50) DEFAULT NULL,
  `cliente` int DEFAULT NULL,
  `fecha` date DEFAULT NULL,
  `medi_pago` varchar(50) DEFAULT NULL,
  `valor_total` decimal(12,2) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `cliente` (`cliente`),
  CONSTRAINT `ventas_ibfk_1` FOREIGN KEY (`cliente`) REFERENCES `cliente` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ventas`
--

LOCK TABLES `ventas` WRITE;
/*!40000 ALTER TABLE `ventas` DISABLE KEYS */;
INSERT INTO `ventas` VALUES (1,'REF001',1,'2025-08-15','Efectivo',3000000.00),(2,'REF002',2,'2025-08-16','Tarjeta',2800000.00),(3,'REF003',3,'2025-08-17','Nequi',2200000.00),(4,'REF004',4,'2025-08-18','Daviplata',80000.00),(5,'REF005',5,'2025-08-19','Transferencia',35000.00);
/*!40000 ALTER TABLE `ventas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vetaarticulo`
--

DROP TABLE IF EXISTS `vetaarticulo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vetaarticulo` (
  `id` int NOT NULL,
  `venta` int DEFAULT NULL,
  `articulo` int DEFAULT NULL,
  `cantidad` int DEFAULT NULL,
  `valor_articulo` decimal(12,2) DEFAULT NULL,
  `iva_valor` decimal(12,2) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `venta` (`venta`),
  KEY `articulo` (`articulo`),
  CONSTRAINT `vetaarticulo_ibfk_1` FOREIGN KEY (`venta`) REFERENCES `ventas` (`id`),
  CONSTRAINT `vetaarticulo_ibfk_2` FOREIGN KEY (`articulo`) REFERENCES `articulo` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vetaarticulo`
--

LOCK TABLES `vetaarticulo` WRITE;
/*!40000 ALTER TABLE `vetaarticulo` DISABLE KEYS */;
INSERT INTO `vetaarticulo` VALUES (1,1,1,1,1500000.00,285000.00),(2,2,2,1,2800000.00,532000.00),(3,3,3,1,2200000.00,418000.00),(4,4,4,1,80000.00,15200.00),(5,5,5,2,3500.00,1330.00);
/*!40000 ALTER TABLE `vetaarticulo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'tienda_mario'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-08-20 17:22:14
