package edu.ec.monster.MONGODB_MONSTER_JAVA_GR02.controlador;

import edu.ec.monster.MONGODB_MONSTER_JAVA_GR02.modelo.Usuario;
import edu.ec.monster.MONGODB_MONSTER_JAVA_GR02.servicio.UsuarioServicio;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class LoginControlador {

    private final UsuarioServicio usuarioServicio;

    public LoginControlador(UsuarioServicio usuarioServicio) {
        this.usuarioServicio = usuarioServicio;
    }

    @GetMapping({"/", "/login"})
    public String mostrarLogin() {
        return "login";
    }

    @PostMapping("/login")
    public String iniciarSesion(@RequestParam("codigoUsuario") String codigoUsuario,
            @RequestParam("password") String password,
            HttpSession session,
            Model model) {

        try {
            return usuarioServicio.autenticar(codigoUsuario, password)
                    .map(usuario -> iniciarSesionExitosa(usuario, session))
                    .orElseGet(() -> {
                        model.addAttribute("error", "Usuario o contrasena incorrectos");
                        model.addAttribute("codigoUsuario", codigoUsuario);
                        return "login";
                    });
        } catch (Exception ex) {
            model.addAttribute("error", "No se pudo conectar con MongoDB: " + ex.getMessage());
            model.addAttribute("codigoUsuario", codigoUsuario);
            return "login";
        }
    }

    @GetMapping("/inicio")
    public String inicio(HttpSession session, Model model) {
        Object codigoUsuario = session.getAttribute("codigoUsuario");
        if (codigoUsuario == null) {
            return "redirect:/login";
        }

        model.addAttribute("codigoUsuario", codigoUsuario.toString());
        model.addAttribute("puedeGestionarDepartamentos",
                usuarioServicio.puedeGestionarDepartamentos(codigoUsuario.toString()));

        return "inicio";
    }

    @GetMapping("/logout")
    public String cerrarSesion(HttpSession session) {
        session.invalidate();
        return "redirect:/login?logout";
    }

    private String iniciarSesionExitosa(Usuario usuario, HttpSession session) {
        session.setAttribute("usuarioAutenticado", usuario);
        session.setAttribute("codigoUsuario", usuario.getCodigoUsuario());
        return "login-exitoso";
    }
}
