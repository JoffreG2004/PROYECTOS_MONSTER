// =============================================================
// DML - Datos iniciales de la colección usuario
// Ejecutar después de 01_DDL_MongoDB.js.
// =============================================================

db = db.getSiblingDB("bd_monster_gr02");

const fechaActual = new Date();
const usuarios = [
  {
    _id: "ADMIN",
    Password: "0a5bc3e342432f1bad92ffd51b785343ec72906cdba6a26131060b008e786656", // Admin123*
    CodigoEmpleado: "E01",
    CodigoEstado: "A",
    DescripcionEstado: "Activo",
    NombreEmpleado: "Administrador Mongo",
    Foto: null,
    FechaCreacion: fechaActual,
    FechaModificacion: null
  },
  {
    _id: "E01",
    Password: "03ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4", // 1234
    CodigoEmpleado: "E01",
    CodigoEstado: "A",
    DescripcionEstado: "Activo",
    NombreEmpleado: "Joffre Gómez",
    Foto: null,
    FechaCreacion: fechaActual,
    FechaModificacion: null
  },
  {
    _id: "E02",
    Password: "03ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4", // 1234
    CodigoEmpleado: "E02",
    CodigoEstado: "A",
    DescripcionEstado: "Activo",
    NombreEmpleado: "Empleado Dos",
    Foto: null,
    FechaCreacion: fechaActual,
    FechaModificacion: null
  },
  {
    _id: "E03",
    Password: "03ac674216f3e15c761ee1a5e255f067953623c8b388b4459e13f978d7c846f4", // 1234
    CodigoEmpleado: "E03",
    CodigoEstado: "I",
    DescripcionEstado: "Inactivo",
    NombreEmpleado: "Empleado Tres",
    Foto: null,
    FechaCreacion: fechaActual,
    FechaModificacion: null
  }
];

usuarios.forEach(usuario => {
  db.usuario.replaceOne({ _id: usuario._id }, usuario, { upsert: true });
});

print("DML ejecutado: " + usuarios.length + " usuarios insertados o actualizados.");
printjson(db.usuario.find({}, { Password: 0 }).toArray());
