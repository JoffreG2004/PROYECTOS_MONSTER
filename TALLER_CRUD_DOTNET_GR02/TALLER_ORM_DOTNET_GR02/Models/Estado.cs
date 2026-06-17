using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace PRY_MONSTER_DOTNET_GR02.Models
{
    [Table("estado")]
    public class Estado
    {
        [Key]
        [Column("CodigoEstado")]
        [StringLength(1)]
        public string CodigoEstado { get; set; }

        [Column("DescripcionEstado")]
        [StringLength(50)]
        public string DescripcionEstado { get; set; }
    }
}
