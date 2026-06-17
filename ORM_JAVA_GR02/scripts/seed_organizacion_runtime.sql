USE bd_monster_gr02;

INSERT IGNORE INTO empleado
(CodigoEmpleado, Apellidos, PrimerNombre, SegundoNombre, FechaNacimiento, Direccion, Telefono, Email, CedulaEmpleado, Foto, CodigoDepartamento, CodigoCargo)
VALUES
('E12','Flores','Daniela','Alejandra','1994-02-12','Av. Naciones Unidas 120','0992000012','dflores@monster.edu.ec','0102030413','empleado12.jpg',NULL,NULL),
('E13','Mendoza','Rafael','David','1990-05-04','Calle Quito 45','0992000013','rmendoza@monster.edu.ec','0102030414','empleado13.jpg',NULL,NULL),
('E14','Ortega','Paula','Gabriela','1996-08-21','Av. Loja 322','0992000014','portega@monster.edu.ec','0102030415','empleado14.jpg',NULL,NULL),
('E15','Arias','Santiago','Andres','1989-12-11','Calle Cuenca 88','0992000015','sarias@monster.edu.ec','0102030416','empleado15.jpg',NULL,NULL),
('E16','Navarro','Camila','Lucia','1997-06-03','Av. Amazonas 411','0992000016','cnavarro@monster.edu.ec','0102030417','empleado16.jpg',NULL,NULL),
('E17','Ibarra','Nicolas','Javier','1992-09-16','Calle Espejo 234','0992000017','nibarra@monster.edu.ec','0102030418','empleado17.jpg',NULL,NULL),
('E18','Reyes','Andrea','Carolina','1995-10-29','Av. Colon 590','0992000018','areyes@monster.edu.ec','0102030419','empleado18.jpg',NULL,NULL),
('E19','Vargas','Mateo','Sebastian','1991-04-18','Calle Rocafuerte 72','0992000019','mvargas@monster.edu.ec','0102030420','empleado19.jpg',NULL,NULL),
('E20','Santos','Diana','Valentina','1993-07-07','Av. Republica 800','0992000020','dsantos@monster.edu.ec','0102030421','empleado20.jpg',NULL,NULL),
('E21','Herrera','Julian','Emilio','1988-11-23','Calle Bolivar 19','0992000021','jherrera@monster.edu.ec','0102030422','empleado21.jpg',NULL,NULL);

INSERT INTO departamento
(CodigoDepartamento, NombreDepartamento, NumeroDepartamento, FechaInicioJefatura, CodigoEmpleadoJefe)
VALUES
('D00','RRHH',0,CURDATE(),'E01'),
('D01','INVESTIGACION',1,CURDATE(),'E02'),
('D02','DESARROLLO',2,CURDATE(),'E05'),
('D03','SOPORTE',3,CURDATE(),'E03'),
('D04','CALIDAD',4,CURDATE(),'E04'),
('D05','INFRAESTRUCTURA',5,CURDATE(),'E06'),
('D06','FINANZAS',6,CURDATE(),'E07'),
('D07','MARKETING',7,CURDATE(),'E08'),
('D08','VENTAS',8,CURDATE(),'E09'),
('D09','OPERACIONES',9,CURDATE(),'E10'),
('D10','LOGISTICA',10,CURDATE(),'E11')
ON DUPLICATE KEY UPDATE
NombreDepartamento = VALUES(NombreDepartamento),
NumeroDepartamento = VALUES(NumeroDepartamento),
CodigoEmpleadoJefe = VALUES(CodigoEmpleadoJefe);

INSERT INTO cargo (CodigoCargo, DescripcionCargo, CodigoDepartamento, Preestablecido)
VALUES ('C00','Analista RRHH','D00',0)
ON DUPLICATE KEY UPDATE DescripcionCargo = VALUES(DescripcionCargo), CodigoDepartamento = VALUES(CodigoDepartamento);

INSERT INTO cargo (CodigoCargo, DescripcionCargo, CodigoDepartamento, Preestablecido)
SELECT CONCAT('C', LPAD(n, 2, '0')), 'Jefe de Departamento', CONCAT('D', LPAD(n, 2, '0')), 1
FROM (
    SELECT 1 n UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4 UNION ALL SELECT 5
    UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9 UNION ALL SELECT 10
) jefes
ON DUPLICATE KEY UPDATE
DescripcionCargo = VALUES(DescripcionCargo),
CodigoDepartamento = VALUES(CodigoDepartamento),
Preestablecido = 1;

INSERT INTO cargo (CodigoCargo, DescripcionCargo, CodigoDepartamento, Preestablecido)
SELECT CONCAT('A', LPAD(seq.n, 2, '0')),
       CASE MOD(seq.n, 10)
           WHEN 0 THEN 'Analista de Requisitos'
           WHEN 1 THEN 'Desarrollador Backend'
           WHEN 2 THEN 'Desarrollador Frontend'
           WHEN 3 THEN 'Administrador de Datos'
           WHEN 4 THEN 'Especialista QA'
           WHEN 5 THEN 'Coordinador de Procesos'
           WHEN 6 THEN 'Asistente Operativo'
           WHEN 7 THEN 'Consultor Funcional'
           WHEN 8 THEN CONCAT('Documentador T', CONVERT(0xC3A9 USING utf8mb4), 'cnico')
           ELSE 'Soporte Aplicativo'
       END,
       CONCAT('D', LPAD(FLOOR(seq.n / 10) + 1, 2, '0')),
       0
FROM (
    SELECT ones.n + tens.n * 10 AS n
    FROM (SELECT 0 n UNION ALL SELECT 1 UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9) ones
    CROSS JOIN (SELECT 0 n UNION ALL SELECT 1 UNION ALL SELECT 2 UNION ALL SELECT 3 UNION ALL SELECT 4 UNION ALL SELECT 5 UNION ALL SELECT 6 UNION ALL SELECT 7 UNION ALL SELECT 8 UNION ALL SELECT 9) tens
) seq
ON DUPLICATE KEY UPDATE
DescripcionCargo = VALUES(DescripcionCargo),
CodigoDepartamento = VALUES(CodigoDepartamento),
Preestablecido = 0;

UPDATE empleado SET CodigoDepartamento = 'D00', CodigoCargo = 'C00' WHERE CodigoEmpleado = 'E01';

UPDATE empleado e
JOIN (
    SELECT 'E02' CodigoEmpleado, 'D01' CodigoDepartamento, 'A00' CodigoCargo UNION ALL
    SELECT 'E03', 'D02', 'A10' UNION ALL
    SELECT 'E04', 'D03', 'A20' UNION ALL
    SELECT 'E05', 'D04', 'A30' UNION ALL
    SELECT 'E06', 'D05', 'A40' UNION ALL
    SELECT 'E07', 'D06', 'A50' UNION ALL
    SELECT 'E08', 'D07', 'A60' UNION ALL
    SELECT 'E09', 'D08', 'A70' UNION ALL
    SELECT 'E10', 'D09', 'A80' UNION ALL
    SELECT 'E11', 'D10', 'A90' UNION ALL
    SELECT 'E12', 'D01', 'A01' UNION ALL
    SELECT 'E13', 'D02', 'A11' UNION ALL
    SELECT 'E14', 'D03', 'A21' UNION ALL
    SELECT 'E15', 'D04', 'A31' UNION ALL
    SELECT 'E16', 'D05', 'A41' UNION ALL
    SELECT 'E17', 'D06', 'A51' UNION ALL
    SELECT 'E18', 'D07', 'A61' UNION ALL
    SELECT 'E19', 'D08', 'A71' UNION ALL
    SELECT 'E20', 'D09', 'A81' UNION ALL
    SELECT 'E21', 'D10', 'A91'
) asignacion ON asignacion.CodigoEmpleado = e.CodigoEmpleado
SET e.CodigoDepartamento = asignacion.CodigoDepartamento,
    e.CodigoCargo = asignacion.CodigoCargo;

INSERT INTO familiar
(CodigoFamiliar, Nombres, Apellidos, FechaNacimiento, Edad, CodigoGenero, CodigoParentesco, CodigoEmpleado)
VALUES
('F01','Mateo','Gomez','2015-03-08',11,'G01','P03','E01'),
('F02','Lucia','Gomez','2018-09-14',7,'G02','P04','E01'),
('F03','Emilia','Flores','2016-01-19',10,'G02','P04','E12'),
('F04','Tomas','Mendoza','2013-05-25',13,'G01','P03','E13'),
('F05','Isabel','Ortega','1968-11-02',57,'G02','P02','E14'),
('F06','Martin','Arias','2019-02-17',7,'G01','P03','E15'),
('F07','Valeria','Navarro','2020-07-09',5,'G02','P04','E16'),
('F08','Gabriel','Ibarra','1965-04-13',61,'G01','P01','E17'),
('F09','Renata','Reyes','2014-12-01',11,'G02','P04','E18'),
('F10','Samuel','Vargas','2017-06-30',8,'G01','P03','E19'),
('F11','Elena','Santos','1970-08-18',55,'G02','P02','E20'),
('F12','Camilo','Herrera','2012-10-22',13,'G01','P03','E21')
ON DUPLICATE KEY UPDATE
Nombres = VALUES(Nombres),
Apellidos = VALUES(Apellidos),
Edad = VALUES(Edad),
CodigoEmpleado = VALUES(CodigoEmpleado);
