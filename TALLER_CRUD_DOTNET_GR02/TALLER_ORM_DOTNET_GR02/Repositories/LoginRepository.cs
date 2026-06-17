using System;
using System.Data.SqlClient;
using PRY_MONSTER_DOTNET_GR02.Data;
using PRY_MONSTER_DOTNET_GR02.Models;
using PRY_MONSTER_DOTNET_GR02.Utils;

namespace PRY_MONSTER_DOTNET_GR02.Repositories
{
    public class LoginRepository
    {
        private readonly MonsterContext context;

        public LoginRepository(MonsterContext context)
        {
            this.context = context;
        }

        public Usuario BuscarPorCodigo(string codigoUsuario)
        {
            const string sql = @"
                SELECT u.CodigoUsuario, u.Password, u.CodigoEmpleado, u.CodigoEstado,
                       es.DescripcionEstado
                FROM usuario u
                LEFT JOIN estado es ON es.CodigoEstado = u.CodigoEstado
                WHERE u.CodigoUsuario = @codigoUsuario";
            using (var command = new SqlCommand(sql, context.Connection))
            {
                command.Parameters.AddWithValue("@codigoUsuario", codigoUsuario);
                using (var reader = command.ExecuteReader())
                {
                    if (!reader.Read())
                    {
                        return null;
                    }

                    return new Usuario
                    {
                        CodigoUsuario = GetString(reader, "CodigoUsuario"),
                        Password = GetString(reader, "Password"),
                        CodigoEmpleado = GetString(reader, "CodigoEmpleado"),
                        CodigoEstado = GetString(reader, "CodigoEstado"),
                        Estado = new Estado
                        {
                            CodigoEstado = GetString(reader, "CodigoEstado"),
                            DescripcionEstado = GetString(reader, "DescripcionEstado")
                        }
                    };
                }
            }
        }

        public bool PuedeGestionarDepartamentos(string codigoUsuario)
        {
            const string sql = @"
                SELECT COUNT(*)
                FROM usuario u
                INNER JOIN usuper up ON up.CodigoUsuario = u.CodigoUsuario
                INNER JOIN perfil p ON p.CodigoPerfil = up.CodigoPerfil
                WHERE u.CodigoUsuario = @codigoUsuario
                  AND u.CodigoEstado = 'A'
                  AND up.FechaRetiro IS NULL
                  AND (UPPER(p.CodigoPerfil) = 'P_RRHH' OR UPPER(p.DescripcionPerfil) LIKE '%RRHH%')";
            using (var command = new SqlCommand(sql, context.Connection))
            {
                command.Parameters.AddWithValue("@codigoUsuario", codigoUsuario);
                return Convert.ToInt32(command.ExecuteScalar()) > 0;
            }
        }

        public void ActualizarPassword(string codigoUsuario, string passwordSha256)
        {
            const string sql = "UPDATE usuario SET Password = @password, FechaModificacion = @fecha WHERE CodigoUsuario = @codigoUsuario";
            using (var command = new SqlCommand(sql, context.Connection))
            {
                command.Parameters.AddWithValue("@codigoUsuario", codigoUsuario);
                command.Parameters.AddWithValue("@password", passwordSha256);
                command.Parameters.AddWithValue("@fecha", DateTime.Today);
                command.ExecuteNonQuery();
            }
        }

        public bool Autenticar(string codigoUsuario, string password, out Usuario usuario)
        {
            usuario = BuscarPorCodigo((codigoUsuario ?? string.Empty).Trim());
            if (usuario == null || usuario.Estado == null || !"A".Equals(usuario.Estado.CodigoEstado, StringComparison.OrdinalIgnoreCase))
            {
                return false;
            }

            var passwordSha = SeguridadUtil.Sha256(password ?? string.Empty);
            if (string.Equals(usuario.Password, passwordSha, StringComparison.OrdinalIgnoreCase))
            {
                return true;
            }

            if (string.Equals(usuario.Password, password, StringComparison.Ordinal))
            {
                ActualizarPassword(usuario.CodigoUsuario, passwordSha);
                return true;
            }

            return false;
        }

        private static string GetString(SqlDataReader reader, string column)
        {
            try
            {
                int index = reader.GetOrdinal(column);
                return reader.IsDBNull(index) ? null : reader.GetString(index);
            }
            catch (IndexOutOfRangeException)
            {
                return null;
            }
        }
    }
}


