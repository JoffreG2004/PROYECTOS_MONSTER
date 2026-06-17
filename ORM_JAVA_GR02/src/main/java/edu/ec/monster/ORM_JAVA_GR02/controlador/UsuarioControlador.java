package edu.ec.monster.ORM_JAVA_GR02.controlador;

import edu.ec.monster.ORM_JAVA_GR02.modelo.Usuario;
import edu.ec.monster.ORM_JAVA_GR02.servicio.UsuarioServicio;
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
@RequestMapping("/api/usuarios")
public class UsuarioControlador {

    private final UsuarioServicio usuarioServicio;

    public UsuarioControlador(UsuarioServicio usuarioServicio) {
        this.usuarioServicio = usuarioServicio;
    }

    @GetMapping
    public List<Usuario> listar() {
        return usuarioServicio.listar();
    }

    @GetMapping("/{codigo}")
    public ResponseEntity<Usuario> buscar(@PathVariable String codigo) {
        return usuarioServicio.buscarPorCodigo(codigo)
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }

    @PostMapping
    public Usuario guardar(@RequestBody Usuario usuario) {
        return usuarioServicio.guardar(usuario);
    }

    @DeleteMapping("/{codigo}")
    public ResponseEntity<Void> eliminar(@PathVariable String codigo) {
        usuarioServicio.eliminar(codigo);
        return ResponseEntity.noContent().build();
    }
}
