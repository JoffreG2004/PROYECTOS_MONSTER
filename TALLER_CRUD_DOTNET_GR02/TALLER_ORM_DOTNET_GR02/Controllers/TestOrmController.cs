using System;
using System.Linq;
using System.Net;
using System.Text;
using System.Web.Mvc;

namespace PRY_MONSTER_DOTNET_GR02.Controllers
{
    public class TestOrmController : Controller
    {
        public ActionResult Index()
        {
            var html = new StringBuilder();
            html.Append("<!DOCTYPE html><html><head><meta charset='utf-8'><title>Prueba ORM</title></head><body>");

            try
            {
                using (var context = new bd_monster_gr02Entities())
                {
                    var usuarios = context.usuario
                        .Include("empleado")
                        .Include("estado")
                        .Include("usuper.perfil")
                        .ToList();

                    html.Append("<h1>Prueba ORM con Entity Framework EDMX</h1>");
                    html.Append("<p>Total usuarios: ").Append(usuarios.Count).Append("</p>");
                    html.Append("<table border='1' cellpadding='6' cellspacing='0'>");
                    html.Append("<tr><th>Codigo usuario</th><th>Empleado asociado</th><th>Estado</th><th>Perfiles</th></tr>");

                    foreach (var usuario in usuarios)
                    {
                        var empleado = usuario.empleado == null
                            ? "Sin empleado"
                            : usuario.empleado.CodigoEmpleado + " - " + usuario.empleado.Nombres + " " + usuario.empleado.Apellidos;

                        var estado = usuario.estado == null
                            ? "Sin estado"
                            : usuario.estado.CodigoEstado + " - " + usuario.estado.DescripcionEstado;

                        var perfiles = usuario.usuper == null || !usuario.usuper.Any()
                            ? "Sin perfiles"
                            : string.Join(", ", usuario.usuper
                                .Where(up => up.perfil != null)
                                .Select(up => up.perfil.CodigoPerfil + " - " + up.perfil.DescripcionPerfil));

                        html.Append("<tr>");
                        html.Append("<td>").Append(Encode(usuario.CodigoUsuario)).Append("</td>");
                        html.Append("<td>").Append(Encode(empleado)).Append("</td>");
                        html.Append("<td>").Append(Encode(estado)).Append("</td>");
                        html.Append("<td>").Append(Encode(perfiles)).Append("</td>");
                        html.Append("</tr>");
                    }

                    html.Append("</table>");
                }
            }
            catch (Exception ex)
            {
                html.Append("<h2>Error al probar ORM</h2>");
                html.Append("<pre>").Append(Encode(ex.ToString())).Append("</pre>");
            }

            html.Append("</body></html>");
            return Content(html.ToString(), "text/html");
        }

        private static string Encode(string value)
        {
            return WebUtility.HtmlEncode(value ?? string.Empty);
        }
    }
}
