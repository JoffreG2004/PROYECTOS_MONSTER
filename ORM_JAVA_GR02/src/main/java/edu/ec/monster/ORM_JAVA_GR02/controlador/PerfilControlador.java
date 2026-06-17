package edu.ec.monster.ORM_JAVA_GR02.controlador;

import edu.ec.monster.ORM_JAVA_GR02.modelo.Perfil;
import edu.ec.monster.ORM_JAVA_GR02.servicio.PerfilServicio;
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
@RequestMapping("/api/perfiles")
public class PerfilControlador {

    private final PerfilServicio perfilServicio;

    public PerfilControlador(PerfilServicio perfilServicio) {
        this.perfilServicio = perfilServicio;
    }

    @GetMapping
    public List<Perfil> listar() {
        return perfilServicio.listar();
    }

    @GetMapping("/{codigo}")
    public ResponseEntity<Perfil> buscar(@PathVariable String codigo) {
        return perfilServicio.buscarPorCodigo(codigo)
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }

    @PostMapping
    public Perfil guardar(@RequestBody Perfil perfil) {
        return perfilServicio.guardar(perfil);
    }

    @DeleteMapping("/{codigo}")
    public ResponseEntity<Void> eliminar(@PathVariable String codigo) {
        perfilServicio.eliminar(codigo);
        return ResponseEntity.noContent().build();
    }
}
