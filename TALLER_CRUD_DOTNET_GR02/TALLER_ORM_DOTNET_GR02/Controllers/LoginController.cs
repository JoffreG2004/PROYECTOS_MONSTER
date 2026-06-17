using System;
using System.Web.Mvc;
using PRY_MONSTER_DOTNET_GR02.Data;
using PRY_MONSTER_DOTNET_GR02.Repositories;
using PRY_MONSTER_DOTNET_GR02.Services;

namespace PRY_MONSTER_DOTNET_GR02.Controllers
{
    public class LoginController : Controller
    {
        [HttpGet]
        public ActionResult Index()
        {
            ViewBag.CodigoUsuario = TempData["CodigoUsuario"] as string;
            ViewBag.Error = TempData["Error"] as string;
            return View();
        }

        [HttpPost]
        public ActionResult Index(string codigoUsuario, string password)
        {
            try
            {
                new SqlServerSchemaService().PrepararRecuperacion();
                using (var context = new MonsterContext())
                {
                    var codigo = (codigoUsuario ?? string.Empty).Trim();
                    var repository = new LoginRepository(context);

                    if (repository.Autenticar(codigo, password, out var usuario))
                    {
                        Session["codigoUsuario"] = usuario.CodigoUsuario;
                        Session["puedeGestionarDepartamentos"] = repository.PuedeGestionarDepartamentos(usuario.CodigoUsuario);
                        return RedirectToAction("Exitoso");
                    }
                }
            }
            catch (Exception ex)
            {
                TempData["Error"] = "No se pudo conectar con SQL Server: " + ex.Message;
                return RedirectToAction("Index");
            }

            TempData["CodigoUsuario"] = codigoUsuario;
            TempData["Error"] = "Usuario o contraseña incorrectos";
            return RedirectToAction("Index");
        }

        [HttpGet]
        public ActionResult Logout()
        {
            Session.Clear();
            return RedirectToAction("Index");
        }

        [HttpGet]
        public ActionResult Exitoso()
        {
            if (Session["codigoUsuario"] == null)
            {
                return RedirectToAction("Index");
            }

            ViewBag.CodigoUsuario = Session["codigoUsuario"].ToString();
            return View();
        }

    }
}

