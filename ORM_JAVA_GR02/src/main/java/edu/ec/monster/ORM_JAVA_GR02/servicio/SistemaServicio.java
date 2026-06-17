package edu.ec.monster.ORM_JAVA_GR02.servicio;

import edu.ec.monster.ORM_JAVA_GR02.modelo.Sistema;
import edu.ec.monster.ORM_JAVA_GR02.repository.SistemaRepository;
import java.util.List;
import java.util.Optional;
import org.springframework.stereotype.Service;

@Service
public class SistemaServicio {

    private final SistemaRepository sistemaRepository;

    public SistemaServicio(SistemaRepository sistemaRepository) {
        this.sistemaRepository = sistemaRepository;
    }

    public List<Sistema> listar() {
        return sistemaRepository.findAll();
    }

    public Optional<Sistema> buscarPorCodigo(String codigoSistema) {
        return sistemaRepository.findById(codigoSistema);
    }

    public Sistema guardar(Sistema sistema) {
        return sistemaRepository.save(sistema);
    }

    public void eliminar(String codigoSistema) {
        sistemaRepository.deleteById(codigoSistema);
    }
}
