USE bd_monster_gr02;
GO

IF OBJECT_ID('dbo.cargo', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.cargo (
        CodigoCargo VARCHAR(3) NOT NULL,
        DescripcionCargo VARCHAR(100) NOT NULL,
        CodigoDepartamento VARCHAR(3) NOT NULL,
        Preestablecido BIT NOT NULL CONSTRAINT DF_cargo_Preestablecido DEFAULT (0),
        CONSTRAINT PK_cargo PRIMARY KEY (CodigoCargo)
    );
END;
GO

IF COL_LENGTH('dbo.empleado', 'CodigoDepartamento') IS NULL
BEGIN
    ALTER TABLE dbo.empleado
    ADD CodigoDepartamento VARCHAR(3) NULL;
END;
GO

IF COL_LENGTH('dbo.empleado', 'CodigoCargo') IS NULL
BEGIN
    ALTER TABLE dbo.empleado
    ADD CodigoCargo VARCHAR(3) NULL;
END;
GO

IF EXISTS (
    SELECT 1
    FROM sys.columns c
    INNER JOIN sys.types t ON t.user_type_id = c.user_type_id
    WHERE c.object_id = OBJECT_ID('dbo.cargo')
      AND c.name = 'CodigoDepartamento'
      AND (t.name <> 'varchar' OR c.max_length <> 3)
)
BEGIN
    ALTER TABLE dbo.cargo
    ALTER COLUMN CodigoDepartamento VARCHAR(3) NOT NULL;
END;
GO

IF EXISTS (
    SELECT 1
    FROM sys.columns c
    INNER JOIN sys.types t ON t.user_type_id = c.user_type_id
    WHERE c.object_id = OBJECT_ID('dbo.empleado')
      AND c.name = 'CodigoDepartamento'
      AND (t.name <> 'varchar' OR c.max_length <> 3)
)
BEGIN
    ALTER TABLE dbo.empleado
    ALTER COLUMN CodigoDepartamento VARCHAR(3) NULL;
END;
GO

IF EXISTS (
    SELECT 1
    FROM sys.columns c
    INNER JOIN sys.types t ON t.user_type_id = c.user_type_id
    WHERE c.object_id = OBJECT_ID('dbo.empleado')
      AND c.name = 'CodigoCargo'
      AND (t.name <> 'varchar' OR c.max_length <> 3)
)
BEGIN
    ALTER TABLE dbo.empleado
    ALTER COLUMN CodigoCargo VARCHAR(3) NULL;
END;
GO

IF NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys
    WHERE name = 'FK_cargo_departamento'
)
BEGIN
    ALTER TABLE dbo.cargo
    ADD CONSTRAINT FK_cargo_departamento
        FOREIGN KEY (CodigoDepartamento)
        REFERENCES dbo.departamento (CodigoDepartamento);
END;
GO

IF NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys
    WHERE name = 'FK_empleado_departamento_cargo'
)
BEGIN
    ALTER TABLE dbo.empleado
    ADD CONSTRAINT FK_empleado_departamento_cargo
        FOREIGN KEY (CodigoDepartamento)
        REFERENCES dbo.departamento (CodigoDepartamento);
END;
GO

IF NOT EXISTS (
    SELECT 1
    FROM sys.foreign_keys
    WHERE name = 'FK_empleado_cargo'
)
BEGIN
    ALTER TABLE dbo.empleado
    ADD CONSTRAINT FK_empleado_cargo
        FOREIGN KEY (CodigoCargo)
        REFERENCES dbo.cargo (CodigoCargo);
END;
GO

;WITH DepartamentosSinCargoBase AS (
    SELECT
        d.CodigoDepartamento,
        ROW_NUMBER() OVER (ORDER BY d.NumeroDepartamento, d.CodigoDepartamento) AS Fila
    FROM dbo.departamento d
    WHERE NOT EXISTS (
        SELECT 1
        FROM dbo.cargo c
        WHERE c.CodigoDepartamento = d.CodigoDepartamento
          AND UPPER(LTRIM(RTRIM(c.DescripcionCargo))) = 'JEFE DE DEPARTAMENTO'
    )
)
INSERT INTO dbo.cargo (CodigoCargo, DescripcionCargo, CodigoDepartamento, Preestablecido)
SELECT
    'B' + RIGHT('00' + CAST(Fila AS VARCHAR(2)), 2),
    'Jefe de Departamento',
    CodigoDepartamento,
    1
FROM DepartamentosSinCargoBase
WHERE NOT EXISTS (
    SELECT 1
    FROM dbo.cargo c
    WHERE c.CodigoCargo = 'B' + RIGHT('00' + CAST(Fila AS VARCHAR(2)), 2)
);
GO
