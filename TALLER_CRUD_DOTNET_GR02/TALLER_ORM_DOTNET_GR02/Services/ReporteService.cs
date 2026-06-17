using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using PRY_MONSTER_DOTNET_GR02.Data;
using PRY_MONSTER_DOTNET_GR02.Models;

namespace PRY_MONSTER_DOTNET_GR02.Services
{
    public class ReporteService
    {
        public List<Empleado> ObtenerTodosEmpleados()
        {
            var lista = new List<Empleado>();
            const string sql = @"
                SELECT e.CodigoEmpleado, e.Apellidos, e.PrimerNombre, e.SegundoNombre,
                       e.FechaNacimiento, e.Direccion, e.Telefono, e.Email, e.CedulaEmpleado, e.Foto,
                       e.CodigoDepartamento, e.CodigoCargo,
                       d.NombreDepartamento, c.DescripcionCargo
                FROM empleado e
                LEFT JOIN departamento d ON d.CodigoDepartamento = e.CodigoDepartamento
                LEFT JOIN cargo c ON c.CodigoCargo = e.CodigoCargo
                ORDER BY e.CodigoEmpleado";

            using (var ctx = new MonsterContext())
            using (var cmd = new SqlCommand(sql, ctx.Connection))
            using (var r = cmd.ExecuteReader())
            {
                while (r.Read())
                {
                    lista.Add(new Empleado
                    {
                        CodigoEmpleado    = Str(r, "CodigoEmpleado"),
                        Apellidos         = Str(r, "Apellidos"),
                        PrimerNombre      = Str(r, "PrimerNombre"),
                        SegundoNombre     = Str(r, "SegundoNombre"),
                        FechaNacimiento   = Date(r, "FechaNacimiento"),
                        Direccion         = Str(r, "Direccion"),
                        Telefono          = Str(r, "Telefono"),
                        Email             = Str(r, "Email"),
                        CedulaEmpleado    = Str(r, "CedulaEmpleado"),
                        CodigoDepartamento = Str(r, "CodigoDepartamento"),
                        CodigoCargo       = Str(r, "CodigoCargo"),
                        NombreDepartamento = Str(r, "NombreDepartamento"),
                        DescripcionCargo  = Str(r, "DescripcionCargo")
                    });
                }
            }
            return lista;
        }

        public List<Departamento> ObtenerTodosDepartamentos()
        {
            var lista = new List<Departamento>();
            const string sql = @"
                SELECT d.CodigoDepartamento, d.NombreDepartamento, d.NumeroDepartamento,
                       d.CodigoEmpleadoJefe, d.FechaInicioJefatura,
                       e.Apellidos, e.PrimerNombre, e.SegundoNombre
                FROM departamento d
                LEFT JOIN empleado e ON e.CodigoEmpleado = d.CodigoEmpleadoJefe
                ORDER BY d.NumeroDepartamento";

            using (var ctx = new MonsterContext())
            using (var cmd = new SqlCommand(sql, ctx.Connection))
            using (var r = cmd.ExecuteReader())
            {
                while (r.Read())
                {
                    var apellidos    = Str(r, "Apellidos");
                    var primerNombre = Str(r, "PrimerNombre");
                    var segundoNombre = Str(r, "SegundoNombre");
                    var nombreJefe = string.Join(" ", new[] { primerNombre, segundoNombre, apellidos }).Trim();

                    lista.Add(new Departamento
                    {
                        CodigoDepartamento  = Str(r, "CodigoDepartamento"),
                        NombreDepartamento  = Str(r, "NombreDepartamento"),
                        NumeroDepartamento  = Int32Safe(r, "NumeroDepartamento"),
                        CodigoEmpleadoJefe  = Str(r, "CodigoEmpleadoJefe"),
                        FechaInicioJefatura = Date(r, "FechaInicioJefatura"),
                        NombreEmpleadoJefe  = string.IsNullOrWhiteSpace(nombreJefe) ? "Sin asignar" : nombreJefe
                    });
                }
            }
            return lista;
        }

        public List<Cargo> ObtenerTodosCargos()
        {
            var lista = new List<Cargo>();
            const string sql = @"
                SELECT c.CodigoCargo, c.DescripcionCargo, c.CodigoDepartamento, c.Preestablecido,
                       d.NombreDepartamento
                FROM cargo c
                INNER JOIN departamento d ON d.CodigoDepartamento = c.CodigoDepartamento
                ORDER BY d.NombreDepartamento, c.DescripcionCargo";

            using (var ctx = new MonsterContext())
            using (var cmd = new SqlCommand(sql, ctx.Connection))
            using (var r = cmd.ExecuteReader())
            {
                while (r.Read())
                {
                    lista.Add(new Cargo
                    {
                        CodigoCargo        = Str(r, "CodigoCargo"),
                        DescripcionCargo   = Str(r, "DescripcionCargo"),
                        CodigoDepartamento = Str(r, "CodigoDepartamento"),
                        Preestablecido     = Bool(r, "Preestablecido"),
                        NombreDepartamento = Str(r, "NombreDepartamento")
                    });
                }
            }
            return lista;
        }

        public Dictionary<string, object> ObtenerEstadisticas()
        {
            var empleados     = ObtenerTodosEmpleados();
            var departamentos = ObtenerTodosDepartamentos();
            var cargos        = ObtenerTodosCargos();

            var empPorDepto   = new Dictionary<string, long>();
            var cargoPorDepto = new Dictionary<string, long>();

            foreach (var e in empleados)
            {
                if (!string.IsNullOrWhiteSpace(e.CodigoDepartamento))
                {
                    if (!empPorDepto.ContainsKey(e.CodigoDepartamento))
                        empPorDepto[e.CodigoDepartamento] = 0;
                    empPorDepto[e.CodigoDepartamento]++;
                }
            }

            foreach (var c in cargos)
            {
                if (!string.IsNullOrWhiteSpace(c.CodigoDepartamento))
                {
                    if (!cargoPorDepto.ContainsKey(c.CodigoDepartamento))
                        cargoPorDepto[c.CodigoDepartamento] = 0;
                    cargoPorDepto[c.CodigoDepartamento]++;
                }
            }

            long sinDepto = 0;
            foreach (var e in empleados)
                if (string.IsNullOrWhiteSpace(e.CodigoDepartamento)) sinDepto++;

            var labels       = new List<string>();
            var dataEmp      = new List<long>();
            var dataCargo    = new List<long>();

            foreach (var d in departamentos)
            {
                labels.Add(d.NombreDepartamento);
                dataEmp.Add(empPorDepto.ContainsKey(d.CodigoDepartamento) ? empPorDepto[d.CodigoDepartamento] : 0);
                dataCargo.Add(cargoPorDepto.ContainsKey(d.CodigoDepartamento) ? cargoPorDepto[d.CodigoDepartamento] : 0);
            }

            return new Dictionary<string, object>
            {
                ["totalEmpleados"]     = empleados.Count,
                ["totalDepartamentos"] = departamentos.Count,
                ["totalCargos"]        = cargos.Count,
                ["sinDepartamento"]    = sinDepto,
                ["labelsDepto"]        = labels,
                ["dataEmpleados"]      = dataEmp,
                ["dataCargos"]         = dataCargo
            };
        }

        // ── Helpers ──────────────────────────────────────────────────────────

        private static string Str(SqlDataReader r, string col)
        {
            try
            {
                int i = r.GetOrdinal(col);
                return r.IsDBNull(i) ? null : r.GetString(i);
            }
            catch (IndexOutOfRangeException) { return null; }
        }

        private static DateTime? Date(SqlDataReader r, string col)
        {
            try
            {
                int i = r.GetOrdinal(col);
                return r.IsDBNull(i) ? (DateTime?)null : r.GetDateTime(i);
            }
            catch (IndexOutOfRangeException) { return null; }
        }

        private static int Int32Safe(SqlDataReader r, string col)
        {
            try
            {
                int i = r.GetOrdinal(col);
                return r.IsDBNull(i) ? 0 : r.GetInt32(i);
            }
            catch (IndexOutOfRangeException) { return 0; }
        }

        private static bool Bool(SqlDataReader r, string col)
        {
            try
            {
                int i = r.GetOrdinal(col);
                return !r.IsDBNull(i) && Convert.ToBoolean(r.GetValue(i));
            }
            catch (IndexOutOfRangeException) { return false; }
        }
    }
}
