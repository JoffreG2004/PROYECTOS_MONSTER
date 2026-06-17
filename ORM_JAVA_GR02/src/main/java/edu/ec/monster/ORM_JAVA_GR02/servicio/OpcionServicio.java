package edu.ec.monster.ORM_JAVA_GR02.servicio;

import edu.ec.monster.ORM_JAVA_GR02.modelo.Opcion;
import edu.ec.monster.ORM_JAVA_GR02.repository.OpcionRepository;
import java.util.List;
import java.util.Optional;
import org.springframework.stereotype.Service;

@Service
public class OpcionServicio {

    private final OpcionRepository opcionRepository;

    public OpcionServicio(OpcionRepository opcionRepository) {
        this.opcionRepository = opcionRepository;
    }

    public List<Opcion> listar() {
        return opcionRepository.findAll();
    }

    public Optional<Opcion> buscarPorCodigo(String codigoOpcion) {
        return opcionRepository.findById(codigoOpcion);
    }

    public Opcion guardar(Opcion opcion) {
        return opcionRepository.save(opcion);
    }

    public void eliminar(String codigoOpcion) {
        opcionRepository.deleteById(codigoOpcion);
    }
}
