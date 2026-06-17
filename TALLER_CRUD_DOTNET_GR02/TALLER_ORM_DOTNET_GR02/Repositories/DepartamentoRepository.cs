using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using PRY_MONSTER_DOTNET_GR02.Data;
using PRY_MONSTER_DOTNET_GR02.Models;

namespace PRY_MONSTER_DOTNET_GR02.Repositories
{
    public class DepartamentoRepository
    {
        private readonly MonsterContext context;

        public DepartamentoRepository(MonsterContext context)
        {
            this.context = context;
        }

        public List<Departamento> Listar()
        {
            var departamentos = new List<Departamento>();
            const string sql = @"
                SELECT d.CodigoDepartamento, d.NombreDepartamento, d.NumeroDepartamento, 
                       d.CodigoEmpleadoJefe, d.FechaInicioJefatura,
                       e.CodigoEmpleado, e.Apellidos, e.PrimerNombre, e.SegundoNombre
                FROM departamento d
                LEFT JOIN empleado e ON e.CodigoEmpleado = d.CodigoEmpleadoJefe
                ORDER BY d.NumeroDepartamento";

            using (var command = new SqlCommand(sql, context.Connection))
            using (var reader = command.ExecuteReader())
            {
                while (reader.Read())
                {
                    departamentos.Add(Mapear(reader));
                }
            }

            return departamentos;
        }

        public Departamento BuscarPorCodigo(string codigoDepartamento)
        {
            codigoDepartamento = (codigoDepartamento ?? string.Empty).Trim().ToUpperInvariant();
            const string sql = @"
                SELECT d.CodigoDepartamento, d.NombreDepartamento, d.NumeroDepartamento, 
                       d.CodigoEmpleadoJefe, d.FechaInicioJefatura,
                       e.CodigoEmpleado, e.Apellidos, e.PrimerNombre, e.SegundoNombre
                FROM departamento d
                LEFT JOIN empleado e ON e.CodigoEmpleado = d.CodigoEmpleadoJefe
                WHERE d.CodigoDepartamento = @codigoDepartamento";

            using (var command = new SqlCommand(sql, context.Connection))
            {
                command.Parameters.AddWithValue("@codigoDepartamento", codigoDepartamento);
                using (var reader = command.ExecuteReader())
                {
                    return reader.Read() ? Mapear(reader) : null;
                }
            }
        }

        public void Crear(Departamento departamento)
        {
            Validar(departamento);

            if (ExisteCodigo(departamento.CodigoDepartamento))
            {
                throw new InvalidOperationException("Ya existe un departamento con ese codigo.");
            }

            if (ExisteResponsable(departamento.CodigoEmpleadoJefe, departamento.CodigoDepartamento))
            {
                throw new InvalidOperationException("Este empleado ya esta asignado como responsable de otro departamento.");
            }

            const string sql = @"
                INSERT INTO departamento (CodigoDepartamento, NombreDepartamento, CodigoEmpleadoJefe, FechaInicioJefatura)
                VALUES (@codigoDepartamento, @nombreDepartamento, @codigoEmpleadoJefe, @fechaInicioJefatura)";
            EjecutarGuardar(sql, departamento);
            new CargoRepository(context).AsegurarCargoJefeDepartamento(departamento.CodigoDepartamento);
        }

        public void Actualizar(string codigoDepartamento, Departamento departamento)
        {
            var actual = BuscarPorCodigo(codigoDepartamento);
            if (actual == null)
            {
                throw new InvalidOperationException("El departamento no existe.");
            }

            departamento.CodigoDepartamento = codigoDepartamento.Trim().ToUpperInvariant();
            departamento.NumeroDepartamento = actual.NumeroDepartamento;
            Validar(departamento);

            if (ExisteResponsable(departamento.CodigoEmpleadoJefe, departamento.CodigoDepartamento))
            {
                throw new InvalidOperationException("Este empleado ya esta asignado como responsable de otro departamento.");
            }

            const string sql = @"
                UPDATE departamento
                SET NombreDepartamento = @nombreDepartamento,
                    CodigoEmpleadoJefe = @codigoEmpleadoJefe,
                    FechaInicioJefatura = @fechaInicioJefatura
                WHERE CodigoDepartamento = @codigoDepartamento";
            EjecutarGuardar(sql, departamento);
        }

        public void Eliminar(string codigoDepartamento)
        {
            codigoDepartamento = (codigoDepartamento ?? string.Empty).Trim().ToUpperInvariant();
            
            try
            {
                const string sql = "DELETE FROM departamento WHERE UPPER(TRIM(CodigoDepartamento)) = @codigo";
                using (var command = new SqlCommand(sql, context.Connection))
                {
                    command.CommandTimeout = 30;
                    command.Parameters.AddWithValue("@codigo", codigoDepartamento);
                    
                    int rowsAffected = command.ExecuteNonQuery();
                    if (rowsAffected == 0)
                    {
                        throw new InvalidOperationException("El departamento no existe.");
                    }
                }
            }
            catch (SqlException ex) when (ex.Number == 547)
            {
                throw new InvalidOperationException("No se puede eliminar el departamento porque tiene empleados asociados");
            }
        }

        private bool ExisteCodigo(string codigoDepartamento)
        {
            const string sql = "SELECT COUNT(*) FROM departamento WHERE CodigoDepartamento = @codigoDepartamento";
            using (var command = new SqlCommand(sql, context.Connection))
            {
                command.Parameters.AddWithValue("@codigoDepartamento", codigoDepartamento);
                return Convert.ToInt32(command.ExecuteScalar()) > 0;
            }
        }

        private bool ExisteResponsable(string codigoEmpleado, string codigoDepartamento)
        {
            const string sql = @"
                SELECT COUNT(*) FROM departamento
                WHERE CodigoEmpleadoJefe = @codigoEmpleado
                  AND CodigoDepartamento <> @codigoDepartamento";
            using (var command = new SqlCommand(sql, context.Connection))
            {
                command.Parameters.AddWithValue("@codigoEmpleado", codigoEmpleado);
                command.Parameters.AddWithValue("@codigoDepartamento", codigoDepartamento ?? string.Empty);
                return Convert.ToInt32(command.ExecuteScalar()) > 0;
            }
        }

        private bool ExisteEmpleado(string codigoEmpleado)
        {
            const string sql = "SELECT COUNT(*) FROM empleado WHERE CodigoEmpleado = @codigoEmpleado";
            using (var command = new SqlCommand(sql, context.Connection))
            {
                command.Parameters.AddWithValue("@codigoEmpleado", codigoEmpleado);
                return Convert.ToInt32(command.ExecuteScalar()) > 0;
            }
        }

        private void Validar(Departamento departamento)
        {
            if (departamento == null)
            {
                throw new InvalidOperationException("Debe enviar la informacion del departamento.");
            }

            departamento.CodigoDepartamento = (departamento.CodigoDepartamento ?? string.Empty).Trim().ToUpperInvariant();
            departamento.NombreDepartamento = (departamento.NombreDepartamento ?? string.Empty).Trim();
            departamento.CodigoEmpleadoJefe = (departamento.CodigoEmpleadoJefe ?? string.Empty).Trim().ToUpperInvariant();
            departamento.FechaInicioJefatura = DateTime.Today;

            if (departamento.CodigoDepartamento.Length != 3)
            {
                throw new InvalidOperationException("El codigo del departamento debe tener 3 caracteres. Ejemplo: D01.");
            }

            if (string.IsNullOrWhiteSpace(departamento.NombreDepartamento))
            {
                throw new InvalidOperationException("El nombre del departamento es obligatorio.");
            }

            foreach (var item in departamento.NombreDepartamento)
            {
                if (char.IsDigit(item))
                {
                    throw new InvalidOperationException("El nombre del departamento no debe contener numeros.");
                }
            }

            if (string.IsNullOrWhiteSpace(departamento.CodigoEmpleadoJefe))
            {
                throw new InvalidOperationException("Debe asignar un responsable al departamento.");
            }

            if (!ExisteEmpleado(departamento.CodigoEmpleadoJefe))
            {
                throw new InvalidOperationException("El responsable indicado no existe.");
            }

            if (EmpleadoTienePerfilRrhhActivo(departamento.CodigoEmpleadoJefe))
            {
                throw new InvalidOperationException("Un usuario con perfil RRHH no puede ser responsable de departamento.");
            }
        }

        private bool EmpleadoTienePerfilRrhhActivo(string codigoEmpleado)
        {
            const string sql = @"
                SELECT COUNT(*)
                FROM usuario u
                INNER JOIN usuper up ON up.CodigoUsuario = u.CodigoUsuario
                INNER JOIN perfil p ON p.CodigoPerfil = up.CodigoPerfil
                WHERE u.CodigoEmpleado = @codigoEmpleado
                  AND u.CodigoEstado = 'A'
                  AND up.FechaRetiro IS NULL
                  AND (UPPER(p.CodigoPerfil) = 'P_RRHH' OR UPPER(p.DescripcionPerfil) LIKE '%RRHH%')";

            using (var command = new SqlCommand(sql, context.Connection))
            {
                command.Parameters.AddWithValue("@codigoEmpleado", codigoEmpleado);
                return Convert.ToInt32(command.ExecuteScalar()) > 0;
            }
        }

        private void EjecutarGuardar(string sql, Departamento departamento)
        {
            using (var command = new SqlCommand(sql, context.Connection))
            {
                command.Parameters.AddWithValue("@codigoDepartamento", departamento.CodigoDepartamento);
                command.Parameters.AddWithValue("@nombreDepartamento", departamento.NombreDepartamento);
                command.Parameters.AddWithValue("@codigoEmpleadoJefe", departamento.CodigoEmpleadoJefe);
                command.Parameters.AddWithValue("@fechaInicioJefatura", departamento.FechaInicioJefatura.Value);
                command.ExecuteNonQuery();
            }
        }

        private static Departamento Mapear(SqlDataReader reader)
        {
            var empleado = new Empleado
            {
                CodigoEmpleado = GetString(reader, "CodigoEmpleado"),
                PrimerNombre = GetString(reader, "PrimerNombre"),
                SegundoNombre = GetString(reader, "SegundoNombre"),
                Apellidos = GetString(reader, "Apellidos")
            };

            return new Departamento
            {
                CodigoDepartamento = GetString(reader, "CodigoDepartamento"),
                NombreDepartamento = GetString(reader, "NombreDepartamento"),
                NumeroDepartamento = GetInt32Safe(reader, "NumeroDepartamento", 0),
                CodigoEmpleadoJefe = GetString(reader, "CodigoEmpleadoJefe"),
                FechaInicioJefatura = GetDate(reader, "FechaInicioJefatura"),
                EmpleadoJefe = empleado,
                NombreEmpleadoJefe = NombreCompleto(empleado)
            };
        }

        private static string NombreCompleto(Empleado empleado)
        {
            return string.Join(" ", new[] { empleado.Nombres, empleado.Apellidos }).Trim();
        }

        private static string GetString(SqlDataReader reader, params string[] columns)
        {
            foreach (var column in columns)
            {
                int index;
                try
                {
                    index = reader.GetOrdinal(column);
                }
                catch (IndexOutOfRangeException)
                {
                    continue;
                }

                return reader.IsDBNull(index) ? null : reader.GetString(index);
            }

            return null;
        }

        private static DateTime? GetDate(SqlDataReader reader, string column)
        {
            try
            {
                int index = reader.GetOrdinal(column);
                return reader.IsDBNull(index) ? (DateTime?)null : reader.GetDateTime(index);
            }
            catch (IndexOutOfRangeException)
            {
                return null;
            }
        }

        private static int GetInt32Safe(SqlDataReader reader, string column, int defaultValue)
        {
            try
            {
                int index = reader.GetOrdinal(column);
                return reader.IsDBNull(index) ? defaultValue : reader.GetInt32(index);
            }
            catch (IndexOutOfRangeException)
            {
                return defaultValue;
            }
        }
    }
}


