// =============================================================
// DDL - Base de datos bd_monster_gr02
// Proyecto: MONGODB_MONSTER_DOTNET_GR02
// Ejecutar con mongosh conectado a MongoDB Atlas.
// =============================================================

db = db.getSiblingDB("bd_monster_gr02");

// MongoDB crea la base al crear la primera colección o documento.
if (!db.getCollectionNames().includes("usuario")) {
  db.createCollection("usuario", {
    validator: {
      $jsonSchema: {
        bsonType: "object",
        required: ["_id", "Password", "CodigoEstado", "FechaCreacion"],
        properties: {
          _id: { bsonType: "string", description: "Código único del usuario." },
          Password: { bsonType: "string", description: "Hash SHA-256 de la contraseña." },
          CodigoEmpleado: { bsonType: ["string", "null"] },
          CodigoEstado: { enum: ["A", "I"], description: "A: activo; I: inactivo." },
          DescripcionEstado: { bsonType: ["string", "null"] },
          NombreEmpleado: { bsonType: ["string", "null"] },
          Foto: { bsonType: ["string", "null"] },
          FechaCreacion: { bsonType: "date" },
          FechaModificacion: { bsonType: ["date", "null"] }
        }
      }
    },
    validationLevel: "strict",
    validationAction: "error"
  });
} else {
  db.runCommand({
    collMod: "usuario",
    validator: {
      $jsonSchema: {
        bsonType: "object",
        required: ["_id", "Password", "CodigoEstado", "FechaCreacion"],
        properties: {
          _id: { bsonType: "string" },
          Password: { bsonType: "string" },
          CodigoEmpleado: { bsonType: ["string", "null"] },
          CodigoEstado: { enum: ["A", "I"] },
          DescripcionEstado: { bsonType: ["string", "null"] },
          NombreEmpleado: { bsonType: ["string", "null"] },
          Foto: { bsonType: ["string", "null"] },
          FechaCreacion: { bsonType: "date" },
          FechaModificacion: { bsonType: ["date", "null"] }
        }
      }
    },
    validationLevel: "strict",
    validationAction: "error"
  });
}

// _id ya tiene un índice único automático. Este índice ayuda al filtro por estado del login.
db.usuario.createIndex({ CodigoEstado: 1 }, { name: "IX_usuario_CodigoEstado" });
print("DDL ejecutado: bd_monster_gr02.usuario lista.");
