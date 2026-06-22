using System;
using System.Web.Mvc;
using PRY_MONSTER_DOTNET_GR02.Data;
using PRY_MONSTER_DOTNET_GR02.Repositories;

namespace PRY_MONSTER_DOTNET_GR02.Controllers
{
    public class LoginController : Controller
    {
        [HttpGet]
        public ActionResult Index()
        {
            // Best-effort: si Mongo está disponible, siembra el usuario demo (ADMIN / Admin123*).
            // Si Mongo aún no está conectado, la pantalla de login se muestra igual.
            try
            {
                new LoginRepository(new MongoDbContext()).SembrarUsuarioDemo();
            }
            catch
            {
                // Sin conexión a Mongo: se omite la siembra y se muestra el login.
            }

            ViewBag.CodigoUsuario = TempData["CodigoUsuario"] as string;
            ViewBag.Error = TempData["Error"] as string;
            return View();
        }

        [HttpPost]
        public ActionResult Index(string codigoUsuario, string password)
        {
            try
            {
                var codigo = (codigoUsuario ?? string.Empty).Trim();
                var repository = new LoginRepository(new MongoDbContext());

                if (repository.Autenticar(codigo, password, out var usuario))
                {
                    Session["codigoUsuario"] = usuario.CodigoUsuario;
                    Session["nombreEmpleado"] = string.IsNullOrWhiteSpace(usuario.NombreEmpleado)
                        ? usuario.CodigoUsuario
                        : usuario.NombreEmpleado;
                    Session["fotoEmpleado"] = usuario.Foto;
                    Session["esInvitado"] = false;
                    return RedirectToAction("Exitoso");
                }
            }
            catch (Exception ex)
            {
                TempData["Error"] = "No se pudo conectar con MongoDB: " + ex.Message;
                return RedirectToAction("Index");
            }

            TempData["CodigoUsuario"] = codigoUsuario;
            TempData["Error"] = "Usuario o contraseña incorrectos";
            return RedirectToAction("Index");
        }

        [HttpPost]
        public ActionResult Invitado()
        {
            Session["codigoUsuario"] = "INVITADO";
            Session["esInvitado"] = true;
            Session["nombreEmpleado"] = "Invitado";
            Session["fotoEmpleado"] = null;
            return RedirectToAction("Index", "Home");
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
