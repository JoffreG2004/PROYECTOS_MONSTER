using System.Web.Mvc;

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

            ViewBag.CodigoUsuario = Session["codigoUsuario"].ToString();
            ViewBag.NombreEmpleado = Session["nombreEmpleado"] as string ?? ViewBag.CodigoUsuario;
            ViewBag.EsInvitado = Session["esInvitado"] is bool && (bool)Session["esInvitado"];
            return View();
        }

        // El resto de módulos (Empleados, Departamentos, Cargos, Perfiles, Reportes)
        // se implementarán más adelante. Por ahora redirigen a la página "Próximamente".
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
