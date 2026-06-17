using PRY_MONSTER_DOTNET_GR02.Models;

namespace PRY_MONSTER_DOTNET_GR02.Services
{
    public class LoginResultado
    {
        public bool AccesoPermitido { get; set; }
        public string Mensaje { get; set; }
        public Usuario Usuario { get; set; }
    }
}
