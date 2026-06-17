-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: bd_monster_gr02
-- ------------------------------------------------------
-- Server version	10.4.32-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `bd_monster_gr02`
--

/*!40000 DROP DATABASE IF EXISTS `bd_monster_gr02`*/;

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `bd_monster_gr02` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci */;

USE `bd_monster_gr02`;

--
-- Table structure for table `cargo`
--

DROP TABLE IF EXISTS `cargo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `cargo` (
  `CodigoCargo` char(3) NOT NULL,
  `DescripcionCargo` varchar(100) NOT NULL,
  `CodigoDepartamento` char(3) NOT NULL,
  `Preestablecido` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`CodigoCargo`),
  UNIQUE KEY `uk_cargo_departamento_descripcion` (`CodigoDepartamento`,`DescripcionCargo`),
  CONSTRAINT `fk_cargo_departamento` FOREIGN KEY (`CodigoDepartamento`) REFERENCES `departamento` (`CodigoDepartamento`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cargo`
--

LOCK TABLES `cargo` WRITE;
/*!40000 ALTER TABLE `cargo` DISABLE KEYS */;
INSERT INTO `cargo` VALUES ('C01','Jefe de Departamento','D01',1),('C02','Jefe de Departamento','D02',1);
/*!40000 ALTER TABLE `cargo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `departamento`
--

DROP TABLE IF EXISTS `departamento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `departamento` (
  `CodigoDepartamento` char(3) NOT NULL,
  `NombreDepartamento` varchar(100) NOT NULL,
  `NumeroDepartamento` int(11) NOT NULL,
  `FechaInicioJefatura` date NOT NULL,
  `CodigoEmpleadoJefe` char(3) NOT NULL,
  PRIMARY KEY (`CodigoDepartamento`),
  UNIQUE KEY `NumeroDepartamento` (`NumeroDepartamento`),
  KEY `fk_departamento_jefe` (`CodigoEmpleadoJefe`),
  CONSTRAINT `fk_departamento_jefe` FOREIGN KEY (`CodigoEmpleadoJefe`) REFERENCES `empleado` (`CodigoEmpleado`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `departamento`
--

LOCK TABLES `departamento` WRITE;
/*!40000 ALTER TABLE `departamento` DISABLE KEYS */;
INSERT INTO `departamento` VALUES ('D01','INVENTIGACIÓN',1,'2026-05-19','E02'),('D02','DESARROLLO',2,'2026-05-20','E05');
/*!40000 ALTER TABLE `departamento` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `empleado`
--

DROP TABLE IF EXISTS `empleado`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `empleado` (
  `CodigoEmpleado` char(3) NOT NULL,
  `Apellidos` varchar(80) NOT NULL,
  `PrimerNombre` varchar(40) NOT NULL,
  `SegundoNombre` varchar(40) DEFAULT NULL,
  `FechaNacimiento` date NOT NULL,
  `Direccion` varchar(200) NOT NULL,
  `Telefono` varchar(15) DEFAULT NULL,
  `Email` varchar(100) DEFAULT NULL,
  `CedulaEmpleado` varchar(10) DEFAULT NULL,
  `Foto` varchar(100) DEFAULT NULL,
  `CodigoDepartamento` char(3) DEFAULT NULL,
  `CodigoCargo` char(3) DEFAULT NULL,
  PRIMARY KEY (`CodigoEmpleado`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `empleado`
--

LOCK TABLES `empleado` WRITE;
/*!40000 ALTER TABLE `empleado` DISABLE KEYS */;
INSERT INTO `empleado` VALUES ('E01','Gomez','Joffre','Esteban','1990-01-01','Direccion de prueba','0999999999','jegomez@monster.edu.ec','0102030405','admin.jpg',NULL,NULL),('E02','Mora','Ana','Isabel','1992-03-14','Direccion de prueba 2','0991000002','amora@monster.edu.ec','0102030402','empleado02.jpg',NULL,NULL),('E03','Cevallos','Luis','Miguel','1988-07-22','Direccion de prueba 3','0991000003','lcevallos@monster.edu.ec','0102030403','empleado03.jpg',NULL,NULL),('E04','Vera','Maria','Fernanda','1995-11-05','Direccion de prueba 4','0991000004','mvera@monster.edu.ec','0102030404','empleado04.jpg',NULL,NULL),('E05','Paredes','Carlos','Andres','1991-01-18','Direccion de prueba 5','0991000005','cparedes@monster.edu.ec','0102030406','empleado05.jpg',NULL,NULL),('E06','Quintero','Daniela','Sofia','1996-09-09','Direccion de prueba 6','0991000006','dquintero@monster.edu.ec','0102030407','empleado06.jpg',NULL,NULL),('E07','Salazar','Pedro','Jose','1989-12-30','Direccion de prueba 7','0991000007','psalazar@monster.edu.ec','0102030408','empleado07.jpg',NULL,NULL),('E08','Rojas','Karla','Paola','1993-04-25','Direccion de prueba 8','0991000008','krojas@monster.edu.ec','0102030409','empleado08.jpg',NULL,NULL),('E09','Benitez','Marco','Antonio','1987-06-17','Direccion de prueba 9','0991000009','mbenitez@monster.edu.ec','0102030410','empleado09.jpg',NULL,NULL),('E10','Castro','Valeria','Alejandra','1994-08-12','Direccion de prueba 10','0991000010','vcastro@monster.edu.ec','0102030411','empleado10.jpg',NULL,NULL),('E11','Torres','Diego','Fernando','1990-10-03','Direccion de prueba 11','0991000011','dtorres@monster.edu.ec','0102030412','empleado11.jpg',NULL,NULL);
/*!40000 ALTER TABLE `empleado` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `empleado_proyecto`
--

DROP TABLE IF EXISTS `empleado_proyecto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `empleado_proyecto` (
  `CodigoEmpleadoProyecto` char(3) NOT NULL,
  `CodigoEmpleado` char(3) NOT NULL,
  `CodigoProyecto` char(3) NOT NULL,
  `HorasPorSemana` decimal(5,2) NOT NULL,
  PRIMARY KEY (`CodigoEmpleadoProyecto`),
  KEY `fk_empleado_proyecto_empleado` (`CodigoEmpleado`),
  KEY `fk_empleado_proyecto_proyecto` (`CodigoProyecto`),
  CONSTRAINT `fk_empleado_proyecto_empleado` FOREIGN KEY (`CodigoEmpleado`) REFERENCES `empleado` (`CodigoEmpleado`),
  CONSTRAINT `fk_empleado_proyecto_proyecto` FOREIGN KEY (`CodigoProyecto`) REFERENCES `proyecto` (`CodigoProyecto`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `empleado_proyecto`
--

LOCK TABLES `empleado_proyecto` WRITE;
/*!40000 ALTER TABLE `empleado_proyecto` DISABLE KEYS */;
/*!40000 ALTER TABLE `empleado_proyecto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `estado`
--

DROP TABLE IF EXISTS `estado`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `estado` (
  `CodigoEstado` char(1) NOT NULL,
  `DescripcionEstado` varchar(50) NOT NULL,
  PRIMARY KEY (`CodigoEstado`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `estado`
--

LOCK TABLES `estado` WRITE;
/*!40000 ALTER TABLE `estado` DISABLE KEYS */;
INSERT INTO `estado` VALUES ('A','Activo'),('I','Inactivo');
/*!40000 ALTER TABLE `estado` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `estado_solicitud`
--

DROP TABLE IF EXISTS `estado_solicitud`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `estado_solicitud` (
  `CodigoEstadoSolicitud` char(3) NOT NULL,
  `DescripcionEstadoSolicitud` varchar(50) NOT NULL,
  PRIMARY KEY (`CodigoEstadoSolicitud`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `estado_solicitud`
--

LOCK TABLES `estado_solicitud` WRITE;
/*!40000 ALTER TABLE `estado_solicitud` DISABLE KEYS */;
INSERT INTO `estado_solicitud` VALUES ('ES1','Pendiente'),('ES2','Aprobada'),('ES3','Rechazada');
/*!40000 ALTER TABLE `estado_solicitud` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `estado_usuario`
--

DROP TABLE IF EXISTS `estado_usuario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `estado_usuario` (
  `CodigoEstadoUsuario` char(3) NOT NULL,
  `DescripcionEstadoUsuario` varchar(50) NOT NULL,
  PRIMARY KEY (`CodigoEstadoUsuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `estado_usuario`
--

LOCK TABLES `estado_usuario` WRITE;
/*!40000 ALTER TABLE `estado_usuario` DISABLE KEYS */;
INSERT INTO `estado_usuario` VALUES ('EU1','Activo'),('EU2','Inactivo'),('EU3','Bloqueado');
/*!40000 ALTER TABLE `estado_usuario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `familiar`
--

DROP TABLE IF EXISTS `familiar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `familiar` (
  `CodigoFamiliar` char(3) NOT NULL,
  `Nombres` varchar(80) NOT NULL,
  `Apellidos` varchar(80) NOT NULL,
  `FechaNacimiento` date NOT NULL,
  `Edad` int(11) NOT NULL,
  `CodigoGenero` char(3) NOT NULL,
  `CodigoParentesco` char(3) NOT NULL,
  `CodigoEmpleado` char(3) NOT NULL,
  PRIMARY KEY (`CodigoFamiliar`),
  KEY `fk_familiar_genero` (`CodigoGenero`),
  KEY `fk_familiar_parentesco` (`CodigoParentesco`),
  KEY `fk_familiar_empleado` (`CodigoEmpleado`),
  CONSTRAINT `fk_familiar_empleado` FOREIGN KEY (`CodigoEmpleado`) REFERENCES `empleado` (`CodigoEmpleado`),
  CONSTRAINT `fk_familiar_genero` FOREIGN KEY (`CodigoGenero`) REFERENCES `genero` (`CodigoGenero`),
  CONSTRAINT `fk_familiar_parentesco` FOREIGN KEY (`CodigoParentesco`) REFERENCES `parentesco` (`CodigoParentesco`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `familiar`
--

LOCK TABLES `familiar` WRITE;
/*!40000 ALTER TABLE `familiar` DISABLE KEYS */;
/*!40000 ALTER TABLE `familiar` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `genero`
--

DROP TABLE IF EXISTS `genero`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `genero` (
  `CodigoGenero` char(3) NOT NULL,
  `DescripcionGenero` varchar(50) NOT NULL,
  PRIMARY KEY (`CodigoGenero`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `genero`
--

LOCK TABLES `genero` WRITE;
/*!40000 ALTER TABLE `genero` DISABLE KEYS */;
INSERT INTO `genero` VALUES ('G01','Masculino'),('G02','Femenino');
/*!40000 ALTER TABLE `genero` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `opc_per`
--

DROP TABLE IF EXISTS `opc_per`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `opc_per` (
  `CodigoOpcion` char(3) NOT NULL,
  `CodigoPerfil` char(8) NOT NULL,
  `FechaAsignacion` date NOT NULL,
  `FechaRetiro` date DEFAULT NULL,
  PRIMARY KEY (`CodigoOpcion`,`CodigoPerfil`,`FechaAsignacion`),
  KEY `fk_opcper_perfil` (`CodigoPerfil`),
  CONSTRAINT `fk_opcper_opcion` FOREIGN KEY (`CodigoOpcion`) REFERENCES `opcion` (`CodigoOpcion`),
  CONSTRAINT `fk_opcper_perfil` FOREIGN KEY (`CodigoPerfil`) REFERENCES `perfil` (`CodigoPerfil`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `opc_per`
--

LOCK TABLES `opc_per` WRITE;
/*!40000 ALTER TABLE `opc_per` DISABLE KEYS */;
INSERT INTO `opc_per` VALUES ('O01','P_RRHH','2026-05-19',NULL);
/*!40000 ALTER TABLE `opc_per` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `opcion`
--

DROP TABLE IF EXISTS `opcion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `opcion` (
  `CodigoOpcion` char(3) NOT NULL,
  `DescripcionOpcion` varchar(100) NOT NULL,
  `CodigoSistema` char(1) NOT NULL,
  PRIMARY KEY (`CodigoOpcion`),
  KEY `fk_opcion_sistema` (`CodigoSistema`),
  CONSTRAINT `fk_opcion_sistema` FOREIGN KEY (`CodigoSistema`) REFERENCES `sistema` (`CodigoSistema`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `opcion`
--

LOCK TABLES `opcion` WRITE;
/*!40000 ALTER TABLE `opcion` DISABLE KEYS */;
INSERT INTO `opcion` VALUES ('O01','Gestionar Usuarios','S');
/*!40000 ALTER TABLE `opcion` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `parentesco`
--

DROP TABLE IF EXISTS `parentesco`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `parentesco` (
  `CodigoParentesco` char(3) NOT NULL,
  `DescripcionParentesco` varchar(100) NOT NULL,
  PRIMARY KEY (`CodigoParentesco`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `parentesco`
--

LOCK TABLES `parentesco` WRITE;
/*!40000 ALTER TABLE `parentesco` DISABLE KEYS */;
INSERT INTO `parentesco` VALUES ('P01','Padre'),('P02','Madre'),('P03','Hijo'),('P04','Hija'),('P05','Cónyuge');
/*!40000 ALTER TABLE `parentesco` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `perfil`
--

DROP TABLE IF EXISTS `perfil`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `perfil` (
  `CodigoPerfil` char(8) NOT NULL,
  `DescripcionPerfil` varchar(100) NOT NULL,
  `Observaciones` varchar(5000) DEFAULT NULL,
  PRIMARY KEY (`CodigoPerfil`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `perfil`
--

LOCK TABLES `perfil` WRITE;
/*!40000 ALTER TABLE `perfil` DISABLE KEYS */;
INSERT INTO `perfil` VALUES ('P_RRHH','Perfil RRHH','Perfil de prueba para recursos humanos');
/*!40000 ALTER TABLE `perfil` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `proyecto`
--

DROP TABLE IF EXISTS `proyecto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `proyecto` (
  `CodigoProyecto` char(3) NOT NULL,
  `NombreProyecto` varchar(100) NOT NULL,
  `NumeroProyecto` int(11) NOT NULL,
  `FechaInicio` date DEFAULT NULL,
  `FechaFin` date DEFAULT NULL,
  `CodigoDepartamento` char(3) NOT NULL,
  `CodigoJefeProyecto` char(3) NOT NULL,
  PRIMARY KEY (`CodigoProyecto`),
  UNIQUE KEY `NumeroProyecto` (`NumeroProyecto`),
  KEY `fk_proyecto_departamento` (`CodigoDepartamento`),
  KEY `fk_proyecto_jefe` (`CodigoJefeProyecto`),
  CONSTRAINT `fk_proyecto_departamento` FOREIGN KEY (`CodigoDepartamento`) REFERENCES `departamento` (`CodigoDepartamento`),
  CONSTRAINT `fk_proyecto_jefe` FOREIGN KEY (`CodigoJefeProyecto`) REFERENCES `empleado` (`CodigoEmpleado`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `proyecto`
--

LOCK TABLES `proyecto` WRITE;
/*!40000 ALTER TABLE `proyecto` DISABLE KEYS */;
/*!40000 ALTER TABLE `proyecto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rol`
--

DROP TABLE IF EXISTS `rol`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `rol` (
  `CodigoRol` char(3) NOT NULL,
  `DescripcionRol` varchar(50) NOT NULL,
  PRIMARY KEY (`CodigoRol`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rol`
--

LOCK TABLES `rol` WRITE;
/*!40000 ALTER TABLE `rol` DISABLE KEYS */;
INSERT INTO `rol` VALUES ('R01','Administrador'),('R02','Jefe de Departamento'),('R03','Jefe de Proyecto'),('R04','Empleado');
/*!40000 ALTER TABLE `rol` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sistema`
--

DROP TABLE IF EXISTS `sistema`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sistema` (
  `CodigoSistema` char(1) NOT NULL,
  `DescripcionSistema` varchar(50) NOT NULL,
  PRIMARY KEY (`CodigoSistema`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sistema`
--

LOCK TABLES `sistema` WRITE;
/*!40000 ALTER TABLE `sistema` DISABLE KEYS */;
INSERT INTO `sistema` VALUES ('S','Sistema de seguridad');
/*!40000 ALTER TABLE `sistema` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `solicitud_empleado`
--

DROP TABLE IF EXISTS `solicitud_empleado`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `solicitud_empleado` (
  `CodigoSolicitud` char(3) NOT NULL,
  `FechaSolicitud` date NOT NULL,
  `Observacion` varchar(255) DEFAULT NULL,
  `CodigoEmpleado` char(3) NOT NULL,
  `CodigoProyecto` char(3) NOT NULL,
  `CodigoEstadoSolicitud` char(3) NOT NULL,
  PRIMARY KEY (`CodigoSolicitud`),
  KEY `fk_solicitud_empleado` (`CodigoEmpleado`),
  KEY `fk_solicitud_proyecto` (`CodigoProyecto`),
  KEY `fk_solicitud_estado` (`CodigoEstadoSolicitud`),
  CONSTRAINT `fk_solicitud_empleado` FOREIGN KEY (`CodigoEmpleado`) REFERENCES `empleado` (`CodigoEmpleado`),
  CONSTRAINT `fk_solicitud_estado` FOREIGN KEY (`CodigoEstadoSolicitud`) REFERENCES `estado_solicitud` (`CodigoEstadoSolicitud`),
  CONSTRAINT `fk_solicitud_proyecto` FOREIGN KEY (`CodigoProyecto`) REFERENCES `proyecto` (`CodigoProyecto`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `solicitud_empleado`
--

LOCK TABLES `solicitud_empleado` WRITE;
/*!40000 ALTER TABLE `solicitud_empleado` DISABLE KEYS */;
/*!40000 ALTER TABLE `solicitud_empleado` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `token_recuperacion_password`
--

DROP TABLE IF EXISTS `token_recuperacion_password`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `token_recuperacion_password` (
  `Id` bigint(20) NOT NULL AUTO_INCREMENT,
  `CodigoUsuario` varchar(20) NOT NULL,
  `Token` varchar(120) NOT NULL,
  `FechaExpiracion` datetime NOT NULL,
  `Usado` tinyint(1) NOT NULL DEFAULT 0,
  `FechaCreacion` datetime NOT NULL,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `Token` (`Token`),
  KEY `idx_token_recuperacion_usuario` (`CodigoUsuario`),
  CONSTRAINT `fk_token_recuperacion_usuario` FOREIGN KEY (`CodigoUsuario`) REFERENCES `usuario` (`CodigoUsuario`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `token_recuperacion_password`
--

LOCK TABLES `token_recuperacion_password` WRITE;
/*!40000 ALTER TABLE `token_recuperacion_password` DISABLE KEYS */;
INSERT INTO `token_recuperacion_password` VALUES (5,'jegomez','884ee41cbebe4d56bd97bc5609cbf19fbec453ebca754cf4b36d4bf48a5beacf','2026-05-20 02:24:34',0,'2026-05-20 01:54:34'),(6,'jegomez','d156539908104dd7b84e7052d492625d4f9c8bd556cc46459bbd185163b3f176','2026-05-20 02:25:30',0,'2026-05-20 01:55:30'),(7,'jegomez','c7b4b914df7d45b9b874791e45809be41c593bd26aef40ecaeb13fd91c570ee1','2026-05-20 03:18:41',1,'2026-05-20 02:48:41'),(8,'jegomez','51019033b5a24670a4a56009822c434e43d38d94801e43af97fbad3a691b4d61','2026-05-20 13:05:53',0,'2026-05-20 12:35:53'),(9,'jegomez','b89c1e61e718438f9d1ca45906cbcc139fb3946df7bd469f8d56cbde9754dd53','2026-05-20 13:11:59',0,'2026-05-20 12:41:59'),(10,'jegomez','e7e8029c569d4b379b83b82e947e9313bc48a7f7e10c4592ab62a1f7b6efff73','2026-05-20 13:13:39',1,'2026-05-20 12:43:39'),(11,'jegomez','f35d0869000344a9a88aeaf93d6a5e928f5933fc55634949ac687a060492ad4d','2026-05-20 13:47:35',1,'2026-05-20 13:17:35'),(12,'jegomez','e3afe8ccba534dcfb4d35a7e7c5c32bad1657b8f223d4cf1842b5143d2a3dded','2026-05-20 13:47:37',0,'2026-05-20 13:17:37');
/*!40000 ALTER TABLE `token_recuperacion_password` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuario`
--

DROP TABLE IF EXISTS `usuario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `usuario` (
  `CodigoUsuario` varchar(20) NOT NULL,
  `Password` varchar(255) NOT NULL,
  `FechaCreacion` date NOT NULL,
  `FechaModificacion` date DEFAULT NULL,
  `PieFirma` varchar(100) DEFAULT NULL,
  `CorreoRecuperacion` varchar(100) DEFAULT NULL,
  `CodigoEmpleado` char(3) NOT NULL,
  `CodigoEstado` char(1) NOT NULL,
  PRIMARY KEY (`CodigoUsuario`),
  KEY `fk_usuario_empleado` (`CodigoEmpleado`),
  KEY `fk_usuario_estado` (`CodigoEstado`),
  CONSTRAINT `fk_usuario_empleado` FOREIGN KEY (`CodigoEmpleado`) REFERENCES `empleado` (`CodigoEmpleado`),
  CONSTRAINT `fk_usuario_estado` FOREIGN KEY (`CodigoEstado`) REFERENCES `estado` (`CodigoEstado`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuario`
--

LOCK TABLES `usuario` WRITE;
/*!40000 ALTER TABLE `usuario` DISABLE KEYS */;
INSERT INTO `usuario` VALUES ('daflores','03ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4','2026-05-19','2026-05-19','Usuario de E11','danialeja320@hotmail.com','E11','A'),('E02','03ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4','2026-05-19','2026-05-19','Usuario de E02',NULL,'E02','A'),('E03','03ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4','2026-05-19','2026-05-19','Usuario de E03',NULL,'E03','A'),('E04','03ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4','2026-05-19','2026-05-19','Usuario de E04',NULL,'E04','A'),('E05','03ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4','2026-05-19','2026-05-19','Usuario de E05',NULL,'E05','A'),('E06','03ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4','2026-05-19','2026-05-19','Usuario de E06',NULL,'E06','A'),('E07','03ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4','2026-05-19','2026-05-19','Usuario de E07',NULL,'E07','A'),('E08','03ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4','2026-05-19','2026-05-19','Usuario de E08',NULL,'E08','A'),('E09','03ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4','2026-05-19','2026-05-19','Usuario de E09',NULL,'E09','A'),('E10','03ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4','2026-05-19','2026-05-19','Usuario de E10',NULL,'E10','A'),('jegomez','78f85269b1368ca693990ece9adf0c57839db28a5614606923c62cf0692d4441','2026-05-19','2026-05-20','Joffre Esteban Gomez','joffregq2004@gmail.com','E01','A');
/*!40000 ALTER TABLE `usuario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuper`
--

DROP TABLE IF EXISTS `usuper`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `usuper` (
  `CodigoUsuario` varchar(20) NOT NULL,
  `CodigoPerfil` char(8) NOT NULL,
  `FechaAsignacion` date NOT NULL,
  `FechaRetiro` date DEFAULT NULL,
  PRIMARY KEY (`CodigoUsuario`,`CodigoPerfil`,`FechaAsignacion`),
  KEY `fk_usuper_perfil` (`CodigoPerfil`),
  CONSTRAINT `fk_usuper_perfil` FOREIGN KEY (`CodigoPerfil`) REFERENCES `perfil` (`CodigoPerfil`),
  CONSTRAINT `fk_usuper_usuario` FOREIGN KEY (`CodigoUsuario`) REFERENCES `usuario` (`CodigoUsuario`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuper`
--

LOCK TABLES `usuper` WRITE;
/*!40000 ALTER TABLE `usuper` DISABLE KEYS */;
INSERT INTO `usuper` VALUES ('jegomez','P_RRHH','2026-05-19',NULL);
/*!40000 ALTER TABLE `usuper` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'bd_monster_gr02'
--

--
-- Dumping routines for database 'bd_monster_gr02'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-05-31 20:17:51
