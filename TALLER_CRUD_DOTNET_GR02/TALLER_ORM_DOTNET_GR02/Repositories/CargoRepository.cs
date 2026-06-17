using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using PRY_MONSTER_DOTNET_GR02.Data;
using PRY_MONSTER_DOTNET_GR02.Models;

namespace PRY_MONSTER_DOTNET_GR02.Repositories
{
    public class CargoRepository
    {
        private const string CargoJefeDepartamento = "Jefe de Departamento";
        private const string CargoJefeProyecto = "Jefe de Proyecto";
        private readonly MonsterContext context;

        public CargoRepository(MonsterContext context)
        {
            this.context = context;
        }

        public List<Cargo> Listar(string codigoDepartamento = null)
        {
            var cargos = new List<Cargo>();
            var sql = @"
                SELECT c.CodigoCargo, c.DescripcionCargo, c.CodigoDepartamento, c.Preestablecido,
                       d.NombreDepartamento
                FROM cargo c
                INNER JOIN departamento d ON d.CodigoDepartamento = c.CodigoDepartamento";

            if (!string.IsNullOrWhiteSpace(codigoDepartamento))
            {
                sql += " WHERE c.CodigoDepartamento = @codigoDepartamento";
            }

            sql += " ORDER BY d.NombreDepartamento, c.Preestablecido DESC, c.DescripcionCargo";

            using (var command = new SqlCommand(sql, context.Connection))
            {
                if (!string.IsNullOrWhiteSpace(codigoDepartamento))
                {
                    command.Parameters.AddWithValue("@codigoDepartamento", codigoDepartamento.Trim().ToUpperInvariant());
                }

                using (var reader = command.ExecuteReader())
                {
                    while (reader.Read())
                    {
                        cargos.Add(Mapear(reader));
                    }
                }
            }

            return cargos;
        }

        public Cargo BuscarPorCodigo(string codigoCargo)
        {
            codigoCargo = (codigoCargo ?? string.Empty).Trim().ToUpperInvariant();
            const string sql = @"
                SELECT c.CodigoCargo, c.DescripcionCargo, c.CodigoDepartamento, c.Preestablecido,
                       d.NombreDepartamento
                FROM cargo c
                INNER JOIN departamento d ON d.CodigoDepartamento = c.CodigoDepartamento
                WHERE c.CodigoCargo = @codigoCargo";

            using (var command = new SqlCommand(sql, context.Connection))
            {
                command.Parameters.AddWithValue("@codigoCargo", codigoCargo);
                using (var reader = command.ExecuteReader())
                {
                    return reader.Read() ? Mapear(reader) : null;
                }
            }
        }

        public Cargo Crear(Cargo cargo)
        {
            Validar(cargo, false);
            cargo.CodigoCargo = SiguienteCodigoCargo();
            cargo.Preestablecido = false;

            const string sql = @"
                INSERT INTO cargo (CodigoCargo, DescripcionCargo, CodigoDepartamento, Preestablecido)
                VALUES (@codigoCargo, @descripcionCargo, @codigoDepartamento, @preestablecido)";
            EjecutarGuardar(sql, cargo);
            return BuscarPorCodigo(cargo.CodigoCargo);
        }

        public Cargo Actualizar(string codigoCargo, Cargo cargo)
        {
            codigoCargo = (codigoCargo ?? string.Empty).Trim().ToUpperInvariant();
            var actual = BuscarPorCodigo(codigoCargo);
            if (actual == null)
            {
                throw new InvalidOperationException("El cargo no existe.");
            }

            if (EsCargoProtegido(actual))
            {
                throw new InvalidOperationException("Los cargos Jefe de Departamento y Jefe de Proyecto no se pueden modificar.");
            }

            cargo.CodigoCargo = actual.CodigoCargo;
            cargo.Preestablecido = actual.Preestablecido;
            Validar(cargo, true);

            const string sql = @"
                UPDATE cargo
                SET DescripcionCargo = @descripcionCargo,
                    CodigoDepartamento = @codigoDepartamento
                WHERE CodigoCargo = @codigoCargo";
            EjecutarGuardar(sql, cargo);
            return BuscarPorCodigo(cargo.CodigoCargo);
        }

        public void Eliminar(string codigoCargo)
        {
            codigoCargo = (codigoCargo ?? string.Empty).Trim().ToUpperInvariant();
            var cargo = BuscarPorCodigo(codigoCargo);
            if (cargo == null)
            {
                throw new InvalidOperationException("El cargo no existe.");
            }

            if (EsCargoProtegido(cargo))
            {
                throw new InvalidOperationException("Los cargos Jefe de Departamento y Jefe de Proyecto no se pueden eliminar.");
            }

            using (var transaction = context.Connection.BeginTransaction())
            {
                try
                {
                    using (var limpiar = new SqlCommand("UPDATE empleado SET CodigoCargo = NULL WHERE CodigoCargo = @codigoCargo", context.Connection, transaction))
                    {
                        limpiar.Parameters.AddWithValue("@codigoCargo", cargo.CodigoCargo);
                        limpiar.ExecuteNonQuery();
                    }

                    using (var eliminar = new SqlCommand("DELETE FROM cargo WHERE CodigoCargo = @codigoCargo", context.Connection, transaction))
                    {
                        eliminar.Parameters.AddWithValue("@codigoCargo", cargo.CodigoCargo);
                        eliminar.ExecuteNonQuery();
                    }

                    transaction.Commit();
                }
                catch
                {
                    transaction.Rollback();
                    throw;
                }
            }
        }

        public int ContarEmpleadosAsignados(string codigoCargo)
        {
            const string sql = "SELECT COUNT(*) FROM empleado WHERE CodigoCargo = @codigoCargo";
            using (var command = new SqlCommand(sql, context.Connection))
            {
                command.Parameters.AddWithValue("@codigoCargo", (codigoCargo ?? string.Empty).Trim().ToUpperInvariant());
                return Convert.ToInt32(command.ExecuteScalar());
            }
        }

        public void AsegurarCargoJefeDepartamento(string codigoDepartamento)
        {
            codigoDepartamento = (codigoDepartamento ?? string.Empty).Trim().ToUpperInvariant();
            if (string.IsNullOrWhiteSpace(codigoDepartamento))
            {
                return;
            }

            const string existeSql = @"
                SELECT COUNT(*)
                FROM cargo
                WHERE CodigoDepartamento = @codigoDepartamento
                  AND UPPER(LTRIM(RTRIM(DescripcionCargo))) = 'JEFE DE DEPARTAMENTO'";
            using (var existe = new SqlCommand(existeSql, context.Connection))
            {
                existe.Parameters.AddWithValue("@codigoDepartamento", codigoDepartamento);
                if (Convert.ToInt32(existe.ExecuteScalar()) > 0)
                {
                    return;
                }
            }

            var cargo = new Cargo
            {
                CodigoCargo = SiguienteCodigoCargo(),
                CodigoDepartamento = codigoDepartamento,
                DescripcionCargo = CargoJefeDepartamento,
                Preestablecido = true
            };

            const string insertSql = @"
                INSERT INTO cargo (CodigoCargo, DescripcionCargo, CodigoDepartamento, Preestablecido)
                VALUES (@codigoCargo, @descripcionCargo, @codigoDepartamento, 1)";
            EjecutarGuardar(insertSql, cargo);
        }

        private void Validar(Cargo cargo, bool actualizando)
        {
            if (cargo == null)
            {
                throw new InvalidOperationException("Debe enviar la informacion del cargo.");
            }

            cargo.CodigoDepartamento = (cargo.CodigoDepartamento ?? string.Empty).Trim().ToUpperInvariant();
            cargo.DescripcionCargo = (cargo.DescripcionCargo ?? string.Empty).Trim();

            if (string.IsNullOrWhiteSpace(cargo.CodigoDepartamento))
            {
                throw new InvalidOperationException("Debe seleccionar un departamento.");
            }

            if (string.IsNullOrWhiteSpace(cargo.DescripcionCargo))
            {
                throw new InvalidOperationException("La descripcion del cargo es obligatoria.");
            }

            if (!ExisteDepartamento(cargo.CodigoDepartamento))
            {
                throw new InvalidOperationException("El departamento seleccionado no existe.");
            }

            if (ExisteDescripcionDuplicada(cargo, actualizando))
            {
                throw new InvalidOperationException("Ya existe un cargo con esa descripcion en el departamento.");
            }
        }

        private bool ExisteDepartamento(string codigoDepartamento)
        {
            const string sql = "SELECT COUNT(*) FROM departamento WHERE CodigoDepartamento = @codigoDepartamento";
            using (var command = new SqlCommand(sql, context.Connection))
            {
                command.Parameters.AddWithValue("@codigoDepartamento", codigoDepartamento);
                return Convert.ToInt32(command.ExecuteScalar()) > 0;
            }
        }

        private bool ExisteDescripcionDuplicada(Cargo cargo, bool actualizando)
        {
            var sql = @"
                SELECT COUNT(*)
                FROM cargo
                WHERE CodigoDepartamento = @codigoDepartamento
                  AND UPPER(LTRIM(RTRIM(DescripcionCargo))) = UPPER(LTRIM(RTRIM(@descripcionCargo)))";

            if (actualizando)
            {
                sql += " AND CodigoCargo <> @codigoCargo";
            }

            using (var command = new SqlCommand(sql, context.Connection))
            {
                command.Parameters.AddWithValue("@codigoDepartamento", cargo.CodigoDepartamento);
                command.Parameters.AddWithValue("@descripcionCargo", cargo.DescripcionCargo);
                if (actualizando)
                {
                    command.Parameters.AddWithValue("@codigoCargo", cargo.CodigoCargo);
                }
                return Convert.ToInt32(command.ExecuteScalar()) > 0;
            }
        }

        private string SiguienteCodigoCargo()
        {
            const string sql = @"
                SELECT ISNULL(MAX(TRY_CONVERT(INT, SUBSTRING(CodigoCargo, 2, 2))), 0) + 1
                FROM cargo
                WHERE CodigoCargo LIKE 'C[0-9][0-9]'";
            using (var command = new SqlCommand(sql, context.Connection))
            {
                var siguiente = Convert.ToInt32(command.ExecuteScalar());
                return "C" + siguiente.ToString("00");
            }
        }

        private static bool EsCargoProtegido(Cargo cargo)
        {
            if (cargo == null || cargo.DescripcionCargo == null)
            {
                return false;
            }

            return cargo.Preestablecido
                || string.Equals(cargo.DescripcionCargo, CargoJefeDepartamento, StringComparison.OrdinalIgnoreCase)
                || string.Equals(cargo.DescripcionCargo, CargoJefeProyecto, StringComparison.OrdinalIgnoreCase);
        }

        private void EjecutarGuardar(string sql, Cargo cargo)
        {
            using (var command = new SqlCommand(sql, context.Connection))
            {
                command.Parameters.AddWithValue("@codigoCargo", cargo.CodigoCargo);
                command.Parameters.AddWithValue("@descripcionCargo", cargo.DescripcionCargo);
                command.Parameters.AddWithValue("@codigoDepartamento", cargo.CodigoDepartamento);
                command.Parameters.AddWithValue("@preestablecido", cargo.Preestablecido);
                command.ExecuteNonQuery();
            }
        }

        private static Cargo Mapear(SqlDataReader reader)
        {
            return new Cargo
            {
                CodigoCargo = GetString(reader, "CodigoCargo"),
                DescripcionCargo = GetString(reader, "DescripcionCargo"),
                CodigoDepartamento = GetString(reader, "CodigoDepartamento"),
                Preestablecido = GetBoolean(reader, "Preestablecido"),
                NombreDepartamento = GetString(reader, "NombreDepartamento")
            };
        }

        private static string GetString(SqlDataReader reader, string column)
        {
            var index = reader.GetOrdinal(column);
            return reader.IsDBNull(index) ? null : reader.GetString(index);
        }

        private static bool GetBoolean(SqlDataReader reader, string column)
        {
            var index = reader.GetOrdinal(column);
            return !reader.IsDBNull(index) && Convert.ToBoolean(reader.GetValue(index));
        }
    }
}
