package edu.ec.monster.MONGODB_MONSTER_JAVA_GR02.servicio;

import edu.ec.monster.MONGODB_MONSTER_JAVA_GR02.modelo.Usuario;
import edu.ec.monster.MONGODB_MONSTER_JAVA_GR02.repository.UsuarioRepository;
import edu.ec.monster.MONGODB_MONSTER_JAVA_GR02.utils.SeguridadUtil;
import java.util.Optional;
import org.springframework.stereotype.Service;

@Service
public class UsuarioServicio {

    private final UsuarioRepository usuarioRepository;

    public UsuarioServicio(UsuarioRepository usuarioRepository) {
        this.usuarioRepository = usuarioRepository;
    }

    public Optional<Usuario> buscarPorCodigo(String codigoUsuario) {
        if (codigoUsuario == null) {
            return Optional.empty();
        }
        return usuarioRepository.findById(codigoUsuario.trim());
    }

    public Optional<Usuario> autenticar(String codigoUsuario, String password) {
        if (codigoUsuario == null || password == null) {
            return Optional.empty();
        }

        Optional<Usuario> usuarioEncontrado = usuarioRepository.findById(codigoUsuario.trim());
        if (usuarioEncontrado.isEmpty()) {
            return Optional.empty();
        }

        Usuario usuario = usuarioEncontrado.get();

        // El usuario debe estar Activo ('A').
        if (usuario.getCodigoEstado() == null || !"A".equalsIgnoreCase(usuario.getCodigoEstado())) {
            return Optional.empty();
        }

        String passwordGuardado = usuario.getPassword();
        String passwordSha256 = SeguridadUtil.sha256(password);

        if (passwordSha256.equalsIgnoreCase(passwordGuardado)) {
            return Optional.of(usuario);
        }

        // Compatibilidad: si la clave estaba en texto plano, se migra a SHA-256.
        if (password.equals(passwordGuardado)) {
            usuario.setPassword(passwordSha256);
            usuarioRepository.save(usuario);
            return Optional.of(usuario);
        }

        return Optional.empty();
    }

    /**
     * Login-only: el resto de modulos (Empleados, Departamentos, Cargos) es
     * "Proximamente", por eso ningun usuario gestiona departamentos todavia.
     */
    public boolean puedeGestionarDepartamentos(String codigoUsuario) {
        return false;
    }
}
