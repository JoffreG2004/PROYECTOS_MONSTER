package edu.ec.monster.ORM_JAVA_GR02.config;

import edu.ec.monster.ORM_JAVA_GR02.modelo.Empleado;
import edu.ec.monster.ORM_JAVA_GR02.modelo.Estado;
import edu.ec.monster.ORM_JAVA_GR02.modelo.Perfil;
import edu.ec.monster.ORM_JAVA_GR02.modelo.UsuPer;
import edu.ec.monster.ORM_JAVA_GR02.modelo.UsuPerId;
import edu.ec.monster.ORM_JAVA_GR02.modelo.Usuario;
import edu.ec.monster.ORM_JAVA_GR02.repository.EmpleadoRepository;
import edu.ec.monster.ORM_JAVA_GR02.repository.EstadoRepository;
import edu.ec.monster.ORM_JAVA_GR02.repository.PerfilRepository;
import edu.ec.monster.ORM_JAVA_GR02.repository.UsuPerRepository;
import edu.ec.monster.ORM_JAVA_GR02.repository.UsuarioRepository;
import edu.ec.monster.ORM_JAVA_GR02.utils.SeguridadUtil;
import java.time.LocalDate;
import java.util.Comparator;
import java.util.List;
import java.util.Optional;
import org.springframework.boot.CommandLineRunner;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.core.annotation.Order;
import org.springframework.transaction.annotation.Transactional;

@Configuration
public class DatosInicialesConfig {

    private static final String PASSWORD_INICIAL = "1234";

    @Bean
    @Order(1)
    CommandLineRunner crearUsuariosPorEmpleado(EmpleadoRepository empleadoRepository,
            EstadoRepository estadoRepository,
            PerfilRepository perfilRepository,
            UsuarioRepository usuarioRepository,
            UsuPerRepository usuPerRepository) {
        return args -> crearUsuariosFaltantes(empleadoRepository, estadoRepository, perfilRepository,
                usuarioRepository, usuPerRepository);
    }

    @Transactional
    void crearUsuariosFaltantes(EmpleadoRepository empleadoRepository,
            EstadoRepository estadoRepository,
            PerfilRepository perfilRepository,
            UsuarioRepository usuarioRepository,
            UsuPerRepository usuPerRepository) {
        Optional<Estado> estadoActivo = estadoRepository.findById("A");
        if (estadoActivo.isEmpty()) {
            return;
        }

        List<Empleado> empleados = empleadoRepository.findAll().stream()
                .filter(empleado -> empleado.getCodigoEmpleado() != null && !empleado.getCodigoEmpleado().isBlank())
                .sorted(Comparator.comparing(Empleado::getCodigoEmpleado))
                .toList();
        Optional<Perfil> perfilRrhh = buscarPerfilRrhh(perfilRepository.findAll());
        boolean rrhhAsignado = usuPerRepository.findAll().stream()
                .filter(usuarioPerfil -> usuarioPerfil.getFechaRetiro() == null)
                .anyMatch(usuarioPerfil -> esPerfilRrhh(usuarioPerfil.getPerfil()));

        for (Empleado empleado : empleados) {
            String codigoEmpleado = empleado.getCodigoEmpleado();
            if (usuarioRepository.existsByEmpleadoCodigoEmpleado(codigoEmpleado)
                    || usuarioRepository.existsById(codigoEmpleado)) {
                continue;
            }

            Usuario usuario = new Usuario();
            usuario.setCodigoUsuario(codigoEmpleado);
            usuario.setPassword(SeguridadUtil.sha256(PASSWORD_INICIAL));
            usuario.setFechaCreacion(LocalDate.now());
            usuario.setFechaModificacion(LocalDate.now());
            usuario.setPieFirma("Usuario de " + codigoEmpleado);
            if (esJoffreGomez(empleado)) {
                usuario.setCorreoRecuperacion("joffregq2004@gmail.com");
            }
            usuario.setEmpleado(empleado);
            usuario.setEstado(estadoActivo.get());
            usuarioRepository.save(usuario);

            if (!rrhhAsignado && perfilRrhh.isPresent()) {
                asignarPerfilRrhh(usuario, perfilRrhh.get(), usuPerRepository);
                rrhhAsignado = true;
            }
        }
    }

    private Optional<Perfil> buscarPerfilRrhh(List<Perfil> perfiles) {
        return perfiles.stream()
                .filter(this::esPerfilRrhh)
                .findFirst();
    }

    private boolean esPerfilRrhh(Perfil perfil) {
        if (perfil == null) {
            return false;
        }

        return "P_RRHH".equalsIgnoreCase(perfil.getCodigoPerfil())
                || (perfil.getDescripcionPerfil() != null
                        && perfil.getDescripcionPerfil().toUpperCase().contains("RRHH"));
    }

    private void asignarPerfilRrhh(Usuario usuario, Perfil perfil, UsuPerRepository usuPerRepository) {
        UsuPerId id = new UsuPerId(usuario.getCodigoUsuario(), perfil.getCodigoPerfil());
        if (usuPerRepository.existsById(id)) {
            return;
        }

        UsuPer usuarioPerfil = new UsuPer();
        usuarioPerfil.setId(id);
        usuarioPerfil.setUsuario(usuario);
        usuarioPerfil.setPerfil(perfil);
        usuarioPerfil.setFechaAsignacion(LocalDate.now());
        usuPerRepository.save(usuarioPerfil);
    }

    private boolean esJoffreGomez(Empleado empleado) {
        String nombreCompleto = String.join(" ",
                empleado.getPrimerNombre() == null ? "" : empleado.getPrimerNombre(),
                empleado.getSegundoNombre() == null ? "" : empleado.getSegundoNombre(),
                empleado.getApellidos() == null ? "" : empleado.getApellidos()).toLowerCase();
        return nombreCompleto.contains("joffre") && nombreCompleto.contains("gomez");
    }
}
