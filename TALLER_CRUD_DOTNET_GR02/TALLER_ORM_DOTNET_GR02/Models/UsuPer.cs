using System;
using System.ComponentModel.DataAnnotations.Schema;

namespace PRY_MONSTER_DOTNET_GR02.Models
{
    [Table("usuper")]
    public class UsuPer
    {
        [Column("CodigoUsuario")]
        public string CodigoUsuario { get; set; }

        [Column("CodigoPerfil")]
        public string CodigoPerfil { get; set; }

        [Column("FechaAsignacion")]
        public DateTime? FechaAsignacion { get; set; }

        [Column("FechaRetiro")]
        public DateTime? FechaRetiro { get; set; }

        [ForeignKey("CodigoUsuario")]
        public virtual Usuario Usuario { get; set; }

        [ForeignKey("CodigoPerfil")]
        public virtual Perfil Perfil { get; set; }
    }
}
