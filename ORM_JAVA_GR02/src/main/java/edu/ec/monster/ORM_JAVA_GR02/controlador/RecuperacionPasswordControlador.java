package edu.ec.monster.ORM_JAVA_GR02.controlador;

import edu.ec.monster.ORM_JAVA_GR02.servicio.RecuperacionPasswordServicio;
import edu.ec.monster.ORM_JAVA_GR02.utils.SeguridadUtil;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class RecuperacionPasswordControlador {

    private final RecuperacionPasswordServicio recuperacionPasswordServicio;

    public RecuperacionPasswordControlador(RecuperacionPasswordServicio recuperacionPasswordServicio) {
        this.recuperacionPasswordServicio = recuperacionPasswordServicio;
    }

    @GetMapping("/recuperar-password")
    public String mostrarRecuperacion() {
        return "recuperar-password";
    }

    @PostMapping("/recuperar-password")
    public String solicitarRecuperacion(@RequestParam("correoRecuperacion") String correoRecuperacion,
            Model model) {
        boolean permitido = recuperacionPasswordServicio.solicitarRecuperacion(correoRecuperacion);
        if (!permitido) {
            model.addAttribute("error",
                    "Se han enviado demasiados enlaces de recuperación. Intenta nuevamente dentro de 5 horas.");
            return "recuperar-password";
        }

        model.addAttribute("mensaje",
                "Si el correo está registrado, enviaremos las instrucciones para restablecer tu contraseña.");
        return "recuperar-password";
    }

    @GetMapping("/restablecer-password")
    public String mostrarRestablecer(@RequestParam("token") String token, Model model) {
        model.addAttribute("token", token);
        model.addAttribute("tokenValido", recuperacionPasswordServicio.tokenValido(token));
        return "restablecer-password";
    }

    @PostMapping("/restablecer-password")
    public String restablecer(@RequestParam("token") String token,
            @RequestParam("password") String password,
            @RequestParam("confirmacion") String confirmacion,
            Model model) {
        boolean restablecido = recuperacionPasswordServicio.restablecerPassword(token, password, confirmacion);
        model.addAttribute("token", token);
        model.addAttribute("tokenValido", !restablecido && recuperacionPasswordServicio.tokenValido(token));
        model.addAttribute(restablecido ? "mensaje" : "error", restablecido
                ? "Tu contraseña fue actualizada. Ya puedes iniciar sesión."
                : "No se pudo restablecer la contraseña. Revisa que coincidan, que el enlace siga vigente y que cumpla los requisitos. "
                        + SeguridadUtil.REQUISITOS_PASSWORD);
        return "restablecer-password";
    }
}
