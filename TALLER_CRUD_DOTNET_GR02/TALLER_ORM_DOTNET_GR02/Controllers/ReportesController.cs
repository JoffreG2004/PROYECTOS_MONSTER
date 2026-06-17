using System.Web.Mvc;
using Newtonsoft.Json;
using PRY_MONSTER_DOTNET_GR02.Exportadores;
using PRY_MONSTER_DOTNET_GR02.Services;

namespace PRY_MONSTER_DOTNET_GR02.Controllers
{
    public class ReportesController : Controller
    {
        private bool Autenticado => Session["codigoUsuario"] != null;

        public ActionResult Index()
        {
            if (!Autenticado) return RedirectToAction("Index", "Login");

            ViewBag.CodigoUsuario = Session["codigoUsuario"].ToString();
            ViewBag.PuedeGestionarDepartamentos = Session["puedeGestionarDepartamentos"] is bool && (bool)Session["puedeGestionarDepartamentos"];
            return View();
        }

        [HttpGet]
        public ActionResult Estadisticas()
        {
            if (!Autenticado) return new HttpStatusCodeResult(401);

            var stats = new ReporteService().ObtenerEstadisticas();
            var json  = JsonConvert.SerializeObject(stats);
            return Content(json, "application/json");
        }

        [HttpGet]
        public ActionResult Excel(string tipo)
        {
            if (!Autenticado) return RedirectToAction("Index", "Login");

            var svc = new ReporteService();
            byte[] datos;
            string nombre;

            switch ((tipo ?? "").ToLowerInvariant())
            {
                case "empleados":
                    datos  = ExcelExportador.ExportarEmpleados(svc.ObtenerTodosEmpleados());
                    nombre = "Monster_Empleados.xlsx";
                    break;
                case "departamentos":
                    datos  = ExcelExportador.ExportarDepartamentos(svc.ObtenerTodosDepartamentos());
                    nombre = "Monster_Departamentos.xlsx";
                    break;
                case "cargos":
                    datos  = ExcelExportador.ExportarCargos(svc.ObtenerTodosCargos());
                    nombre = "Monster_Cargos.xlsx";
                    break;
                default:
                    return HttpNotFound();
            }

            return File(datos, "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet", nombre);
        }

        [HttpGet]
        public ActionResult Pdf(string tipo)
        {
            if (!Autenticado) return RedirectToAction("Index", "Login");

            var svc = new ReporteService();
            byte[] datos;
            string nombre;

            switch ((tipo ?? "").ToLowerInvariant())
            {
                case "empleados":
                    datos  = PdfExportador.ExportarEmpleados(svc.ObtenerTodosEmpleados());
                    nombre = "Monster_Empleados.pdf";
                    break;
                case "departamentos":
                    datos  = PdfExportador.ExportarDepartamentos(svc.ObtenerTodosDepartamentos());
                    nombre = "Monster_Departamentos.pdf";
                    break;
                case "cargos":
                    datos  = PdfExportador.ExportarCargos(svc.ObtenerTodosCargos());
                    nombre = "Monster_Cargos.pdf";
                    break;
                default:
                    return HttpNotFound();
            }

            return File(datos, "application/pdf", nombre);
        }
    }
}
