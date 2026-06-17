using System;
using System.ComponentModel.DataAnnotations.Schema;

namespace PRY_MONSTER_DOTNET_GR02.Models
{
    [Table("opc_per")]
    public class OpcPer
    {
        [Column("CodigoOpcion")]
        public string CodigoOpcion { get; set; }

        [Column("CodigoPerfil")]
        public string CodigoPerfil { get; set; }

        [Column("FechaAsignacion")]
        public DateTime? FechaAsignacion { get; set; }

        [Column("FechaRetiro")]
        public DateTime? FechaRetiro { get; set; }

        [ForeignKey("CodigoOpcion")]
        public virtual Opcion Opcion { get; set; }

        [ForeignKey("CodigoPerfil")]
        public virtual Perfil Perfil { get; set; }
    }
}
