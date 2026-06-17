package edu.ec.monster.ORM_JAVA_GR02.repository;

import edu.ec.monster.ORM_JAVA_GR02.modelo.Cargo;
import java.util.List;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;

public interface CargoRepository extends JpaRepository<Cargo, String> {

    List<Cargo> findByCodigoDepartamentoOrderByDescripcionCargoAsc(String codigoDepartamento);

    boolean existsByCodigoDepartamentoAndDescripcionCargoIgnoreCase(String codigoDepartamento, String descripcionCargo);

    boolean existsByCodigoDepartamentoAndDescripcionCargoIgnoreCaseAndCodigoCargoNot(
            String codigoDepartamento,
            String descripcionCargo,
            String codigoCargo);

    Optional<Cargo> findTopByOrderByCodigoCargoDesc();
}
