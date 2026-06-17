package edu.ec.monster.ORM_JAVA_GR02.servicio;

import edu.ec.monster.ORM_JAVA_GR02.modelo.Usuario;
import edu.ec.monster.ORM_JAVA_GR02.repository.UsuarioRepository;
import edu.ec.monster.ORM_JAVA_GR02.utils.SeguridadUtil;
import java.util.List;
import java.util.Optional;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
public class UsuarioServicio {

    private final UsuarioRepository usuarioRepository;

    public UsuarioServicio(UsuarioRepository usuarioRepository) {
        this.usuarioRepository = usuarioRepository;
    }

    public List<Usuario> listar() {
        return usuarioRepository.findAll();
    }

    public Optional<Usuario> buscarPorCodigo(String codigoUsuario) {
        return usuarioRepository.findByCodigoUsuario(codigoUsuario);
    }

    public Optional<Usuario> autenticar(String codigoUsuario, String password) {
        if (codigoUsuario == null || password == null) {
            return Optional.empty();
        }

        Optional<Usuario> usuarioEncontrado = usuarioRepository.findByCodigoUsuario(codigoUsuario.trim());
        if (usuarioEncontrado.isEmpty()) {
            return Optional.empty();
        }

        Usuario usuario = usuarioEncontrado.get();
        String passwordGuardado = usuario.getPassword();
        String passwordSha256 = SeguridadUtil.sha256(password);

        if (usuario.getEstado() == null || !"A".equalsIgnoreCase(usuario.getEstado().getCodigoEstado())) {
            return Optional.empty();
        }

        if (passwordSha256.equalsIgnoreCase(passwordGuardado)) {
            return Optional.of(usuario);
        }

        if (password.equals(passwordGuardado)) {
            usuario.setPassword(passwordSha256);
            usuarioRepository.save(usuario);
            return Optional.of(usuario);
        }

        return Optional.empty();
    }

    @Transactional(readOnly = true)
    public boolean puedeGestionarDepartamentos(String codigoUsuario) {
        if (codigoUsuario == null || codigoUsuario.trim().isEmpty()) {
            return false;
        }

        Optional<Usuario> usuarioEncontrado = usuarioRepository.findByCodigoUsuario(codigoUsuario.trim());
        if (usuarioEncontrado.isEmpty()) {
            return false;
        }

        Usuario usuario = usuarioEncontrado.get();
        if (usuario.getEstado() == null || !"A".equalsIgnoreCase(usuario.getEstado().getCodigoEstado())) {
            return false;
        }

        return usuario.getPerfiles().stream()
                .filter(usuarioPerfil -> usuarioPerfil.getFechaRetiro() == null)
                .anyMatch(usuarioPerfil -> usuarioPerfil.getPerfil() != null
                        && esPerfilRrhh(usuarioPerfil.getPerfil().getCodigoPerfil(),
                                usuarioPerfil.getPerfil().getDescripcionPerfil()));
    }

    private boolean esPerfilRrhh(String codigoPerfil, String descripcionPerfil) {
        return "P_RRHH".equalsIgnoreCase(codigoPerfil)
                || (descripcionPerfil != null && descripcionPerfil.toUpperCase().contains("RRHH"));
    }

    public Usuario guardar(Usuario usuario) {
        if (usuario.getPassword() != null && !SeguridadUtil.esSha256(usuario.getPassword())) {
            usuario.setPassword(SeguridadUtil.sha256(usuario.getPassword()));
        }

        return usuarioRepository.save(usuario);
    }

    public void eliminar(String codigoUsuario) {
        usuarioRepository.deleteById(codigoUsuario);
    }
}
