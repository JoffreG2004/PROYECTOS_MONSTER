using System.IO;
using System.Web.Mvc;
using PRY_MONSTER_DOTNET_GR02.Services;

namespace PRY_MONSTER_DOTNET_GR02.Controllers
{
    public class HomeController : Controller
    {
        public ActionResult Index()
        {
            if (Session["codigoUsuario"] == null)
            {
                return RedirectToAction("Index", "Login");
            }

            try
            {
                new SqlServerSchemaService().PrepararRecuperacion();
            }
            catch
            {
                // La pantalla de inicio se mantiene disponible aunque el ajuste de recuperacion falle.
            }

            ViewBag.CodigoUsuario = Session["codigoUsuario"].ToString();
            ViewBag.PuedeGestionarDepartamentos = Session["puedeGestionarDepartamentos"] is bool && (bool)Session["puedeGestionarDepartamentos"];
            return View();
        }

        [HttpPost]
        public ActionResult SubirFotoEmpleado()
        {
            if (Session["puedeGestionarDepartamentos"] == null ||
                !(Session["puedeGestionarDepartamentos"] is bool) ||
                !(bool)Session["puedeGestionarDepartamentos"])
            {
                Response.StatusCode = 403;
                return Json(new { ok = false, mensaje = "Sin permisos." });
            }

            var foto = Request.Files["foto"];
            if (foto == null || foto.ContentLength == 0)
            {
                Response.StatusCode = 400;
                return Json(new { ok = false, mensaje = "No se recibió ningún archivo." });
            }

            var ext = Path.GetExtension(foto.FileName).ToLowerInvariant();
            var permitidas = new[] { ".jpg", ".jpeg", ".png", ".gif", ".webp" };
            if (!System.Array.Exists(permitidas, e => e == ext))
            {
                Response.StatusCode = 400;
                return Json(new { ok = false, mensaje = "Solo se permiten JPG, PNG, GIF o WEBP." });
            }

            if (foto.ContentLength > 5 * 1024 * 1024)
            {
                Response.StatusCode = 400;
                return Json(new { ok = false, mensaje = "La imagen no debe superar 5 MB." });
            }

            var carpeta = Server.MapPath("~/Content/FotosEmpleados/");
            if (!Directory.Exists(carpeta)) Directory.CreateDirectory(carpeta);

            var nombreArchivo = System.Guid.NewGuid().ToString("N") + ext;
            foto.SaveAs(Path.Combine(carpeta, nombreArchivo));

            return Json(new { ok = true, mensaje = "Foto subida.", nombreArchivo, ruta = "/Content/FotosEmpleados/" + nombreArchivo });
        }

        public ActionResult About()
        {
            return RedirectToAction("Index");
        }

        public ActionResult Contact()
        {
            return RedirectToAction("Index");
        }
    }
}
