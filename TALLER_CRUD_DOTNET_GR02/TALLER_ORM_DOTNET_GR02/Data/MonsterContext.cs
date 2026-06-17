using System;
using System.Data.SqlClient;

namespace PRY_MONSTER_DOTNET_GR02.Data
{
    public class MonsterContext : IDisposable
    {
        private readonly SqlConnection connection;

        public MonsterContext()
        {
            try
            {
                connection = SqlServerConnectionFactory.Create();
                if (connection.State == System.Data.ConnectionState.Closed)
                {
                    connection.Open();
                }
            }
            catch (Exception ex)
            {
                throw new InvalidOperationException("Error al conectar a la base de datos: " + ex.Message, ex);
            }
        }

        public SqlConnection Connection
        {
            get 
            { 
                if (connection == null)
                {
                    throw new InvalidOperationException("La conexión no está inicializada");
                }
                if (connection.State == System.Data.ConnectionState.Closed)
                {
                    connection.Open();
                }
                return connection;
            }
        }

        public void Dispose()
        {
            if (connection != null)
            {
                try
                {
                    if (connection.State != System.Data.ConnectionState.Closed)
                    {
                        connection.Close();
                    }
                    connection.Dispose();
                }
                catch { }
            }
        }
    }
}
