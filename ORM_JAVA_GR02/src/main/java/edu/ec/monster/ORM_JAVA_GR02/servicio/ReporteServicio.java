package edu.ec.monster.ORM_JAVA_GR02.servicio;

import edu.ec.monster.ORM_JAVA_GR02.modelo.Cargo;
import edu.ec.monster.ORM_JAVA_GR02.modelo.Departamento;
import edu.ec.monster.ORM_JAVA_GR02.modelo.Empleado;
import edu.ec.monster.ORM_JAVA_GR02.repository.CargoRepository;
import edu.ec.monster.ORM_JAVA_GR02.repository.DepartamentoRepository;
import edu.ec.monster.ORM_JAVA_GR02.repository.EmpleadoRepository;
import org.springframework.stereotype.Service;

import java.util.*;
import java.util.stream.Collectors;

@Service
public class ReporteServicio {

    private final EmpleadoRepository empleadoRepo;
    private final DepartamentoRepository departamentoRepo;
    private final CargoRepository cargoRepo;

    public ReporteServicio(EmpleadoRepository empleadoRepo,
                           DepartamentoRepository departamentoRepo,
                           CargoRepository cargoRepo) {
        this.empleadoRepo = empleadoRepo;
        this.departamentoRepo = departamentoRepo;
        this.cargoRepo = cargoRepo;
    }

    public List<Empleado> obtenerTodosEmpleados() {
        return empleadoRepo.findAll();
    }

    public List<Departamento> obtenerTodosDepartamentos() {
        return departamentoRepo.findAll();
    }

    public List<Cargo> obtenerTodosCargos() {
        return cargoRepo.findAll();
    }

    public Map<String, Object> obtenerEstadisticas() {
        List<Empleado> empleados = empleadoRepo.findAll();
        List<Departamento> departamentos = departamentoRepo.findAll();
        List<Cargo> cargos = cargoRepo.findAll();

        Map<String, Long> empleadosPorDepto = empleados.stream()
                .filter(e -> e.getCodigoDepartamento() != null && !e.getCodigoDepartamento().isBlank())
                .collect(Collectors.groupingBy(Empleado::getCodigoDepartamento, Collectors.counting()));

        Map<String, Long> cargosPorDepto = cargos.stream()
                .filter(c -> c.getCodigoDepartamento() != null && !c.getCodigoDepartamento().isBlank())
                .collect(Collectors.groupingBy(Cargo::getCodigoDepartamento, Collectors.counting()));

        long sinDepartamento = empleados.stream()
                .filter(e -> e.getCodigoDepartamento() == null || e.getCodigoDepartamento().isBlank())
                .count();

        List<String> labelsDepto = new ArrayList<>();
        List<Long> dataEmpleados = new ArrayList<>();
        List<Long> dataCargos = new ArrayList<>();

        for (Departamento d : departamentos) {
            labelsDepto.add(d.getNombreDepartamento());
            dataEmpleados.add(empleadosPorDepto.getOrDefault(d.getCodigoDepartamento(), 0L));
            dataCargos.add(cargosPorDepto.getOrDefault(d.getCodigoDepartamento(), 0L));
        }

        Map<String, Object> stats = new LinkedHashMap<>();
        stats.put("totalEmpleados", empleados.size());
        stats.put("totalDepartamentos", departamentos.size());
        stats.put("totalCargos", cargos.size());
        stats.put("sinDepartamento", sinDepartamento);
        stats.put("labelsDepto", labelsDepto);
        stats.put("dataEmpleados", dataEmpleados);
        stats.put("dataCargos", dataCargos);
        return stats;
    }

    public String nombreDepartamento(String codigo) {
        if (codigo == null || codigo.isBlank()) return "Sin asignar";
        return departamentoRepo.findById(codigo)
                .map(Departamento::getNombreDepartamento)
                .orElse("Sin asignar");
    }

    public String nombreCargo(String codigo) {
        if (codigo == null || codigo.isBlank()) return "Sin asignar";
        return cargoRepo.findById(codigo)
                .map(Cargo::getDescripcionCargo)
                .orElse("Sin asignar");
    }

    public String nombreEmpleado(String codigo) {
        if (codigo == null || codigo.isBlank()) return "Sin asignar";
        return empleadoRepo.findById(codigo)
                .map(e -> (e.getApellidos() + " " + e.getPrimerNombre()).trim())
                .orElse("Sin asignar");
    }
}
