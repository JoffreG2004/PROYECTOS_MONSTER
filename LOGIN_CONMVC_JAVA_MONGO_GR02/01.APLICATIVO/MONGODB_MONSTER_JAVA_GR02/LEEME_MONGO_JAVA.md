# MONGODB_MONSTER_JAVA_GR02 — Login con MongoDB (versión Java)

Equivalente **en Java (Spring Boot + JSP)** del proyecto .NET `MONGODB_MONSTER_DOTNET_GR02`.
Se conecta a la **misma base de datos MongoDB Atlas** (`bd_monster_gr02`, colección `usuario`).
Por ahora **solo el login funciona**; el resto del sistema muestra la pantalla de
inicio con los módulos en modo "Próximamente".

## Stack
- Spring Boot 4.0.6 (Java 17), Spring MVC + **JSP** (igual que tus otros proyectos Java).
- `spring-boot-starter-data-mongodb` en lugar de JPA/MySQL.

## Estructura
```
MONGODB_MONSTER_JAVA_GR02/
├── pom.xml
└── src/main/
    ├── java/edu/ec/monster/MONGODB_MONSTER_JAVA_GR02/
    │   ├── MongodbMonsterJavaGr02Application.java
    │   ├── modelo/Usuario.java          (@Document "usuario")
    │   ├── repository/UsuarioRepository.java (MongoRepository)
    │   ├── servicio/UsuarioServicio.java     (autenticar)
    │   ├── controlador/LoginControlador.java
    │   ├── config/DatosInicialesConfig.java  (seed admin/admin si está vacío)
    │   └── utils/SeguridadUtil.java          (SHA-256)
    ├── resources/
    │   ├── application.properties            (URI de Atlas + vistas JSP)
    │   └── static/  (lib/bootstrap, lib/sweetalert2, lib/bootstrap-icons, img)
    └── webapp/WEB-INF/jsp/  (login.jsp, login-exitoso.jsp, inicio.jsp)
```

## Mapeo importante (misma base que .NET)
El documento `usuario` usa nombres de campo **PascalCase** para coincidir con lo que
escribe el proyecto .NET y los seeds:

| Java (propiedad) | Campo en Mongo |
|------------------|----------------|
| codigoUsuario    | `_id`          |
| password         | `Password`     |
| codigoEstado     | `CodigoEstado` |
| descripcionEstado| `DescripcionEstado` |
| nombreEmpleado   | `NombreEmpleado` |
| codigoEmpleado   | `CodigoEmpleado` |

## Cómo ejecutar
1. Abre el proyecto en tu IDE (NetBeans / IntelliJ / STS) como proyecto **Maven**.
2. La conexión a Atlas ya está en `application.properties` (misma del .NET). Recuerda
   tener tu **IP permitida** en Atlas → Network Access.
3. Ejecuta `MongodbMonsterJavaGr02Application` (o `mvn spring-boot:run`).
4. Abre `http://localhost:8080/` → login.

## Credenciales (las mismas de la base)
```
admin / admin        (Activo)
E01, E02 / 1234      (Activo)
E03 / 1234           (Inactivo -> el login lo rechaza)
```
Si la colección estuviera vacía, la app siembra `admin / admin` automáticamente.

## Notas
- La recuperación de contraseña aparece como "Próximamente".
- `inicio.jsp` trae el dashboard completo de RRHH, pero está **desactivado**
  (`puedeGestionarDepartamentos = false`): se muestra solo la bienvenida, igual que
  en la versión .NET.
