using PRY_MONSTER_DOTNET_GR02.Models;
using PRY_MONSTER_DOTNET_GR02.Repositories;

namespace PRY_MONSTER_DOTNET_GR02.Services
{
    public class LoginService
    {
        private readonly UsuarioRepository usuarioRepository;

        public LoginService(UsuarioRepository usuarioRepository)
        {
            this.usuarioRepository = usuarioRepository;
        }

        public LoginResultado ValidarLogin(string codigoUsuario, string password)
        {
            Usuario usuario = usuarioRepository.BuscarPorCodigo(codigoUsuario);

            if (usuario == null)
            {
                return new LoginResultado { AccesoPermitido = false, Mensaje = "Acceso denegado: usuario no existe." };
            }

            if (usuario.Password != password)
            {
                return new LoginResultado { AccesoPermitido = false, Mensaje = "Acceso denegado: password incorrecto.", Usuario = usuario };
            }

            if (!EstaActivo(usuario.Estado))
            {
                return new LoginResultado { AccesoPermitido = false, Mensaje = "Acceso denegado: usuario inactivo.", Usuario = usuario };
            }

            return new LoginResultado { AccesoPermitido = true, Mensaje = "Acceso permitido.", Usuario = usuario };
        }

        private bool EstaActivo(Estado estado)
        {
            if (estado == null)
            {
                return false;
            }

            return estado.CodigoEstado == "A" || estado.DescripcionEstado == "Activo";
        }
    }
}
