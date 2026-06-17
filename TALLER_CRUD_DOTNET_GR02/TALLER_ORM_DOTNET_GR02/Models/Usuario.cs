using System;
using System.Collections.Generic;
using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace PRY_MONSTER_DOTNET_GR02.Models
{
    [Table("usuario")]
    public class Usuario
    {
        [Key]
        [Column("CodigoUsuario")]
        [StringLength(20)]
        public string CodigoUsuario { get; set; }

        [Column("Password")]
        [StringLength(255)]
        public string Password { get; set; }

        [Column("FechaCreacion")]
        public DateTime? FechaCreacion { get; set; }

        [Column("FechaModificacion")]
        public DateTime? FechaModificacion { get; set; }

        [Column("PieFirma")]
        [StringLength(100)]
        public string PieFirma { get; set; }

        [Column("CorreoRecuperacion")]
        [StringLength(100)]
        public string CorreoRecuperacion { get; set; }

        [Column("CodigoEmpleado")]
        [StringLength(3)]
        public string CodigoEmpleado { get; set; }

        [Column("CodigoEstado")]
        [StringLength(1)]
        public string CodigoEstado { get; set; }

        [ForeignKey("CodigoEmpleado")]
        public virtual Empleado Empleado { get; set; }

        [ForeignKey("CodigoEstado")]
        public virtual Estado Estado { get; set; }

        public virtual ICollection<UsuPer> UsuPers { get; set; } = new HashSet<UsuPer>();
    }
}
