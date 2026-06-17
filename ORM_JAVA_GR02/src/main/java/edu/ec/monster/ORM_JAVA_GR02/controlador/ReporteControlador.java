package edu.ec.monster.ORM_JAVA_GR02.controlador;

import edu.ec.monster.ORM_JAVA_GR02.reporte.ExcelExportador;
import edu.ec.monster.ORM_JAVA_GR02.reporte.PdfExportador;
import edu.ec.monster.ORM_JAVA_GR02.servicio.ReporteServicio;
import edu.ec.monster.ORM_JAVA_GR02.servicio.UsuarioServicio;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;

import java.util.Map;

@Controller
@RequestMapping("/reportes")
public class ReporteControlador {

    private final ReporteServicio reporteServicio;
    private final UsuarioServicio usuarioServicio;

    public ReporteControlador(ReporteServicio reporteServicio, UsuarioServicio usuarioServicio) {
        this.reporteServicio = reporteServicio;
        this.usuarioServicio = usuarioServicio;
    }

    @GetMapping
    public String mostrarReportes(HttpSession session, Model model) {
        Object codigoUsuario = session.getAttribute("codigoUsuario");
        if (codigoUsuario == null) return "redirect:/login";

        model.addAttribute("codigoUsuario", codigoUsuario.toString());
        model.addAttribute("puedeGestionarDepartamentos",
                usuarioServicio.puedeGestionarDepartamentos(codigoUsuario.toString()));
        return "reportes";
    }

    @GetMapping("/estadisticas")
    @ResponseBody
    public Map<String, Object> estadisticas(HttpSession session, HttpServletResponse response) {
        if (session.getAttribute("codigoUsuario") == null) {
            response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
            return Map.of("error", "No autorizado");
        }
        return reporteServicio.obtenerEstadisticas();
    }

    @GetMapping("/{tipo}/excel")
    public void descargarExcel(@PathVariable String tipo,
                               HttpSession session,
                               HttpServletResponse response) throws Exception {
        if (session.getAttribute("codigoUsuario") == null) {
            response.sendRedirect("/login");
            return;
        }

        byte[] datos;
        String nombreArchivo;

        switch (tipo) {
            case "empleados":
                datos = ExcelExportador.exportarEmpleados(
                        reporteServicio.obtenerTodosEmpleados(), reporteServicio);
                nombreArchivo = "Monster_Empleados.xlsx";
                break;
            case "departamentos":
                datos = ExcelExportador.exportarDepartamentos(
                        reporteServicio.obtenerTodosDepartamentos(), reporteServicio);
                nombreArchivo = "Monster_Departamentos.xlsx";
                break;
            case "cargos":
                datos = ExcelExportador.exportarCargos(
                        reporteServicio.obtenerTodosCargos(), reporteServicio);
                nombreArchivo = "Monster_Cargos.xlsx";
                break;
            default:
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
                return;
        }

        response.setContentType("application/vnd.openxmlformats-officedocument.spreadsheetml.sheet");
        response.setHeader("Content-Disposition", "attachment; filename=\"" + nombreArchivo + "\"");
        response.getOutputStream().write(datos);
        response.getOutputStream().flush();
    }

    @GetMapping("/{tipo}/pdf")
    public void descargarPdf(@PathVariable String tipo,
                             HttpSession session,
                             HttpServletResponse response) throws Exception {
        if (session.getAttribute("codigoUsuario") == null) {
            response.sendRedirect("/login");
            return;
        }

        byte[] datos;
        String nombreArchivo;

        switch (tipo) {
            case "empleados":
                datos = PdfExportador.exportarEmpleados(
                        reporteServicio.obtenerTodosEmpleados(), reporteServicio);
                nombreArchivo = "Monster_Empleados.pdf";
                break;
            case "departamentos":
                datos = PdfExportador.exportarDepartamentos(
                        reporteServicio.obtenerTodosDepartamentos(), reporteServicio);
                nombreArchivo = "Monster_Departamentos.pdf";
                break;
            case "cargos":
                datos = PdfExportador.exportarCargos(
                        reporteServicio.obtenerTodosCargos(), reporteServicio);
                nombreArchivo = "Monster_Cargos.pdf";
                break;
            default:
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
                return;
        }

        response.setContentType("application/pdf");
        response.setHeader("Content-Disposition", "attachment; filename=\"" + nombreArchivo + "\"");
        response.getOutputStream().write(datos);
        response.getOutputStream().flush();
    }
}
