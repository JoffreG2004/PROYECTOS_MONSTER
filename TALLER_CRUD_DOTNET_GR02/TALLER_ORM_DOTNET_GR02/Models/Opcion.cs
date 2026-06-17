using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using PRY_MONSTER_DOTNET_GR02;

namespace PRY_MONSTER_DOTNET_GR02.Models
{
    [Table("opcion")]
    public class Opcion
    {
        [Key]
        [Column("CodigoOpcion")]
        [StringLength(3)]
        public string CodigoOpcion { get; set; }

        [Column("DescripcionOpcion")]
        [StringLength(100)]
        public string DescripcionOpcion { get; set; }

        [Column("CodigoSistema")]
        [StringLength(1)]
        public string CodigoSistema { get; set; }

        [ForeignKey("CodigoSistema")]
        public virtual Sistema Sistema { get; set; }

        public virtual ICollection<opc_per> OpcPers { get; set; } = new HashSet<opc_per>();
    }
}
