using System;
using System.Linq;
using System.Net;
using System.Text;
using System.Web.Mvc;

namespace PRY_MONSTER_DOTNET_GR02.Controllers
{
    public class PerfilesController : Controller
    {
        [HttpGet]
        public ActionResult Index(string action, string codigo)
        {
            try
            {
                using (var context = new bd_monster_gr02Entities())
                {
                    if (action == "delete" && !string.IsNullOrEmpty(codigo))
                    {
                        var perfilEliminar = context.perfil.Find(codigo);
                        if (perfilEliminar != null)
                        {
                            context.perfil.Remove(perfilEliminar);
                            context.SaveChanges();
                        }
                        return RedirectToAction("Index");
                    }

                    var perfilEditar = action == "edit" && !string.IsNullOrEmpty(codigo)
                        ? context.perfil.Find(codigo)
                        : null;

                    return Content(Pagina(context, perfilEditar), "text/html");
                }
            }
            catch (Exception ex)
            {
                return Content("<h2>Error en perfiles</h2><pre>" + Encode(ex.ToString()) + "</pre>", "text/html");
            }
        }

        [HttpPost]
        public ActionResult Index(string codigoPerfil, string descripcionPerfil, string observaciones, string modo)
        {
            using (var context = new bd_monster_gr02Entities())
            {
                if (modo == "editar")
                {
                    var perfilEditar = context.perfil.Find(codigoPerfil);
                    if (perfilEditar != null)
                    {
                        perfilEditar.DescripcionPerfil = descripcionPerfil;
                        perfilEditar.Observaciones = observaciones;
                    }
                }
                else
                {
                    context.perfil.Add(new perfil
                    {
                        CodigoPerfil = codigoPerfil,
                        DescripcionPerfil = descripcionPerfil,
                        Observaciones = observaciones
                    });
                }

                context.SaveChanges();
            }

            return RedirectToAction("Index");
        }

        private static string Pagina(bd_monster_gr02Entities context, perfil perfilEditar)
        {
            var html = new StringBuilder();
            var editar = perfilEditar != null;

            html.Append("<!DOCTYPE html><html><head><meta charset='utf-8'><title>Perfiles</title></head><body>");
            html.Append("<h1>Perfiles</h1>");
            html.Append("<form method='post' action='/Perfiles'>");
            html.Append("<input type='hidden' name='modo' value='").Append(editar ? "editar" : "crear").Append("'>");
            html.Append("<p>Codigo perfil: <input type='text' name='codigoPerfil' maxlength='8' value='")
                .Append(Encode(editar ? perfilEditar.CodigoPerfil : string.Empty)).Append("' ")
                .Append(editar ? "readonly" : string.Empty).Append("></p>");
            html.Append("<p>Descripcion: <input type='text' name='descripcionPerfil' maxlength='100' value='")
                .Append(Encode(editar ? perfilEditar.DescripcionPerfil : string.Empty)).Append("'></p>");
            html.Append("<p>Observaciones:<br><textarea name='observaciones' rows='4' cols='60'>")
                .Append(Encode(editar ? perfilEditar.Observaciones : string.Empty)).Append("</textarea></p>");
            html.Append("<p><button type='submit'>").Append(editar ? "Actualizar" : "Crear").Append("</button></p>");
            html.Append("</form>");

            html.Append("<table border='1' cellpadding='6' cellspacing='0'>");
            html.Append("<tr><th>Codigo</th><th>Descripcion</th><th>Observaciones</th><th>Acciones</th></tr>");

            foreach (var perfil in context.perfil.OrderBy(p => p.CodigoPerfil).ToList())
            {
                html.Append("<tr>");
                html.Append("<td>").Append(Encode(perfil.CodigoPerfil)).Append("</td>");
                html.Append("<td>").Append(Encode(perfil.DescripcionPerfil)).Append("</td>");
                html.Append("<td>").Append(Encode(perfil.Observaciones)).Append("</td>");
                html.Append("<td><a href='/Perfiles?action=edit&codigo=").Append(Encode(perfil.CodigoPerfil))
                    .Append("'>Editar</a> | <a href='/Perfiles?action=delete&codigo=").Append(Encode(perfil.CodigoPerfil))
                    .Append("'>Eliminar</a></td>");
                html.Append("</tr>");
            }

            html.Append("</table>");
            html.Append("</body></html>");
            return html.ToString();
        }

        private static string Encode(string value)
        {
            return WebUtility.HtmlEncode(value ?? string.Empty);
        }
    }
}
