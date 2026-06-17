package edu.ec.monster.ORM_JAVA_GR02.servicio;

import edu.ec.monster.ORM_JAVA_GR02.modelo.Empleado;
import edu.ec.monster.ORM_JAVA_GR02.repository.CargoRepository;
import edu.ec.monster.ORM_JAVA_GR02.repository.DepartamentoRepository;
import edu.ec.monster.ORM_JAVA_GR02.repository.EmpleadoRepository;
import edu.ec.monster.ORM_JAVA_GR02.repository.UsuarioRepository;
import java.text.Normalizer;
import java.time.LocalDate;
import java.time.Period;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Service;

@Service
public class EmpleadoServicio {

    private static final String CARGO_JEFE_DEPARTAMENTO = "Jefe de Departamento";
    private static final String CARGO_JEFE_PROYECTO = "Jefe de Proyecto";
    private static final String CODIGO_DEPARTAMENTO_RRHH = "D00";

    private final EmpleadoRepository empleadoRepository;
    private final UsuarioRepository usuarioRepository;
    private final DepartamentoRepository departamentoRepository;
    private final CargoRepository cargoRepository;
    private final JdbcTemplate jdbcTemplate;

    public EmpleadoServicio(EmpleadoRepository empleadoRepository,
            UsuarioRepository usuarioRepository,
            DepartamentoRepository departamentoRepository,
            CargoRepository cargoRepository,
            JdbcTemplate jdbcTemplate) {
        this.empleadoRepository = empleadoRepository;
        this.usuarioRepository = usuarioRepository;
        this.departamentoRepository = departamentoRepository;
        this.cargoRepository = cargoRepository;
        this.jdbcTemplate = jdbcTemplate;
    }

    public List<Empleado> listar() {
        return empleadoRepository.findAll();
    }

    public List<Empleado> listarDisponiblesParaJefatura() {
        return empleadoRepository.findAll().stream()
                .filter(empleado -> empleado.getCodigoEmpleado() != null)
                .filter(empleado -> !usuarioRepository.empleadoTienePerfilRrhhActivo(empleado.getCodigoEmpleado()))
                .toList();
    }

    public Optional<Empleado> buscarPorCodigo(String codigoEmpleado) {
        return empleadoRepository.findById(codigoEmpleado);
    }

    public Optional<Map<String, Object>> buscarDetallePorCodigo(String codigoEmpleado) {
        return buscarPorCodigo(codigoEmpleado).map(empleado -> {
            Map<String, Object> detalle = new LinkedHashMap<>();
            detalle.put("empleado", empleado);
            detalle.put("departamento", empleado.getCodigoDepartamento() == null
                    ? null
                    : departamentoRepository.findById(empleado.getCodigoDepartamento()).orElse(null));
            detalle.put("cargo", empleado.getCodigoCargo() == null
                    ? null
                    : cargoRepository.findById(empleado.getCodigoCargo()).orElse(null));
            detalle.put("familiares", listarFamiliares(codigoEmpleado));
            return detalle;
        });
    }

    public Empleado guardar(Empleado empleado) {
        if (empleado != null && estaVacio(empleado.getCodigoEmpleado())) {
            empleado.setCodigoEmpleado(siguienteCodigoEmpleado());
        } else if (empleado != null) {
            empleado.setCodigoEmpleado(empleado.getCodigoEmpleado().trim().toUpperCase());
        }
        if (empleado != null && esEmpleadoProtegido(empleado.getCodigoEmpleado())) {
            throw new IllegalArgumentException("Joffre Gomez/RRHH es un empleado predefinido y no se puede modificar.");
        }
        validarDatosEmpleado(empleado);
        validarAsignacionCargo(empleado);
        return empleadoRepository.save(empleado);
    }

    public void eliminar(String codigoEmpleado) {
        if (esEmpleadoProtegido(codigoEmpleado)) {
            throw new IllegalArgumentException("Joffre Gomez/RRHH es un empleado predefinido y no se puede eliminar.");
        }
        empleadoRepository.deleteById(codigoEmpleado);
    }

    public Map<String, List<Map<String, Object>>> catalogosFamiliares() {
        return Map.of(
                "generos", jdbcTemplate.queryForList("""
                        SELECT CodigoGenero AS codigoGenero, DescripcionGenero AS descripcionGenero
                        FROM genero
                        ORDER BY DescripcionGenero
                        """),
                "parentescos", jdbcTemplate.queryForList("""
                        SELECT CodigoParentesco AS codigoParentesco, DescripcionParentesco AS descripcionParentesco
                        FROM parentesco
                        ORDER BY DescripcionParentesco
                        """));
    }

    public Map<String, Object> guardarFamiliar(String codigoEmpleado, Map<String, Object> familiar) {
        if (buscarPorCodigo(codigoEmpleado).isEmpty()) {
            throw new IllegalArgumentException("El empleado seleccionado no existe.");
        }
        if (esEmpleadoProtegido(codigoEmpleado)) {
            throw new IllegalArgumentException("Joffre Gomez/RRHH es un empleado predefinido y sus datos no se pueden modificar.");
        }

        String codigoFamiliar = texto(familiar.get("codigoFamiliar"));
        boolean editando = !estaVacio(codigoFamiliar);
        if (!editando) {
            codigoFamiliar = siguienteCodigoFamiliar();
        }

        String nombres = texto(familiar.get("nombres"));
        String apellidos = texto(familiar.get("apellidos"));
        LocalDate fechaNacimiento = fecha(familiar.get("fechaNacimiento"));
        String codigoGenero = texto(familiar.get("codigoGenero"));
        String codigoParentesco = texto(familiar.get("codigoParentesco"));

        validarFamiliar(nombres, apellidos, fechaNacimiento, codigoGenero, codigoParentesco);
        int edad = Period.between(fechaNacimiento, LocalDate.now()).getYears();

        if (editando) {
            jdbcTemplate.update("""
                    UPDATE familiar
                    SET Nombres = ?, Apellidos = ?, FechaNacimiento = ?, Edad = ?,
                        CodigoGenero = ?, CodigoParentesco = ?, CodigoEmpleado = ?
                    WHERE CodigoFamiliar = ?
                    """, nombres, apellidos, fechaNacimiento, edad, codigoGenero, codigoParentesco, codigoEmpleado, codigoFamiliar);
        } else {
            jdbcTemplate.update("""
                    INSERT INTO familiar
                    (CodigoFamiliar, Nombres, Apellidos, FechaNacimiento, Edad, CodigoGenero, CodigoParentesco, CodigoEmpleado)
                    VALUES (?, ?, ?, ?, ?, ?, ?, ?)
                    """, codigoFamiliar, nombres, apellidos, fechaNacimiento, edad, codigoGenero, codigoParentesco, codigoEmpleado);
        }

        return buscarDetallePorCodigo(codigoEmpleado).orElse(Map.of());
    }

    public Map<String, Object> eliminarFamiliar(String codigoEmpleado, String codigoFamiliar) {
        if (esEmpleadoProtegido(codigoEmpleado)) {
            throw new IllegalArgumentException("Joffre Gomez/RRHH es un empleado predefinido y sus datos no se pueden modificar.");
        }
        jdbcTemplate.update("DELETE FROM familiar WHERE CodigoEmpleado = ? AND CodigoFamiliar = ?", codigoEmpleado, codigoFamiliar);
        return buscarDetallePorCodigo(codigoEmpleado).orElse(Map.of());
    }

    public boolean esEmpleadoProtegido(String codigoEmpleado) {
        if (estaVacio(codigoEmpleado)) {
            return false;
        }
        String codigo = codigoEmpleado.trim().toUpperCase();
        return empleadoRepository.findById(codigo)
                .filter(this::esJoffreGomez)
                .filter(empleado -> usuarioRepository.empleadoTienePerfilRrhhActivo(empleado.getCodigoEmpleado()))
                .isPresent();
    }

    private void validarDatosEmpleado(Empleado empleado) {
        if (empleado == null) {
            throw new IllegalArgumentException("Debe enviar la información del empleado.");
        }

        if (estaVacio(empleado.getCodigoEmpleado()) || empleado.getCodigoEmpleado().trim().length() != 3) {
            throw new IllegalArgumentException("El codigo del empleado debe tener 3 caracteres.");
        }

        if (estaVacio(empleado.getApellidos())) {
            throw new IllegalArgumentException("Los apellidos son obligatorios.");
        }

        if (estaVacio(empleado.getPrimerNombre())) {
            throw new IllegalArgumentException("El primer nombre es obligatorio.");
        }

        if (estaVacio(empleado.getSegundoNombre())) {
            throw new IllegalArgumentException("El segundo nombre es obligatorio.");
        }

        if (empleado.getFechaNacimiento() == null) {
            throw new IllegalArgumentException("La fecha de nacimiento es obligatoria.");
        }

        if (estaVacio(empleado.getDireccion())) {
            throw new IllegalArgumentException("La dirección es obligatoria.");
        }

        if (estaVacio(empleado.getCedulaEmpleado())) {
            throw new IllegalArgumentException("La cédula es obligatoria.");
        }

        if (estaVacio(empleado.getTelefono())) {
            throw new IllegalArgumentException("El teléfono es obligatorio.");
        }

        if (estaVacio(empleado.getEmail())) {
            throw new IllegalArgumentException("El email es obligatorio.");
        }

        empleado.setApellidos(empleado.getApellidos().trim());
        empleado.setPrimerNombre(empleado.getPrimerNombre().trim());
        empleado.setSegundoNombre(empleado.getSegundoNombre().trim());
        empleado.setDireccion(empleado.getDireccion().trim());
        empleado.setTelefono(empleado.getTelefono().trim());
        empleado.setEmail(empleado.getEmail().trim());
        empleado.setCedulaEmpleado(empleado.getCedulaEmpleado().trim());
        empleado.setFoto(normalizarOpcional(empleado.getFoto()));

        if (!empleado.getCedulaEmpleado().matches("\\d{10}")) {
            throw new IllegalArgumentException("La cédula debe tener 10 dígitos.");
        }

        if (!empleado.getTelefono().matches("\\d{7,15}")) {
            throw new IllegalArgumentException("El teléfono debe tener entre 7 y 15 dígitos.");
        }

        if (!empleado.getEmail().matches("^[^\\s@]+@[^\\s@]+\\.[^\\s@]+$")) {
            throw new IllegalArgumentException("El email no tiene un formato válido.");
        }
    }

    private void validarAsignacionCargo(Empleado empleado) {
        if (empleado == null) {
            throw new IllegalArgumentException("Debe enviar la información del empleado.");
        }

        if (estaVacio(empleado.getCodigoDepartamento())) {
            throw new IllegalArgumentException("Debe seleccionar el departamento del empleado.");
        }

        if (estaVacio(empleado.getCodigoCargo())) {
            throw new IllegalArgumentException("Debe seleccionar el cargo del empleado.");
        }

        empleado.setCodigoDepartamento(empleado.getCodigoDepartamento().trim().toUpperCase());
        empleado.setCodigoCargo(empleado.getCodigoCargo().trim().toUpperCase());

        if (!departamentoRepository.existsById(empleado.getCodigoDepartamento())) {
            throw new IllegalArgumentException("El departamento seleccionado no existe.");
        }

        boolean empleadoRrhh = usuarioRepository.empleadoTienePerfilRrhhActivo(empleado.getCodigoEmpleado());
        boolean departamentoRrhh = CODIGO_DEPARTAMENTO_RRHH.equalsIgnoreCase(empleado.getCodigoDepartamento());
        if (empleadoRrhh && !departamentoRrhh) {
            throw new IllegalArgumentException("El usuario RRHH debe permanecer asignado al departamento RRHH.");
        }

        if (!empleadoRrhh && departamentoRrhh) {
            throw new IllegalArgumentException("El departamento RRHH está reservado para el usuario que gestiona el sistema.");
        }

        cargoRepository.findById(empleado.getCodigoCargo())
                .filter(cargo -> empleado.getCodigoDepartamento().equalsIgnoreCase(cargo.getCodigoDepartamento()))
                .orElseThrow(() -> new IllegalArgumentException("El cargo seleccionado no está disponible para asignación de empleados."));
    }

    private boolean estaVacio(String valor) {
        return valor == null || valor.trim().isEmpty();
    }

    private String normalizarOpcional(String valor) {
        if (estaVacio(valor)) {
            return null;
        }
        return valor.trim();
    }

    private String siguienteCodigoEmpleado() {
        int siguiente = empleadoRepository.findTopByOrderByCodigoEmpleadoDesc()
                .map(Empleado::getCodigoEmpleado)
                .map(codigo -> codigo.replaceAll("\\D", ""))
                .filter(numero -> !numero.isBlank())
                .map(Integer::parseInt)
                .map(numero -> numero + 1)
                .orElse(1);
        return "E" + String.format("%02d", siguiente);
    }

    private void validarFamiliar(String nombres, String apellidos, LocalDate fechaNacimiento,
            String codigoGenero, String codigoParentesco) {
        if (estaVacio(nombres)) {
            throw new IllegalArgumentException("Los nombres del familiar son obligatorios.");
        }
        if (estaVacio(apellidos)) {
            throw new IllegalArgumentException("Los apellidos del familiar son obligatorios.");
        }
        if (fechaNacimiento == null) {
            throw new IllegalArgumentException("La fecha de nacimiento del familiar es obligatoria.");
        }
        if (fechaNacimiento.isAfter(LocalDate.now())) {
            throw new IllegalArgumentException("La fecha de nacimiento del familiar no puede ser futura.");
        }
        if (estaVacio(codigoGenero)) {
            throw new IllegalArgumentException("Seleccione el género del familiar.");
        }
        if (estaVacio(codigoParentesco)) {
            throw new IllegalArgumentException("Seleccione el parentesco del familiar.");
        }
    }

    private String siguienteCodigoFamiliar() {
        String maximo = jdbcTemplate.queryForObject("SELECT COALESCE(MAX(CodigoFamiliar), 'F00') FROM familiar", String.class);
        int numero = Optional.ofNullable(maximo)
                .map(codigo -> codigo.replaceAll("\\D", ""))
                .filter(valor -> !valor.isBlank())
                .map(Integer::parseInt)
                .orElse(0) + 1;
        return "F" + String.format("%02d", numero);
    }

    private String texto(Object valor) {
        return valor == null ? null : valor.toString().trim();
    }

    private LocalDate fecha(Object valor) {
        String texto = texto(valor);
        return estaVacio(texto) ? null : LocalDate.parse(texto);
    }

    private boolean esJoffreGomez(Empleado empleado) {
        if (empleado == null) {
            return false;
        }
        String nombre = normalizarTexto(String.join(" ",
                Optional.ofNullable(empleado.getPrimerNombre()).orElse(""),
                Optional.ofNullable(empleado.getSegundoNombre()).orElse(""),
                Optional.ofNullable(empleado.getApellidos()).orElse("")));
        return nombre.contains("joffre") && nombre.contains("gomez");
    }

    private String normalizarTexto(String valor) {
        if (valor == null) {
            return "";
        }
        return Normalizer.normalize(valor, Normalizer.Form.NFD)
                .replaceAll("\\p{M}", "")
                .toLowerCase()
                .trim();
    }

    private List<Map<String, Object>> listarFamiliares(String codigoEmpleado) {
        return jdbcTemplate.queryForList("""
                SELECT f.CodigoFamiliar AS codigoFamiliar,
                       f.Nombres AS nombres,
                       f.Apellidos AS apellidos,
                       f.FechaNacimiento AS fechaNacimiento,
                       f.Edad AS edad,
                       f.CodigoGenero AS codigoGenero,
                       COALESCE(g.DescripcionGenero, f.CodigoGenero) AS genero,
                       f.CodigoParentesco AS codigoParentesco,
                       COALESCE(p.DescripcionParentesco, f.CodigoParentesco) AS parentesco
                FROM familiar f
                LEFT JOIN genero g ON g.CodigoGenero = f.CodigoGenero
                LEFT JOIN parentesco p ON p.CodigoParentesco = f.CodigoParentesco
                WHERE f.CodigoEmpleado = ?
                ORDER BY p.DescripcionParentesco, f.Apellidos, f.Nombres
                """, codigoEmpleado);
    }
}
