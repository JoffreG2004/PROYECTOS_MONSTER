using System;

namespace PRY_MONSTER_DOTNET_GR02.Models
{
    public class Departamento
    {
        public string CodigoDepartamento { get; set; }
        public string NombreDepartamento { get; set; }
        public int NumeroDepartamento { get; set; }
        public string CodigoEmpleadoJefe { get; set; }
        public DateTime? FechaInicioJefatura { get; set; }
        public Empleado EmpleadoJefe { get; set; }
        public string NombreEmpleadoJefe { get; set; }
    }
}
