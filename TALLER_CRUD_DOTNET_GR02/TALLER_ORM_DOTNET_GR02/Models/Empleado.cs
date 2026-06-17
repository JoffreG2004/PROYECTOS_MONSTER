using System;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace PRY_MONSTER_DOTNET_GR02.Models
{
    [Table("empleado")]
    public class Empleado
    {
        [Key]
        [Column("CodigoEmpleado")]
        [StringLength(3)]
        public string CodigoEmpleado { get; set; }

        [Column("Apellidos")]
        [StringLength(80)]
        public string Apellidos { get; set; }

        [Column("PrimerNombre")]
        [StringLength(40)]
        public string PrimerNombre { get; set; }

        [Column("SegundoNombre")]
        [StringLength(40)]
        public string SegundoNombre { get; set; }

        [NotMapped]
        public string Nombres 
        { 
            get 
            { 
                return string.Join(" ", new[] { PrimerNombre, SegundoNombre }).Trim();
            }
        }

        [Column("FechaNacimiento")]
        public DateTime? FechaNacimiento { get; set; }

        [Column("Direccion")]
        [StringLength(200)]
        public string Direccion { get; set; }

        [Column("Telefono")]
        [StringLength(15)]
        public string Telefono { get; set; }

        [Column("Email")]
        [StringLength(100)]
        public string Email { get; set; }

        [Column("CedulaEmpleado")]
        [StringLength(10)]
        public string CedulaEmpleado { get; set; }

        [Column("Foto")]
        [StringLength(100)]
        public string Foto { get; set; }

        [Column("CodigoDepartamento")]
        [StringLength(3)]
        public string CodigoDepartamento { get; set; }

        [Column("CodigoCargo")]
        [StringLength(3)]
        public string CodigoCargo { get; set; }

        [NotMapped]
        public string NombreDepartamento { get; set; }

        [NotMapped]
        public string DescripcionCargo { get; set; }
    }
}
