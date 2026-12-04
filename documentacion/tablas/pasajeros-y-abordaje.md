# Pasajeros y abordaje

[Volver al modelo relacional](../modelo-relacional.md)

PK indica clave primaria, FK indica clave foránea y UQ indica una restricción de unicidad. Las restricciones compuestas se indican debajo de la ficha.

[Pasajeros](#pasajeros) · [IdentificacionesDePasajeros](#identificacionesdepasajeros) · [TiposDeIdentificaciones](#tiposdeidentificaciones) · [MotivosDeViajes](#motivosdeviajes) · [Boletos](#boletos) · [CheckIns](#checkins) · [TiposDeCheckIns](#tiposdecheckins) · [Equipajes](#equipajes) · [TiposDeEquipajes](#tiposdeequipajes) · [Documentaciones](#documentaciones) · [TiposDeDocumentaciones](#tiposdedocumentaciones) · [FiltrosDeSeguridad](#filtrosdeseguridad) · [Migraciones](#migraciones) · [Aduanas](#aduanas)

### Pasajeros

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdPasajero` | `int` | `integer` | No | PK |
| `IdDatosFiscales` | `int` | `integer` | Sí | FK [DatosFiscales.IdDatosFiscales](ventas-y-facturacion.md#datosfiscales) |
| `Nombres` | `varchar(100)` | `varchar(100)` | No | — |
| `Apellidos` | `varchar(120)` | `varchar(120)` | No | — |
| `FechaNacimiento` | `date` | `date` | Sí | — |
| `Correo` | `varchar(150)` | `varchar(150)` | Sí | — |
| `Telefono` | `varchar(25)` | `varchar(25)` | Sí | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `IdUsuario` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `BajaLogica` | `bit` | `boolean` | No | — |

### IdentificacionesDePasajeros

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdIdentificacionPasajero` | `int` | `integer` | No | PK |
| `IdPasajero` | `int` | `integer` | No | FK [Pasajeros.IdPasajero](pasajeros-y-abordaje.md#pasajeros) |
| `IdTipoIdentificacion` | `int` | `integer` | No | FK [TiposDeIdentificaciones.IdTipoIdentificacion](pasajeros-y-abordaje.md#tiposdeidentificaciones) |
| `IdPaisEmisor` | `int` | `integer` | No | FK [Paises.IdPais](geografia-e-infraestructura.md#paises) |
| `AutoridadEmisora` | `varchar(100)` | `varchar(100)` | Sí | — |
| `NumeroIdentificacion` | `varchar(60)` | `varchar(60)` | No | — |
| `FechaExpedicion` | `date` | `date` | Sí | — |
| `FechaVencimiento` | `date` | `date` | Sí | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### TiposDeIdentificaciones

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdTipoIdentificacion` | `int` | `integer` | No | PK |
| `Nombre` | `varchar(80)` | `varchar(80)` | No | UQ |
| `Descripcion` | `varchar(250)` | `varchar(250)` | Sí | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### MotivosDeViajes

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdMotivoViaje` | `int` | `integer` | No | PK |
| `IdPasajero` | `int` | `integer` | No | FK [Pasajeros.IdPasajero](pasajeros-y-abordaje.md#pasajeros) |
| `Motivo` | `varchar(100)` | `varchar(100)` | No | — |
| `Descripcion` | `varchar(300)` | `varchar(300)` | Sí | — |
| `FechaRegistro` | `date` | `date` | No | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### Boletos

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdBoleto` | `int` | `integer` | No | PK |
| `IdPasajero` | `int` | `integer` | No | FK [Pasajeros.IdPasajero](pasajeros-y-abordaje.md#pasajeros) |
| `IdVentaBoleto` | `int` | `integer` | No | FK [VentasDeBoletos.IdVentaBoleto](ventas-y-facturacion.md#ventasdeboletos) |
| `IdTarifaVuelo` | `int` | `integer` | No | FK [TarifasDeVuelos.IdTarifaVuelo](operacion-aerea.md#tarifasdevuelos) |
| `IdAsiento` | `int` | `integer` | Sí | FK [Asientos.IdAsiento](operacion-aerea.md#asientos) |
| `CodigoBoleto` | `varchar(40)` | `varchar(40)` | No | UQ |
| `FechaEmision` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `PrecioPactado` | `decimal(19,4)` | `numeric(19,4)` | No | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `IdTipoEquipajeReserva` | `int` | `integer` | Sí | FK [TiposDeEquipajes.IdTipoEquipaje](pasajeros-y-abordaje.md#tiposdeequipajes) |
| `PesoEquipajeReservaKg` | `decimal(8,2)` | `numeric(8,2)` | Sí | — |
| `ImporteEquipajeReserva` | `decimal(19,4)` | `numeric(19,4)` | Sí | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### CheckIns

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdCheckIn` | `int` | `integer` | No | PK |
| `IdBoleto` | `int` | `integer` | No | UQ, FK [Boletos.IdBoleto](pasajeros-y-abordaje.md#boletos) |
| `IdTipoCheckIn` | `int` | `integer` | No | FK [TiposDeCheckIns.IdTipoCheckIn](pasajeros-y-abordaje.md#tiposdecheckins) |
| `FechaHoraCheckIn` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `CodigoEmbarque` | `varchar(50)` | `varchar(50)` | No | UQ |
| `Observaciones` | `varchar(250)` | `varchar(250)` | Sí | — |
| `IdIdentificacionPasajero` | `int` | `integer` | Sí | FK [IdentificacionesDePasajeros.IdIdentificacionPasajero](pasajeros-y-abordaje.md#identificacionesdepasajeros) |
| `IdentidadVerificada` | `bit` | `boolean` | No | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### TiposDeCheckIns

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdTipoCheckIn` | `int` | `integer` | No | PK |
| `Nombre` | `varchar(80)` | `varchar(80)` | No | UQ |
| `Descripcion` | `varchar(250)` | `varchar(250)` | Sí | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### Equipajes

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdEquipaje` | `int` | `integer` | No | PK |
| `IdCheckIn` | `int` | `integer` | No | FK [CheckIns.IdCheckIn](pasajeros-y-abordaje.md#checkins) |
| `IdTipoEquipaje` | `int` | `integer` | No | FK [TiposDeEquipajes.IdTipoEquipaje](pasajeros-y-abordaje.md#tiposdeequipajes) |
| `Etiqueta` | `varchar(40)` | `varchar(40)` | No | UQ |
| `PesoKg` | `decimal(7,2)` | `numeric(7,2)` | No | — |
| `ModalidadTransporte` | `varchar(10)` | `varchar(10)` | No | — |
| `LargoCm` | `decimal(7,2)` | `numeric(7,2)` | Sí | — |
| `AnchoCm` | `decimal(7,2)` | `numeric(7,2)` | Sí | — |
| `AltoCm` | `decimal(7,2)` | `numeric(7,2)` | Sí | — |
| `Descripcion` | `varchar(250)` | `varchar(250)` | Sí | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### TiposDeEquipajes

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdTipoEquipaje` | `int` | `integer` | No | PK |
| `Nombre` | `varchar(80)` | `varchar(80)` | No | UQ |
| `Descripcion` | `varchar(250)` | `varchar(250)` | Sí | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### Documentaciones

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdDocumentacion` | `int` | `integer` | No | PK |
| `IdBoleto` | `int` | `integer` | No | FK [Boletos.IdBoleto](pasajeros-y-abordaje.md#boletos) |
| `IdTipoDocumentacion` | `int` | `integer` | No | FK [TiposDeDocumentaciones.IdTipoDocumentacion](pasajeros-y-abordaje.md#tiposdedocumentaciones) |
| `CodigoDocumentacion` | `varchar(50)` | `varchar(50)` | No | UQ |
| `Descripcion` | `varchar(300)` | `varchar(300)` | No | — |
| `Cantidad` | `smallint` | `smallint` | No | — |
| `PesoTotalKg` | `decimal(9,2)` | `numeric(9,2)` | Sí | — |
| `LargoCm` | `decimal(7,2)` | `numeric(7,2)` | Sí | — |
| `AnchoCm` | `decimal(7,2)` | `numeric(7,2)` | Sí | — |
| `AltoCm` | `decimal(7,2)` | `numeric(7,2)` | Sí | — |
| `RequiereAutorizacion` | `bit` | `boolean` | No | — |
| `EstadoRevision` | `varchar(12)` | `varchar(12)` | No | — |
| `Observaciones` | `varchar(400)` | `varchar(400)` | Sí | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### TiposDeDocumentaciones

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdTipoDocumentacion` | `int` | `integer` | No | PK |
| `Nombre` | `varchar(80)` | `varchar(80)` | No | UQ |
| `Descripcion` | `varchar(250)` | `varchar(250)` | Sí | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### FiltrosDeSeguridad

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdFiltroSeguridad` | `int` | `integer` | No | PK |
| `IdPasajero` | `int` | `integer` | No | FK [Pasajeros.IdPasajero](pasajeros-y-abordaje.md#pasajeros) |
| `FechaHoraRevision` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `Resultado` | `varchar(40)` | `varchar(40)` | No | — |
| `Observaciones` | `varchar(400)` | `varchar(400)` | Sí | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### Migraciones

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdMigracion` | `int` | `integer` | No | PK |
| `IdPasajero` | `int` | `integer` | No | FK [Pasajeros.IdPasajero](pasajeros-y-abordaje.md#pasajeros) |
| `FechaHoraControl` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `TipoMovimiento` | `varchar(20)` | `varchar(20)` | No | — |
| `Resultado` | `varchar(40)` | `varchar(40)` | No | — |
| `Observaciones` | `varchar(400)` | `varchar(400)` | Sí | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### Aduanas

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdAduana` | `int` | `integer` | No | PK |
| `IdTerminal` | `int` | `integer` | No | FK [Terminales.IdTerminal](geografia-e-infraestructura.md#terminales) |
| `Nombre` | `varchar(100)` | `varchar(100)` | No | — |
| `Ubicacion` | `varchar(160)` | `varchar(160)` | Sí | — |
| `DeclaracionAduanera` | `varchar(500)` | `varchar(500)` | Sí | — |
| `HorarioAtencion` | `varchar(100)` | `varchar(100)` | Sí | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |
