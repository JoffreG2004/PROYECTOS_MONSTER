-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: 127.0.0.1    Database: bd_monster_gr02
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
INSERT INTO `cargo` VALUES ('A00','Analista de Requisitos','D01',0),('A01','Desarrollador Backend','D01',0),('A02','Desarrollador Frontend','D01',0),('A03','Administrador de Datos','D01',0),('A04','Especialista QA','D01',0),('A05','Coordinador de Procesos','D01',0),('A06','Asistente Operativo','D01',0),('A07','Consultor Funcional','D01',0),('A08','Documentador Técnico','D01',0),('A09','Soporte Aplicativo','D01',0),('A10','Analista de Requisitos','D02',0),('A11','Desarrollador Backend','D02',0),('A12','Desarrollador Frontend','D02',0),('A13','Administrador de Datos','D02',0),('A14','Especialista QA','D02',0),('A15','Coordinador de Procesos','D02',0),('A16','Asistente Operativo','D02',0),('A17','Consultor Funcional','D02',0),('A18','Documentador Técnico','D02',0),('A19','Soporte Aplicativo','D02',0),('A20','Analista de Requisitos','D03',0),('A21','Desarrollador Backend','D03',0),('A22','Desarrollador Frontend','D03',0),('A23','Administrador de Datos','D03',0),('A24','Especialista QA','D03',0),('A25','Coordinador de Procesos','D03',0),('A26','Asistente Operativo','D03',0),('A27','Consultor Funcional','D03',0),('A28','Documentador Técnico','D03',0),('A29','Soporte Aplicativo','D03',0),('A30','Analista de Requisitos','D04',0),('A31','Desarrollador Backend','D04',0),('A32','Desarrollador Frontend','D04',0),('A33','Administrador de Datos','D04',0),('A34','Especialista QA','D04',0),('A35','Coordinador de Procesos','D04',0),('A36','Asistente Operativo','D04',0),('A37','Consultor Funcional','D04',0),('A38','Documentador Técnico','D04',0),('A39','Soporte Aplicativo','D04',0),('A40','Analista de Requisitos','D05',0),('A41','Desarrollador Backend','D05',0),('A42','Desarrollador Frontend','D05',0),('A43','Administrador de Datos','D05',0),('A44','Especialista QA','D05',0),('A45','Coordinador de Procesos','D05',0),('A46','Asistente Operativo','D05',0),('A47','Consultor Funcional','D05',0),('A48','Documentador Técnico','D05',0),('A49','Soporte Aplicativo','D05',0),('A50','Analista de Requisitos','D06',0),('A51','Desarrollador Backend','D06',0),('A52','Desarrollador Frontend','D06',0),('A53','Administrador de Datos','D06',0),('A54','Especialista QA','D06',0),('A55','Coordinador de Procesos','D06',0),('A56','Asistente Operativo','D06',0),('A57','Consultor Funcional','D06',0),('A58','Documentador Técnico','D06',0),('A59','Soporte Aplicativo','D06',0),('A60','Analista de Requisitos','D07',0),('A61','Desarrollador Backend','D07',0),('A62','Desarrollador Frontend','D07',0),('A63','Administrador de Datos','D07',0),('A64','Especialista QA','D07',0),('A65','Coordinador de Procesos','D07',0),('A66','Asistente Operativo','D07',0),('A67','Consultor Funcional','D07',0),('A68','Documentador Técnico','D07',0),('A69','Soporte Aplicativo','D07',0),('A70','Analista de Requisitos','D08',0),('A71','Desarrollador Backend','D08',0),('A72','Desarrollador Frontend','D08',0),('A73','Administrador de Datos','D08',0),('A74','Especialista QA','D08',0),('A75','Coordinador de Procesos','D08',0),('A76','Asistente Operativo','D08',0),('A77','Consultor Funcional','D08',0),('A78','Documentador Técnico','D08',0),('A79','Soporte Aplicativo','D08',0),('A80','Analista de Requisitos','D09',0),('A81','Desarrollador Backend','D09',0),('A82','Desarrollador Frontend','D09',0),('A83','Administrador de Datos','D09',0),('A84','Especialista QA','D09',0),('A85','Coordinador de Procesos','D09',0),('A86','Asistente Operativo','D09',0),('A87','Consultor Funcional','D09',0),('A88','Documentador Técnico','D09',0),('A89','Soporte Aplicativo','D09',0),('A90','Analista de Requisitos','D10',0),('A91','Desarrollador Backend','D10',0),('A92','Desarrollador Frontend','D10',0),('A93','Administrador de Datos','D10',0),('A94','Especialista QA','D10',0),('A95','Coordinador de Procesos','D10',0),('A96','Asistente Operativo','D10',0),('A97','Consultor Funcional','D10',0),('A98','Documentador Técnico','D10',0),('A99','Soporte Aplicativo','D10',0),('C00','Analista RRHH','D00',0),('C01','Jefe de Departamento','D01',1),('C02','Jefe de Departamento','D02',1),('C03','Jefe de Departamento','D03',1),('C04','Jefe de Departamento','D04',1),('C05','Jefe de Departamento','D05',1),('C06','Jefe de Departamento','D06',1),('C07','Jefe de Departamento','D07',1),('C08','Jefe de Departamento','D08',1),('C09','Jefe de Departamento','D09',1),('C10','Jefe de Departamento','D10',1);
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
INSERT INTO `departamento` VALUES ('D00','RRHH',0,'2026-06-04','E01'),('D01','INVESTIGACION',1,'2026-05-19','E02'),('D02','DESARROLLO',2,'2026-05-20','E05'),('D03','SOPORTE',3,'2026-06-04','E03'),('D04','CALIDAD',4,'2026-06-04','E04'),('D05','INFRAESTRUCTURA',5,'2026-06-04','E06'),('D06','FINANZAS',6,'2026-06-04','E07'),('D07','MARKETING',7,'2026-06-04','E08'),('D08','VENTAS',8,'2026-06-04','E09'),('D09','OPERACIONES',9,'2026-06-04','E10'),('D10','LOGISTICA',10,'2026-06-04','E11');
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
INSERT INTO `empleado` VALUES ('E01','Gomez','Joffre','Esteban','1990-01-01','Direccion de prueba','0999999999','jegomez@monster.edu.ec','0102030405','/uploads/empleados/empleado-81c0ed59-c1ae-48c7-8ec5-66999c009a5c.jpeg','D00','C00'),('E02','Mora','Ana','Isabel','1992-03-14','Machachi','0991000002','amora@monster.edu.ec','0102030402','empleado02.jpg','D01','A00'),('E03','Cevallos','Luis','Miguel','1988-07-22','Direccion de prueba 3','0991000003','lcevallos@monster.edu.ec','0102030403','/uploads/empleados/empleado-fc6f3e9e-ff05-4282-9b4c-b84b2b63a45f.png','D02','A01'),('E04','Vera','Maria','Fernanda','1995-11-05','Direccion de prueba 4','0991000004','mvera@monster.edu.ec','0102030404','empleado04.jpg','D03','A02'),('E05','Paredes','Carlos','Andres','1991-01-18','Direccion de prueba 5','0991000005','cparedes@monster.edu.ec','0102030406','empleado05.jpg','D04','A03'),('E06','Quintero','Daniela','Sofia','1996-09-09','Direccion de prueba 6','0991000006','dquintero@monster.edu.ec','0102030407','empleado06.jpg','D05','A04'),('E07','Salazar','Pedro','Jose','1989-12-30','Direccion de prueba 7','0991000007','psalazar@monster.edu.ec','0102030408','empleado07.jpg','D06','A05'),('E08','Rojas','Karla','Paola','1993-04-25','Direccion de prueba 8','0991000008','krojas@monster.edu.ec','0102030409','empleado08.jpg','D07','A06'),('E09','Benitez','Marco','Antonio','1987-06-17','Direccion de prueba 9','0991000009','mbenitez@monster.edu.ec','0102030410','empleado09.jpg','D08','A07'),('E10','Castro','Daniela','Alejandra','1994-08-12','Direccion de prueba 10','0991000010','vcastro@monster.edu.ec','0102030411','empleado10.jpg','D09','A08'),('E11','Torres','Diego','Fernando','1990-10-03','Direccion de prueba 11','0991000011','dtorres@monster.edu.ec','0102030412','empleado11.jpg','D10','A09'),('E12','Flores','Daniela','Alejandra','1994-02-12','Av. Naciones Unidas 120','0992000012','dflores@monster.edu.ec','0102030413','empleado12.jpg','D01','A10'),('E13','Mendoza','Rafael','David','1990-05-04','Calle Quito 45','0992000013','rmendoza@monster.edu.ec','0102030414','empleado13.jpg','D02','A11'),('E14','Ortega','Paula','Gabriela','1996-08-21','Av. Loja 322','0992000014','portega@monster.edu.ec','0102030415','empleado14.jpg','D03','A12'),('E15','Arias','Santiago','Andres','1989-12-11','Calle Cuenca 88','0992000015','sarias@monster.edu.ec','0102030416','empleado15.jpg','D04','A13'),('E16','Navarro','Camila','Lucia','1997-06-03','Av. Amazonas 411','0992000016','cnavarro@monster.edu.ec','0102030417','empleado16.jpg','D05','A14'),('E17','Ibarra','Nicolas','Javier','1992-09-16','Calle Espejo 234','0992000017','nibarra@monster.edu.ec','0102030418','empleado17.jpg','D06','A15'),('E18','Reyes','Andrea','Carolina','1995-10-29','Av. Colon 590','0992000018','areyes@monster.edu.ec','0102030419','empleado18.jpg','D07','A16'),('E19','Vargas','Mateo','Sebastian','1991-04-18','Calle Rocafuerte 72','0992000019','mvargas@monster.edu.ec','0102030420','empleado19.jpg','D08','A17'),('E20','Santos','Diana','Valentina','1993-07-07','Av. Republica 800','0992000020','dsantos@monster.edu.ec','0102030421','empleado20.jpg','D09','A18'),('E21','Herrera','Julian','Emilio','1988-11-23','Calle Bolivar 19','0992000021','jherrera@monster.edu.ec','0102030422','empleado21.jpg','D10','A19'),('E22','Bolaños','Luciana','Francheska','2005-04-13','CUMBAYORK','0987654321','lfbolanos@monster.edu.ec','1752417723',NULL,'D02','A11');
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
INSERT INTO `familiar` VALUES ('F01','Mateo','Gomez','2015-03-08',11,'G01','P03','E01'),('F02','Lucia','Gomez','2018-09-14',7,'G02','P04','E01'),('F03','Emilia','Flores','2016-01-19',10,'G02','P04','E12'),('F04','Tomas','Mendoza','2013-05-25',13,'G01','P03','E13'),('F05','Isabel','Ortega','1968-11-02',57,'G02','P02','E14'),('F06','Martin','Arias','2019-02-17',7,'G01','P03','E15'),('F07','Valeria','Navarro','2020-07-09',5,'G02','P04','E16'),('F08','Gabriel','Ibarra','1965-04-13',61,'G01','P01','E17'),('F09','Renata','Reyes','2014-12-01',11,'G02','P04','E18'),('F10','Samuel','Vargas','2017-06-30',8,'G01','P03','E19'),('F11','Elena','Santos','1970-08-18',55,'G02','P02','E20'),('F12','Camilo','Herrera','2012-10-22',13,'G01','P03','E21'),('F13','Javier','Jacome','2015-08-20',10,'G01','P03','E02');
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
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `token_recuperacion_password`
--

LOCK TABLES `token_recuperacion_password` WRITE;
/*!40000 ALTER TABLE `token_recuperacion_password` DISABLE KEYS */;
INSERT INTO `token_recuperacion_password` VALUES (5,'jegomez','884ee41cbebe4d56bd97bc5609cbf19fbec453ebca754cf4b36d4bf48a5beacf','2026-05-20 02:24:34',0,'2026-05-20 01:54:34'),(6,'jegomez','d156539908104dd7b84e7052d492625d4f9c8bd556cc46459bbd185163b3f176','2026-05-20 02:25:30',0,'2026-05-20 01:55:30'),(7,'jegomez','c7b4b914df7d45b9b874791e45809be41c593bd26aef40ecaeb13fd91c570ee1','2026-05-20 03:18:41',1,'2026-05-20 02:48:41'),(8,'jegomez','51019033b5a24670a4a56009822c434e43d38d94801e43af97fbad3a691b4d61','2026-05-20 13:05:53',0,'2026-05-20 12:35:53'),(9,'jegomez','b89c1e61e718438f9d1ca45906cbcc139fb3946df7bd469f8d56cbde9754dd53','2026-05-20 13:11:59',0,'2026-05-20 12:41:59'),(10,'jegomez','e7e8029c569d4b379b83b82e947e9313bc48a7f7e10c4592ab62a1f7b6efff73','2026-05-20 13:13:39',1,'2026-05-20 12:43:39'),(11,'jegomez','f35d0869000344a9a88aeaf93d6a5e928f5933fc55634949ac687a060492ad4d','2026-05-20 13:47:35',1,'2026-05-20 13:17:35'),(12,'jegomez','e3afe8ccba534dcfb4d35a7e7c5c32bad1657b8f223d4cf1842b5143d2a3dded','2026-05-20 13:47:37',0,'2026-05-20 13:17:37'),(13,'jegomez','fa0cb381bae8469a9783a1e06a0f6e6b5394b957a80948229ab369b229f3dc42','2026-06-02 18:18:05',0,'2026-06-02 17:48:05');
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
INSERT INTO `usuario` VALUES ('daflores','03ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4','2026-05-19','2026-05-19','Usuario de E11','danialeja320@hotmail.com','E11','A'),('E02','03ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4','2026-05-19','2026-05-19','Usuario de E02',NULL,'E02','A'),('E03','03ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4','2026-05-19','2026-05-19','Usuario de E03',NULL,'E03','A'),('E04','03ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4','2026-05-19','2026-05-19','Usuario de E04',NULL,'E04','A'),('E05','03ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4','2026-05-19','2026-05-19','Usuario de E05',NULL,'E05','A'),('E06','03ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4','2026-05-19','2026-05-19','Usuario de E06',NULL,'E06','A'),('E07','03ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4','2026-05-19','2026-05-19','Usuario de E07',NULL,'E07','A'),('E08','03ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4','2026-05-19','2026-05-19','Usuario de E08',NULL,'E08','A'),('E09','03ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4','2026-05-19','2026-05-19','Usuario de E09',NULL,'E09','A'),('E10','03ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4','2026-05-19','2026-05-19','Usuario de E10',NULL,'E10','A'),('E12','03ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4','2026-06-04','2026-06-04','Usuario de E12',NULL,'E12','A'),('E13','03ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4','2026-06-04','2026-06-04','Usuario de E13',NULL,'E13','A'),('E14','03ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4','2026-06-16','2026-06-16','Usuario de E14',NULL,'E14','A'),('E15','03ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4','2026-06-04','2026-06-04','Usuario de E15',NULL,'E15','A'),('E16','03ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4','2026-06-04','2026-06-04','Usuario de E16',NULL,'E16','A'),('E17','03ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4','2026-06-04','2026-06-04','Usuario de E17',NULL,'E17','A'),('E18','03ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4','2026-06-04','2026-06-04','Usuario de E18',NULL,'E18','A'),('E19','03ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4','2026-06-04','2026-06-04','Usuario de E19',NULL,'E19','A'),('E20','03ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4','2026-06-16','2026-06-16','Usuario de E20',NULL,'E20','A'),('E21','03ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4','2026-06-04','2026-06-04','Usuario de E21',NULL,'E21','A'),('E22','03ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4','2026-06-16','2026-06-16','Usuario de E22',NULL,'E22','A'),('jegomez','78f85269b1368ca693990ece9adf0c57839db28a5614606923c62cf0692d4441','2026-05-19','2026-05-20','Joffre Esteban Gomez','joffregq2004@gmail.com','E01','A');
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

-- Dump completed on 2026-06-16 22:54:34
