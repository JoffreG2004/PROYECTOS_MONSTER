using System;
using System.Collections.Generic;
using System.Linq;
using System.Data.SqlClient;
using PRY_MONSTER_DOTNET_GR02.Data;
using PRY_MONSTER_DOTNET_GR02.Models;
using PRY_MONSTER_DOTNET_GR02.Utils;

namespace PRY_MONSTER_DOTNET_GR02.Repositories
{
    public class UsuarioSeedRepository
    {
        private const string PasswordInicial = "1234";
        private readonly MonsterContext context;

        public UsuarioSeedRepository(MonsterContext context)
        {
            this.context = context;
        }

        public void CrearUsuariosPorEmpleado()
        {
            if (!ExisteEstadoActivo())
            {
                return;
            }

            var empleados = ListarEmpleados();
            var perfilRrhh = BuscarPerfilRrhh();
            var rrhhAsignado = ExisteUsuarioRrhh();

            foreach (var empleado in empleados)
            {
                if (string.IsNullOrWhiteSpace(empleado.CodigoEmpleado)
                    || ExisteUsuarioPorEmpleado(empleado.CodigoEmpleado)
                    || ExisteUsuario(empleado.CodigoEmpleado))
                {
                    continue;
                }

                CrearUsuario(empleado.CodigoEmpleado);

                if (!rrhhAsignado && !string.IsNullOrWhiteSpace(perfilRrhh))
                {
                    AsignarPerfil(empleado.CodigoEmpleado, perfilRrhh);
                    rrhhAsignado = true;
                }
            }
        }

        private List<Empleado> ListarEmpleados()
        {
            var empleados = new List<Empleado>();
            const string sql = "SELECT * FROM empleado ORDER BY CodigoEmpleado";
            using (var command = new SqlCommand(sql, context.Connection))
            using (var reader = command.ExecuteReader())
            {
                while (reader.Read())
                {
                    empleados.Add(new Empleado
                    {
                        CodigoEmpleado = reader.GetString(reader.GetOrdinal("CodigoEmpleado")),
                        Apellidos = GetString(reader, "Apellidos"),
                        PrimerNombre = GetString(reader, "PrimerNombre", "Nombres", "Nombre"),
                        SegundoNombre = GetString(reader, "SegundoNombre")
                    });
                }
            }
            return empleados;
        }

        private bool ExisteEstadoActivo()
        {
            const string sql = "SELECT COUNT(*) FROM estado WHERE CodigoEstado = 'A'";
            using (var command = new SqlCommand(sql, context.Connection))
            {
                return Convert.ToInt32(command.ExecuteScalar()) > 0;
            }
        }

        private string BuscarPerfilRrhh()
        {
            const string sql = @"
                SELECT TOP 1 CodigoPerfil FROM perfil
                WHERE UPPER(CodigoPerfil) = 'P_RRHH' OR UPPER(DescripcionPerfil) LIKE '%RRHH%'
                ORDER BY CodigoPerfil";
            using (var command = new SqlCommand(sql, context.Connection))
            {
                return command.ExecuteScalar() as string;
            }
        }

        private bool ExisteUsuarioRrhh()
        {
            const string sql = @"
                SELECT COUNT(*)
                FROM usuario u
                INNER JOIN usuper up ON up.CodigoUsuario = u.CodigoUsuario
                INNER JOIN perfil p ON p.CodigoPerfil = up.CodigoPerfil
                WHERE u.CodigoEstado = 'A'
                  AND up.FechaRetiro IS NULL
                  AND (UPPER(p.CodigoPerfil) = 'P_RRHH' OR UPPER(p.DescripcionPerfil) LIKE '%RRHH%')";
            using (var command = new SqlCommand(sql, context.Connection))
            {
                return Convert.ToInt32(command.ExecuteScalar()) > 0;
            }
        }

        private bool ExisteUsuario(string codigoUsuario)
        {
            const string sql = "SELECT COUNT(*) FROM usuario WHERE CodigoUsuario = @codigoUsuario";
            using (var command = new SqlCommand(sql, context.Connection))
            {
                command.Parameters.AddWithValue("@codigoUsuario", codigoUsuario);
                return Convert.ToInt32(command.ExecuteScalar()) > 0;
            }
        }

        private bool ExisteUsuarioPorEmpleado(string codigoEmpleado)
        {
            const string sql = "SELECT COUNT(*) FROM usuario WHERE CodigoEmpleado = @codigoEmpleado";
            using (var command = new SqlCommand(sql, context.Connection))
            {
                command.Parameters.AddWithValue("@codigoEmpleado", codigoEmpleado);
                return Convert.ToInt32(command.ExecuteScalar()) > 0;
            }
        }

        private void CrearUsuario(string codigoEmpleado)
        {
            const string sql = @"
                INSERT INTO usuario (CodigoUsuario, Password, FechaCreacion, FechaModificacion, PieFirma, CodigoEmpleado, CodigoEstado)
                VALUES (@codigoUsuario, @password, @fechaCreacion, @fechaModificacion, @pieFirma, @codigoEmpleado, 'A')";
            using (var command = new SqlCommand(sql, context.Connection))
            {
                command.Parameters.AddWithValue("@codigoUsuario", codigoEmpleado);
                command.Parameters.AddWithValue("@password", SeguridadUtil.Sha256(PasswordInicial));
                command.Parameters.AddWithValue("@fechaCreacion", DateTime.Today);
                command.Parameters.AddWithValue("@fechaModificacion", DateTime.Today);
                command.Parameters.AddWithValue("@pieFirma", "Usuario de " + codigoEmpleado);
                command.Parameters.AddWithValue("@codigoEmpleado", codigoEmpleado);
                command.ExecuteNonQuery();
            }
        }

        private void AsignarPerfil(string codigoUsuario, string codigoPerfil)
        {
            const string sql = @"
                INSERT INTO usuper (CodigoUsuario, CodigoPerfil, FechaAsignacion, FechaRetiro)
                SELECT @codigoUsuario, @codigoPerfil, @fechaAsignacion, NULL
                WHERE NOT EXISTS (
                    SELECT 1 FROM usuper WHERE CodigoUsuario = @codigoUsuario AND CodigoPerfil = @codigoPerfil
                )";
            using (var command = new SqlCommand(sql, context.Connection))
            {
                command.Parameters.AddWithValue("@codigoUsuario", codigoUsuario);
                command.Parameters.AddWithValue("@codigoPerfil", codigoPerfil);
                command.Parameters.AddWithValue("@fechaAsignacion", DateTime.Today);
                command.ExecuteNonQuery();
            }
        }

        private static string GetString(SqlDataReader reader, params string[] columns)
        {
            foreach (var column in columns)
            {
                int index;
                try
                {
                    index = reader.GetOrdinal(column);
                }
                catch (IndexOutOfRangeException)
                {
                    continue;
                }

                return reader.IsDBNull(index) ? null : reader.GetString(index);
            }

            return null;
        }
    }
}


