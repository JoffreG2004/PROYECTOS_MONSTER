using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using PRY_MONSTER_DOTNET_GR02.Data;
using PRY_MONSTER_DOTNET_GR02.Models;

namespace PRY_MONSTER_DOTNET_GR02.Repositories
{
    public class UsuarioRepository
    {
        private readonly MonsterContext context;

        public UsuarioRepository(MonsterContext context)
        {
            this.context = context;
        }

        public List<Usuario> Listar()
        {
            var usuarios = new List<Usuario>();
            const string sql = @"
                SELECT u.*, e.*, es.DescripcionEstado
                FROM usuario u
                LEFT JOIN empleado e ON e.CodigoEmpleado = u.CodigoEmpleado
                LEFT JOIN estado es ON es.CodigoEstado = u.CodigoEstado
                ORDER BY u.CodigoUsuario";

            using (var command = new SqlCommand(sql, context.Connection))
            using (var reader = command.ExecuteReader())
            {
                while (reader.Read())
                {
                    usuarios.Add(MapearUsuario(reader));
                }
            }

            foreach (var usuario in usuarios)
            {
                usuario.UsuPers = ListarPerfiles(usuario.CodigoUsuario);
            }

            return usuarios;
        }

        public Usuario BuscarPorCodigo(string codigoUsuario)
        {
            const string sql = @"
                SELECT u.*, e.*, es.DescripcionEstado
                FROM usuario u
                LEFT JOIN empleado e ON e.CodigoEmpleado = u.CodigoEmpleado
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

                    var usuario = MapearUsuario(reader);
                    usuario.UsuPers = ListarPerfiles(usuario.CodigoUsuario);
                    return usuario;
                }
            }
        }

        public Usuario BuscarPorCodigoYPassword(string codigoUsuario, string password)
        {
            var usuario = BuscarPorCodigo(codigoUsuario);
            return usuario != null && usuario.Password == password ? usuario : null;
        }

        private ICollection<UsuPer> ListarPerfiles(string codigoUsuario)
        {
            var perfiles = new List<UsuPer>();
            const string sql = @"
                SELECT up.CodigoUsuario, up.CodigoPerfil, up.FechaAsignacion, up.FechaRetiro,
                       p.DescripcionPerfil, p.Observaciones
                FROM usuper up
                INNER JOIN perfil p ON p.CodigoPerfil = up.CodigoPerfil
                WHERE up.CodigoUsuario = @codigoUsuario";

            using (var command = new SqlCommand(sql, context.Connection))
            {
                command.Parameters.AddWithValue("@codigoUsuario", codigoUsuario);
                using (var reader = command.ExecuteReader())
                {
                    while (reader.Read())
                    {
                        perfiles.Add(new UsuPer
                        {
                            CodigoUsuario = GetString(reader, "CodigoUsuario"),
                            CodigoPerfil = GetString(reader, "CodigoPerfil"),
                            FechaAsignacion = GetDate(reader, "FechaAsignacion"),
                            FechaRetiro = GetDate(reader, "FechaRetiro"),
                            Perfil = new Perfil
                            {
                                CodigoPerfil = GetString(reader, "CodigoPerfil"),
                                DescripcionPerfil = GetString(reader, "DescripcionPerfil"),
                                Observaciones = GetString(reader, "Observaciones")
                            }
                        });
                    }
                }
            }

            return perfiles;
        }

        private static Usuario MapearUsuario(SqlDataReader reader)
        {
            return new Usuario
            {
                CodigoUsuario = GetString(reader, "CodigoUsuario"),
                Password = GetString(reader, "Password"),
                FechaCreacion = GetDate(reader, "FechaCreacion"),
                FechaModificacion = GetDate(reader, "FechaModificacion"),
                PieFirma = GetString(reader, "PieFirma"),
                CodigoEmpleado = GetString(reader, "CodigoEmpleado"),
                CodigoEstado = GetString(reader, "CodigoEstado"),
                Empleado = new Empleado
                {
                    CodigoEmpleado = GetString(reader, "CodigoEmpleado"),
                    Apellidos = GetString(reader, "Apellidos"),
                    PrimerNombre = GetString(reader, "PrimerNombre", "Nombres", "Nombre"),
                    SegundoNombre = GetString(reader, "SegundoNombre"),
                    FechaNacimiento = GetDate(reader, "FechaNacimiento"),
                    Direccion = GetString(reader, "Direccion"),
                    Telefono = GetString(reader, "Telefono"),
                    Email = GetString(reader, "Email"),
                    CedulaEmpleado = GetString(reader, "CedulaEmpleado"),
                    Foto = GetString(reader, "Foto")
                },
                Estado = new Estado
                {
                    CodigoEstado = GetString(reader, "CodigoEstado"),
                    DescripcionEstado = GetString(reader, "DescripcionEstado")
                }
            };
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

        private static DateTime? GetDate(SqlDataReader reader, string column)
        {
            try
            {
                int index = reader.GetOrdinal(column);
                return reader.IsDBNull(index) ? (DateTime?)null : reader.GetDateTime(index);
            }
            catch (IndexOutOfRangeException)
            {
                return null;
            }
        }
    }
}


