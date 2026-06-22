using System;
using System.Configuration;
using MongoDB.Driver;

namespace PRY_MONSTER_DOTNET_GR02.Data
{
    /// <summary>
    /// Contexto de acceso a MongoDB. Reemplaza a MonsterContext (SQL Server).
    /// La cadena de conexión y el nombre de la base se leen de Web.config (appSettings).
    /// El cliente de Mongo se crea una sola vez (es thread-safe y maneja su propio pool).
    /// </summary>
    public class MongoDbContext
    {
        private static readonly Lazy<IMongoClient> ClienteCompartido =
            new Lazy<IMongoClient>(CrearCliente);

        public IMongoDatabase Database { get; }

        public MongoDbContext()
        {
            Database = ClienteCompartido.Value.GetDatabase(NombreBaseDatos());
        }

        public IMongoCollection<T> Coleccion<T>(string nombre)
        {
            return Database.GetCollection<T>(nombre);
        }

        private static IMongoClient CrearCliente()
        {
            var cadena = ConfigurationManager.AppSettings["MongoConnectionString"];
            if (string.IsNullOrWhiteSpace(cadena))
            {
                cadena = "mongodb://localhost:27017";
            }
            return new MongoClient(cadena);
        }

        private static string NombreBaseDatos()
        {
            var db = ConfigurationManager.AppSettings["MongoDatabase"];
            return string.IsNullOrWhiteSpace(db) ? "bd_monster_gr02" : db;
        }
    }
}
