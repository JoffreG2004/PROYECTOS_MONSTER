using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using PRY_MONSTER_DOTNET_GR02.Data;
using PRY_MONSTER_DOTNET_GR02.Models;

namespace PRY_MONSTER_DOTNET_GR02.Repositories
{
    public class EmpleadoRepository
    {
        private readonly MonsterContext context;

        public EmpleadoRepository(MonsterContext context)
        {
            this.context = context;
        }

        public List<Empleado> Listar()
        {
            var empleados = new List<Empleado>();
            const string sql = @"
                SELECT e.CodigoEmpleado, e.Apellidos, e.PrimerNombre, e.SegundoNombre,
                       e.FechaNacimiento, e.Direccion, e.Telefono, e.Email, e.CedulaEmpleado, e.Foto,
                       e.CodigoDepartamento, e.CodigoCargo,
                       d.NombreDepartamento, c.DescripcionCargo
                FROM empleado e
                LEFT JOIN departamento d ON d.CodigoDepartamento = e.CodigoDepartamento
                LEFT JOIN cargo c ON c.CodigoCargo = e.CodigoCargo
                ORDER BY e.CodigoEmpleado";

            using (var command = new SqlCommand(sql, context.Connection))
            using (var reader = command.ExecuteReader())
            {
                while (reader.Read())
                {
                    empleados.Add(Mapear(reader));
                }
            }

            return empleados;
        }

        public List<Empleado> ListarDisponiblesParaJefatura()
        {
            var empleados = new List<Empleado>();
            const string sql = @"
                SELECT e.CodigoEmpleado, e.Apellidos, e.PrimerNombre, e.SegundoNombre,
                       e.FechaNacimiento, e.Direccion, e.Telefono, e.Email, e.CedulaEmpleado, e.Foto,
                       e.CodigoDepartamento, e.CodigoCargo,
                       d.NombreDepartamento, c.DescripcionCargo
                FROM empleado e
                LEFT JOIN departamento d ON d.CodigoDepartamento = e.CodigoDepartamento
                LEFT JOIN cargo c ON c.CodigoCargo = e.CodigoCargo
                WHERE NOT EXISTS (
                    SELECT 1
                    FROM usuario u
                    INNER JOIN usuper up ON up.CodigoUsuario = u.CodigoUsuario
                    INNER JOIN perfil p ON p.CodigoPerfil = up.CodigoPerfil
                    WHERE u.CodigoEmpleado = e.CodigoEmpleado
                      AND u.CodigoEstado = 'A'
                      AND up.FechaRetiro IS NULL
                      AND (UPPER(p.CodigoPerfil) = 'P_RRHH' OR UPPER(p.DescripcionPerfil) LIKE '%RRHH%')
                )
                ORDER BY e.CodigoEmpleado";

            using (var command = new SqlCommand(sql, context.Connection))
            using (var reader = command.ExecuteReader())
            {
                while (reader.Read())
                {
                    empleados.Add(Mapear(reader));
                }
            }

            return empleados;
        }

        public Empleado BuscarPorCodigo(string codigoEmpleado)
        {
            const string sql = @"
                SELECT e.CodigoEmpleado, e.Apellidos, e.PrimerNombre, e.SegundoNombre,
                       e.FechaNacimiento, e.Direccion, e.Telefono, e.Email, e.CedulaEmpleado, e.Foto,
                       e.CodigoDepartamento, e.CodigoCargo,
                       d.NombreDepartamento, c.DescripcionCargo
                FROM empleado e
                LEFT JOIN departamento d ON d.CodigoDepartamento = e.CodigoDepartamento
                LEFT JOIN cargo c ON c.CodigoCargo = e.CodigoCargo
                WHERE e.CodigoEmpleado = @codigoEmpleado";

            using (var command = new SqlCommand(sql, context.Connection))
            {
                command.Parameters.AddWithValue("@codigoEmpleado", codigoEmpleado);
                using (var reader = command.ExecuteReader())
                {
                    return reader.Read() ? Mapear(reader) : null;
                }
            }
        }

        public void Crear(Empleado empleado)
        {
            Validar(empleado);

            if (BuscarPorCodigo(empleado.CodigoEmpleado) != null)
            {
                throw new InvalidOperationException("Ya existe un empleado con ese codigo.");
            }

            const string sql = @"
                INSERT INTO empleado
                    (CodigoEmpleado, Apellidos, PrimerNombre, SegundoNombre, FechaNacimiento, Direccion,
                     Telefono, Email, CedulaEmpleado, Foto, CodigoDepartamento, CodigoCargo)
                VALUES
                    (@codigoEmpleado, @apellidos, @primerNombre, @segundoNombre, @fechaNacimiento, @direccion,
                     @telefono, @email, @cedulaEmpleado, @foto, @codigoDepartamento, @codigoCargo)";
            EjecutarGuardar(sql, empleado);
        }

        public void Actualizar(string codigoEmpleado, Empleado empleado)
        {
            codigoEmpleado = (codigoEmpleado ?? string.Empty).Trim().ToUpperInvariant();
            if (BuscarPorCodigo(codigoEmpleado) == null)
            {
                throw new InvalidOperationException("El empleado no existe.");
            }

            empleado.CodigoEmpleado = codigoEmpleado;
            Validar(empleado);

            const string sql = @"
                UPDATE empleado
                SET Apellidos = @apellidos,
                    PrimerNombre = @primerNombre,
                    SegundoNombre = @segundoNombre,
                    FechaNacimiento = @fechaNacimiento,
                    Direccion = @direccion,
                    Telefono = @telefono,
                    Email = @email,
                    CedulaEmpleado = @cedulaEmpleado,
                    Foto = @foto,
                    CodigoDepartamento = @codigoDepartamento,
                    CodigoCargo = @codigoCargo
                WHERE CodigoEmpleado = @codigoEmpleado";
            EjecutarGuardar(sql, empleado);
        }

        public void Eliminar(string codigoEmpleado)
        {
            codigoEmpleado = (codigoEmpleado ?? string.Empty).Trim().ToUpperInvariant();
            const string sql = "DELETE FROM empleado WHERE CodigoEmpleado = @codigoEmpleado";
            using (var command = new SqlCommand(sql, context.Connection))
            {
                command.Parameters.AddWithValue("@codigoEmpleado", codigoEmpleado);
                var filas = command.ExecuteNonQuery();
                if (filas == 0)
                {
                    throw new InvalidOperationException("El empleado no existe.");
                }
            }
        }

        private void Validar(Empleado empleado)
        {
            if (empleado == null)
            {
                throw new InvalidOperationException("Debe enviar la informacion del empleado.");
            }

            empleado.CodigoEmpleado = (empleado.CodigoEmpleado ?? string.Empty).Trim().ToUpperInvariant();
            empleado.PrimerNombre = (empleado.PrimerNombre ?? string.Empty).Trim();
            empleado.SegundoNombre = (empleado.SegundoNombre ?? string.Empty).Trim();
            empleado.Apellidos = (empleado.Apellidos ?? string.Empty).Trim();
            empleado.Email = (empleado.Email ?? string.Empty).Trim();
            empleado.Telefono = (empleado.Telefono ?? string.Empty).Trim();
            empleado.CedulaEmpleado = (empleado.CedulaEmpleado ?? string.Empty).Trim();
            empleado.Direccion = string.IsNullOrWhiteSpace(empleado.Direccion) ? "Sin direccion registrada" : empleado.Direccion.Trim();
            empleado.Foto = string.IsNullOrWhiteSpace(empleado.Foto) ? "sin-foto.png" : empleado.Foto.Trim();
            empleado.CodigoDepartamento = (empleado.CodigoDepartamento ?? string.Empty).Trim().ToUpperInvariant();
            empleado.CodigoCargo = (empleado.CodigoCargo ?? string.Empty).Trim().ToUpperInvariant();

            if (empleado.CodigoEmpleado.Length != 3)
            {
                throw new InvalidOperationException("El codigo del empleado debe tener 3 caracteres.");
            }

            if (string.IsNullOrWhiteSpace(empleado.PrimerNombre) || string.IsNullOrWhiteSpace(empleado.Apellidos))
            {
                throw new InvalidOperationException("Debe registrar nombres y apellidos del empleado.");
            }

            if (string.IsNullOrWhiteSpace(empleado.CodigoDepartamento))
            {
                throw new InvalidOperationException("Debe seleccionar el departamento del empleado.");
            }

            if (string.IsNullOrWhiteSpace(empleado.CodigoCargo))
            {
                throw new InvalidOperationException("Debe seleccionar el cargo del empleado.");
            }

            if (!CargoPerteneceADepartamento(empleado.CodigoCargo, empleado.CodigoDepartamento))
            {
                throw new InvalidOperationException("El cargo seleccionado no pertenece al departamento.");
            }

            if (!empleado.FechaNacimiento.HasValue)
            {
                empleado.FechaNacimiento = new DateTime(1990, 1, 1);
            }
        }

        private bool CargoPerteneceADepartamento(string codigoCargo, string codigoDepartamento)
        {
            const string sql = @"
                SELECT COUNT(*)
                FROM cargo
                WHERE CodigoCargo = @codigoCargo
                  AND CodigoDepartamento = @codigoDepartamento";
            using (var command = new SqlCommand(sql, context.Connection))
            {
                command.Parameters.AddWithValue("@codigoCargo", codigoCargo);
                command.Parameters.AddWithValue("@codigoDepartamento", codigoDepartamento);
                return Convert.ToInt32(command.ExecuteScalar()) > 0;
            }
        }

        private void EjecutarGuardar(string sql, Empleado empleado)
        {
            using (var command = new SqlCommand(sql, context.Connection))
            {
                command.Parameters.AddWithValue("@codigoEmpleado", empleado.CodigoEmpleado);
                command.Parameters.AddWithValue("@apellidos", empleado.Apellidos);
                command.Parameters.AddWithValue("@primerNombre", empleado.PrimerNombre);
                command.Parameters.AddWithValue("@segundoNombre", (object)empleado.SegundoNombre ?? DBNull.Value);
                command.Parameters.AddWithValue("@fechaNacimiento", empleado.FechaNacimiento.Value);
                command.Parameters.AddWithValue("@direccion", empleado.Direccion);
                command.Parameters.AddWithValue("@telefono", (object)empleado.Telefono ?? DBNull.Value);
                command.Parameters.AddWithValue("@email", (object)empleado.Email ?? DBNull.Value);
                command.Parameters.AddWithValue("@cedulaEmpleado", (object)empleado.CedulaEmpleado ?? DBNull.Value);
                command.Parameters.AddWithValue("@foto", empleado.Foto);
                command.Parameters.AddWithValue("@codigoDepartamento", empleado.CodigoDepartamento);
                command.Parameters.AddWithValue("@codigoCargo", empleado.CodigoCargo);
                command.ExecuteNonQuery();
            }
        }

        private static Empleado Mapear(SqlDataReader reader)
        {
            return new Empleado
            {
                CodigoEmpleado = GetString(reader, "CodigoEmpleado"),
                Apellidos = GetString(reader, "Apellidos"),
                PrimerNombre = GetString(reader, "PrimerNombre"),
                SegundoNombre = GetString(reader, "SegundoNombre"),
                FechaNacimiento = GetDate(reader, "FechaNacimiento"),
                Direccion = GetString(reader, "Direccion"),
                Telefono = GetString(reader, "Telefono"),
                Email = GetString(reader, "Email"),
                CedulaEmpleado = GetString(reader, "CedulaEmpleado"),
                Foto = GetString(reader, "Foto"),
                CodigoDepartamento = GetString(reader, "CodigoDepartamento"),
                CodigoCargo = GetString(reader, "CodigoCargo"),
                NombreDepartamento = GetString(reader, "NombreDepartamento"),
                DescripcionCargo = GetString(reader, "DescripcionCargo")
            };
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
    }
}
