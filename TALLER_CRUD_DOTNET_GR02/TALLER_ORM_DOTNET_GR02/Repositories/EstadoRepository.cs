using System.Collections.Generic;
using System.Data.SqlClient;
using PRY_MONSTER_DOTNET_GR02.Data;
using PRY_MONSTER_DOTNET_GR02.Models;

namespace PRY_MONSTER_DOTNET_GR02.Repositories
{
    public class EstadoRepository
    {
        private readonly MonsterContext context;

        public EstadoRepository(MonsterContext context)
        {
            this.context = context;
        }

        public List<Estado> Listar()
        {
            var estados = new List<Estado>();
            const string sql = "SELECT CodigoEstado, DescripcionEstado FROM estado ORDER BY CodigoEstado";

            using (var command = new SqlCommand(sql, context.Connection))
            using (var reader = command.ExecuteReader())
            {
                while (reader.Read())
                {
                    estados.Add(new Estado
                    {
                        CodigoEstado = reader.GetString(reader.GetOrdinal("CodigoEstado")),
                        DescripcionEstado = reader.GetString(reader.GetOrdinal("DescripcionEstado"))
                    });
                }
            }

            return estados;
        }

        public Estado BuscarPorCodigo(string codigoEstado)
        {
            const string sql = "SELECT CodigoEstado, DescripcionEstado FROM estado WHERE CodigoEstado = @codigoEstado";

            using (var command = new SqlCommand(sql, context.Connection))
            {
                command.Parameters.AddWithValue("@codigoEstado", codigoEstado);
                using (var reader = command.ExecuteReader())
                {
                    if (!reader.Read())
                    {
                        return null;
                    }

                    return new Estado
                    {
                        CodigoEstado = reader.GetString(reader.GetOrdinal("CodigoEstado")),
                        DescripcionEstado = reader.GetString(reader.GetOrdinal("DescripcionEstado"))
                    };
                }
            }
        }
    }
}


