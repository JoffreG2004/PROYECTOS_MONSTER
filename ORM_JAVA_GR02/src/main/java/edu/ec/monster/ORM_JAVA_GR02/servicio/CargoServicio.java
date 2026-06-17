package edu.ec.monster.ORM_JAVA_GR02.servicio;

import edu.ec.monster.ORM_JAVA_GR02.modelo.Cargo;
import edu.ec.monster.ORM_JAVA_GR02.repository.CargoRepository;
import edu.ec.monster.ORM_JAVA_GR02.repository.DepartamentoRepository;
import edu.ec.monster.ORM_JAVA_GR02.repository.EmpleadoRepository;
import java.util.List;
import java.util.Optional;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
public class CargoServicio {

    private static final String CARGO_JEFE_DEPARTAMENTO = "Jefe de Departamento";
    private static final String CARGO_JEFE_PROYECTO = "Jefe de Proyecto";

    private final CargoRepository cargoRepository;
    private final DepartamentoRepository departamentoRepository;
    private final EmpleadoRepository empleadoRepository;

    public CargoServicio(CargoRepository cargoRepository,
            DepartamentoRepository departamentoRepository,
            EmpleadoRepository empleadoRepository) {
        this.cargoRepository = cargoRepository;
        this.departamentoRepository = departamentoRepository;
        this.empleadoRepository = empleadoRepository;
    }

    public List<Cargo> listar() {
        return cargoRepository.findAll();
    }

    public List<Cargo> listarPorDepartamento(String codigoDepartamento) {
        if (estaVacio(codigoDepartamento)) {
            return listar();
        }
        return cargoRepository.findByCodigoDepartamentoOrderByDescripcionCargoAsc(
                codigoDepartamento.trim().toUpperCase());
    }

    public Optional<Cargo> buscarPorCodigo(String codigoCargo) {
        return cargoRepository.findById(codigoCargo);
    }

    @Transactional
    public Cargo crear(Cargo cargo) {
        validarCargo(cargo, false);
        cargo.setCodigoCargo(siguienteCodigoCargo());
        cargo.setPreestablecido(Boolean.FALSE);
        return cargoRepository.save(cargo);
    }

    @Transactional
    public Cargo actualizar(String codigoCargo, Cargo cargo) {
        if (estaVacio(codigoCargo)) {
            throw new IllegalArgumentException("Debe indicar el codigo del cargo.");
        }

        Cargo actual = cargoRepository.findById(codigoCargo.trim().toUpperCase())
                .orElseThrow(() -> new IllegalArgumentException("El cargo no existe."));
        if (esCargoProtegido(actual)) {
            throw new IllegalArgumentException("Los cargos Jefe de Departamento y Jefe de Proyecto no se pueden modificar.");
        }
        cargo.setCodigoCargo(actual.getCodigoCargo());
        cargo.setPreestablecido(actual.getPreestablecido());
        if (Boolean.TRUE.equals(actual.getPreestablecido())) {
            cargo.setCodigoDepartamento(actual.getCodigoDepartamento());
        }
        validarCargo(cargo, true);
        return cargoRepository.save(cargo);
    }

    @Transactional
    public void eliminar(String codigoCargo) {
        Cargo cargo = cargoRepository.findById(codigoCargo.trim().toUpperCase())
                .orElseThrow(() -> new IllegalArgumentException("El cargo no existe."));
        if (esCargoProtegido(cargo)) {
            throw new IllegalArgumentException("Los cargos Jefe de Departamento y Jefe de Proyecto no se pueden eliminar.");
        }
        empleadoRepository.quitarCargoAEmpleados(cargo.getCodigoCargo());
        cargoRepository.deleteById(cargo.getCodigoCargo());
    }

    @Transactional(readOnly = true)
    public long contarEmpleadosAsignados(String codigoCargo) {
        if (estaVacio(codigoCargo)) {
            return 0;
        }
        return empleadoRepository.countByCodigoCargo(codigoCargo.trim().toUpperCase());
    }

    @Transactional
    public void asegurarCargoJefeDepartamento(String codigoDepartamento) {
        if (estaVacio(codigoDepartamento)) {
            return;
        }

        String codigoNormalizado = codigoDepartamento.trim().toUpperCase();
        boolean existe = cargoRepository.findByCodigoDepartamentoOrderByDescripcionCargoAsc(codigoNormalizado)
                .stream()
                .anyMatch(cargo -> CARGO_JEFE_DEPARTAMENTO.equalsIgnoreCase(cargo.getDescripcionCargo()));
        if (existe) {
            return;
        }

        Cargo cargo = new Cargo();
        cargo.setCodigoCargo(siguienteCodigoCargo());
        cargo.setCodigoDepartamento(codigoNormalizado);
        cargo.setDescripcionCargo(CARGO_JEFE_DEPARTAMENTO);
        cargo.setPreestablecido(Boolean.TRUE);
        cargoRepository.save(cargo);
    }

    private void validarCargo(Cargo cargo, boolean actualizando) {
        if (cargo == null) {
            throw new IllegalArgumentException("Debe enviar la información del cargo.");
        }

        if (estaVacio(cargo.getCodigoDepartamento())) {
            throw new IllegalArgumentException("Debe seleccionar un departamento.");
        }

        if (estaVacio(cargo.getDescripcionCargo())) {
            throw new IllegalArgumentException("La descripción del cargo es obligatoria.");
        }

        cargo.setCodigoDepartamento(cargo.getCodigoDepartamento().trim().toUpperCase());
        cargo.setDescripcionCargo(cargo.getDescripcionCargo().trim());

        if (!departamentoRepository.existsById(cargo.getCodigoDepartamento())) {
            throw new IllegalArgumentException("El departamento seleccionado no existe.");
        }

        boolean duplicado = actualizando
                ? cargoRepository.existsByCodigoDepartamentoAndDescripcionCargoIgnoreCaseAndCodigoCargoNot(
                        cargo.getCodigoDepartamento(), cargo.getDescripcionCargo(), cargo.getCodigoCargo())
                : cargoRepository.existsByCodigoDepartamentoAndDescripcionCargoIgnoreCase(
                        cargo.getCodigoDepartamento(), cargo.getDescripcionCargo());
        if (duplicado) {
            throw new IllegalArgumentException("Ya existe un cargo con esa descripción en el departamento.");
        }
    }

    private String siguienteCodigoCargo() {
        int siguiente = cargoRepository.findTopByOrderByCodigoCargoDesc()
                .map(Cargo::getCodigoCargo)
                .map(codigo -> codigo.replaceAll("\\D", ""))
                .filter(numero -> !numero.isBlank())
                .map(Integer::parseInt)
                .map(numero -> numero + 1)
                .orElse(1);
        return "C" + String.format("%02d", siguiente);
    }

    private boolean estaVacio(String valor) {
        return valor == null || valor.trim().isEmpty();
    }

    private boolean esCargoProtegido(Cargo cargo) {
        if (cargo == null || cargo.getDescripcionCargo() == null) {
            return false;
        }
        return Boolean.TRUE.equals(cargo.getPreestablecido())
                || CARGO_JEFE_DEPARTAMENTO.equalsIgnoreCase(cargo.getDescripcionCargo())
                || CARGO_JEFE_PROYECTO.equalsIgnoreCase(cargo.getDescripcionCargo());
    }
}
