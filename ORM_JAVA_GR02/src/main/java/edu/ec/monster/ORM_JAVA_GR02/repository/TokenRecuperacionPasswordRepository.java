package edu.ec.monster.ORM_JAVA_GR02.repository;

import edu.ec.monster.ORM_JAVA_GR02.modelo.TokenRecuperacionPassword;
import java.time.LocalDateTime;
import java.util.Optional;
import org.springframework.data.jpa.repository.JpaRepository;

public interface TokenRecuperacionPasswordRepository extends JpaRepository<TokenRecuperacionPassword, Long> {

    Optional<TokenRecuperacionPassword> findByToken(String token);

    long countByUsuarioCodigoUsuarioAndFechaCreacionAfter(String codigoUsuario, LocalDateTime fechaCreacion);
}
