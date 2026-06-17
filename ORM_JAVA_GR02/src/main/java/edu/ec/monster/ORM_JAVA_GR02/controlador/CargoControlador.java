package edu.ec.monster.ORM_JAVA_GR02.controlador;

import edu.ec.monster.ORM_JAVA_GR02.modelo.Cargo;
import edu.ec.monster.ORM_JAVA_GR02.servicio.CargoServicio;
import edu.ec.monster.ORM_JAVA_GR02.servicio.UsuarioServicio;
import jakarta.servlet.http.HttpSession;
import java.util.Map;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/cargos")
public class CargoControlador {

    private final CargoServicio cargoServicio;
    private final UsuarioServicio usuarioServicio;

    public CargoControlador(CargoServicio cargoServicio, UsuarioServicio usuarioServicio) {
        this.cargoServicio = cargoServicio;
        this.usuarioServicio = usuarioServicio;
    }

    @GetMapping
    public ResponseEntity<?> listar(@RequestParam(required = false) String departamento, HttpSession session) {
        ResponseEntity<?> accesoDenegado = validarAccesoRrhh(session);
        if (accesoDenegado != null) {
            return accesoDenegado;
        }

        return ResponseEntity.ok(cargoServicio.listarPorDepartamento(departamento));
    }

    @GetMapping("/{codigo}")
    public ResponseEntity<?> buscar(@PathVariable String codigo, HttpSession session) {
        ResponseEntity<?> accesoDenegado = validarAccesoRrhh(session);
        if (accesoDenegado != null) {
            return accesoDenegado;
        }

        return cargoServicio.buscarPorCodigo(codigo)
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }

    @PostMapping
    public ResponseEntity<?> crear(@RequestBody Cargo cargo, HttpSession session) {
        ResponseEntity<?> accesoDenegado = validarAccesoRrhh(session);
        if (accesoDenegado != null) {
            return accesoDenegado;
        }

        try {
            return ResponseEntity.ok(cargoServicio.crear(cargo));
        } catch (IllegalArgumentException ex) {
            return ResponseEntity.badRequest().body(Map.of("mensaje", ex.getMessage()));
        }
    }

    @PutMapping("/{codigo}")
    public ResponseEntity<?> actualizar(@PathVariable String codigo,
            @RequestBody Cargo cargo,
            HttpSession session) {
        ResponseEntity<?> accesoDenegado = validarAccesoRrhh(session);
        if (accesoDenegado != null) {
            return accesoDenegado;
        }

        try {
            return ResponseEntity.ok(cargoServicio.actualizar(codigo, cargo));
        } catch (IllegalArgumentException ex) {
            return ResponseEntity.badRequest().body(Map.of("mensaje", ex.getMessage()));
        }
    }

    @DeleteMapping("/{codigo}")
    public ResponseEntity<?> eliminar(@PathVariable String codigo, HttpSession session) {
        ResponseEntity<?> accesoDenegado = validarAccesoRrhh(session);
        if (accesoDenegado != null) {
            return accesoDenegado;
        }

        try {
            cargoServicio.eliminar(codigo);
            return ResponseEntity.noContent().build();
        } catch (IllegalArgumentException ex) {
            return ResponseEntity.badRequest().body(Map.of("mensaje", ex.getMessage()));
        }
    }

    @GetMapping("/{codigo}/impacto-eliminacion")
    public ResponseEntity<?> impactoEliminacion(@PathVariable String codigo, HttpSession session) {
        ResponseEntity<?> accesoDenegado = validarAccesoRrhh(session);
        if (accesoDenegado != null) {
            return accesoDenegado;
        }

        return ResponseEntity.ok(Map.of("empleadosAsignados", cargoServicio.contarEmpleadosAsignados(codigo)));
    }

    private ResponseEntity<?> validarAccesoRrhh(HttpSession session) {
        Object codigoUsuario = session.getAttribute("codigoUsuario");
        if (codigoUsuario == null) {
            return ResponseEntity.status(401).body(Map.of("mensaje", "Debe iniciar sesión para gestionar cargos."));
        }

        if (!usuarioServicio.puedeGestionarDepartamentos(codigoUsuario.toString())) {
            return ResponseEntity.status(403).body(Map.of("mensaje", "Solo usuarios activos con perfil RRHH pueden gestionar cargos."));
        }

        return null;
    }
}
