using System;
using MongoDB.Driver;
using PRY_MONSTER_DOTNET_GR02.Data;
using PRY_MONSTER_DOTNET_GR02.Models;
using PRY_MONSTER_DOTNET_GR02.Utils;

namespace PRY_MONSTER_DOTNET_GR02.Repositories
{
    /// <summary>
    /// Versión MongoDB del repositorio de login. Equivale al LoginRepository de SQL Server,
    /// pero usando consultas de documentos (sin SQL ni JOINs).
    /// </summary>
    public class LoginRepository
    {
        public const string NombreColeccion = "usuario";

        private readonly IMongoCollection<Usuario> usuarios;

        public LoginRepository(MongoDbContext context)
        {
            usuarios = context.Coleccion<Usuario>(NombreColeccion);
        }

        public Usuario BuscarPorCodigo(string codigoUsuario)
        {
            codigoUsuario = (codigoUsuario ?? string.Empty).Trim();
            return usuarios.Find(u => u.CodigoUsuario == codigoUsuario).FirstOrDefault();
        }

        public bool Autenticar(string codigoUsuario, string password, out Usuario usuario)
        {
            usuario = BuscarPorCodigo(codigoUsuario);

            // El usuario debe existir y estar en estado Activo ('A').
            if (usuario == null || !"A".Equals(usuario.CodigoEstado, StringComparison.OrdinalIgnoreCase))
            {
                return false;
            }

            var passwordSha = SeguridadUtil.Sha256(password ?? string.Empty);
            if (string.Equals(usuario.Password, passwordSha, StringComparison.OrdinalIgnoreCase))
            {
                return true;
            }

            // Compatibilidad: si la clave estaba guardada en texto plano, se migra a SHA-256.
            if (string.Equals(usuario.Password, password, StringComparison.Ordinal))
            {
                ActualizarPassword(usuario.CodigoUsuario, passwordSha);
                usuario.Password = passwordSha;
                return true;
            }

            return false;
        }

        public void ActualizarPassword(string codigoUsuario, string passwordSha256)
        {
            var update = Builders<Usuario>.Update
                .Set(u => u.Password, passwordSha256)
                .Set(u => u.FechaModificacion, DateTime.Now);

            usuarios.UpdateOne(u => u.CodigoUsuario == codigoUsuario, update);
        }

        /// <summary>
        /// Inserta un usuario de demostración solo si la colección está vacía,
        /// para poder probar el login apenas se conecte la base de datos.
        /// Usuario: ADMIN  /  Contraseña: Admin123*
        /// </summary>
        public void SembrarUsuarioDemo()
        {
            if (usuarios.EstimatedDocumentCount() > 0)
            {
                return;
            }

            var demo = new Usuario
            {
                CodigoUsuario = "ADMIN",
                Password = SeguridadUtil.Sha256("Admin123*"),
                CodigoEmpleado = "E01",
                CodigoEstado = "A",
                DescripcionEstado = "Activo",
                NombreEmpleado = "Administrador Mongo",
                Foto = null,
                FechaCreacion = DateTime.Now
            };

            usuarios.InsertOne(demo);
        }
    }
}
