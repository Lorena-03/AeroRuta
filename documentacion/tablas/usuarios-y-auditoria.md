# Usuarios y auditoría

[Volver al modelo relacional](../modelo-relacional.md)

PK indica clave primaria, FK indica clave foránea y UQ indica una restricción de unicidad. Las restricciones compuestas se indican debajo de la ficha.

[Usuarios](#usuarios) · [Roles](#roles) · [Permisos](#permisos) · [DefinicionesDePermisos](#definicionesdepermisos) · [BitacorasDeCambios](#bitacorasdecambios) · [DetallesDeCambios](#detallesdecambios)

### Usuarios

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdUsuario` | `int` | `integer` | No | PK |
| `NombreUsuario` | `varchar(50)` | `varchar(50)` | No | UQ |
| `Correo` | `varchar(150)` | `varchar(150)` | No | UQ |
| `ContrasenaHash` | `varchar(255)` | `varchar(255)` | No | — |
| `NombreCompleto` | `varchar(180)` | `varchar(180)` | No | — |
| `UltimoAcceso` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `CreadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `IdRol` | `int` | `integer` | No | FK [Roles.IdRol](usuarios-y-auditoria.md#roles) |
| `BajaLogica` | `bit` | `boolean` | No | — |

### Roles

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdRol` | `int` | `integer` | No | PK |
| `Nombre` | `varchar(80)` | `varchar(80)` | No | — |
| `Descripcion` | `varchar(250)` | `varchar(250)` | Sí | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### Permisos

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdPermiso` | `int` | `integer` | No | PK |
| `IdRol` | `int` | `integer` | No | FK [Roles.IdRol](usuarios-y-auditoria.md#roles) |
| `IdDefinicionPermiso` | `int` | `integer` | No | FK [DefinicionesDePermisos.IdDefinicionPermiso](usuarios-y-auditoria.md#definicionesdepermisos) |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### DefinicionesDePermisos

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdDefinicionPermiso` | `int` | `integer` | No | PK |
| `Codigo` | `varchar(80)` | `varchar(80)` | No | UQ |
| `Nombre` | `varchar(100)` | `varchar(100)` | No | — |
| `Descripcion` | `varchar(250)` | `varchar(250)` | Sí | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### BitacorasDeCambios

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdCambio` | `int` | `integer` | No | PK |
| `UsuarioAccion` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `TablaAfectada` | `varchar(128)` | `varchar(128)` | No | — |
| `IdRegistroAfectado` | `int` | `integer` | No | — |
| `Accion` | `varchar(10)` | `varchar(10)` | No | — |
| `FechaHoraAccion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `Motivo` | `varchar(300)` | `varchar(300)` | Sí | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### DetallesDeCambios

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdDetalleCambio` | `int` | `integer` | No | PK |
| `IdCambio` | `int` | `integer` | No | FK [BitacorasDeCambios.IdCambio](usuarios-y-auditoria.md#bitacorasdecambios) |
| `NombreColumna` | `varchar(128)` | `varchar(128)` | No | — |
| `ValorAnterior` | `nvarchar(max)` | `text` | Sí | — |
| `ValorNuevo` | `nvarchar(max)` | `text` | Sí | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |
