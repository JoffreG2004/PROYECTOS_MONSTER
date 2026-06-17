using System;
using System.Web.Mvc;
using PRY_MONSTER_DOTNET_GR02.Services;
using PRY_MONSTER_DOTNET_GR02.Utils;

namespace PRY_MONSTER_DOTNET_GR02.Controllers
{
    public class RecuperacionPasswordController : Controller
    {
        private readonly RecuperacionPasswordService service = new RecuperacionPasswordService();

        [HttpGet]
        public ActionResult Index()
        {
            return View();
        }

        [HttpPost]
        public ActionResult Index(string correoRecuperacion)
        {
            try
            {
                bool permitido = service.Solicitar(correoRecuperacion, Request.Url.GetLeftPart(UriPartial.Authority));
                if (!permitido)
                {
                    ViewBag.Error = "Se han enviado demasiados enlaces de recuperación. Intenta nuevamente dentro de 5 horas.";
                    return View();
                }

                ViewBag.Mensaje = "Si el correo está registrado, enviaremos las instrucciones para restablecer tu contraseña.";
            }
            catch (Exception ex)
            {
                ViewBag.Error = "No se pudo procesar la recuperación: " + ex.Message;
            }

            return View();
        }

        [HttpGet]
        public ActionResult Restablecer(string token)
        {
            ViewBag.Token = token;
            ViewBag.TokenValido = service.TokenValido(token);
            return View();
        }

        [HttpPost]
        public ActionResult Restablecer(string token, string password, string confirmacion)
        {
            bool ok = service.Restablecer(token, password, confirmacion);
            ViewBag.Token = token;
            ViewBag.TokenValido = !ok && service.TokenValido(token);
            if (ok)
            {
                ViewBag.Mensaje = "Tu contraseña fue actualizada. Ya puedes iniciar sesión.";
            }
            else
            {
                ViewBag.Error = "No se pudo restablecer la contraseña. Revisa que coincidan, que el enlace siga vigente y que cumpla los requisitos. "
                    + SeguridadUtil.RequisitosPassword;
            }
            return View();
        }
    }
}
