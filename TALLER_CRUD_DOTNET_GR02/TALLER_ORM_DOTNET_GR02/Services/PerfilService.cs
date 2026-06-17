using System.Collections.Generic;
using PRY_MONSTER_DOTNET_GR02.Models;
using PRY_MONSTER_DOTNET_GR02.Repositories;

namespace PRY_MONSTER_DOTNET_GR02.Services
{
    public class PerfilService
    {
        private readonly PerfilRepository perfilRepository;

        public PerfilService(PerfilRepository perfilRepository)
        {
            this.perfilRepository = perfilRepository;
        }

        public List<Perfil> Listar()
        {
            return perfilRepository.Listar();
        }

        public Perfil BuscarPorCodigo(string codigoPerfil)
        {
            return perfilRepository.BuscarPorCodigo(codigoPerfil);
        }

        public void Guardar(Perfil perfil)
        {
            perfilRepository.Guardar(perfil);
        }

        public void Actualizar(Perfil perfil)
        {
            perfilRepository.Actualizar(perfil);
        }

        public void Eliminar(Perfil perfil)
        {
            perfilRepository.Eliminar(perfil);
        }
    }
}
