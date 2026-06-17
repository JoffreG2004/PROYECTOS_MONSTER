package edu.ec.monster.ORM_JAVA_GR02.repository;

import edu.ec.monster.ORM_JAVA_GR02.modelo.Departamento;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;

public interface DepartamentoRepository extends JpaRepository<Departamento, String> {

    boolean existsByNumeroDepartamento(Integer numeroDepartamento);

    boolean existsByNumeroDepartamentoAndCodigoDepartamentoNot(Integer numeroDepartamento, String codigoDepartamento);

    boolean existsByCodigoEmpleadoJefe(String codigoEmpleadoJefe);

    boolean existsByCodigoEmpleadoJefeAndCodigoDepartamentoNot(String codigoEmpleadoJefe, String codigoDepartamento);

    Optional<Departamento> findTopByOrderByCodigoDepartamentoDesc();

    Optional<Departamento> findTopByOrderByNumeroDepartamentoDesc();
}
