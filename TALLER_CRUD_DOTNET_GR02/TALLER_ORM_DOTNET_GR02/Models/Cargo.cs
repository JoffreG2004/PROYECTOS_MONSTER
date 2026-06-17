using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace PRY_MONSTER_DOTNET_GR02.Models
{
    [Table("cargo")]
    public class Cargo
    {
        [Key]
        [Column("CodigoCargo")]
        [StringLength(3)]
        public string CodigoCargo { get; set; }

        [Column("DescripcionCargo")]
        [StringLength(100)]
        public string DescripcionCargo { get; set; }

        [Column("CodigoDepartamento")]
        [StringLength(3)]
        public string CodigoDepartamento { get; set; }

        [Column("Preestablecido")]
        public bool Preestablecido { get; set; }

        [NotMapped]
        public string NombreDepartamento { get; set; }
    }
}
