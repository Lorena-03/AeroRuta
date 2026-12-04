# Geografía e infraestructura

[Volver al modelo relacional](../modelo-relacional.md)

PK indica clave primaria, FK indica clave foránea y UQ indica una restricción de unicidad. Las restricciones compuestas se indican debajo de la ficha.

[Paises](#paises) · [Estados](#estados) · [Ciudades](#ciudades) · [CodigosPostales](#codigospostales) · [Aeropuertos](#aeropuertos) · [Terminales](#terminales) · [Salas](#salas) · [Puertas](#puertas) · [Pistas](#pistas) · [ZonasRestringidas](#zonasrestringidas)

### Paises

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdPais` | `int` | `integer` | No | PK |
| `Nombre` | `varchar(100)` | `varchar(100)` | No | — |
| `CodigoISO2` | `char(2)` | `char(2)` | No | UQ |
| `CodigoISO3` | `char(3)` | `char(3)` | No | UQ |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### Estados

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdEstado` | `int` | `integer` | No | PK |
| `IdPais` | `int` | `integer` | No | FK [Paises.IdPais](geografia-e-infraestructura.md#paises) |
| `Nombre` | `varchar(100)` | `varchar(100)` | No | — |
| `Codigo` | `varchar(10)` | `varchar(10)` | Sí | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### Ciudades

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdCiudad` | `int` | `integer` | No | PK |
| `IdEstado` | `int` | `integer` | No | FK [Estados.IdEstado](geografia-e-infraestructura.md#estados) |
| `Nombre` | `varchar(120)` | `varchar(120)` | No | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### CodigosPostales

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdCodigoPostal` | `int` | `integer` | No | PK |
| `IdCiudad` | `int` | `integer` | No | FK [Ciudades.IdCiudad](geografia-e-infraestructura.md#ciudades) |
| `Codigo` | `varchar(15)` | `varchar(15)` | No | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### Aeropuertos

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdAeropuerto` | `int` | `integer` | No | PK |
| `IdCiudad` | `int` | `integer` | No | FK [Ciudades.IdCiudad](geografia-e-infraestructura.md#ciudades) |
| `Nombre` | `varchar(160)` | `varchar(160)` | No | — |
| `CodigoIATA` | `char(3)` | `char(3)` | No | UQ |
| `CodigoICAO` | `char(4)` | `char(4)` | No | UQ |
| `Direccion` | `varchar(250)` | `varchar(250)` | Sí | — |
| `Telefono` | `varchar(25)` | `varchar(25)` | Sí | — |
| `ZonaHoraria` | `varchar(80)` | `varchar(80)` | No | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### Terminales

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdTerminal` | `int` | `integer` | No | PK |
| `IdAeropuerto` | `int` | `integer` | No | FK [Aeropuertos.IdAeropuerto](geografia-e-infraestructura.md#aeropuertos) |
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

### Salas

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdSala` | `int` | `integer` | No | PK |
| `IdTerminal` | `int` | `integer` | No | FK [Terminales.IdTerminal](geografia-e-infraestructura.md#terminales) |
| `Nombre` | `varchar(60)` | `varchar(60)` | No | — |
| `Capacidad` | `int` | `integer` | No | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### Puertas

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdPuerta` | `int` | `integer` | No | PK |
| `IdSala` | `int` | `integer` | No | FK [Salas.IdSala](geografia-e-infraestructura.md#salas) |
| `Codigo` | `varchar(20)` | `varchar(20)` | No | — |
| `Descripcion` | `varchar(200)` | `varchar(200)` | Sí | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### Pistas

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdPista` | `int` | `integer` | No | PK |
| `IdAeropuerto` | `int` | `integer` | No | FK [Aeropuertos.IdAeropuerto](geografia-e-infraestructura.md#aeropuertos) |
| `Codigo` | `varchar(15)` | `varchar(15)` | No | — |
| `LongitudMetros` | `decimal(9,2)` | `numeric(9,2)` | No | — |
| `AnchoMetros` | `decimal(7,2)` | `numeric(7,2)` | No | — |
| `Superficie` | `varchar(60)` | `varchar(60)` | Sí | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### ZonasRestringidas

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdZonaRestringida` | `int` | `integer` | No | PK |
| `IdAeropuerto` | `int` | `integer` | No | FK [Aeropuertos.IdAeropuerto](geografia-e-infraestructura.md#aeropuertos) |
| `Nombre` | `varchar(100)` | `varchar(100)` | No | — |
| `Descripcion` | `varchar(250)` | `varchar(250)` | Sí | — |
| `NivelAcceso` | `int` | `integer` | No | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |
