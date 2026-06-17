package edu.ec.monster.ORM_JAVA_GR02.servicio;

import edu.ec.monster.ORM_JAVA_GR02.modelo.TokenRecuperacionPassword;
import edu.ec.monster.ORM_JAVA_GR02.modelo.Usuario;
import edu.ec.monster.ORM_JAVA_GR02.repository.TokenRecuperacionPasswordRepository;
import edu.ec.monster.ORM_JAVA_GR02.repository.UsuarioRepository;
import edu.ec.monster.ORM_JAVA_GR02.utils.SeguridadUtil;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.Optional;
import java.util.UUID;
import org.springframework.beans.factory.ObjectProvider;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.core.io.ClassPathResource;
import org.springframework.mail.MailException;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.mail.javamail.MimeMessageHelper;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.servlet.support.ServletUriComponentsBuilder;

import jakarta.mail.MessagingException;
import jakarta.mail.internet.MimeMessage;

@Service
public class RecuperacionPasswordServicio {

    private static final int MINUTOS_VIGENCIA = 30;
    private static final int MAX_TOKENS_VENTANA = 5;
    private static final int HORAS_VENTANA = 5;

    private final UsuarioRepository usuarioRepository;
    private final TokenRecuperacionPasswordRepository tokenRepository;
    private final JavaMailSender mailSender;

    @Value("${spring.mail.username:}")
    private String correoEmisor;

    public RecuperacionPasswordServicio(UsuarioRepository usuarioRepository,
            TokenRecuperacionPasswordRepository tokenRepository,
            ObjectProvider<JavaMailSender> mailSenderProvider) {
        this.usuarioRepository = usuarioRepository;
        this.tokenRepository = tokenRepository;
        this.mailSender = mailSenderProvider.getIfAvailable();
    }

    @Transactional
    public boolean solicitarRecuperacion(String correoRecuperacion) {
        if (correoRecuperacion == null || correoRecuperacion.trim().isEmpty()) {
            return true;
        }

        Optional<Usuario> usuarioEncontrado = usuarioRepository
                .findByCorreoRecuperacionIgnoreCase(correoRecuperacion.trim());
        if (usuarioEncontrado.isEmpty()) {
            return true;
        }

        Usuario usuario = usuarioEncontrado.get();
        if (usuario.getEstado() == null || !"A".equalsIgnoreCase(usuario.getEstado().getCodigoEstado())) {
            return true;
        }

        long tokensGenerados = tokenRepository.countByUsuarioCodigoUsuarioAndFechaCreacionAfter(
                usuario.getCodigoUsuario(),
                LocalDateTime.now().minusHours(HORAS_VENTANA));
        if (tokensGenerados >= MAX_TOKENS_VENTANA) {
            return false;
        }

        TokenRecuperacionPassword token = new TokenRecuperacionPassword();
        token.setUsuario(usuario);
        token.setToken(UUID.randomUUID().toString().replace("-", "") + UUID.randomUUID().toString().replace("-", ""));
        token.setFechaCreacion(LocalDateTime.now());
        token.setFechaExpiracion(LocalDateTime.now().plusMinutes(MINUTOS_VIGENCIA));
        token.setUsado(false);
        tokenRepository.save(token);

        enviarCorreo(usuario.getCorreoRecuperacion(), construirEnlace(token.getToken()));
        return true;
    }

    @Transactional(readOnly = true)
    public boolean tokenValido(String token) {
        return buscarTokenValido(token).isPresent();
    }

    @Transactional
    public boolean restablecerPassword(String token, String password, String confirmacion) {
        if (!SeguridadUtil.esPasswordFuerte(password) || !password.equals(confirmacion)) {
            return false;
        }

        Optional<TokenRecuperacionPassword> tokenEncontrado = buscarTokenValido(token);
        if (tokenEncontrado.isEmpty()) {
            return false;
        }

        TokenRecuperacionPassword tokenRecuperacion = tokenEncontrado.get();
        Usuario usuario = tokenRecuperacion.getUsuario();
        usuario.setPassword(SeguridadUtil.sha256(password));
        usuario.setFechaModificacion(LocalDate.now());
        tokenRecuperacion.setUsado(true);
        usuarioRepository.save(usuario);
        tokenRepository.save(tokenRecuperacion);
        return true;
    }

    private Optional<TokenRecuperacionPassword> buscarTokenValido(String token) {
        if (token == null || token.trim().isEmpty()) {
            return Optional.empty();
        }

        return tokenRepository.findByToken(token.trim())
                .filter(item -> !Boolean.TRUE.equals(item.getUsado()))
                .filter(item -> item.getFechaExpiracion() != null
                        && item.getFechaExpiracion().isAfter(LocalDateTime.now()))
                .filter(item -> item.getUsuario() != null);
    }

    private String construirEnlace(String token) {
        return ServletUriComponentsBuilder.fromCurrentContextPath()
                .path("/restablecer-password")
                .queryParam("token", token)
                .toUriString();
    }

    private void enviarCorreo(String destino, String enlace) {
        if (mailSender == null || correoEmisor == null || correoEmisor.isBlank()) {
            System.out.println("Enlace de recuperación para " + destino + ": " + enlace);
            return;
        }

        try {
            MimeMessage mensaje = mailSender.createMimeMessage();
            MimeMessageHelper helper = new MimeMessageHelper(mensaje, true, "UTF-8");
            helper.setFrom(correoEmisor);
            helper.setTo(destino);
            helper.setSubject("Recuperación de contraseña - MONSTER");
            helper.setText(construirCorreoHtml(enlace), true);
            helper.addInline("monsterLogo", new ClassPathResource("static/img/monster-logo.png"));
            mailSender.send(mensaje);
        } catch (MailException | MessagingException ex) {
            System.out.println("No se pudo enviar correo. Enlace de recuperación para " + destino + ": " + enlace);
        }
    }

    private String construirCorreoHtml(String enlace) {
        return """
                <!DOCTYPE html>
                <html lang="es">
                <head>
                    <meta charset="UTF-8">
                    <meta name="viewport" content="width=device-width, initial-scale=1.0">
                <title>Recuperación de contraseña</title>
                </head>
                <body style="margin:0;padding:0;background:#ece9e3;font-family:Segoe UI,Arial,sans-serif;color:#202526;">
                    <table role="presentation" width="100%" cellspacing="0" cellpadding="0" style="background:#ece9e3;padding:34px 12px;">
                        <tr>
                            <td align="center">
                                <table role="presentation" width="100%" cellspacing="0" cellpadding="0" style="max-width:590px;background:#ffffff;border:1px solid #dedbd5;border-radius:8px;overflow:hidden;box-shadow:0 18px 42px rgba(32,37,38,0.16);">
                                    <tr>
                                        <td style="background:#073a40;padding:26px 30px;color:#ffffff;border-bottom:4px solid #a69076;">
                                            <table role="presentation" width="100%" cellspacing="0" cellpadding="0">
                                                <tr>
                                                    <td style="width:58px;vertical-align:middle;">
                                                        <span style="display:inline-block;background:rgba(255,255,255,0.10);border:1px solid rgba(255,255,255,0.24);border-radius:8px;padding:9px;">
                                                            <img src="cid:monsterLogo" width="36" height="36" alt="MONSTER" style="display:block;border:0;object-fit:contain;">
                                                        </span>
                                                    </td>
                                                    <td style="vertical-align:middle;">
                                                        <div style="font-size:24px;font-weight:900;letter-spacing:2px;line-height:1;">MONSTER</div>
                                                        <div style="color:#cbb69b;font-size:12px;font-weight:800;letter-spacing:2px;margin-top:7px;text-transform:uppercase;">Seguridad de cuenta</div>
                                                    </td>
                                                </tr>
                                            </table>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td style="padding:34px 32px 30px;">
                                            <div style="display:inline-block;background:#e7f0ee;border:1px solid #c9dbd7;border-radius:999px;color:#073a40;font-size:12px;font-weight:800;letter-spacing:1px;padding:7px 12px;text-transform:uppercase;margin-bottom:18px;">
                                                Recuperación de contraseña
                                            </div>
                                            <h1 style="margin:0 0 12px;color:#073a40;font-size:26px;line-height:1.2;">Restablece tu acceso</h1>
                                            <p style="margin:0 0 18px;line-height:1.65;color:#5f5d58;font-size:15px;">
                                                Recibimos una solicitud para cambiar la contraseña de tu cuenta. Usa el botón de abajo para crear una nueva.
                                            </p>
                                            <p style="margin:0 0 26px;line-height:1.65;color:#5f5d58;font-size:15px;">
                                                Este enlace vence en <strong>""" + MINUTOS_VIGENCIA + """
                                                minutos</strong>. Si no solicitaste este cambio, puedes ignorar este correo.
                                            </p>
                                            <a href=\"""" + enlace + """
                                            " style="display:inline-block;background:#073a40;color:#ffffff;text-decoration:none;font-weight:900;padding:14px 22px;border-radius:8px;letter-spacing:.4px;">
                                                Restablecer contraseña
                                            </a>
                                            <table role="presentation" width="100%" cellspacing="0" cellpadding="0" style="margin-top:28px;background:#f7f6f3;border:1px solid #dedbd5;border-radius:8px;">
                                                <tr>
                                                    <td style="padding:14px 16px;color:#5f5d58;font-size:13px;line-height:1.55;">
                                                        <strong style="color:#073a40;">Tip de seguridad:</strong>
                                                        MONSTER nunca te pedirá tu contraseña por correo. Este enlace solo sirve una vez.
                                                    </td>
                                                </tr>
                                            </table>
                                            <p style="margin:24px 0 0;font-size:12px;line-height:1.6;color:#817e78;">
                                                Si el botón no funciona, copia y pega este enlace en tu navegador:<br>
                                                <span style="word-break:break-all;color:#073a40;">""" + enlace + """
                                                </span>
                                            </p>
                                        </td>
                                    </tr>
                                    <tr>
                                        <td style="background:#f2f0eb;border-top:1px solid #dedbd5;padding:16px 30px;color:#7d7a75;font-size:12px;text-align:center;">
                                            Monster Enterprise
                                        </td>
                                    </tr>
                                </table>
                            </td>
                        </tr>
                    </table>
                </body>
                </html>
                """;
    }
}
