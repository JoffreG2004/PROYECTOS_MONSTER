using System.Configuration;
using System.Data.SqlClient;
using System.Text.RegularExpressions;
using System.Web;

namespace PRY_MONSTER_DOTNET_GR02.Data
{
    public static class SqlServerConnectionFactory
    {
        public static SqlConnection Create()
        {
            // Usar connection string SQL Server directo
            string connectionString = ConfigurationManager.ConnectionStrings["bd_monster_gr02Entities"].ConnectionString;
            connectionString = HttpUtility.HtmlDecode(connectionString);

            // Extraer el provider connection string del formato Entity Framework
            var match = Regex.Match(connectionString, @"provider\s+connection\s+string\s*=\s*""([^""]*)""", RegexOptions.IgnoreCase);
            
            if (!match.Success)
            {
                // Si no hay Entity Framework format, usar el string directamente
                return new SqlConnection(connectionString);
            }

            string providerConnection = match.Groups[1].Value;
            
            // Decodificar HTML entities (&quot; -> ")
            providerConnection = System.Net.WebUtility.HtmlDecode(providerConnection);
            
            var conn = new SqlConnection(providerConnection);
            return conn;
        }
    }
}
