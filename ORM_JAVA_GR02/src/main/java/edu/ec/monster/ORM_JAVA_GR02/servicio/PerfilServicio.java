package edu.ec.monster.ORM_JAVA_GR02.servicio;

import edu.ec.monster.ORM_JAVA_GR02.modelo.Perfil;
import edu.ec.monster.ORM_JAVA_GR02.repository.PerfilRepository;
import java.util.List;
import java.util.Optional;
import org.springframework.stereotype.Service;

@Service
public class PerfilServicio {

    private final PerfilRepository perfilRepository;

    public PerfilServicio(PerfilRepository perfilRepository) {
        this.perfilRepository = perfilRepository;
    }

    public List<Perfil> listar() {
        return perfilRepository.findAll();
    }

    public Optional<Perfil> buscarPorCodigo(String codigoPerfil) {
        return perfilRepository.findById(codigoPerfil);
    }

    public Perfil guardar(Perfil perfil) {
        return perfilRepository.save(perfil);
    }

    public void eliminar(String codigoPerfil) {
        perfilRepository.deleteById(codigoPerfil);
    }
}
