using System;
using System.Linq;
using System.Web.Mvc;
using PRY_MONSTER_DOTNET_GR02.Data;
using PRY_MONSTER_DOTNET_GR02.Models;
using PRY_MONSTER_DOTNET_GR02.Repositories;

namespace PRY_MONSTER_DOTNET_GR02.Controllers
{
    [RoutePrefix("api/cargos")]
    public class CargosController : Controller
    {
        [HttpGet]
        [Route("")]
        public ActionResult Listar(string departamento = null)
        {
            var acceso = ValidarAccesoRrhh();
            if (acceso != null) return acceso;

            using (var context = new MonsterContext())
            {
                var cargos = new CargoRepository(context).Listar(departamento).Select(MapearCargo).ToList();
                return Json(cargos, JsonRequestBehavior.AllowGet);
            }
        }

        [HttpGet]
        [Route("{codigo}")]
        public ActionResult Buscar(string codigo)
        {
            var acceso = ValidarAccesoRrhh();
            if (acceso != null) return acceso;

            using (var context = new MonsterContext())
            {
                var cargo = new CargoRepository(context).BuscarPorCodigo(codigo);
                if (cargo == null) return HttpNotFound();
                return Json(MapearCargo(cargo), JsonRequestBehavior.AllowGet);
            }
        }

        [HttpPost]
        [Route("")]
        public ActionResult Crear(Cargo cargo)
        {
            var acceso = ValidarAccesoRrhh();
            if (acceso != null) return acceso;

            try
            {
                using (var context = new MonsterContext())
                {
                    var creado = new CargoRepository(context).Crear(cargo);
                    return Json(new { exito = true, cargo = MapearCargo(creado), mensaje = "Cargo registrado" });
                }
            }
            catch (Exception ex)
            {
                Response.StatusCode = 400;
                return Json(new { exito = false, mensaje = ex.Message });
            }
        }

        [HttpPost]
        [Route("actualizar/{codigo}")]
        public ActionResult Actualizar(string codigo, Cargo cargo)
        {
            var acceso = ValidarAccesoRrhh();
            if (acceso != null) return acceso;

            try
            {
                using (var context = new MonsterContext())
                {
                    var actualizado = new CargoRepository(context).Actualizar(codigo, cargo);
                    return Json(new { exito = true, cargo = MapearCargo(actualizado), mensaje = "Cargo actualizado" });
                }
            }
            catch (Exception ex)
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
                    new CargoRepository(context).Eliminar(codigo);
                    return Json(new { exito = true, mensaje = "Cargo eliminado" });
                }
            }
            catch (Exception ex)
            {
                Response.StatusCode = 400;
                return Json(new { exito = false, mensaje = ex.Message });
            }
        }

        [HttpGet]
        [Route("{codigo}/impacto-eliminacion")]
        public ActionResult ImpactoEliminacion(string codigo)
        {
            var acceso = ValidarAccesoRrhh();
            if (acceso != null) return acceso;

            using (var context = new MonsterContext())
            {
                var empleadosAsignados = new CargoRepository(context).ContarEmpleadosAsignados(codigo);
                return Json(new { empleadosAsignados }, JsonRequestBehavior.AllowGet);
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

        private static object MapearCargo(Cargo cargo)
        {
            return new
            {
                codigoCargo = cargo.CodigoCargo,
                descripcionCargo = cargo.DescripcionCargo,
                codigoDepartamento = cargo.CodigoDepartamento,
                nombreDepartamento = cargo.NombreDepartamento,
                preestablecido = cargo.Preestablecido
            };
        }
    }
}
