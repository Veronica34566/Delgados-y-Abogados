-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: delgado_abogados
-- ------------------------------------------------------
-- Server version	8.0.46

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
-- Table structure for table `abogados`
--

DROP TABLE IF EXISTS `abogados`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `abogados` (
  `id_abogado` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `apellido` varchar(100) NOT NULL,
  `correo` varchar(100) DEFAULT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `estado` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`id_abogado`),
  UNIQUE KEY `correo` (`correo`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `abogados`
--

LOCK TABLES `abogados` WRITE;
/*!40000 ALTER TABLE `abogados` DISABLE KEYS */;
INSERT INTO `abogados` VALUES (1,'Diane','Campbell','diane@ejemplo.com','6000-1001',1),(2,'Harold','Gray','harold@ejemplo.com','6000-1002',1),(3,'William','Harris','william@ejemplo.com','6000-1003',1),(4,'Keith','Lee','keith@ejemplo.com','6000-1004',1),(5,'Samuel','Jackson','samuel@ejemplo.com','6000-1005',1);
/*!40000 ALTER TABLE `abogados` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `aseguradoras`
--

DROP TABLE IF EXISTS `aseguradoras`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `aseguradoras` (
  `id_aseguradora` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `correo` varchar(100) DEFAULT NULL,
  `estado` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`id_aseguradora`),
  UNIQUE KEY `nombre` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `aseguradoras`
--

LOCK TABLES `aseguradoras` WRITE;
/*!40000 ALTER TABLE `aseguradoras` DISABLE KEYS */;
INSERT INTO `aseguradoras` VALUES (1,'ASSA','300-1000','contacto@assa.com',1),(2,'ANCON','300-2000','contacto@ancon.com',1),(3,'CONANCE','300-3000','contacto@conance.com',1),(4,'INTEROCEANICA','300-4000','contacto@interoceanica.com',1),(5,'PARTICULAR','300-5000','contacto@particular.com',1);
/*!40000 ALTER TABLE `aseguradoras` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `expedientes`
--

DROP TABLE IF EXISTS `expedientes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `expedientes` (
  `id_expediente` int NOT NULL AUTO_INCREMENT,
  `codigo_expediente` varchar(30) NOT NULL,
  `conductor` varchar(150) NOT NULL,
  `numero_caso` varchar(50) NOT NULL,
  `id_aseguradora` int NOT NULL,
  `id_abogado` int NOT NULL,
  `id_tipo` int NOT NULL,
  `id_juzgado` int NOT NULL,
  `fecha_inicio` date NOT NULL,
  `fecha_finalizacion` date DEFAULT NULL,
  `formato` varchar(100) DEFAULT NULL,
  `estado` enum('Pendiente','En curso','Cerrado') DEFAULT 'Pendiente',
  `fecha_creacion` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_expediente`),
  UNIQUE KEY `codigo_expediente` (`codigo_expediente`),
  KEY `id_aseguradora` (`id_aseguradora`),
  KEY `id_abogado` (`id_abogado`),
  KEY `id_tipo` (`id_tipo`),
  KEY `id_juzgado` (`id_juzgado`),
  CONSTRAINT `expedientes_ibfk_1` FOREIGN KEY (`id_aseguradora`) REFERENCES `aseguradoras` (`id_aseguradora`),
  CONSTRAINT `expedientes_ibfk_2` FOREIGN KEY (`id_abogado`) REFERENCES `abogados` (`id_abogado`),
  CONSTRAINT `expedientes_ibfk_3` FOREIGN KEY (`id_tipo`) REFERENCES `tipos_caso` (`id_tipo`),
  CONSTRAINT `expedientes_ibfk_4` FOREIGN KEY (`id_juzgado`) REFERENCES `juzgados` (`id_juzgado`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `expedientes`
--

LOCK TABLES `expedientes` WRITE;
/*!40000 ALTER TABLE `expedientes` DISABLE KEYS */;
INSERT INTO `expedientes` VALUES (1,'EXP-001','Franco Campbell','5435435',1,2,1,1,'2026-01-09',NULL,'FORM-001','Pendiente','2026-12-06 18:15:22'),(2,'EXP-002','Anthony Trejo','6543210',2,1,2,2,'2026-02-10',NULL,'FORM-002','En curso','2026-12-06 18:15:22'),(3,'EXP-003','Angel Delgado','7894561',1,3,1,3,'2026-03-15','2026-04-20','FORM-003','Cerrado','2026-12-06 18:15:22'),(4,'EXP-004','Ricardo de Alba','9876543',3,4,3,4,'2026-04-01',NULL,'FORM-004','Pendiente','2026-12-06 18:15:22'),(5,'EXP-005','Melissa Diaz','4567891',4,5,2,5,'2026-05-12',NULL,'FORM-005','En curso','2026-12-06 18:15:22');
/*!40000 ALTER TABLE `expedientes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `juzgados`
--

DROP TABLE IF EXISTS `juzgados`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `juzgados` (
  `id_juzgado` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(150) NOT NULL,
  `ubicacion` varchar(150) DEFAULT NULL,
  `estado` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`id_juzgado`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `juzgados`
--

LOCK TABLES `juzgados` WRITE;
/*!40000 ALTER TABLE `juzgados` DISABLE KEYS */;
INSERT INTO `juzgados` VALUES (1,'Juzgado 5to','Pedregal',1),(2,'Juzgado 4to','Pedregal',1),(3,'Juzgado 1ro','Pedregal',1),(4,'Juzgado 3ro','Pedregal',1),(5,'Alcaldia de Panama','Panama',1),(6,'Juzgado de Chitre','Chitre',1);
/*!40000 ALTER TABLE `juzgados` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tipos_caso`
--

DROP TABLE IF EXISTS `tipos_caso`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tipos_caso` (
  `id_tipo` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `descripcion` text,
  `estado` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`id_tipo`),
  UNIQUE KEY `nombre` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tipos_caso`
--

LOCK TABLES `tipos_caso` WRITE;
/*!40000 ALTER TABLE `tipos_caso` DISABLE KEYS */;
INSERT INTO `tipos_caso` VALUES (1,'Penal','Procesos relacionados con materia penal',1),(2,'Transito','Casos relacionados con accidentes de transito',1),(3,'Civil','Procesos de materia civil',1),(4,'Laboral','Procesos de materia laboral',1),(5,'Administrativo','Procesos de materia administrativa',1);
/*!40000 ALTER TABLE `tipos_caso` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuarios`
--

DROP TABLE IF EXISTS `usuarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuarios` (
  `id_usuario` int NOT NULL AUTO_INCREMENT,
  `nombre_usuario` varchar(50) NOT NULL,
  `correo` varchar(100) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `rol` enum('administrador','abogado','asistente') NOT NULL,
  `estado` tinyint(1) DEFAULT '1',
  `fecha_creacion` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_usuario`),
  UNIQUE KEY `nombre_usuario` (`nombre_usuario`),
  UNIQUE KEY `correo` (`correo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuarios`
--

LOCK TABLES `usuarios` WRITE;
/*!40000 ALTER TABLE `usuarios` DISABLE KEYS */;
/*!40000 ALTER TABLE `usuarios` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `vista_expedientes_completos`
--

DROP TABLE IF EXISTS `vista_expedientes_completos`;
/*!50001 DROP VIEW IF EXISTS `vista_expedientes_completos`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vista_expedientes_completos` AS SELECT 
 1 AS `id_expediente`,
 1 AS `codigo_expediente`,
 1 AS `conductor`,
 1 AS `numero_caso`,
 1 AS `aseguradora`,
 1 AS `abogado`,
 1 AS `tipo_caso`,
 1 AS `juzgado`,
 1 AS `ubicacion`,
 1 AS `fecha_inicio`,
 1 AS `fecha_finalizacion`,
 1 AS `estado`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vista_expedientes_pendientes`
--

DROP TABLE IF EXISTS `vista_expedientes_pendientes`;
/*!50001 DROP VIEW IF EXISTS `vista_expedientes_pendientes`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vista_expedientes_pendientes` AS SELECT 
 1 AS `id_expediente`,
 1 AS `codigo_expediente`,
 1 AS `conductor`,
 1 AS `numero_caso`,
 1 AS `aseguradora`,
 1 AS `abogado`,
 1 AS `fecha_inicio`,
 1 AS `estado`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vista_resumen_abogados`
--

DROP TABLE IF EXISTS `vista_resumen_abogados`;
/*!50001 DROP VIEW IF EXISTS `vista_resumen_abogados`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vista_resumen_abogados` AS SELECT 
 1 AS `id_abogado`,
 1 AS `abogado`,
 1 AS `total_expedientes`,
 1 AS `pendientes`,
 1 AS `en_curso`,
 1 AS `cerrados`*/;
SET character_set_client = @saved_cs_client;

--
-- Final view structure for view `vista_expedientes_completos`
--

/*!50001 DROP VIEW IF EXISTS `vista_expedientes_completos`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vista_expedientes_completos` AS select `e`.`id_expediente` AS `id_expediente`,`e`.`codigo_expediente` AS `codigo_expediente`,`e`.`conductor` AS `conductor`,`e`.`numero_caso` AS `numero_caso`,`a`.`nombre` AS `aseguradora`,concat(`ab`.`nombre`,' ',`ab`.`apellido`) AS `abogado`,`t`.`nombre` AS `tipo_caso`,`j`.`nombre` AS `juzgado`,`j`.`ubicacion` AS `ubicacion`,`e`.`fecha_inicio` AS `fecha_inicio`,`e`.`fecha_finalizacion` AS `fecha_finalizacion`,`e`.`estado` AS `estado` from ((((`expedientes` `e` join `aseguradoras` `a` on((`e`.`id_aseguradora` = `a`.`id_aseguradora`))) join `abogados` `ab` on((`e`.`id_abogado` = `ab`.`id_abogado`))) join `tipos_caso` `t` on((`e`.`id_tipo` = `t`.`id_tipo`))) join `juzgados` `j` on((`e`.`id_juzgado` = `j`.`id_juzgado`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vista_expedientes_pendientes`
--

/*!50001 DROP VIEW IF EXISTS `vista_expedientes_pendientes`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vista_expedientes_pendientes` AS select `e`.`id_expediente` AS `id_expediente`,`e`.`codigo_expediente` AS `codigo_expediente`,`e`.`conductor` AS `conductor`,`e`.`numero_caso` AS `numero_caso`,`a`.`nombre` AS `aseguradora`,concat(`ab`.`nombre`,' ',`ab`.`apellido`) AS `abogado`,`e`.`fecha_inicio` AS `fecha_inicio`,`e`.`estado` AS `estado` from ((`expedientes` `e` join `aseguradoras` `a` on((`e`.`id_aseguradora` = `a`.`id_aseguradora`))) join `abogados` `ab` on((`e`.`id_abogado` = `ab`.`id_abogado`))) where (`e`.`estado` = 'Pendiente') */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vista_resumen_abogados`
--

/*!50001 DROP VIEW IF EXISTS `vista_resumen_abogados`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vista_resumen_abogados` AS select `ab`.`id_abogado` AS `id_abogado`,concat(`ab`.`nombre`,' ',`ab`.`apellido`) AS `abogado`,count(`e`.`id_expediente`) AS `total_expedientes`,sum((case when (`e`.`estado` = 'Pendiente') then 1 else 0 end)) AS `pendientes`,sum((case when (`e`.`estado` = 'En curso') then 1 else 0 end)) AS `en_curso`,sum((case when (`e`.`estado` = 'Cerrado') then 1 else 0 end)) AS `cerrados` from (`abogados` `ab` left join `expedientes` `e` on((`ab`.`id_abogado` = `e`.`id_abogado`))) group by `ab`.`id_abogado`,`ab`.`nombre`,`ab`.`apellido` */;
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

-- Dump completed on 2026-12-06 16:34:33
