using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;
using PRY_MONSTER_DOTNET_GR02;

namespace PRY_MONSTER_DOTNET_GR02.Models
{
    [Table("perfil")]
    public class Perfil
    {
        [Key]
        [Column("CodigoPerfil")]
        [StringLength(8)]
        public string CodigoPerfil { get; set; }

        [Column("DescripcionPerfil")]
        [StringLength(100)]
        public string DescripcionPerfil { get; set; }

        [Column("Observaciones")]
        public string Observaciones { get; set; }

        public virtual ICollection<UsuPer> UsuPers { get; set; } = new HashSet<UsuPer>();
        public virtual ICollection<opc_per> OpcPers { get; set; } = new HashSet<opc_per>();
    }
}
