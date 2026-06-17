package edu.ec.monster.ORM_JAVA_GR02.controlador;

import edu.ec.monster.ORM_JAVA_GR02.modelo.Sistema;
import edu.ec.monster.ORM_JAVA_GR02.servicio.SistemaServicio;
import java.util.List;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/sistemas")
public class SistemaControlador {

    private final SistemaServicio sistemaServicio;

    public SistemaControlador(SistemaServicio sistemaServicio) {
        this.sistemaServicio = sistemaServicio;
    }

    @GetMapping
    public List<Sistema> listar() {
        return sistemaServicio.listar();
    }

    @GetMapping("/{codigo}")
    public ResponseEntity<Sistema> buscar(@PathVariable String codigo) {
        return sistemaServicio.buscarPorCodigo(codigo)
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }

    @PostMapping
    public Sistema guardar(@RequestBody Sistema sistema) {
        return sistemaServicio.guardar(sistema);
    }

    @DeleteMapping("/{codigo}")
    public ResponseEntity<Void> eliminar(@PathVariable String codigo) {
        sistemaServicio.eliminar(codigo);
        return ResponseEntity.noContent().build();
    }
}
