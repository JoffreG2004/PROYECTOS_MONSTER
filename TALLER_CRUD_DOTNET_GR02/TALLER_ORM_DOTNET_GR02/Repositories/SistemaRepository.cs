using System.Collections.Generic;
using System.Data.SqlClient;
using PRY_MONSTER_DOTNET_GR02.Data;
using PRY_MONSTER_DOTNET_GR02.Models;

namespace PRY_MONSTER_DOTNET_GR02.Repositories
{
    public class SistemaRepository
    {
        private readonly MonsterContext context;

        public SistemaRepository(MonsterContext context)
        {
            this.context = context;
        }

        public List<Sistema> Listar()
        {
            var sistemas = new List<Sistema>();
            const string sql = "SELECT CodigoSistema, DescripcionSistema FROM sistema ORDER BY CodigoSistema";

            using (var command = new SqlCommand(sql, context.Connection))
            using (var reader = command.ExecuteReader())
            {
                while (reader.Read())
                {
                    sistemas.Add(new Sistema
                    {
                        CodigoSistema = reader.GetString(reader.GetOrdinal("CodigoSistema")),
                        DescripcionSistema = reader.GetString(reader.GetOrdinal("DescripcionSistema"))
                    });
                }
            }

            return sistemas;
        }
    }
}


