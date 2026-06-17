using System;
using System.Linq;
using System.Net;
using System.Text;
using System.Web.Mvc;

namespace PRY_MONSTER_DOTNET_GR02.Controllers
{
    public class LoginTestController : Controller
    {
        [HttpGet]
        public ActionResult Index()
        {
            return Content(Formulario(null, null, null), "text/html");
        }

        [HttpPost]
        public ActionResult Index(string codigoUsuario, string password)
        {
            var html = new StringBuilder();
            html.Append(Formulario(codigoUsuario, password, null));

            try
            {
                using (var context = new bd_monster_gr02Entities())
                {
                    var usuario = context.usuario
                        .Include("estado")
                        .Include("empleado")
                        .Include("usuper.perfil")
                        .FirstOrDefault(u => u.CodigoUsuario == codigoUsuario);

                    var mensaje = ValidarLogin(usuario, password);

                    html.Append("<h2>").Append(Encode(mensaje)).Append("</h2>");

                    if (usuario != null)
                    {
                        var estado = usuario.estado == null ? "Sin estado" : usuario.estado.DescripcionEstado;
                        var perfiles = usuario.usuper == null || !usuario.usuper.Any()
                            ? "Sin perfiles"
                            : string.Join(", ", usuario.usuper
                                .Where(up => up.perfil != null)
                                .Select(up => up.perfil.CodigoPerfil));

                        html.Append("<p>Usuario: ").Append(Encode(usuario.CodigoUsuario)).Append("</p>");
                        html.Append("<p>Estado: ").Append(Encode(estado)).Append("</p>");
                        html.Append("<p>Perfiles: ").Append(Encode(perfiles)).Append("</p>");
                    }
                }
            }
            catch (Exception ex)
            {
                html.Append("<h2>Error al validar login</h2>");
                html.Append("<pre>").Append(Encode(ex.ToString())).Append("</pre>");
            }

            html.Append("</body></html>");
            return Content(html.ToString(), "text/html");
        }

        private static string ValidarLogin(usuario usuario, string password)
        {
            if (usuario == null)
            {
                return "Acceso denegado: usuario no existe.";
            }

            if (usuario.Password != password)
            {
                return "Acceso denegado: password incorrecto.";
            }

            if (usuario.estado == null || (usuario.estado.CodigoEstado != "A" && usuario.estado.DescripcionEstado != "Activo"))
            {
                return "Acceso denegado: usuario inactivo.";
            }

            return "Acceso permitido.";
        }

        private static string Formulario(string codigoUsuario, string password, string mensaje)
        {
            var html = new StringBuilder();
            html.Append("<!DOCTYPE html><html><head><meta charset='utf-8'><title>Login test</title></head><body>");
            html.Append("<h1>Login de prueba</h1>");
            html.Append("<form method='post' action='/LoginTest'>");
            html.Append("<p>Codigo usuario: <input type='text' name='codigoUsuario' maxlength='3' value='")
                .Append(Encode(codigoUsuario)).Append("'></p>");
            html.Append("<p>Password: <input type='password' name='password' value='")
                .Append(Encode(password)).Append("'></p>");
            html.Append("<p><button type='submit'>Validar</button></p>");
            html.Append("</form>");
            return html.ToString();
        }

        private static string Encode(string value)
        {
            return WebUtility.HtmlEncode(value ?? string.Empty);
        }
    }
}
