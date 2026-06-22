// =============================================================
//  Seed de usuarios para el login (colección "usuario")
//  Proyecto: TALLER_MONGO_DOTNET_GR02
// =============================================================
//
//  CÓMO EJECUTARLO con mongosh (línea de comandos):
//
//    mongosh "mongodb+srv://JoffreGQ:TU_PASSWORD@cluster0.yztxrwi.mongodb.net/" seed-usuarios.mongo.js
//
//  (reemplaza TU_PASSWORD por la contraseña real del usuario de Atlas)
//
//  Credenciales que crea (contraseñas en SHA-256, igual que el sistema SQL):
//    Usuario: admin   Contraseña: admin    (Activo)
//    Usuario: E01     Contraseña: 1234     (Activo)
//    Usuario: E02     Contraseña: 1234     (Activo)
//    Usuario: E03     Contraseña: 1234     (Inactivo  -> el login lo debe rechazar)
//
//  Es idempotente: puedes correrlo varias veces sin duplicar.
// =============================================================

// Forzamos la base de datos para que coincida con el Web.config.
db = db.getSiblingDB("bd_monster_gr02");

const usuarios = [
  {
    _id: "admin",
    Password: "8c6976e5b5410415bde908bd4dee15dfb167a9c873fc4bb8a81f6f2ab448a918", // admin
    CodigoEmpleado: null,
    CodigoEstado: "A",
    DescripcionEstado: "Activo",
    NombreEmpleado: "Administrador RRHH",
    Foto: null,
    FechaCreacion: new Date()
  },
  {
    _id: "E01",
    Password: "03ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4", // 1234
    CodigoEmpleado: "E01",
    CodigoEstado: "A",
    DescripcionEstado: "Activo",
    NombreEmpleado: "Joffre Gómez",
    Foto: null,
    FechaCreacion: new Date()
  },
  {
    _id: "E02",
    Password: "03ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4", // 1234
    CodigoEmpleado: "E02",
    CodigoEstado: "A",
    DescripcionEstado: "Activo",
    NombreEmpleado: "Empleado Dos",
    Foto: null,
    FechaCreacion: new Date()
  },
  {
    _id: "E03",
    Password: "03ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4", // 1234
    CodigoEmpleado: "E03",
    CodigoEstado: "I",
    DescripcionEstado: "Inactivo",
    NombreEmpleado: "Empleado Tres",
    Foto: null,
    FechaCreacion: new Date()
  }
];

const col = db.getCollection("usuario");
let nuevos = 0;
let reemplazados = 0;

for (const u of usuarios) {
  const res = col.replaceOne({ _id: u._id }, u, { upsert: true });
  if (res.upsertedCount && res.upsertedCount > 0) {
    nuevos++;
  } else {
    reemplazados++;
  }
}

print("==================================================");
print("Base: " + db.getName() + "  |  Colección: usuario");
print("Usuarios procesados: " + usuarios.length +
      " (nuevos: " + nuevos + ", reemplazados: " + reemplazados + ")");
print("==================================================");
printjson(col.find({}, { Password: 0 }).toArray());
