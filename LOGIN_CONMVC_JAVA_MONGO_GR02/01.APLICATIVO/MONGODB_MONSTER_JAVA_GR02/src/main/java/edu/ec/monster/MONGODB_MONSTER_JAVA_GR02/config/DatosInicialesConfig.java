package edu.ec.monster.MONGODB_MONSTER_JAVA_GR02.config;

import edu.ec.monster.MONGODB_MONSTER_JAVA_GR02.modelo.Usuario;
import edu.ec.monster.MONGODB_MONSTER_JAVA_GR02.repository.UsuarioRepository;
import edu.ec.monster.MONGODB_MONSTER_JAVA_GR02.utils.SeguridadUtil;
import java.util.Date;
import org.springframework.boot.CommandLineRunner;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class DatosInicialesConfig {

    /**
     * Siembra un usuario demo (admin / admin) solo si la coleccion "usuario"
     * esta vacia. Si Mongo no esta disponible al arrancar, no bloquea el inicio.
     */
    @Bean
    CommandLineRunner sembrarUsuarioDemo(UsuarioRepository usuarioRepository) {
        return args -> {
            try {
                if (usuarioRepository.count() > 0) {
                    return;
                }
                Usuario admin = new Usuario();
                admin.setCodigoUsuario("admin");
                admin.setPassword(SeguridadUtil.sha256("admin"));
                admin.setCodigoEmpleado("E01");
                admin.setCodigoEstado("A");
                admin.setDescripcionEstado("Activo");
                admin.setNombreEmpleado("Administrador Mongo");
                admin.setFechaCreacion(new Date());
                usuarioRepository.save(admin);
                System.out.println("[seed] Usuario demo creado: admin / admin");
            } catch (Exception ex) {
                System.out.println("[seed] No se pudo sembrar (Mongo no disponible): " + ex.getMessage());
            }
        };
    }
}
