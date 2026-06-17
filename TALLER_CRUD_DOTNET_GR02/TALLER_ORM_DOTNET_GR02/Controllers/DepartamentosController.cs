using System;
using System.Linq;
using System.Web.Mvc;
using PRY_MONSTER_DOTNET_GR02.Data;
using PRY_MONSTER_DOTNET_GR02.Models;
using PRY_MONSTER_DOTNET_GR02.Repositories;

namespace PRY_MONSTER_DOTNET_GR02.Controllers
{
    [RoutePrefix("api/departamentos")]
    public class DepartamentosController : Controller
    {
        [HttpGet]
        [Route("")]
        public ActionResult Listar()
        {
            try
            {
                using (var context = new MonsterContext())
                {
                    var repository = new DepartamentoRepository(context);
                    var datos = repository.Listar().Select(MapearDepartamento).ToList();
                    return Json(datos, JsonRequestBehavior.AllowGet);
                }
            }
            catch (Exception ex)
            {
                return Json(new { error = ex.Message }, JsonRequestBehavior.AllowGet);
            }
        }

        [HttpPost]
        [Route("")]
        public ActionResult Crear(Departamento departamento)
        {
            try
            {
                using (var context = new MonsterContext())
                {
                    var repository = new DepartamentoRepository(context);
                    repository.Crear(departamento);
                    return Json(new { exito = true, mensaje = "Departamento creado" });
                }
            }
            catch (Exception ex)
            {
                return Json(new { exito = false, error = ex.Message });
            }
        }

        [HttpPost]
        [Route("actualizar/{codigo}")]
        public ActionResult Actualizar(string codigo, Departamento departamento)
        {
            try
            {
                using (var context = new MonsterContext())
                {
                    var repository = new DepartamentoRepository(context);
                    repository.Actualizar(codigo, departamento);
                    return Json(new { exito = true, mensaje = "Departamento actualizado" });
                }
            }
            catch (Exception ex)
            {
                return Json(new { exito = false, error = ex.Message });
            }
        }

        [HttpPost]
        [Route("eliminar/{codigo}")]
        public ActionResult Eliminar(string codigo)
        {
            try
            {
                using (var context = new MonsterContext())
                {
                    var repository = new DepartamentoRepository(context);
                    repository.Eliminar(codigo);
                    return Json(new { exito = true, mensaje = $"Departamento {codigo} eliminado" });
                }
            }
            catch (Exception ex)
            {
                return Json(new { exito = false, error = ex.Message });
            }
        }

        private static object MapearDepartamento(Departamento departamento)
        {
            return new
            {
                codigoDepartamento = departamento.CodigoDepartamento,
                nombreDepartamento = departamento.NombreDepartamento,
                numeroDepartamento = departamento.NumeroDepartamento,
                codigoEmpleadoJefe = departamento.CodigoEmpleadoJefe,
                fechaInicioJefatura = departamento.FechaInicioJefatura.HasValue
                    ? departamento.FechaInicioJefatura.Value.ToString("yyyy-MM-dd")
                    : string.Empty,
                nombreEmpleadoJefe = departamento.NombreEmpleadoJefe
            };
        }
    }
}
