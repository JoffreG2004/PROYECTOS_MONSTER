package edu.ec.monster.ORM_JAVA_GR02.servicio;

import edu.ec.monster.ORM_JAVA_GR02.modelo.Departamento;
import edu.ec.monster.ORM_JAVA_GR02.repository.DepartamentoRepository;
import edu.ec.monster.ORM_JAVA_GR02.repository.EmpleadoRepository;
import edu.ec.monster.ORM_JAVA_GR02.repository.UsuarioRepository;
import java.time.LocalDate;
import java.util.List;
import java.util.Optional;
import org.springframework.stereotype.Service;

@Service
public class DepartamentoServicio {

    private static final String CODIGO_DEPARTAMENTO_RRHH = "D00";
    private static final String NOMBRE_DEPARTAMENTO_RRHH = "RRHH";

    private final DepartamentoRepository departamentoRepository;
    private final EmpleadoRepository empleadoRepository;
    private final UsuarioRepository usuarioRepository;
    private final CargoServicio cargoServicio;

    public DepartamentoServicio(DepartamentoRepository departamentoRepository,
            EmpleadoRepository empleadoRepository,
            UsuarioRepository usuarioRepository,
            CargoServicio cargoServicio) {
        this.departamentoRepository = departamentoRepository;
        this.empleadoRepository = empleadoRepository;
        this.usuarioRepository = usuarioRepository;
        this.cargoServicio = cargoServicio;
    }

    public List<Departamento> listar() {
        return departamentoRepository.findAll();
    }

    public Optional<Departamento> buscarPorCodigo(String codigoDepartamento) {
        return departamentoRepository.findById(codigoDepartamento);
    }

    public Departamento crear(Departamento departamento) {
        if (departamento != null) {
            if (NOMBRE_DEPARTAMENTO_RRHH.equalsIgnoreCase(departamento.getNombreDepartamento())) {
                throw new IllegalArgumentException("El departamento RRHH es del sistema y solo se puede listar.");
            }
            departamento.setCodigoDepartamento(siguienteCodigoDepartamento());
            departamento.setNumeroDepartamento(siguienteNumeroDepartamento());
        }

        validarDepartamento(departamento);
        if (departamentoRepository.existsById(departamento.getCodigoDepartamento())) {
            throw new IllegalArgumentException("Ya existe un departamento con ese codigo.");
        }

        if (departamentoRepository.existsByCodigoEmpleadoJefe(departamento.getCodigoEmpleadoJefe())) {
            throw new IllegalArgumentException("Este empleado ya está asignado como responsable de otro departamento.");
        }

        Departamento guardado = departamentoRepository.save(departamento);
        cargoServicio.asegurarCargoJefeDepartamento(guardado.getCodigoDepartamento());
        return guardado;
    }

    public Departamento actualizar(String codigoDepartamento, Departamento departamento) {
        if (estaVacio(codigoDepartamento)) {
            throw new IllegalArgumentException("Debe indicar el codigo del departamento.");
        }

        if (esDepartamentoRrhh(codigoDepartamento)) {
            throw new IllegalArgumentException("El departamento RRHH es del sistema y solo se puede listar.");
        }

        departamento.setCodigoDepartamento(codigoDepartamento.trim().toUpperCase());
        if (NOMBRE_DEPARTAMENTO_RRHH.equalsIgnoreCase(departamento.getNombreDepartamento())) {
            throw new IllegalArgumentException("El departamento RRHH es del sistema y solo se puede listar.");
        }
        Departamento departamentoActual = departamentoRepository.findById(departamento.getCodigoDepartamento())
                .orElseThrow(() -> new IllegalArgumentException("El departamento no existe."));
        departamento.setNumeroDepartamento(departamentoActual.getNumeroDepartamento());
        validarDepartamento(departamento);

        Departamento guardado = departamentoRepository.save(departamento);
        cargoServicio.asegurarCargoJefeDepartamento(guardado.getCodigoDepartamento());
        return guardado;
    }

    public void eliminar(String codigoDepartamento) {
        if (esDepartamentoRrhh(codigoDepartamento)) {
            throw new IllegalArgumentException("El departamento RRHH es del sistema y solo se puede listar.");
        }

        if (!departamentoRepository.existsById(codigoDepartamento)) {
            throw new IllegalArgumentException("El departamento no existe.");
        }

        departamentoRepository.deleteById(codigoDepartamento);
    }

    private void validarDepartamento(Departamento departamento) {
        if (departamento == null) {
            throw new IllegalArgumentException("Debe enviar la información del departamento.");
        }

        if (estaVacio(departamento.getCodigoDepartamento())) {
            throw new IllegalArgumentException("El código del departamento es obligatorio.");
        }

        if (estaVacio(departamento.getNombreDepartamento())) {
            throw new IllegalArgumentException("El nombre del departamento es obligatorio.");
        }

        if (departamento.getNombreDepartamento().matches(".*\\d.*")) {
            throw new IllegalArgumentException("El nombre del departamento no debe contener números.");
        }

        if (departamento.getNumeroDepartamento() == null || departamento.getNumeroDepartamento() <= 0) {
            throw new IllegalArgumentException("El número de departamento debe ser mayor a cero.");
        }

        if (estaVacio(departamento.getCodigoEmpleadoJefe())) {
            throw new IllegalArgumentException("Debe asignar un responsable al departamento.");
        }

        LocalDate fechaActual = LocalDate.now();
        if (departamento.getFechaInicioJefatura() == null) {
            departamento.setFechaInicioJefatura(fechaActual);
        }

        if (!fechaActual.equals(departamento.getFechaInicioJefatura())) {
            throw new IllegalArgumentException("La fecha de jefatura debe corresponder al día actual.");
        }

        departamento.setCodigoDepartamento(departamento.getCodigoDepartamento().trim().toUpperCase());
        departamento.setNombreDepartamento(departamento.getNombreDepartamento().trim());
        departamento.setCodigoEmpleadoJefe(departamento.getCodigoEmpleadoJefe().trim().toUpperCase());

        if (!empleadoRepository.existsById(departamento.getCodigoEmpleadoJefe())) {
            throw new IllegalArgumentException("El responsable indicado no existe.");
        }

        if (usuarioRepository.empleadoTienePerfilRrhhActivo(departamento.getCodigoEmpleadoJefe())) {
            throw new IllegalArgumentException("Un usuario con perfil RRHH no puede ser responsable de departamento.");
        }

        boolean numeroDuplicado = departamentoRepository.existsByNumeroDepartamentoAndCodigoDepartamentoNot(
                departamento.getNumeroDepartamento(),
                departamento.getCodigoDepartamento());

        if (numeroDuplicado) {
            throw new IllegalArgumentException("Ya existe un departamento con ese número.");
        }

        boolean responsableDuplicado = departamentoRepository.existsByCodigoEmpleadoJefeAndCodigoDepartamentoNot(
                departamento.getCodigoEmpleadoJefe(),
                departamento.getCodigoDepartamento());

        if (responsableDuplicado) {
            throw new IllegalArgumentException("Este empleado ya está asignado como responsable de otro departamento.");
        }
    }

    private boolean estaVacio(String valor) {
        return valor == null || valor.trim().isEmpty();
    }

    public boolean esDepartamentoRrhh(String codigoDepartamento) {
        return !estaVacio(codigoDepartamento)
                && CODIGO_DEPARTAMENTO_RRHH.equalsIgnoreCase(codigoDepartamento.trim());
    }

    private Integer siguienteNumeroDepartamento() {
        return departamentoRepository.findTopByOrderByNumeroDepartamentoDesc()
                .map(Departamento::getNumeroDepartamento)
                .map(numero -> numero + 1)
                .orElse(1);
    }

    private String siguienteCodigoDepartamento() {
        int siguiente = departamentoRepository.findTopByOrderByCodigoDepartamentoDesc()
                .map(Departamento::getCodigoDepartamento)
                .map(codigo -> codigo.replaceAll("\\D", ""))
                .filter(numero -> !numero.isBlank())
                .map(Integer::parseInt)
                .map(numero -> numero + 1)
                .orElse(1);
        return "D" + String.format("%02d", siguiente);
    }
}
