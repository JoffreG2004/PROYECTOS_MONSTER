-- ============================================================
-- Script de recreación completa de bd_monster_gr02
-- Generado: 2026-06-16
-- Motor: SQL Server (Integrated Security / Windows Auth)
-- ============================================================

USE master;
GO

IF EXISTS (SELECT name FROM sys.databases WHERE name = N'bd_monster_gr02')
BEGIN
    ALTER DATABASE bd_monster_gr02 SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE bd_monster_gr02;
END
GO

CREATE DATABASE bd_monster_gr02;
GO

USE bd_monster_gr02;
GO

-- ============================================================
-- CREACIÓN DE TABLAS (sin FK para evitar dependencias circulares)
-- ============================================================

CREATE TABLE dbo.estado (
    CodigoEstado      VARCHAR(1)   NOT NULL,
    DescripcionEstado VARCHAR(50)  NULL,
    CONSTRAINT PK_estado PRIMARY KEY (CodigoEstado)
);
GO

CREATE TABLE dbo.sistema (
    CodigoSistema      VARCHAR(1)  NOT NULL,
    DescripcionSistema VARCHAR(50) NULL,
    CONSTRAINT PK_sistema PRIMARY KEY (CodigoSistema)
);
GO

CREATE TABLE dbo.perfil (
    CodigoPerfil      VARCHAR(8)    NOT NULL,
    DescripcionPerfil VARCHAR(100)  NULL,
    Observaciones     VARCHAR(MAX)  NULL,
    CONSTRAINT PK_perfil PRIMARY KEY (CodigoPerfil)
);
GO

CREATE TABLE dbo.opcion (
    CodigoOpcion      VARCHAR(3)   NOT NULL,
    DescripcionOpcion VARCHAR(100) NULL,
    CodigoSistema     VARCHAR(1)   NULL,
    CONSTRAINT PK_opcion PRIMARY KEY (CodigoOpcion)
);
GO

CREATE TABLE dbo.empleado (
    CodigoEmpleado     VARCHAR(3)   NOT NULL,
    Apellidos          VARCHAR(80)  NULL,
    PrimerNombre       VARCHAR(40)  NULL,
    SegundoNombre      VARCHAR(40)  NULL,
    FechaNacimiento    DATE         NULL,
    Direccion          VARCHAR(200) NULL,
    Telefono           VARCHAR(15)  NULL,
    Email              VARCHAR(100) NULL,
    CedulaEmpleado     VARCHAR(10)  NULL,
    Foto               VARCHAR(100) NULL,
    CodigoDepartamento VARCHAR(3)   NULL,
    CodigoCargo        VARCHAR(3)   NULL,
    CONSTRAINT PK_empleado PRIMARY KEY (CodigoEmpleado)
);
GO

CREATE TABLE dbo.departamento (
    CodigoDepartamento VARCHAR(3)  NOT NULL,
    NombreDepartamento VARCHAR(80) NOT NULL,
    NumeroDepartamento INT         NOT NULL IDENTITY(1,1),
    CodigoEmpleadoJefe VARCHAR(3)  NOT NULL,
    FechaInicioJefatura DATE       NOT NULL,
    CONSTRAINT PK_departamento PRIMARY KEY (CodigoDepartamento)
);
GO

CREATE TABLE dbo.cargo (
    CodigoCargo        VARCHAR(3)   NOT NULL,
    DescripcionCargo   VARCHAR(100) NOT NULL,
    CodigoDepartamento VARCHAR(3)   NOT NULL,
    Preestablecido     BIT          NOT NULL CONSTRAINT DF_cargo_Preestablecido DEFAULT (0),
    CONSTRAINT PK_cargo PRIMARY KEY (CodigoCargo)
);
GO

CREATE TABLE dbo.usuario (
    CodigoUsuario      VARCHAR(20)   NOT NULL,
    Password           VARCHAR(255)  NULL,
    FechaCreacion      DATE          NULL,
    FechaModificacion  DATE          NULL,
    PieFirma           VARCHAR(100)  NULL,
    CorreoRecuperacion NVARCHAR(100) NULL,
    CodigoEmpleado     VARCHAR(3)    NULL,
    CodigoEstado       VARCHAR(1)    NULL,
    CONSTRAINT PK_usuario PRIMARY KEY (CodigoUsuario)
);
GO

CREATE TABLE dbo.opc_per (
    CodigoOpcion    VARCHAR(3)  NOT NULL,
    CodigoPerfil    VARCHAR(8)  NOT NULL,
    FechaAsignacion DATE        NULL,
    FechaRetiro     DATE        NULL,
    CONSTRAINT PK_opc_per PRIMARY KEY (CodigoOpcion, CodigoPerfil)
);
GO

CREATE TABLE dbo.usuper (
    CodigoUsuario   VARCHAR(20) NOT NULL,
    CodigoPerfil    VARCHAR(8)  NOT NULL,
    FechaAsignacion DATE        NULL,
    FechaRetiro     DATE        NULL,
    CONSTRAINT PK_usuper PRIMARY KEY (CodigoUsuario, CodigoPerfil)
);
GO

CREATE TABLE dbo.token_recuperacion_password (
    Id              BIGINT        NOT NULL IDENTITY(1,1),
    CodigoUsuario   VARCHAR(20)   NOT NULL,
    Token           NVARCHAR(120) NOT NULL,
    FechaExpiracion DATETIME2     NOT NULL,
    Usado           BIT           NOT NULL CONSTRAINT DF_token_Usado DEFAULT (0),
    FechaCreacion   DATETIME2     NOT NULL,
    CONSTRAINT PK_token_recuperacion_password PRIMARY KEY (Id)
);
GO

-- ============================================================
-- INSERCIÓN DE DATOS
-- ============================================================

-- estado
INSERT INTO dbo.estado (CodigoEstado, DescripcionEstado) VALUES ('A', 'Activo');
INSERT INTO dbo.estado (CodigoEstado, DescripcionEstado) VALUES ('I', 'Inactivo');
GO

-- sistema
INSERT INTO dbo.sistema (CodigoSistema, DescripcionSistema) VALUES ('1', 'Administracion');
GO

-- perfil
INSERT INTO dbo.perfil (CodigoPerfil, DescripcionPerfil, Observaciones) VALUES ('P_RRHH', 'RRHH', 'Gestiona empleados y departamentos');
INSERT INTO dbo.perfil (CodigoPerfil, DescripcionPerfil, Observaciones) VALUES ('P_USER', 'Usuario general', 'Acceso basico al sistema');
GO

-- opcion
INSERT INTO dbo.opcion (CodigoOpcion, DescripcionOpcion, CodigoSistema) VALUES ('O01', 'Gestion de departamentos', '1');
INSERT INTO dbo.opcion (CodigoOpcion, DescripcionOpcion, CodigoSistema) VALUES ('O02', 'Gestion de perfiles', '1');
INSERT INTO dbo.opcion (CodigoOpcion, DescripcionOpcion, CodigoSistema) VALUES ('O03', 'Consulta de usuarios', '1');
GO

-- empleado (CodigoDepartamento y CodigoCargo se actualizan después)
INSERT INTO dbo.empleado (CodigoEmpleado, Apellidos, PrimerNombre, SegundoNombre, FechaNacimiento, Direccion, Telefono, Email, CedulaEmpleado, Foto, CodigoDepartamento, CodigoCargo)
VALUES ('E01', 'Gomez',     'Joffre',    'Esteban',    '20040820', 'Aloasi',     '0998521340', 'jegomez@monster.edu.ec',           '1728677574', '27414fc6fde246d0b0e68a071b7c9cc2.jpeg', NULL, NULL);
INSERT INTO dbo.empleado (CodigoEmpleado, Apellidos, PrimerNombre, SegundoNombre, FechaNacimiento, Direccion, Telefono, Email, CedulaEmpleado, Foto, CodigoDepartamento, CodigoCargo)
VALUES ('E02', 'Morales',   'Ana',       'Isabel',     '19980322', 'Quito',      '0992222222', 'ana.mora@monster.com',             '0100000002', 'sin-foto.png', NULL, NULL);
INSERT INTO dbo.empleado (CodigoEmpleado, Apellidos, PrimerNombre, SegundoNombre, FechaNacimiento, Direccion, Telefono, Email, CedulaEmpleado, Foto, CodigoDepartamento, CodigoCargo)
VALUES ('E03', 'Perez',     'Carlos',    'Andres',     '19970410', 'Guayaquil',  '0993333333', 'carlos.perez@monster.com',         '0100000003', NULL, NULL, NULL);
INSERT INTO dbo.empleado (CodigoEmpleado, Apellidos, PrimerNombre, SegundoNombre, FechaNacimiento, Direccion, Telefono, Email, CedulaEmpleado, Foto, CodigoDepartamento, CodigoCargo)
VALUES ('E04', 'Lopez',     'Maria',     'Fernanda',   '19960518', 'Cuenca',     '0994444444', 'maria.lopez@monster.com',         '0100000004', NULL, NULL, NULL);
INSERT INTO dbo.empleado (CodigoEmpleado, Apellidos, PrimerNombre, SegundoNombre, FechaNacimiento, Direccion, Telefono, Email, CedulaEmpleado, Foto, CodigoDepartamento, CodigoCargo)
VALUES ('E05', 'Torres',    'Luis',      'Alberto',    '19950620', 'Ambato',     '0995555555', 'luis.torres@monster.com',         '0100000005', NULL, NULL, NULL);
INSERT INTO dbo.empleado (CodigoEmpleado, Apellidos, PrimerNombre, SegundoNombre, FechaNacimiento, Direccion, Telefono, Email, CedulaEmpleado, Foto, CodigoDepartamento, CodigoCargo)
VALUES ('E06', 'Ramirez',   'Daniela',   'Sofia',      '19940711', 'Manta',      '0996666666', 'daniela.ramirez@monster.com',     '0100000006', NULL, NULL, NULL);
INSERT INTO dbo.empleado (CodigoEmpleado, Apellidos, PrimerNombre, SegundoNombre, FechaNacimiento, Direccion, Telefono, Email, CedulaEmpleado, Foto, CodigoDepartamento, CodigoCargo)
VALUES ('E07', 'Castro',    'Pedro',     'Miguel',     '19930809', 'Loja',       '0997777777', 'pedro.castro@monster.com',        '0100000007', NULL, NULL, NULL);
INSERT INTO dbo.empleado (CodigoEmpleado, Apellidos, PrimerNombre, SegundoNombre, FechaNacimiento, Direccion, Telefono, Email, CedulaEmpleado, Foto, CodigoDepartamento, CodigoCargo)
VALUES ('E09', 'Sanchez',   'Diego',     'Fernando',   '19911025', 'Quito',      '0999999999', 'diego.sanchez@monster.com',       '0100000009', NULL, NULL, NULL);
INSERT INTO dbo.empleado (CodigoEmpleado, Apellidos, PrimerNombre, SegundoNombre, FechaNacimiento, Direccion, Telefono, Email, CedulaEmpleado, Foto, CodigoDepartamento, CodigoCargo)
VALUES ('E10', 'Ortega',    'Paula',     'Gabriela',   '19901130', 'Guayaquil',  '0981111111', 'paula.ortega@monster.com',        '0100000010', NULL, NULL, NULL);
INSERT INTO dbo.empleado (CodigoEmpleado, Apellidos, PrimerNombre, SegundoNombre, FechaNacimiento, Direccion, Telefono, Email, CedulaEmpleado, Foto, CodigoDepartamento, CodigoCargo)
VALUES ('E11', 'Alvarado',  'Sebastian', 'Mateo',      '19990214', 'Quito',      '0981234567', 'sebastian.alvarado@monster.com',  '0100000011', NULL, NULL, NULL);
INSERT INTO dbo.empleado (CodigoEmpleado, Apellidos, PrimerNombre, SegundoNombre, FechaNacimiento, Direccion, Telefono, Email, CedulaEmpleado, Foto, CodigoDepartamento, CodigoCargo)
VALUES ('E15', 'Espinoza',  'Fernando',  'Andres',     '19950830', 'Loja',       '0985678901', 'fernando.espinoza@monster.com',   '0100000015', NULL, NULL, NULL);
INSERT INTO dbo.empleado (CodigoEmpleado, Apellidos, PrimerNombre, SegundoNombre, FechaNacimiento, Direccion, Telefono, Email, CedulaEmpleado, Foto, CodigoDepartamento, CodigoCargo)
VALUES ('E16', 'Flores',    'Monica',    'Alejandra',  '19940105', 'Ibarra',     '0986789012', 'monica.flores@monster.com',       '0100000016', NULL, NULL, NULL);
INSERT INTO dbo.empleado (CodigoEmpleado, Apellidos, PrimerNombre, SegundoNombre, FechaNacimiento, Direccion, Telefono, Email, CedulaEmpleado, Foto, CodigoDepartamento, CodigoCargo)
VALUES ('E17', 'Garcia',    'Hector',    'Manuel',     '19930919', 'Quito',      '0987890123', 'hector.garcia@monster.com',       '0100000017', NULL, NULL, NULL);
INSERT INTO dbo.empleado (CodigoEmpleado, Apellidos, PrimerNombre, SegundoNombre, FechaNacimiento, Direccion, Telefono, Email, CedulaEmpleado, Foto, CodigoDepartamento, CodigoCargo)
VALUES ('E18', 'Herrera',   'Lucia',     'Beatriz',    '19921203', 'Guayaquil',  '0988901234', 'lucia.herrera@monster.com',       '0100000018', NULL, NULL, NULL);
INSERT INTO dbo.empleado (CodigoEmpleado, Apellidos, PrimerNombre, SegundoNombre, FechaNacimiento, Direccion, Telefono, Email, CedulaEmpleado, Foto, CodigoDepartamento, CodigoCargo)
VALUES ('E19', 'Ibarra',    'Andres',    'Felipe',     '19910627', 'Cuenca',     '0989012345', 'andres.ibarra@monster.com',       '0100000019', NULL, NULL, NULL);
INSERT INTO dbo.empleado (CodigoEmpleado, Apellidos, PrimerNombre, SegundoNombre, FechaNacimiento, Direccion, Telefono, Email, CedulaEmpleado, Foto, CodigoDepartamento, CodigoCargo)
VALUES ('E20', 'Jimenez',   'Carmen',    'Rosa',       '19900311', 'Manta',      '0980123456', 'carmen.jimenez@monster.com',      '0100000020', NULL, NULL, NULL);
INSERT INTO dbo.empleado (CodigoEmpleado, Apellidos, PrimerNombre, SegundoNombre, FechaNacimiento, Direccion, Telefono, Email, CedulaEmpleado, Foto, CodigoDepartamento, CodigoCargo)
VALUES ('E21', 'Mendoza',   'Victor',    'Hugo',       '19880405', 'Quito',      '0921000001', 'victor.mendoza@monster.com',      '0100000021', NULL, NULL, NULL);
INSERT INTO dbo.empleado (CodigoEmpleado, Apellidos, PrimerNombre, SegundoNombre, FechaNacimiento, Direccion, Telefono, Email, CedulaEmpleado, Foto, CodigoDepartamento, CodigoCargo)
VALUES ('E22', 'Navarro',   'Patricia',  'Ines',       '19890712', 'Guayaquil',  '0921000002', 'patricia.navarro@monster.com',    '0100000022', NULL, NULL, NULL);
INSERT INTO dbo.empleado (CodigoEmpleado, Apellidos, PrimerNombre, SegundoNombre, FechaNacimiento, Direccion, Telefono, Email, CedulaEmpleado, Foto, CodigoDepartamento, CodigoCargo)
VALUES ('E23', 'Ochoa',     'Ricardo',   'Ernesto',    '19870228', 'Cuenca',     '0921000003', 'ricardo.ochoa@monster.com',       '0100000023', NULL, NULL, NULL);
INSERT INTO dbo.empleado (CodigoEmpleado, Apellidos, PrimerNombre, SegundoNombre, FechaNacimiento, Direccion, Telefono, Email, CedulaEmpleado, Foto, CodigoDepartamento, CodigoCargo)
VALUES ('E24', 'Paredes',   'Silvia',    'Margarita',  '19860915', 'Ambato',     '0921000004', 'silvia.paredes@monster.com',      '0100000024', NULL, NULL, NULL);
INSERT INTO dbo.empleado (CodigoEmpleado, Apellidos, PrimerNombre, SegundoNombre, FechaNacimiento, Direccion, Telefono, Email, CedulaEmpleado, Foto, CodigoDepartamento, CodigoCargo)
VALUES ('E25', 'Quinones',  'Eduardo',   'Antonio',    '19851108', 'Quito',      '0921000005', 'eduardo.quinones@monster.com',    '0100000025', NULL, NULL, NULL);
INSERT INTO dbo.empleado (CodigoEmpleado, Apellidos, PrimerNombre, SegundoNombre, FechaNacimiento, Direccion, Telefono, Email, CedulaEmpleado, Foto, CodigoDepartamento, CodigoCargo)
VALUES ('E26', 'Reyes',     'Marcela',   'Sofia',      '19930322', 'Guayaquil',  '0922000001', 'marcela.reyes@monster.com',       '0100000026', NULL, NULL, NULL);
INSERT INTO dbo.empleado (CodigoEmpleado, Apellidos, PrimerNombre, SegundoNombre, FechaNacimiento, Direccion, Telefono, Email, CedulaEmpleado, Foto, CodigoDepartamento, CodigoCargo)
VALUES ('E27', 'Salazar',   'Jonathan',  'Patricio',   '19940617', 'Loja',       '0922000002', 'jonathan.salazar@monster.com',    '0100000027', NULL, NULL, NULL);
INSERT INTO dbo.empleado (CodigoEmpleado, Apellidos, PrimerNombre, SegundoNombre, FechaNacimiento, Direccion, Telefono, Email, CedulaEmpleado, Foto, CodigoDepartamento, CodigoCargo)
VALUES ('E28', 'Tapia',     'Natalia',   'Esperanza',  '19950109', 'Ibarra',     '0922000003', 'natalia.tapia@monster.com',       '0100000028', NULL, NULL, NULL);
INSERT INTO dbo.empleado (CodigoEmpleado, Apellidos, PrimerNombre, SegundoNombre, FechaNacimiento, Direccion, Telefono, Email, CedulaEmpleado, Foto, CodigoDepartamento, CodigoCargo)
VALUES ('E29', 'Ulloa',     'Diego',     'Sebastian',  '19960831', 'Quito',      '0922000004', 'diego.ulloa@monster.com',         '0100000029', NULL, NULL, NULL);
INSERT INTO dbo.empleado (CodigoEmpleado, Apellidos, PrimerNombre, SegundoNombre, FechaNacimiento, Direccion, Telefono, Email, CedulaEmpleado, Foto, CodigoDepartamento, CodigoCargo)
VALUES ('E30', 'Vargas',    'Alexandra', 'Viviana',    '19920514', 'Guayaquil',  '0922000005', 'alexandra.vargas@monster.com',    '0100000030', NULL, NULL, NULL);
INSERT INTO dbo.empleado (CodigoEmpleado, Apellidos, PrimerNombre, SegundoNombre, FechaNacimiento, Direccion, Telefono, Email, CedulaEmpleado, Foto, CodigoDepartamento, CodigoCargo)
VALUES ('E31', 'Wills',     'Pablo',     'Cesar',      '19911020', 'Cuenca',     '0922000006', 'pablo.wills@monster.com',         '0100000031', NULL, NULL, NULL);
INSERT INTO dbo.empleado (CodigoEmpleado, Apellidos, PrimerNombre, SegundoNombre, FechaNacimiento, Direccion, Telefono, Email, CedulaEmpleado, Foto, CodigoDepartamento, CodigoCargo)
VALUES ('E32', 'Zambrano',  'Xiomara',   'Lisbeth',    '19901203', 'Manta',      '0922000007', 'xiomara.zambrano@monster.com',    '0100000032', NULL, NULL, NULL);
INSERT INTO dbo.empleado (CodigoEmpleado, Apellidos, PrimerNombre, SegundoNombre, FechaNacimiento, Direccion, Telefono, Email, CedulaEmpleado, Foto, CodigoDepartamento, CodigoCargo)
VALUES ('E33', 'Acosta',    'Rodrigo',   'Mauricio',   '19890425', 'Ambato',     '0922000008', 'rodrigo.acosta@monster.com',      '0100000033', NULL, NULL, NULL);
INSERT INTO dbo.empleado (CodigoEmpleado, Apellidos, PrimerNombre, SegundoNombre, FechaNacimiento, Direccion, Telefono, Email, CedulaEmpleado, Foto, CodigoDepartamento, CodigoCargo)
VALUES ('E34', 'Balarezo',  'Fernanda',  'Cecilia',    '19880811', 'Quito',      '0922000009', 'fernanda.balarezo@monster.com',   '0100000034', NULL, NULL, NULL);
INSERT INTO dbo.empleado (CodigoEmpleado, Apellidos, PrimerNombre, SegundoNombre, FechaNacimiento, Direccion, Telefono, Email, CedulaEmpleado, Foto, CodigoDepartamento, CodigoCargo)
VALUES ('E35', 'Cevallos',  'Marcos',    'Alejandro',  '19870129', 'Guayaquil',  '0922000010', 'marcos.cevallos@monster.com',     '0100000035', NULL, NULL, NULL);
INSERT INTO dbo.empleado (CodigoEmpleado, Apellidos, PrimerNombre, SegundoNombre, FechaNacimiento, Direccion, Telefono, Email, CedulaEmpleado, Foto, CodigoDepartamento, CodigoCargo)
VALUES ('E36', 'Duran',     'Isabel',    'Raquel',     '19860716', 'Cuenca',     '0922000011', 'isabel.duran@monster.com',        '0100000036', NULL, NULL, NULL);
INSERT INTO dbo.empleado (CodigoEmpleado, Apellidos, PrimerNombre, SegundoNombre, FechaNacimiento, Direccion, Telefono, Email, CedulaEmpleado, Foto, CodigoDepartamento, CodigoCargo)
VALUES ('E37', 'Eguez',     'Omar',      'David',      '19850307', 'Loja',       '0922000012', 'omar.eguez@monster.com',          '0100000037', NULL, NULL, NULL);
INSERT INTO dbo.empleado (CodigoEmpleado, Apellidos, PrimerNombre, SegundoNombre, FechaNacimiento, Direccion, Telefono, Email, CedulaEmpleado, Foto, CodigoDepartamento, CodigoCargo)
VALUES ('E38', 'Fajardo',   'Camila',    'Valentina',  '19990922', 'Quito',      '0922000013', 'camila.fajardo@monster.com',      '0100000038', NULL, NULL, NULL);
INSERT INTO dbo.empleado (CodigoEmpleado, Apellidos, PrimerNombre, SegundoNombre, FechaNacimiento, Direccion, Telefono, Email, CedulaEmpleado, Foto, CodigoDepartamento, CodigoCargo)
VALUES ('E39', 'Granda',    'Nicolas',   'Gabriel',    '20000214', 'Guayaquil',  '0922000014', 'nicolas.granda@monster.com',      '0100000039', NULL, NULL, NULL);
INSERT INTO dbo.empleado (CodigoEmpleado, Apellidos, PrimerNombre, SegundoNombre, FechaNacimiento, Direccion, Telefono, Email, CedulaEmpleado, Foto, CodigoDepartamento, CodigoCargo)
VALUES ('E40', 'Hidalgo',   'Melissa',   'Andrea',     '20010605', 'Cuenca',     '0922000015', 'melissa.hidalgo@monster.com',     '0100000040', NULL, NULL, NULL);
INSERT INTO dbo.empleado (CodigoEmpleado, Apellidos, PrimerNombre, SegundoNombre, FechaNacimiento, Direccion, Telefono, Email, CedulaEmpleado, Foto, CodigoDepartamento, CodigoCargo)
VALUES ('E41', 'Intriago',  'Bryan',     'Alexis',     '19981118', 'Ambato',     '0922000016', 'bryan.intriago@monster.com',      '0100000041', NULL, NULL, NULL);
INSERT INTO dbo.empleado (CodigoEmpleado, Apellidos, PrimerNombre, SegundoNombre, FechaNacimiento, Direccion, Telefono, Email, CedulaEmpleado, Foto, CodigoDepartamento, CodigoCargo)
VALUES ('E42', 'Jara',      'Stephanie', 'Lorena',     '19970403', 'Quito',      '0922000017', 'stephanie.jara@monster.com',      '0100000042', NULL, NULL, NULL);
INSERT INTO dbo.empleado (CodigoEmpleado, Apellidos, PrimerNombre, SegundoNombre, FechaNacimiento, Direccion, Telefono, Email, CedulaEmpleado, Foto, CodigoDepartamento, CodigoCargo)
VALUES ('E43', 'Lema',      'Wilson',    'Fabian',     '19960928', 'Guayaquil',  '0922000018', 'wilson.lema@monster.com',         '0100000043', NULL, NULL, NULL);
INSERT INTO dbo.empleado (CodigoEmpleado, Apellidos, PrimerNombre, SegundoNombre, FechaNacimiento, Direccion, Telefono, Email, CedulaEmpleado, Foto, CodigoDepartamento, CodigoCargo)
VALUES ('E44', 'Moncayo',   'Diana',     'Estefania',  '19950721', 'Cuenca',     '0922000019', 'diana.moncayo@monster.com',       '0100000044', NULL, NULL, NULL);
INSERT INTO dbo.empleado (CodigoEmpleado, Apellidos, PrimerNombre, SegundoNombre, FechaNacimiento, Direccion, Telefono, Email, CedulaEmpleado, Foto, CodigoDepartamento, CodigoCargo)
VALUES ('E45', 'Naranjo',   'Patricio',  'Alberto',    '19941210', 'Quito',      '0922000020', 'patricio.naranjo@monster.com',    '0100000045', NULL, NULL, NULL);
INSERT INTO dbo.empleado (CodigoEmpleado, Apellidos, PrimerNombre, SegundoNombre, FechaNacimiento, Direccion, Telefono, Email, CedulaEmpleado, Foto, CodigoDepartamento, CodigoCargo)
VALUES ('E46', N'Bola' + NCHAR(0x00F1) + N'os', 'Luciana', 'Francheska', '20050413', 'CUMBAYORK', '0987654321', 'lfbolanos@monster.edu.ec', '1752417723', 'sin-foto.png', NULL, NULL);
GO

-- departamento (IDENTITY_INSERT ON para insertar NumeroDepartamento exacto)
SET IDENTITY_INSERT dbo.departamento ON;
INSERT INTO dbo.departamento (CodigoDepartamento, NombreDepartamento, NumeroDepartamento, CodigoEmpleadoJefe, FechaInicioJefatura)
VALUES ('D00', 'Recursos Humanos',          19, 'E01', '20200101');
INSERT INTO dbo.departamento (CodigoDepartamento, NombreDepartamento, NumeroDepartamento, CodigoEmpleadoJefe, FechaInicioJefatura)
VALUES ('D01', 'ANALISTA DE REQUISITOS',     1, 'E10', '20260601');
INSERT INTO dbo.departamento (CodigoDepartamento, NombreDepartamento, NumeroDepartamento, CodigoEmpleadoJefe, FechaInicioJefatura)
VALUES ('D02', 'DESARROLLO DE SOFTWARE',    11, 'E03', '20250115');
INSERT INTO dbo.departamento (CodigoDepartamento, NombreDepartamento, NumeroDepartamento, CodigoEmpleadoJefe, FechaInicioJefatura)
VALUES ('D03', 'DESARROLLO DE PRUEBAS',      5, 'E05', '20260520');
INSERT INTO dbo.departamento (CodigoDepartamento, NombreDepartamento, NumeroDepartamento, CodigoEmpleadoJefe, FechaInicioJefatura)
VALUES ('D04', 'RECURSOS HUMANOS',          12, 'E04', '20250201');
INSERT INTO dbo.departamento (CodigoDepartamento, NombreDepartamento, NumeroDepartamento, CodigoEmpleadoJefe, FechaInicioJefatura)
VALUES ('D05', 'FINANZAS Y CONTABILIDAD',   13, 'E07', '20250310');
INSERT INTO dbo.departamento (CodigoDepartamento, NombreDepartamento, NumeroDepartamento, CodigoEmpleadoJefe, FechaInicioJefatura)
VALUES ('D06', 'INFRAESTRUCTURA Y REDES',   14, 'E21', '20240801');
INSERT INTO dbo.departamento (CodigoDepartamento, NombreDepartamento, NumeroDepartamento, CodigoEmpleadoJefe, FechaInicioJefatura)
VALUES ('D07', 'MARKETING Y COMUNICACION',  15, 'E22', '20240915');
INSERT INTO dbo.departamento (CodigoDepartamento, NombreDepartamento, NumeroDepartamento, CodigoEmpleadoJefe, FechaInicioJefatura)
VALUES ('D08', 'GESTION DE PROYECTOS',      16, 'E23', '20241001');
INSERT INTO dbo.departamento (CodigoDepartamento, NombreDepartamento, NumeroDepartamento, CodigoEmpleadoJefe, FechaInicioJefatura)
VALUES ('D09', 'SEGURIDAD INFORMATICA',     17, 'E24', '20241101');
INSERT INTO dbo.departamento (CodigoDepartamento, NombreDepartamento, NumeroDepartamento, CodigoEmpleadoJefe, FechaInicioJefatura)
VALUES ('D10', 'SOPORTE TECNICO',           18, 'E25', '20250102');
SET IDENTITY_INSERT dbo.departamento OFF;

DBCC CHECKIDENT ('dbo.departamento', RESEED, 19);
GO

-- cargo
INSERT INTO dbo.cargo (CodigoCargo, DescripcionCargo, CodigoDepartamento, Preestablecido) VALUES ('B01', 'Jefe de Departamento', 'D01', 1);
INSERT INTO dbo.cargo (CodigoCargo, DescripcionCargo, CodigoDepartamento, Preestablecido) VALUES ('B02', 'Jefe de Departamento', 'D03', 1);
INSERT INTO dbo.cargo (CodigoCargo, DescripcionCargo, CodigoDepartamento, Preestablecido) VALUES ('B03', 'Jefe de Departamento', 'D02', 1);
INSERT INTO dbo.cargo (CodigoCargo, DescripcionCargo, CodigoDepartamento, Preestablecido) VALUES ('B04', 'Jefe de Departamento', 'D04', 1);
INSERT INTO dbo.cargo (CodigoCargo, DescripcionCargo, CodigoDepartamento, Preestablecido) VALUES ('B05', 'Jefe de Departamento', 'D05', 1);
INSERT INTO dbo.cargo (CodigoCargo, DescripcionCargo, CodigoDepartamento, Preestablecido) VALUES ('B06', 'Jefe de Departamento', 'D06', 1);
INSERT INTO dbo.cargo (CodigoCargo, DescripcionCargo, CodigoDepartamento, Preestablecido) VALUES ('B07', 'Jefe de Departamento', 'D07', 1);
INSERT INTO dbo.cargo (CodigoCargo, DescripcionCargo, CodigoDepartamento, Preestablecido) VALUES ('B08', 'Jefe de Departamento', 'D08', 1);
INSERT INTO dbo.cargo (CodigoCargo, DescripcionCargo, CodigoDepartamento, Preestablecido) VALUES ('B09', 'Jefe de Departamento', 'D09', 1);
INSERT INTO dbo.cargo (CodigoCargo, DescripcionCargo, CodigoDepartamento, Preestablecido) VALUES ('B10', 'Jefe de Departamento', 'D10', 1);
INSERT INTO dbo.cargo (CodigoCargo, DescripcionCargo, CodigoDepartamento, Preestablecido) VALUES ('C00', 'Director de Recursos Humanos',  'D00', 0);
INSERT INTO dbo.cargo (CodigoCargo, DescripcionCargo, CodigoDepartamento, Preestablecido) VALUES ('C01', 'Analista Investigador',          'D01', 0);
INSERT INTO dbo.cargo (CodigoCargo, DescripcionCargo, CodigoDepartamento, Preestablecido) VALUES ('C02', 'Desarrollador Backend',          'D02', 0);
INSERT INTO dbo.cargo (CodigoCargo, DescripcionCargo, CodigoDepartamento, Preestablecido) VALUES ('C03', 'Desarrollador Frontend',         'D02', 0);
INSERT INTO dbo.cargo (CodigoCargo, DescripcionCargo, CodigoDepartamento, Preestablecido) VALUES ('C04', 'Arquitecto de Software',         'D02', 0);
INSERT INTO dbo.cargo (CodigoCargo, DescripcionCargo, CodigoDepartamento, Preestablecido) VALUES ('C05', 'Tester QA',                      'D03', 0);
INSERT INTO dbo.cargo (CodigoCargo, DescripcionCargo, CodigoDepartamento, Preestablecido) VALUES ('C06', 'Automatizador de Pruebas',       'D03', 0);
INSERT INTO dbo.cargo (CodigoCargo, DescripcionCargo, CodigoDepartamento, Preestablecido) VALUES ('C07', 'Analista de RRHH',               'D04', 0);
INSERT INTO dbo.cargo (CodigoCargo, DescripcionCargo, CodigoDepartamento, Preestablecido) VALUES ('C08', 'Analista de Negocios',           'D01', 0);
INSERT INTO dbo.cargo (CodigoCargo, DescripcionCargo, CodigoDepartamento, Preestablecido) VALUES ('C09', 'Documentador de Requisitos',     'D01', 0);
INSERT INTO dbo.cargo (CodigoCargo, DescripcionCargo, CodigoDepartamento, Preestablecido) VALUES ('C10', 'Coordinador de Nomina',          'D04', 0);
INSERT INTO dbo.cargo (CodigoCargo, DescripcionCargo, CodigoDepartamento, Preestablecido) VALUES ('C11', 'Contador General',               'D05', 0);
INSERT INTO dbo.cargo (CodigoCargo, DescripcionCargo, CodigoDepartamento, Preestablecido) VALUES ('C12', 'Auditor Financiero',             'D05', 0);
INSERT INTO dbo.cargo (CodigoCargo, DescripcionCargo, CodigoDepartamento, Preestablecido) VALUES ('C13', 'Administrador de Redes',         'D06', 0);
INSERT INTO dbo.cargo (CodigoCargo, DescripcionCargo, CodigoDepartamento, Preestablecido) VALUES ('C14', 'Ingeniero de Sistemas',          'D06', 0);
INSERT INTO dbo.cargo (CodigoCargo, DescripcionCargo, CodigoDepartamento, Preestablecido) VALUES ('C15', 'Tecnico de Infraestructura',     'D06', 0);
INSERT INTO dbo.cargo (CodigoCargo, DescripcionCargo, CodigoDepartamento, Preestablecido) VALUES ('C16', 'Especialista en Servidores',     'D06', 0);
INSERT INTO dbo.cargo (CodigoCargo, DescripcionCargo, CodigoDepartamento, Preestablecido) VALUES ('C17', 'Analista de Marketing',          'D07', 0);
INSERT INTO dbo.cargo (CodigoCargo, DescripcionCargo, CodigoDepartamento, Preestablecido) VALUES ('C18', 'Disenador Grafico',              'D07', 0);
INSERT INTO dbo.cargo (CodigoCargo, DescripcionCargo, CodigoDepartamento, Preestablecido) VALUES ('C19', 'Community Manager',              'D07', 0);
INSERT INTO dbo.cargo (CodigoCargo, DescripcionCargo, CodigoDepartamento, Preestablecido) VALUES ('C20', 'Estratega Digital',              'D07', 0);
INSERT INTO dbo.cargo (CodigoCargo, DescripcionCargo, CodigoDepartamento, Preestablecido) VALUES ('C21', 'Project Manager',                'D08', 0);
INSERT INTO dbo.cargo (CodigoCargo, DescripcionCargo, CodigoDepartamento, Preestablecido) VALUES ('C22', 'Scrum Master',                   'D08', 0);
INSERT INTO dbo.cargo (CodigoCargo, DescripcionCargo, CodigoDepartamento, Preestablecido) VALUES ('C23', 'Analista de Riesgos',            'D08', 0);
INSERT INTO dbo.cargo (CodigoCargo, DescripcionCargo, CodigoDepartamento, Preestablecido) VALUES ('C24', 'Coordinador de Proyectos',       'D08', 0);
INSERT INTO dbo.cargo (CodigoCargo, DescripcionCargo, CodigoDepartamento, Preestablecido) VALUES ('C25', 'Analista de Ciberseguridad',     'D09', 0);
INSERT INTO dbo.cargo (CodigoCargo, DescripcionCargo, CodigoDepartamento, Preestablecido) VALUES ('C26', 'Ethical Hacker',                 'D09', 0);
INSERT INTO dbo.cargo (CodigoCargo, DescripcionCargo, CodigoDepartamento, Preestablecido) VALUES ('C27', 'Especialista en Cumplimiento',   'D09', 0);
INSERT INTO dbo.cargo (CodigoCargo, DescripcionCargo, CodigoDepartamento, Preestablecido) VALUES ('C28', 'Auditor de Seguridad',           'D09', 0);
INSERT INTO dbo.cargo (CodigoCargo, DescripcionCargo, CodigoDepartamento, Preestablecido) VALUES ('C29', 'Tecnico de Soporte Nivel 1',     'D10', 0);
INSERT INTO dbo.cargo (CodigoCargo, DescripcionCargo, CodigoDepartamento, Preestablecido) VALUES ('C30', 'Tecnico de Soporte Nivel 2',     'D10', 0);
INSERT INTO dbo.cargo (CodigoCargo, DescripcionCargo, CodigoDepartamento, Preestablecido) VALUES ('C31', 'Especialista en Help Desk',      'D10', 0);
INSERT INTO dbo.cargo (CodigoCargo, DescripcionCargo, CodigoDepartamento, Preestablecido) VALUES ('C32', 'Administrador de Sistemas',      'D10', 0);
GO

-- empleado: actualizar CodigoDepartamento y CodigoCargo
UPDATE dbo.empleado SET CodigoDepartamento = 'D00', CodigoCargo = 'C00' WHERE CodigoEmpleado = 'E01';
UPDATE dbo.empleado SET CodigoDepartamento = 'D04', CodigoCargo = 'C07' WHERE CodigoEmpleado = 'E02';
UPDATE dbo.empleado SET CodigoDepartamento = 'D02', CodigoCargo = 'B03' WHERE CodigoEmpleado = 'E03';
UPDATE dbo.empleado SET CodigoDepartamento = 'D04', CodigoCargo = 'B04' WHERE CodigoEmpleado = 'E04';
UPDATE dbo.empleado SET CodigoDepartamento = 'D03', CodigoCargo = 'B02' WHERE CodigoEmpleado = 'E05';
UPDATE dbo.empleado SET CodigoDepartamento = 'D01', CodigoCargo = 'C01' WHERE CodigoEmpleado = 'E06';
UPDATE dbo.empleado SET CodigoDepartamento = 'D05', CodigoCargo = 'B05' WHERE CodigoEmpleado = 'E07';
UPDATE dbo.empleado SET CodigoDepartamento = 'D05', CodigoCargo = 'C11' WHERE CodigoEmpleado = 'E09';
UPDATE dbo.empleado SET CodigoDepartamento = 'D01', CodigoCargo = 'B01' WHERE CodigoEmpleado = 'E10';
UPDATE dbo.empleado SET CodigoDepartamento = 'D02', CodigoCargo = 'C03' WHERE CodigoEmpleado = 'E11';
UPDATE dbo.empleado SET CodigoDepartamento = 'D04', CodigoCargo = 'C10' WHERE CodigoEmpleado = 'E15';
UPDATE dbo.empleado SET CodigoDepartamento = 'D05', CodigoCargo = 'C12' WHERE CodigoEmpleado = 'E16';
UPDATE dbo.empleado SET CodigoDepartamento = 'D02', CodigoCargo = 'C02' WHERE CodigoEmpleado = 'E17';
UPDATE dbo.empleado SET CodigoDepartamento = 'D03', CodigoCargo = 'C06' WHERE CodigoEmpleado = 'E18';
UPDATE dbo.empleado SET CodigoDepartamento = 'D01', CodigoCargo = 'C01' WHERE CodigoEmpleado = 'E19';
UPDATE dbo.empleado SET CodigoDepartamento = 'D04', CodigoCargo = 'C07' WHERE CodigoEmpleado = 'E20';
UPDATE dbo.empleado SET CodigoDepartamento = 'D06', CodigoCargo = 'B06' WHERE CodigoEmpleado = 'E21';
UPDATE dbo.empleado SET CodigoDepartamento = 'D07', CodigoCargo = 'B07' WHERE CodigoEmpleado = 'E22';
UPDATE dbo.empleado SET CodigoDepartamento = 'D08', CodigoCargo = 'B08' WHERE CodigoEmpleado = 'E23';
UPDATE dbo.empleado SET CodigoDepartamento = 'D09', CodigoCargo = 'B09' WHERE CodigoEmpleado = 'E24';
UPDATE dbo.empleado SET CodigoDepartamento = 'D10', CodigoCargo = 'B10' WHERE CodigoEmpleado = 'E25';
UPDATE dbo.empleado SET CodigoDepartamento = 'D06', CodigoCargo = 'C13' WHERE CodigoEmpleado = 'E26';
UPDATE dbo.empleado SET CodigoDepartamento = 'D06', CodigoCargo = 'C14' WHERE CodigoEmpleado = 'E27';
UPDATE dbo.empleado SET CodigoDepartamento = 'D06', CodigoCargo = 'C15' WHERE CodigoEmpleado = 'E28';
UPDATE dbo.empleado SET CodigoDepartamento = 'D06', CodigoCargo = 'C16' WHERE CodigoEmpleado = 'E29';
UPDATE dbo.empleado SET CodigoDepartamento = 'D07', CodigoCargo = 'C17' WHERE CodigoEmpleado = 'E30';
UPDATE dbo.empleado SET CodigoDepartamento = 'D07', CodigoCargo = 'C18' WHERE CodigoEmpleado = 'E31';
UPDATE dbo.empleado SET CodigoDepartamento = 'D07', CodigoCargo = 'C19' WHERE CodigoEmpleado = 'E32';
UPDATE dbo.empleado SET CodigoDepartamento = 'D07', CodigoCargo = 'C20' WHERE CodigoEmpleado = 'E33';
UPDATE dbo.empleado SET CodigoDepartamento = 'D08', CodigoCargo = 'C21' WHERE CodigoEmpleado = 'E34';
UPDATE dbo.empleado SET CodigoDepartamento = 'D08', CodigoCargo = 'C22' WHERE CodigoEmpleado = 'E35';
UPDATE dbo.empleado SET CodigoDepartamento = 'D08', CodigoCargo = 'C23' WHERE CodigoEmpleado = 'E36';
UPDATE dbo.empleado SET CodigoDepartamento = 'D08', CodigoCargo = 'C24' WHERE CodigoEmpleado = 'E37';
UPDATE dbo.empleado SET CodigoDepartamento = 'D09', CodigoCargo = 'C25' WHERE CodigoEmpleado = 'E38';
UPDATE dbo.empleado SET CodigoDepartamento = 'D09', CodigoCargo = 'C26' WHERE CodigoEmpleado = 'E39';
UPDATE dbo.empleado SET CodigoDepartamento = 'D09', CodigoCargo = 'C27' WHERE CodigoEmpleado = 'E40';
UPDATE dbo.empleado SET CodigoDepartamento = 'D09', CodigoCargo = 'C28' WHERE CodigoEmpleado = 'E41';
UPDATE dbo.empleado SET CodigoDepartamento = 'D10', CodigoCargo = 'C29' WHERE CodigoEmpleado = 'E42';
UPDATE dbo.empleado SET CodigoDepartamento = 'D10', CodigoCargo = 'C30' WHERE CodigoEmpleado = 'E43';
UPDATE dbo.empleado SET CodigoDepartamento = 'D10', CodigoCargo = 'C31' WHERE CodigoEmpleado = 'E44';
UPDATE dbo.empleado SET CodigoDepartamento = 'D10', CodigoCargo = 'C32' WHERE CodigoEmpleado = 'E45';
UPDATE dbo.empleado SET CodigoDepartamento = 'D01', CodigoCargo = 'B01' WHERE CodigoEmpleado = 'E46';
GO

-- usuario
INSERT INTO dbo.usuario (CodigoUsuario, Password, FechaCreacion, FechaModificacion, PieFirma, CorreoRecuperacion, CodigoEmpleado, CodigoEstado)
VALUES ('aimora',    '03ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4', '20260519', '20260519', 'Usuario de E02', NULL,                     'E02', 'A');
INSERT INTO dbo.usuario (CodigoUsuario, Password, FechaCreacion, FechaModificacion, PieFirma, CorreoRecuperacion, CodigoEmpleado, CodigoEstado)
VALUES ('caperez',   '03ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4', '20260519', '20260519', 'Usuario de E03', NULL,                     'E03', 'A');
INSERT INTO dbo.usuario (CodigoUsuario, Password, FechaCreacion, FechaModificacion, PieFirma, CorreoRecuperacion, CodigoEmpleado, CodigoEstado)
VALUES ('dfsanchez', '03ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4', '20260519', '20260519', 'Usuario de E09', NULL,                     'E09', 'A');
INSERT INTO dbo.usuario (CodigoUsuario, Password, FechaCreacion, FechaModificacion, PieFirma, CorreoRecuperacion, CodigoEmpleado, CodigoEstado)
VALUES ('dsramirez', '03ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4', '20260519', '20260519', 'Usuario de E06', NULL,                     'E06', 'A');
INSERT INTO dbo.usuario (CodigoUsuario, Password, FechaCreacion, FechaModificacion, PieFirma, CorreoRecuperacion, CodigoEmpleado, CodigoEstado)
VALUES ('jegomez',   '78f85269b1368ca693990ece9adf0c57839db28a5614606923c62cf0692d4441', '20260519', '20260531', 'Usuario de E01', N'joffregq2004@gmail.com', 'E01', 'A');
INSERT INTO dbo.usuario (CodigoUsuario, Password, FechaCreacion, FechaModificacion, PieFirma, CorreoRecuperacion, CodigoEmpleado, CodigoEstado)
VALUES ('latorres',  '03ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4', '20260519', '20260519', 'Usuario de E05', NULL,                     'E05', 'A');
INSERT INTO dbo.usuario (CodigoUsuario, Password, FechaCreacion, FechaModificacion, PieFirma, CorreoRecuperacion, CodigoEmpleado, CodigoEstado)
VALUES ('mflopez',   '03ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4', '20260519', '20260519', 'Usuario de E04', NULL,                     'E04', 'A');
INSERT INTO dbo.usuario (CodigoUsuario, Password, FechaCreacion, FechaModificacion, PieFirma, CorreoRecuperacion, CodigoEmpleado, CodigoEstado)
VALUES ('pgortega',  '03ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4', '20260519', '20260519', 'Usuario de E10', NULL,                     'E10', 'A');
INSERT INTO dbo.usuario (CodigoUsuario, Password, FechaCreacion, FechaModificacion, PieFirma, CorreoRecuperacion, CodigoEmpleado, CodigoEstado)
VALUES ('pmcastro',  '03ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4', '20260519', '20260519', 'Usuario de E07', NULL,                     'E07', 'A');
GO

-- opc_per
INSERT INTO dbo.opc_per (CodigoOpcion, CodigoPerfil, FechaAsignacion, FechaRetiro) VALUES ('O01', 'P_RRHH', '20260519', NULL);
INSERT INTO dbo.opc_per (CodigoOpcion, CodigoPerfil, FechaAsignacion, FechaRetiro) VALUES ('O02', 'P_RRHH', '20260519', NULL);
INSERT INTO dbo.opc_per (CodigoOpcion, CodigoPerfil, FechaAsignacion, FechaRetiro) VALUES ('O03', 'P_RRHH', '20260519', NULL);
INSERT INTO dbo.opc_per (CodigoOpcion, CodigoPerfil, FechaAsignacion, FechaRetiro) VALUES ('O03', 'P_USER', '20260519', NULL);
GO

-- usuper
INSERT INTO dbo.usuper (CodigoUsuario, CodigoPerfil, FechaAsignacion, FechaRetiro) VALUES ('aimora',    'P_USER', '20260519', NULL);
INSERT INTO dbo.usuper (CodigoUsuario, CodigoPerfil, FechaAsignacion, FechaRetiro) VALUES ('caperez',   'P_USER', '20260519', NULL);
INSERT INTO dbo.usuper (CodigoUsuario, CodigoPerfil, FechaAsignacion, FechaRetiro) VALUES ('dfsanchez', 'P_USER', '20260519', NULL);
INSERT INTO dbo.usuper (CodigoUsuario, CodigoPerfil, FechaAsignacion, FechaRetiro) VALUES ('dsramirez', 'P_USER', '20260519', NULL);
INSERT INTO dbo.usuper (CodigoUsuario, CodigoPerfil, FechaAsignacion, FechaRetiro) VALUES ('jegomez',   'P_RRHH', '20260519', NULL);
INSERT INTO dbo.usuper (CodigoUsuario, CodigoPerfil, FechaAsignacion, FechaRetiro) VALUES ('latorres',  'P_USER', '20260519', NULL);
INSERT INTO dbo.usuper (CodigoUsuario, CodigoPerfil, FechaAsignacion, FechaRetiro) VALUES ('mflopez',   'P_USER', '20260519', NULL);
INSERT INTO dbo.usuper (CodigoUsuario, CodigoPerfil, FechaAsignacion, FechaRetiro) VALUES ('pgortega',  'P_USER', '20260519', NULL);
INSERT INTO dbo.usuper (CodigoUsuario, CodigoPerfil, FechaAsignacion, FechaRetiro) VALUES ('pmcastro',  'P_USER', '20260519', NULL);
GO

-- token_recuperacion_password (IDENTITY_INSERT ON)
SET IDENTITY_INSERT dbo.token_recuperacion_password ON;
INSERT INTO dbo.token_recuperacion_password (Id, CodigoUsuario, Token, FechaExpiracion, Usado, FechaCreacion)
VALUES (1, 'jegomez', N'0b68d43ea6d04a50823e0caf581f060264864f6117f048d8b302be04fb2ef0ee', '2026-05-20 08:24:08', 1, '2026-05-20 07:54:08');
INSERT INTO dbo.token_recuperacion_password (Id, CodigoUsuario, Token, FechaExpiracion, Usado, FechaCreacion)
VALUES (2, 'jegomez', N'ee2cc13b48b34ce4a3b9282e52b7b0b43f086fda2f1d404bac4a1380ef810c99', '2026-05-31 23:12:55', 1, '2026-05-31 22:42:55');
SET IDENTITY_INSERT dbo.token_recuperacion_password OFF;

DBCC CHECKIDENT ('dbo.token_recuperacion_password', RESEED, 2);
GO

-- ============================================================
-- FOREIGN KEYS
-- ============================================================

ALTER TABLE dbo.cargo
    ADD CONSTRAINT FK_cargo_departamento
        FOREIGN KEY (CodigoDepartamento) REFERENCES dbo.departamento (CodigoDepartamento);

ALTER TABLE dbo.departamento
    ADD CONSTRAINT FK_departamento_empleado_jefe
        FOREIGN KEY (CodigoEmpleadoJefe) REFERENCES dbo.empleado (CodigoEmpleado);

ALTER TABLE dbo.empleado
    ADD CONSTRAINT FK_empleado_departamento_cargo
        FOREIGN KEY (CodigoDepartamento) REFERENCES dbo.departamento (CodigoDepartamento);

ALTER TABLE dbo.empleado
    ADD CONSTRAINT FK_empleado_cargo
        FOREIGN KEY (CodigoCargo) REFERENCES dbo.cargo (CodigoCargo);

ALTER TABLE dbo.opcion
    ADD CONSTRAINT fk_opcion_sistema
        FOREIGN KEY (CodigoSistema) REFERENCES dbo.sistema (CodigoSistema);

ALTER TABLE dbo.usuario
    ADD CONSTRAINT fk_usuario_empleado
        FOREIGN KEY (CodigoEmpleado) REFERENCES dbo.empleado (CodigoEmpleado);

ALTER TABLE dbo.usuario
    ADD CONSTRAINT fk_usuario_estado
        FOREIGN KEY (CodigoEstado) REFERENCES dbo.estado (CodigoEstado);

ALTER TABLE dbo.opc_per
    ADD CONSTRAINT fk_opcper_opcion
        FOREIGN KEY (CodigoOpcion) REFERENCES dbo.opcion (CodigoOpcion);

ALTER TABLE dbo.opc_per
    ADD CONSTRAINT fk_opcper_perfil
        FOREIGN KEY (CodigoPerfil) REFERENCES dbo.perfil (CodigoPerfil);

ALTER TABLE dbo.usuper
    ADD CONSTRAINT fk_usuper_usuario
        FOREIGN KEY (CodigoUsuario) REFERENCES dbo.usuario (CodigoUsuario);

ALTER TABLE dbo.usuper
    ADD CONSTRAINT fk_usuper_perfil
        FOREIGN KEY (CodigoPerfil) REFERENCES dbo.perfil (CodigoPerfil);

ALTER TABLE dbo.token_recuperacion_password
    ADD CONSTRAINT fk_token_recuperacion_usuario
        FOREIGN KEY (CodigoUsuario) REFERENCES dbo.usuario (CodigoUsuario);
GO

-- ============================================================
-- VERIFICACIÓN FINAL
-- ============================================================
SELECT 'estado'                    AS Tabla, COUNT(*) AS Filas FROM dbo.estado                    UNION ALL
SELECT 'sistema',                            COUNT(*)          FROM dbo.sistema                   UNION ALL
SELECT 'perfil',                             COUNT(*)          FROM dbo.perfil                    UNION ALL
SELECT 'opcion',                             COUNT(*)          FROM dbo.opcion                    UNION ALL
SELECT 'empleado',                           COUNT(*)          FROM dbo.empleado                  UNION ALL
SELECT 'departamento',                       COUNT(*)          FROM dbo.departamento              UNION ALL
SELECT 'cargo',                              COUNT(*)          FROM dbo.cargo                     UNION ALL
SELECT 'usuario',                            COUNT(*)          FROM dbo.usuario                   UNION ALL
SELECT 'opc_per',                            COUNT(*)          FROM dbo.opc_per                   UNION ALL
SELECT 'usuper',                             COUNT(*)          FROM dbo.usuper                    UNION ALL
SELECT 'token_recuperacion_password',        COUNT(*)          FROM dbo.token_recuperacion_password;
GO