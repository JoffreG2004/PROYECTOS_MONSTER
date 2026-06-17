using System.Collections.Generic;
using System.Data.SqlClient;
using PRY_MONSTER_DOTNET_GR02.Data;
using PRY_MONSTER_DOTNET_GR02.Models;

namespace PRY_MONSTER_DOTNET_GR02.Repositories
{
    public class OpcionRepository
    {
        private readonly MonsterContext context;

        public OpcionRepository(MonsterContext context)
        {
            this.context = context;
        }

        public List<Opcion> Listar()
        {
            var opciones = new List<Opcion>();
            const string sql = "SELECT CodigoOpcion, DescripcionOpcion, CodigoSistema FROM opcion ORDER BY CodigoOpcion";

            using (var command = new SqlCommand(sql, context.Connection))
            using (var reader = command.ExecuteReader())
            {
                while (reader.Read())
                {
                    opciones.Add(new Opcion
                    {
                        CodigoOpcion = reader.GetString(reader.GetOrdinal("CodigoOpcion")),
                        DescripcionOpcion = reader.GetString(reader.GetOrdinal("DescripcionOpcion")),
                        CodigoSistema = reader.GetString(reader.GetOrdinal("CodigoSistema"))
                    });
                }
            }

            return opciones;
        }
    }
}


