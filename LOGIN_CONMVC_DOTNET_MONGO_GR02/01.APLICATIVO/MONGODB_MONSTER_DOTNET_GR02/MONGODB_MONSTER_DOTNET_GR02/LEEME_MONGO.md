# TALLER_MONGO_DOTNET_GR02 — Login con MongoDB

Copia del proyecto SQL Server pero con la **autenticación migrada a MongoDB**.
Por ahora **solo el login funciona**; el resto del sistema muestra una página
**"Próximamente"**.

El proyecto original con SQL Server (`TALLER_ORM_DOTNET_GR02`) queda **intacto**
para poder comparar.

---

## Qué cambió respecto al proyecto SQL Server

| Capa | SQL Server (original) | MongoDB (este proyecto) |
|------|----------------------|--------------------------|
| Driver | `System.Data.SqlClient` | `MongoDB.Driver` |
| Contexto | `Data/MonsterContext.cs` | `Data/MongoDbContext.cs` |
| Login | `Repositories/LoginRepository.cs` (SQL + JOINs) | `Repositories/LoginRepository.cs` (consultas de documentos) |
| Modelo | tablas `usuario` + `estado` (FK) | colección `usuario` (estado embebido) |
| Config | `connectionStrings` (EF) | `appSettings` Mongo en `Web.config` |

Lo que se conserva igual: vistas de login, estilos, `SeguridadUtil` (SHA-256),
flujo de sesión e invitado.

---

## Pasos para dejarlo funcionando

### 1. Instalar el driver de MongoDB (NuGet)
En Visual Studio: **Herramientas → NuGet → Consola del Administrador de paquetes**,
seleccionar el proyecto `MONGO_DOTNET_GR02` y ejecutar:

```powershell
Install-Package MongoDB.Driver -Version 2.28.0
```

> Esto agrega `MongoDB.Driver`, `MongoDB.Bson` y dependencias, y actualiza
> automáticamente el `.csproj`, `packages.config` y los binding redirects del `Web.config`.
> (En .NET Framework 4.7.2 usar la línea 2.x del driver).

### 2. Configurar la conexión en `Web.config`
```xml
<add key="MongoConnectionString" value="mongodb://localhost:27017" />
<add key="MongoDatabase" value="bd_monster_gr02" />
```
- **Local:** dejar `mongodb://localhost:27017` (requiere MongoDB instalado/servicio activo).
- **Atlas (nube):** `mongodb+srv://usuario:clave@cluster0.xxxxx.mongodb.net`

### 3. Ejecutar
- Compilar y correr (IIS Express, puerto SSL `44370`).
- Al abrir el login, si Mongo está disponible se **siembra un usuario demo**
  automáticamente (solo si la colección `usuario` está vacía):

```
Usuario:     ADMIN
Contraseña:  Admin123*
```

---

## Estructura de un documento `usuario` en Mongo
```json
{
  "_id": "ADMIN",
  "Password": "<hash SHA-256>",
  "CodigoEmpleado": "E01",
  "CodigoEstado": "A",
  "DescripcionEstado": "Activo",
  "NombreEmpleado": "Administrador Mongo",
  "FechaCreacion": "2026-06-22T00:00:00Z"
}
```

El login valida: que el usuario exista, que `CodigoEstado == "A"` y que la
contraseña coincida (SHA-256). Si la clave estuviera en texto plano, se migra
a SHA-256 en el primer inicio de sesión correcto.
