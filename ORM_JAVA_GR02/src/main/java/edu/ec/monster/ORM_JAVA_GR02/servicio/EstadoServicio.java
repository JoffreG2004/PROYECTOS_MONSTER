package edu.ec.monster.ORM_JAVA_GR02.servicio;

import edu.ec.monster.ORM_JAVA_GR02.modelo.Estado;
import edu.ec.monster.ORM_JAVA_GR02.repository.EstadoRepository;
import java.util.List;
import java.util.Optional;
import org.springframework.stereotype.Service;

@Service
public class EstadoServicio {

    private final EstadoRepository estadoRepository;

    public EstadoServicio(EstadoRepository estadoRepository) {
        this.estadoRepository = estadoRepository;
    }

    public List<Estado> listar() {
        return estadoRepository.findAll();
    }

    public Optional<Estado> buscarPorCodigo(String codigoEstado) {
        return estadoRepository.findById(codigoEstado);
    }

    public Estado guardar(Estado estado) {
        return estadoRepository.save(estado);
    }

    public void eliminar(String codigoEstado) {
        estadoRepository.deleteById(codigoEstado);
    }
}
