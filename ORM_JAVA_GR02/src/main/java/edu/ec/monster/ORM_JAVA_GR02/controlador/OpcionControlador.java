package edu.ec.monster.ORM_JAVA_GR02.controlador;

import edu.ec.monster.ORM_JAVA_GR02.modelo.Opcion;
import edu.ec.monster.ORM_JAVA_GR02.servicio.OpcionServicio;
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
@RequestMapping("/api/opciones")
public class OpcionControlador {

    private final OpcionServicio opcionServicio;

    public OpcionControlador(OpcionServicio opcionServicio) {
        this.opcionServicio = opcionServicio;
    }

    @GetMapping
    public List<Opcion> listar() {
        return opcionServicio.listar();
    }

    @GetMapping("/{codigo}")
    public ResponseEntity<Opcion> buscar(@PathVariable String codigo) {
        return opcionServicio.buscarPorCodigo(codigo)
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }

    @PostMapping
    public Opcion guardar(@RequestBody Opcion opcion) {
        return opcionServicio.guardar(opcion);
    }

    @DeleteMapping("/{codigo}")
    public ResponseEntity<Void> eliminar(@PathVariable String codigo) {
        opcionServicio.eliminar(codigo);
        return ResponseEntity.noContent().build();
    }
}
