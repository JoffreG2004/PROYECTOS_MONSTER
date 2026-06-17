package edu.ec.monster.ORM_JAVA_GR02.controlador;

import edu.ec.monster.ORM_JAVA_GR02.modelo.Empleado;
import edu.ec.monster.ORM_JAVA_GR02.servicio.EmpleadoServicio;
import edu.ec.monster.ORM_JAVA_GR02.servicio.UsuarioServicio;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;
import java.util.Locale;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.UUID;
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
import org.springframework.web.multipart.MultipartFile;

@RestController
@RequestMapping("/api/empleados")
public class EmpleadoControlador {

    private static final Set<String> EXTENSIONES_IMAGEN = Set.of("jpg", "jpeg", "png", "gif", "webp");
    private static final Set<String> TIPOS_IMAGEN = Set.of(
            "image/jpeg", "image/png", "image/gif", "image/webp");

    private final EmpleadoServicio empleadoServicio;
    private final UsuarioServicio usuarioServicio;

    public EmpleadoControlador(EmpleadoServicio empleadoServicio, UsuarioServicio usuarioServicio) {
        this.empleadoServicio = empleadoServicio;
        this.usuarioServicio = usuarioServicio;
    }

    @GetMapping
    public ResponseEntity<?> listar(HttpSession session) {
        ResponseEntity<?> accesoDenegado = validarAccesoRrhh(session);
        if (accesoDenegado != null) {
            return accesoDenegado;
        }

        return ResponseEntity.ok(empleadoServicio.listar());
    }

    @GetMapping("/jefatura-disponibles")
    public ResponseEntity<?> listarDisponiblesParaJefatura(HttpSession session) {
        ResponseEntity<?> accesoDenegado = validarAccesoRrhh(session);
        if (accesoDenegado != null) {
            return accesoDenegado;
        }

        return ResponseEntity.ok(empleadoServicio.listarDisponiblesParaJefatura());
    }

    @GetMapping("/{codigo}/detalle")
    public ResponseEntity<?> buscarDetalle(@PathVariable String codigo, HttpSession session) {
        ResponseEntity<?> accesoDenegado = validarAccesoRrhh(session);
        if (accesoDenegado != null) {
            return accesoDenegado;
        }

        return empleadoServicio.buscarDetallePorCodigo(codigo)
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }

    @GetMapping("/familiares/catalogos")
    public ResponseEntity<?> catalogosFamiliares(HttpSession session) {
        ResponseEntity<?> accesoDenegado = validarAccesoRrhh(session);
        if (accesoDenegado != null) {
            return accesoDenegado;
        }

        return ResponseEntity.ok(empleadoServicio.catalogosFamiliares());
    }

    @GetMapping("/{codigo}")
    public ResponseEntity<?> buscar(@PathVariable String codigo, HttpSession session) {
        ResponseEntity<?> accesoDenegado = validarAccesoRrhh(session);
        if (accesoDenegado != null) {
            return accesoDenegado;
        }

        return empleadoServicio.buscarPorCodigo(codigo)
                .map(ResponseEntity::ok)
                .orElse(ResponseEntity.notFound().build());
    }

    @PostMapping
    public ResponseEntity<?> guardar(@RequestBody Empleado empleado, HttpSession session) {
        ResponseEntity<?> accesoDenegado = validarAccesoRrhh(session);
        if (accesoDenegado != null) {
            return accesoDenegado;
        }

        try {
            return ResponseEntity.ok(empleadoServicio.guardar(empleado));
        } catch (IllegalArgumentException ex) {
            return ResponseEntity.badRequest().body(Map.of("mensaje", ex.getMessage()));
        }
    }

    @PostMapping("/foto")
    public ResponseEntity<?> subirFoto(@RequestParam("foto") MultipartFile foto, HttpSession session) {
        ResponseEntity<?> accesoDenegado = validarAccesoRrhh(session);
        if (accesoDenegado != null) {
            return accesoDenegado;
        }

        if (foto == null || foto.isEmpty()) {
            return ResponseEntity.badRequest().body(Map.of("mensaje", "Debe seleccionar una imagen."));
        }

        String nombreOriginal = foto.getOriginalFilename() == null ? "" : foto.getOriginalFilename();
        String extension = obtenerExtension(nombreOriginal);
        String tipoContenido = foto.getContentType() == null ? "" : foto.getContentType().toLowerCase(Locale.ROOT);
        if (!EXTENSIONES_IMAGEN.contains(extension) || !TIPOS_IMAGEN.contains(tipoContenido)) {
            return ResponseEntity.badRequest().body(Map.of("mensaje", "Solo se permiten imagenes JPG, JPEG, PNG, GIF o WEBP."));
        }

        try {
            Path carpeta = Path.of("uploads", "empleados").toAbsolutePath().normalize();
            Files.createDirectories(carpeta);
            String nombreArchivo = "empleado-" + UUID.randomUUID() + "." + extension;
            Path destino = carpeta.resolve(nombreArchivo).normalize();
            Files.copy(foto.getInputStream(), destino, StandardCopyOption.REPLACE_EXISTING);
            return ResponseEntity.ok(Map.of("foto", "/uploads/empleados/" + nombreArchivo));
        } catch (IOException ex) {
            return ResponseEntity.internalServerError().body(Map.of("mensaje", "No se pudo guardar la foto."));
        }
    }

    @PutMapping("/{codigo}")
    public ResponseEntity<?> actualizar(@PathVariable String codigo,
            @RequestBody Empleado empleado,
            HttpSession session) {
        ResponseEntity<?> accesoDenegado = validarAccesoRrhh(session);
        if (accesoDenegado != null) {
            return accesoDenegado;
        }

        try {
            empleado.setCodigoEmpleado(codigo);
            return ResponseEntity.ok(empleadoServicio.guardar(empleado));
        } catch (IllegalArgumentException ex) {
            return ResponseEntity.badRequest().body(Map.of("mensaje", ex.getMessage()));
        }
    }

    @PostMapping("/{codigo}/familiares")
    public ResponseEntity<?> crearFamiliar(@PathVariable String codigo,
            @RequestBody Map<String, Object> familiar,
            HttpSession session) {
        ResponseEntity<?> accesoDenegado = validarAccesoRrhh(session);
        if (accesoDenegado != null) {
            return accesoDenegado;
        }

        try {
            return ResponseEntity.ok(empleadoServicio.guardarFamiliar(codigo, familiar));
        } catch (IllegalArgumentException ex) {
            return ResponseEntity.badRequest().body(Map.of("mensaje", ex.getMessage()));
        }
    }

    @PutMapping("/{codigo}/familiares/{codigoFamiliar}")
    public ResponseEntity<?> actualizarFamiliar(@PathVariable String codigo,
            @PathVariable String codigoFamiliar,
            @RequestBody Map<String, Object> familiar,
            HttpSession session) {
        ResponseEntity<?> accesoDenegado = validarAccesoRrhh(session);
        if (accesoDenegado != null) {
            return accesoDenegado;
        }

        try {
            familiar.put("codigoFamiliar", codigoFamiliar);
            return ResponseEntity.ok(empleadoServicio.guardarFamiliar(codigo, familiar));
        } catch (IllegalArgumentException ex) {
            return ResponseEntity.badRequest().body(Map.of("mensaje", ex.getMessage()));
        }
    }

    @DeleteMapping("/{codigo}/familiares/{codigoFamiliar}")
    public ResponseEntity<?> eliminarFamiliar(@PathVariable String codigo,
            @PathVariable String codigoFamiliar,
            HttpSession session) {
        ResponseEntity<?> accesoDenegado = validarAccesoRrhh(session);
        if (accesoDenegado != null) {
            return accesoDenegado;
        }

        try {
            return ResponseEntity.ok(empleadoServicio.eliminarFamiliar(codigo, codigoFamiliar));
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
            empleadoServicio.eliminar(codigo);
            return ResponseEntity.noContent().build();
        } catch (IllegalArgumentException ex) {
            return ResponseEntity.badRequest().body(Map.of("mensaje", ex.getMessage()));
        }
    }

    private ResponseEntity<?> validarAccesoRrhh(HttpSession session) {
        Object codigoUsuario = session.getAttribute("codigoUsuario");
        if (codigoUsuario == null) {
            return ResponseEntity.status(401).body(Map.of("mensaje", "Debe iniciar sesión para gestionar empleados."));
        }

        if (!usuarioServicio.puedeGestionarDepartamentos(codigoUsuario.toString())) {
            return ResponseEntity.status(403).body(Map.of("mensaje", "Solo usuarios activos con perfil RRHH pueden gestionar empleados."));
        }

        return null;
    }

    private String obtenerExtension(String nombreArchivo) {
        int punto = nombreArchivo.lastIndexOf('.');
        if (punto < 0 || punto == nombreArchivo.length() - 1) {
            return "";
        }
        return nombreArchivo.substring(punto + 1).toLowerCase(Locale.ROOT);
    }
}
