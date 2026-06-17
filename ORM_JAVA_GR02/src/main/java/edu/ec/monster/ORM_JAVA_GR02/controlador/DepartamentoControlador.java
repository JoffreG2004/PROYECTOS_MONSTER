package edu.ec.monster.ORM_JAVA_GR02.controlador;

import edu.ec.monster.ORM_JAVA_GR02.modelo.Departamento;
import edu.ec.monster.ORM_JAVA_GR02.modelo.Empleado;
import edu.ec.monster.ORM_JAVA_GR02.servicio.DepartamentoServicio;
import edu.ec.monster.ORM_JAVA_GR02.servicio.EmpleadoServicio;
import edu.ec.monster.ORM_JAVA_GR02.servicio.UsuarioServicio;
import jakarta.servlet.http.HttpSession;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/departamentos")
public class DepartamentoControlador {

    private final DepartamentoServicio departamentoServicio;
    private final EmpleadoServicio empleadoServicio;
    private final UsuarioServicio usuarioServicio;

    public DepartamentoControlador(DepartamentoServicio departamentoServicio,
            EmpleadoServicio empleadoServicio,
            UsuarioServicio usuarioServicio) {
        this.departamentoServicio = departamentoServicio;
        this.empleadoServicio = empleadoServicio;
        this.usuarioServicio = usuarioServicio;
    }

    @GetMapping
    public ResponseEntity<?> listar(HttpSession session) {
        ResponseEntity<?> accesoDenegado = validarAccesoRrhh(session);
        if (accesoDenegado != null) {
            return accesoDenegado;
        }

        List<Map<String, Object>> departamentos = departamentoServicio.listar().stream()
                .map(this::mapearDepartamento)
                .toList();
        return ResponseEntity.ok(departamentos);
    }

    @GetMapping("/{codigo}")
    public ResponseEntity<?> buscar(@PathVariable String codigo, HttpSession session) {
        ResponseEntity<?> accesoDenegado = validarAccesoRrhh(session);
        if (accesoDenegado != null) {
            return accesoDenegado;
        }

        return departamentoServicio.buscarPorCodigo(codigo)
                .map(departamento -> ResponseEntity.ok(mapearDepartamento(departamento)))
                .orElse(ResponseEntity.notFound().build());
    }

    @PostMapping
    public ResponseEntity<?> crear(@RequestBody Departamento departamento, HttpSession session) {
        ResponseEntity<?> accesoDenegado = validarAccesoRrhh(session);
        if (accesoDenegado != null) {
            return accesoDenegado;
        }

        try {
            return ResponseEntity.ok(mapearDepartamento(departamentoServicio.crear(departamento)));
        } catch (IllegalArgumentException ex) {
            return ResponseEntity.badRequest().body(Map.of("mensaje", ex.getMessage()));
        }
    }

    @PutMapping("/{codigo}")
    public ResponseEntity<?> actualizar(@PathVariable String codigo,
            @RequestBody Departamento departamento,
            HttpSession session) {
        ResponseEntity<?> accesoDenegado = validarAccesoRrhh(session);
        if (accesoDenegado != null) {
            return accesoDenegado;
        }

        try {
            return ResponseEntity.ok(mapearDepartamento(departamentoServicio.actualizar(codigo, departamento)));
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
            departamentoServicio.eliminar(codigo);
            return ResponseEntity.noContent().build();
        } catch (IllegalArgumentException ex) {
            return ResponseEntity.badRequest().body(Map.of("mensaje", ex.getMessage()));
        }
    }

    private ResponseEntity<?> validarAccesoRrhh(HttpSession session) {
        Object codigoUsuario = session.getAttribute("codigoUsuario");
        if (codigoUsuario == null) {
            return ResponseEntity.status(401).body(Map.of("mensaje", "Debe iniciar sesión para gestionar departamentos."));
        }

        if (!usuarioServicio.puedeGestionarDepartamentos(codigoUsuario.toString())) {
            return ResponseEntity.status(403).body(Map.of("mensaje", "Solo usuarios activos con perfil RRHH pueden gestionar departamentos."));
        }

        return null;
    }

    private Map<String, Object> mapearDepartamento(Departamento departamento) {
        Map<String, Object> datos = new LinkedHashMap<>();
        datos.put("codigoDepartamento", departamento.getCodigoDepartamento());
        datos.put("nombreDepartamento", departamento.getNombreDepartamento());
        datos.put("numeroDepartamento", departamento.getNumeroDepartamento());
        datos.put("fechaInicioJefatura", departamento.getFechaInicioJefatura());
        datos.put("codigoEmpleadoJefe", departamento.getCodigoEmpleadoJefe());
        datos.put("protegido", departamentoServicio.esDepartamentoRrhh(departamento.getCodigoDepartamento()));

        empleadoServicio.buscarPorCodigo(departamento.getCodigoEmpleadoJefe()).ifPresent(empleado -> {
            datos.put("empleadoJefe", mapearEmpleado(empleado));
            datos.put("nombreEmpleadoJefe", nombreCompleto(empleado));
        });

        return datos;
    }

    private Map<String, Object> mapearEmpleado(Empleado empleado) {
        Map<String, Object> datos = new LinkedHashMap<>();
        datos.put("codigoEmpleado", empleado.getCodigoEmpleado());
        datos.put("primerNombre", empleado.getPrimerNombre());
        datos.put("segundoNombre", empleado.getSegundoNombre());
        datos.put("apellidos", empleado.getApellidos());
        datos.put("nombreCompleto", nombreCompleto(empleado));
        datos.put("email", empleado.getEmail());
        datos.put("cedulaEmpleado", empleado.getCedulaEmpleado());
        datos.put("telefono", empleado.getTelefono());
        return datos;
    }

    private String nombreCompleto(Empleado empleado) {
        return String.join(" ",
                empleado.getPrimerNombre() == null ? "" : empleado.getPrimerNombre(),
                empleado.getSegundoNombre() == null ? "" : empleado.getSegundoNombre(),
                empleado.getApellidos() == null ? "" : empleado.getApellidos()).trim();
    }
}
