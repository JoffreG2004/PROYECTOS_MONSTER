using System.Collections.Generic;
using System.Data.SqlClient;
using PRY_MONSTER_DOTNET_GR02.Data;
using PRY_MONSTER_DOTNET_GR02.Models;

namespace PRY_MONSTER_DOTNET_GR02.Repositories
{
    public class PerfilRepository
    {
        private readonly MonsterContext context;

        public PerfilRepository(MonsterContext context)
        {
            this.context = context;
        }

        public List<Perfil> Listar()
        {
            var perfiles = new List<Perfil>();
            const string sql = "SELECT CodigoPerfil, DescripcionPerfil, Observaciones FROM perfil ORDER BY CodigoPerfil";

            using (var command = new SqlCommand(sql, context.Connection))
            using (var reader = command.ExecuteReader())
            {
                while (reader.Read())
                {
                    perfiles.Add(MapearPerfil(reader));
                }
            }

            return perfiles;
        }

        public Perfil BuscarPorCodigo(string codigoPerfil)
        {
            const string sql = "SELECT CodigoPerfil, DescripcionPerfil, Observaciones FROM perfil WHERE CodigoPerfil = @codigoPerfil";

            using (var command = new SqlCommand(sql, context.Connection))
            {
                command.Parameters.AddWithValue("@codigoPerfil", codigoPerfil);
                using (var reader = command.ExecuteReader())
                {
                    return reader.Read() ? MapearPerfil(reader) : null;
                }
            }
        }

        public void Guardar(Perfil perfil)
        {
            const string sql = @"
                INSERT INTO perfil (CodigoPerfil, DescripcionPerfil, Observaciones)
                VALUES (@codigoPerfil, @descripcionPerfil, @observaciones)";

            Ejecutar(sql, perfil);
        }

        public void Actualizar(Perfil perfil)
        {
            const string sql = @"
                UPDATE perfil
                SET DescripcionPerfil = @descripcionPerfil,
                    Observaciones = @observaciones
                WHERE CodigoPerfil = @codigoPerfil";

            Ejecutar(sql, perfil);
        }

        public void Eliminar(Perfil perfil)
        {
            const string sql = "DELETE FROM perfil WHERE CodigoPerfil = @codigoPerfil";

            using (var command = new SqlCommand(sql, context.Connection))
            {
                command.Parameters.AddWithValue("@codigoPerfil", perfil.CodigoPerfil);
                command.ExecuteNonQuery();
            }
        }

        private void Ejecutar(string sql, Perfil perfil)
        {
            using (var command = new SqlCommand(sql, context.Connection))
            {
                command.Parameters.AddWithValue("@codigoPerfil", perfil.CodigoPerfil);
                command.Parameters.AddWithValue("@descripcionPerfil", perfil.DescripcionPerfil);
                command.Parameters.AddWithValue("@observaciones", perfil.Observaciones);
                command.ExecuteNonQuery();
            }
        }

        private static Perfil MapearPerfil(SqlDataReader reader)
        {
            return new Perfil
            {
                CodigoPerfil = GetString(reader, "CodigoPerfil"),
                DescripcionPerfil = GetString(reader, "DescripcionPerfil"),
                Observaciones = GetString(reader, "Observaciones")
            };
        }

        private static string GetString(SqlDataReader reader, string column)
        {
            int index = reader.GetOrdinal(column);
            return reader.IsDBNull(index) ? null : reader.GetString(index);
        }
    }
}


