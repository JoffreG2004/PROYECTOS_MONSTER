package edu.ec.monster.ORM_JAVA_GR02.config;

import org.springframework.boot.CommandLineRunner;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.core.annotation.Order;

@Configuration
public class EsquemaRecuperacionConfig {

    @Bean
    @Order(0)
    CommandLineRunner prepararRecuperacionPassword(JdbcTemplate jdbcTemplate) {
        return args -> {
            crearColumnaCorreoRecuperacion(jdbcTemplate);
            crearTablaTokens(jdbcTemplate);
            asignarCorreoPruebaJoffre(jdbcTemplate);
        };
    }

    private void crearColumnaCorreoRecuperacion(JdbcTemplate jdbcTemplate) {
        Integer existe = jdbcTemplate.queryForObject("""
                SELECT COUNT(*)
                FROM INFORMATION_SCHEMA.COLUMNS
                WHERE TABLE_SCHEMA = DATABASE()
                  AND TABLE_NAME = 'usuario'
                  AND COLUMN_NAME = 'CorreoRecuperacion'
                """, Integer.class);

        if (existe != null && existe == 0) {
            jdbcTemplate.execute("""
                    ALTER TABLE usuario
                    ADD COLUMN CorreoRecuperacion VARCHAR(100) NULL
                    AFTER PieFirma
                    """);
        }
    }

    private void crearTablaTokens(JdbcTemplate jdbcTemplate) {
        jdbcTemplate.execute("""
                CREATE TABLE IF NOT EXISTS token_recuperacion_password (
                    Id BIGINT AUTO_INCREMENT PRIMARY KEY,
                    CodigoUsuario VARCHAR(20) NOT NULL,
                    Token VARCHAR(120) NOT NULL UNIQUE,
                    FechaExpiracion DATETIME NOT NULL,
                    Usado BOOLEAN NOT NULL DEFAULT FALSE,
                    FechaCreacion DATETIME NOT NULL,
                    INDEX idx_token_recuperacion_usuario (CodigoUsuario),
                    CONSTRAINT fk_token_recuperacion_usuario
                        FOREIGN KEY (CodigoUsuario) REFERENCES usuario(CodigoUsuario)
                )
                """);
    }

    private void asignarCorreoPruebaJoffre(JdbcTemplate jdbcTemplate) {
        jdbcTemplate.update("""
                UPDATE usuario u
                INNER JOIN empleado e ON e.CodigoEmpleado = u.CodigoEmpleado
                SET u.CorreoRecuperacion = 'joffregq2004@gmail.com'
                WHERE LOWER(CONCAT_WS(' ', e.PrimerNombre, e.SegundoNombre, e.Apellidos)) LIKE '%joffre%'
                  AND LOWER(CONCAT_WS(' ', e.PrimerNombre, e.SegundoNombre, e.Apellidos)) LIKE '%gomez%'
                """);
    }
}
