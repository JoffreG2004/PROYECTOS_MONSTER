package edu.ec.monster.ORM_JAVA_GR02.repository;

import edu.ec.monster.ORM_JAVA_GR02.modelo.Usuario;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

public interface UsuarioRepository extends JpaRepository<Usuario, String> {

    Optional<Usuario> findByCodigoUsuario(String codigoUsuario);

    Optional<Usuario> findByCorreoRecuperacionIgnoreCase(String correoRecuperacion);

    boolean existsByEmpleadoCodigoEmpleado(String codigoEmpleado);

    @Query("""
            select count(u) > 0
            from Usuario u
            join u.perfiles up
            join up.perfil p
            where u.empleado.codigoEmpleado = :codigoEmpleado
              and u.estado.codigoEstado = 'A'
              and up.fechaRetiro is null
              and (upper(p.codigoPerfil) = 'P_RRHH' or upper(p.descripcionPerfil) like '%RRHH%')
            """)
    boolean empleadoTienePerfilRrhhActivo(@Param("codigoEmpleado") String codigoEmpleado);
}
