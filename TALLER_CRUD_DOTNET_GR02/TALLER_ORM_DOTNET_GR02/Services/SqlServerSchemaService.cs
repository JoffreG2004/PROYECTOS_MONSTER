using System;
using System.Data.SqlClient;
using PRY_MONSTER_DOTNET_GR02.Data;

namespace PRY_MONSTER_DOTNET_GR02.Services
{
    public class SqlServerSchemaService
    {
        public void PrepararRecuperacion()
        {
            using (var connection = SqlServerConnectionFactory.Create())
            {
                connection.Open();
                Execute(connection, @"
IF COL_LENGTH('usuario', 'CorreoRecuperacion') IS NULL
BEGIN
    ALTER TABLE usuario ADD CorreoRecuperacion NVARCHAR(100) NULL;
END");
                Execute(connection, @"
IF OBJECT_ID('token_recuperacion_password', 'U') IS NULL
BEGIN
    CREATE TABLE token_recuperacion_password (
        Id BIGINT IDENTITY(1,1) PRIMARY KEY,
        CodigoUsuario NVARCHAR(20) NOT NULL,
        Token NVARCHAR(120) NOT NULL UNIQUE,
        FechaExpiracion DATETIME2 NOT NULL,
        Usado BIT NOT NULL DEFAULT 0,
        FechaCreacion DATETIME2 NOT NULL,
        CONSTRAINT fk_token_recuperacion_usuario FOREIGN KEY (CodigoUsuario) REFERENCES usuario(CodigoUsuario)
    );
END");
                Execute(connection, @"
IF COL_LENGTH('empleado', 'PrimerNombre') IS NOT NULL
BEGIN
    EXEC(N'UPDATE u
    SET CorreoRecuperacion = ''joffregq2004@gmail.com''
    FROM usuario u
    INNER JOIN empleado e ON e.CodigoEmpleado = u.CodigoEmpleado
    WHERE LOWER(CONCAT(ISNULL(e.PrimerNombre, ''''), '' '', ISNULL(e.SegundoNombre, ''''), '' '', ISNULL(e.Apellidos, ''''))) LIKE ''%joffre%''
      AND LOWER(CONCAT(ISNULL(e.PrimerNombre, ''''), '' '', ISNULL(e.SegundoNombre, ''''), '' '', ISNULL(e.Apellidos, ''''))) LIKE ''%gomez%'';');
END");
            }
        }

        private static void Execute(SqlConnection connection, string sql)
        {
            using (var command = new SqlCommand(sql, connection))
            {
                command.ExecuteNonQuery();
            }
        }
    }
}
