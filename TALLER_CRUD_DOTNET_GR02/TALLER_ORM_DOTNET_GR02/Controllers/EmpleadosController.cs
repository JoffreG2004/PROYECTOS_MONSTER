using System.IO;
using System.Linq;
using System.Web;
using System.Web.Mvc;
using PRY_MONSTER_DOTNET_GR02.Data;
using PRY_MONSTER_DOTNET_GR02.Models;
using PRY_MONSTER_DOTNET_GR02.Repositories;

namespace PRY_MONSTER_DOTNET_GR02.Controllers
{
    [RoutePrefix("api/empleados")]
    public class EmpleadosController : Controller
    {
        [HttpGet]
        [Route("")]
        public ActionResult Listar()
        {
            if (Session["codigoUsuario"] == null)
            {
                return new HttpStatusCodeResult(401);
            }

            using (var context = new MonsterContext())
            {
                var empleados = new EmpleadoRepository(context).Listar().Select(MapearEmpleado).ToList();
                return Json(empleados, JsonRequestBehavior.AllowGet);
            }
        }

        [HttpGet]
        [Route("jefatura-disponibles")]
        public ActionResult ListarDisponiblesParaJefatura()
        {
            if (Session["codigoUsuario"] == null)
            {
                return new HttpStatusCodeResult(401);
            }

            using (var context = new MonsterContext())
            {
                var empleados = new EmpleadoRepository(context).ListarDisponiblesParaJefatura().Select(MapearEmpleado).ToList();
                return Json(empleados, JsonRequestBehavior.AllowGet);
            }
        }

        [HttpGet]
        [Route("{codigo}")]
        public ActionResult Buscar(string codigo)
        {
            if (Session["codigoUsuario"] == null)
            {
                return new HttpStatusCodeResult(401);
            }

            using (var context = new MonsterContext())
            {
                var empleado = new EmpleadoRepository(context).BuscarPorCodigo(codigo);
                if (empleado == null) return HttpNotFound();
                return Json(MapearEmpleado(empleado), JsonRequestBehavior.AllowGet);
            }
        }

        [HttpPost]
        [Route("")]
        public ActionResult Crear(Empleado empleado)
        {
            var acceso = ValidarAccesoRrhh();
            if (acceso != null) return acceso;

            try
            {
                using (var context = new MonsterContext())
                {
                    new EmpleadoRepository(context).Crear(empleado);
                    return Json(new { exito = true, mensaje = "Empleado registrado" });
                }
            }
            catch (System.Exception ex)
            {
                Response.StatusCode = 400;
                return Json(new { exito = false, mensaje = ex.Message });
            }
        }

        [HttpPost]
        [Route("actualizar/{codigo}")]
        public ActionResult Actualizar(string codigo, Empleado empleado)
        {
            var acceso = ValidarAccesoRrhh();
            if (acceso != null) return acceso;

            try
            {
                using (var context = new MonsterContext())
                {
                    new EmpleadoRepository(context).Actualizar(codigo, empleado);
                    return Json(new { exito = true, mensaje = "Empleado actualizado" });
                }
            }
            catch (System.Exception ex)
            {
                Response.StatusCode = 400;
                return Json(new { exito = false, mensaje = ex.Message });
            }
        }

        [HttpPost]
        [Route("eliminar/{codigo}")]
        public ActionResult Eliminar(string codigo)
        {
            var acceso = ValidarAccesoRrhh();
            if (acceso != null) return acceso;

            try
            {
                using (var context = new MonsterContext())
                {
                    new EmpleadoRepository(context).Eliminar(codigo);
                    return Json(new { exito = true, mensaje = "Empleado eliminado" });
                }
            }
            catch (System.Exception ex)
            {
                Response.StatusCode = 400;
                return Json(new { exito = false, mensaje = ex.Message });
            }
        }

        [HttpPost]
        [Route("foto")]
        public ActionResult SubirFoto(HttpPostedFileBase foto)
        {
            var acceso = ValidarAccesoRrhh();
            if (acceso != null) return acceso;

            if (foto == null || foto.ContentLength == 0)
            {
                Response.StatusCode = 400;
                return Json(new { exito = false, mensaje = "No se recibió ningún archivo." });
            }

            var extensionesPermitidas = new[] { ".jpg", ".jpeg", ".png", ".gif", ".webp" };
            var extension = Path.GetExtension(foto.FileName).ToLowerInvariant();
            if (!extensionesPermitidas.Contains(extension))
            {
                Response.StatusCode = 400;
                return Json(new { exito = false, mensaje = "Tipo de archivo no permitido. Use JPG, PNG, GIF o WEBP." });
            }

            if (foto.ContentLength > 5 * 1024 * 1024)
            {
                Response.StatusCode = 400;
                return Json(new { exito = false, mensaje = "La imagen no debe superar 5 MB." });
            }

            try
            {
                var carpeta = Server.MapPath("~/Content/fotos/");
                if (!Directory.Exists(carpeta))
                    Directory.CreateDirectory(carpeta);

                var nombreArchivo = System.Guid.NewGuid().ToString("N") + extension;
                foto.SaveAs(Path.Combine(carpeta, nombreArchivo));
                return Json(new { exito = true, nombreArchivo });
            }
            catch (System.Exception ex)
            {
                Response.StatusCode = 500;
                return Json(new { exito = false, mensaje = ex.Message });
            }
        }

        private ActionResult ValidarAccesoRrhh()
        {
            if (Session["codigoUsuario"] == null)
            {
                return new HttpStatusCodeResult(401);
            }

            if (!(Session["puedeGestionarDepartamentos"] is bool) || !(bool)Session["puedeGestionarDepartamentos"])
            {
                return new HttpStatusCodeResult(403);
            }

            return null;
        }

        private static object MapearEmpleado(Empleado empleado)
        {
            return new
            {
                codigoEmpleado = empleado.CodigoEmpleado,
                nombres = empleado.Nombres,
                primerNombre = empleado.PrimerNombre,
                segundoNombre = empleado.SegundoNombre,
                apellidos = empleado.Apellidos,
                nombreCompleto = (empleado.Nombres + " " + empleado.Apellidos).Trim(),
                email = empleado.Email,
                cedulaEmpleado = empleado.CedulaEmpleado,
                telefono = empleado.Telefono,
                fechaNacimiento = empleado.FechaNacimiento.HasValue ? empleado.FechaNacimiento.Value.ToString("yyyy-MM-dd") : string.Empty,
                direccion = empleado.Direccion,
                foto = empleado.Foto,
                codigoDepartamento = empleado.CodigoDepartamento,
                codigoCargo = empleado.CodigoCargo,
                nombreDepartamento = empleado.NombreDepartamento,
                descripcionCargo = empleado.DescripcionCargo
            };
        }
    }
}
