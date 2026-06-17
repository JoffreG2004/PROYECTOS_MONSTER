package edu.ec.monster.ORM_JAVA_GR02.repository;

import edu.ec.monster.ORM_JAVA_GR02.modelo.Empleado;
import java.util.Optional;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

public interface EmpleadoRepository extends JpaRepository<Empleado, String> {

    long countByCodigoCargo(String codigoCargo);

    Optional<Empleado> findTopByOrderByCodigoEmpleadoDesc();

    @Modifying
    @Query("update Empleado e set e.codigoCargo = null where e.codigoCargo = :codigoCargo")
    int quitarCargoAEmpleados(@Param("codigoCargo") String codigoCargo);
}
