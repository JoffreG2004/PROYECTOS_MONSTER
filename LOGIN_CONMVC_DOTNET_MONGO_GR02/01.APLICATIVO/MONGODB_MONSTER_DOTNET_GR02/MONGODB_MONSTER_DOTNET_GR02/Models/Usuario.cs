using System;
using MongoDB.Bson.Serialization.Attributes;

namespace PRY_MONSTER_DOTNET_GR02.Models
{
    /// <summary>
    /// Documento de la colección "usuario" en MongoDB.
    /// A diferencia del modelo relacional, el estado y los datos del empleado
    /// se guardan embebidos en el mismo documento (sin JOINs).
    /// </summary>
    [BsonIgnoreExtraElements]
    public class Usuario
    {
        // En Mongo el código de usuario se usa como _id del documento.
        [BsonId]
        public string CodigoUsuario { get; set; }

        [BsonElement("Password")]
        public string Password { get; set; }

        [BsonElement("CodigoEmpleado")]
        [BsonIgnoreIfNull]
        public string CodigoEmpleado { get; set; }

        [BsonElement("CodigoEstado")]
        public string CodigoEstado { get; set; }

        [BsonElement("DescripcionEstado")]
        [BsonIgnoreIfNull]
        public string DescripcionEstado { get; set; }

        [BsonElement("NombreEmpleado")]
        [BsonIgnoreIfNull]
        public string NombreEmpleado { get; set; }

        [BsonElement("Foto")]
        [BsonIgnoreIfNull]
        public string Foto { get; set; }

        [BsonElement("FechaCreacion")]
        [BsonIgnoreIfNull]
        public DateTime? FechaCreacion { get; set; }

        [BsonElement("FechaModificacion")]
        [BsonIgnoreIfNull]
        public DateTime? FechaModificacion { get; set; }
    }
}
