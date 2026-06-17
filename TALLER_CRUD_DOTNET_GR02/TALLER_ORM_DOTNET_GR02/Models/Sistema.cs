using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace PRY_MONSTER_DOTNET_GR02.Models
{
    [Table("sistema")]
    public class Sistema
    {
        [Key]
        [Column("CodigoSistema")]
        [StringLength(1)]
        public string CodigoSistema { get; set; }

        [Column("DescripcionSistema")]
        [StringLength(50)]
        public string DescripcionSistema { get; set; }

        public virtual ICollection<Opcion> Opciones { get; set; } = new HashSet<Opcion>();
    }
}
