# Transporte y estacionamiento

[Volver al modelo relacional](../modelo-relacional.md)

PK indica clave primaria, FK indica clave foránea y UQ indica una restricción de unicidad. Las restricciones compuestas se indican debajo de la ficha.

[Transportes](#transportes) · [TiposDeTransportes](#tiposdetransportes) · [Conductores](#conductores) · [RutasDeTransportes](#rutasdetransportes) · [ParadasDeTransportes](#paradasdetransportes) · [TarifasDeTransportes](#tarifasdetransportes) · [ServiciosDeTransportes](#serviciosdetransportes) · [AutorizacionesDeTransportes](#autorizacionesdetransportes) · [ConveniosDeTransportes](#conveniosdetransportes) · [ReservasDeTransportes](#reservasdetransportes) · [Estacionamientos](#estacionamientos) · [TiposDeEstacionamientos](#tiposdeestacionamientos) · [AccesosDeEstacionamientos](#accesosdeestacionamientos) · [UsosDeEstacionamientos](#usosdeestacionamientos) · [AbonosDeEstacionamientos](#abonosdeestacionamientos) · [TarifasDeEstacionamientos](#tarifasdeestacionamientos) · [ConveniosDeEstacionamientos](#conveniosdeestacionamientos) · [ReservasDeEstacionamientos](#reservasdeestacionamientos)

### Transportes

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdTransporte` | `int` | `integer` | No | PK |
| `IdTipoTransporte` | `int` | `integer` | No | FK [TiposDeTransportes.IdTipoTransporte](transporte-y-estacionamiento.md#tiposdetransportes) |
| `Placa` | `varchar(20)` | `varchar(20)` | No | — |
| `Marca` | `varchar(60)` | `varchar(60)` | Sí | — |
| `Modelo` | `varchar(80)` | `varchar(80)` | Sí | — |
| `CapacidadPasajeros` | `int` | `integer` | No | — |
| `NumeroEconomico` | `varchar(30)` | `varchar(30)` | Sí | — |
| `IdPaisRegistro` | `int` | `integer` | No | FK [Paises.IdPais](geografia-e-infraestructura.md#paises) |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### TiposDeTransportes

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdTipoTransporte` | `int` | `integer` | No | PK |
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

### Conductores

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdConductor` | `int` | `integer` | No | PK |
| `IdTransporte` | `int` | `integer` | No | FK [Transportes.IdTransporte](transporte-y-estacionamiento.md#transportes) |
| `NombreCompleto` | `varchar(180)` | `varchar(180)` | No | — |
| `NumeroLicencia` | `varchar(50)` | `varchar(50)` | No | — |
| `VencimientoLicencia` | `date` | `date` | No | — |
| `Telefono` | `varchar(25)` | `varchar(25)` | Sí | — |
| `IdPaisEmisor` | `int` | `integer` | No | FK [Paises.IdPais](geografia-e-infraestructura.md#paises) |
| `AutoridadEmisora` | `varchar(100)` | `varchar(100)` | No | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### RutasDeTransportes

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdRutaTransporte` | `int` | `integer` | No | PK |
| `IdAeropuerto` | `int` | `integer` | No | FK [Aeropuertos.IdAeropuerto](geografia-e-infraestructura.md#aeropuertos) |
| `Nombre` | `varchar(120)` | `varchar(120)` | No | — |
| `Origen` | `varchar(160)` | `varchar(160)` | No | — |
| `Destino` | `varchar(160)` | `varchar(160)` | No | — |
| `DuracionMinutos` | `int` | `integer` | Sí | — |
| `DistanciaKm` | `decimal(9,2)` | `numeric(9,2)` | Sí | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### ParadasDeTransportes

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdParadaTransporte` | `int` | `integer` | No | PK |
| `IdRutaTransporte` | `int` | `integer` | No | FK [RutasDeTransportes.IdRutaTransporte](transporte-y-estacionamiento.md#rutasdetransportes) |
| `IdCiudad` | `int` | `integer` | No | FK [Ciudades.IdCiudad](geografia-e-infraestructura.md#ciudades) |
| `Nombre` | `varchar(120)` | `varchar(120)` | No | — |
| `Direccion` | `varchar(250)` | `varchar(250)` | Sí | — |
| `Orden` | `smallint` | `smallint` | No | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### TarifasDeTransportes

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdTarifaTransporte` | `int` | `integer` | No | PK |
| `IdRutaTransporte` | `int` | `integer` | No | FK [RutasDeTransportes.IdRutaTransporte](transporte-y-estacionamiento.md#rutasdetransportes) |
| `Nombre` | `varchar(80)` | `varchar(80)` | No | — |
| `Precio` | `decimal(19,4)` | `numeric(19,4)` | No | — |
| `IdMoneda` | `int` | `integer` | No | FK [Monedas.IdMoneda](ventas-y-facturacion.md#monedas) |
| `VigenciaInicio` | `date` | `date` | No | — |
| `VigenciaFin` | `date` | `date` | Sí | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### ServiciosDeTransportes

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdServicioTransporte` | `int` | `integer` | No | PK |
| `IdTransporte` | `int` | `integer` | No | FK [Transportes.IdTransporte](transporte-y-estacionamiento.md#transportes) |
| `IdRutaTransporte` | `int` | `integer` | No | FK [RutasDeTransportes.IdRutaTransporte](transporte-y-estacionamiento.md#rutasdetransportes) |
| `SalidaProgramada` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `LlegadaProgramada` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EstadoServicio` | `varchar(30)` | `varchar(30)` | No | — |
| `Observaciones` | `varchar(300)` | `varchar(300)` | Sí | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### AutorizacionesDeTransportes

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdAutorizacionTransporte` | `int` | `integer` | No | PK |
| `IdTransporte` | `int` | `integer` | No | FK [Transportes.IdTransporte](transporte-y-estacionamiento.md#transportes) |
| `IdAeropuerto` | `int` | `integer` | No | FK [Aeropuertos.IdAeropuerto](geografia-e-infraestructura.md#aeropuertos) |
| `NumeroAutorizacion` | `varchar(50)` | `varchar(50)` | No | — |
| `FechaInicio` | `date` | `date` | No | — |
| `FechaFin` | `date` | `date` | No | — |
| `Observaciones` | `varchar(300)` | `varchar(300)` | Sí | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### ConveniosDeTransportes

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdConvenioTransporte` | `int` | `integer` | No | PK |
| `IdTransporte` | `int` | `integer` | No | FK [Transportes.IdTransporte](transporte-y-estacionamiento.md#transportes) |
| `IdAgenciaViaje` | `int` | `integer` | No | FK [AgenciasDeViajes.IdAgenciaViaje](agencias-y-seguros.md#agenciasdeviajes) |
| `FechaInicio` | `date` | `date` | No | — |
| `FechaFin` | `date` | `date` | Sí | — |
| `Condiciones` | `varchar(500)` | `varchar(500)` | Sí | — |
| `DescuentoPorcentaje` | `decimal(5,2)` | `numeric(5,2)` | No | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### ReservasDeTransportes

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdReservaTransporte` | `int` | `integer` | No | PK |
| `IdPasajero` | `int` | `integer` | No | FK [Pasajeros.IdPasajero](pasajeros-y-abordaje.md#pasajeros) |
| `IdServicioTransporte` | `int` | `integer` | No | FK [ServiciosDeTransportes.IdServicioTransporte](transporte-y-estacionamiento.md#serviciosdetransportes) |
| `IdTarifaTransporte` | `int` | `integer` | No | FK [TarifasDeTransportes.IdTarifaTransporte](transporte-y-estacionamiento.md#tarifasdetransportes) |
| `IdReservaAgencia` | `int` | `integer` | Sí | FK [ReservasDeAgencias.IdReservaAgencia](agencias-y-seguros.md#reservasdeagencias) |
| `FechaHoraReserva` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `CantidadPasajeros` | `int` | `integer` | No | — |
| `EstadoReserva` | `varchar(30)` | `varchar(30)` | No | — |
| `PrecioUnitarioPactado` | `decimal(19,4)` | `numeric(19,4)` | No | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### Estacionamientos

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdEstacionamiento` | `int` | `integer` | No | PK |
| `IdAeropuerto` | `int` | `integer` | No | FK [Aeropuertos.IdAeropuerto](geografia-e-infraestructura.md#aeropuertos) |
| `IdTipoEstacionamiento` | `int` | `integer` | No | FK [TiposDeEstacionamientos.IdTipoEstacionamiento](transporte-y-estacionamiento.md#tiposdeestacionamientos) |
| `Nombre` | `varchar(100)` | `varchar(100)` | No | — |
| `Ubicacion` | `varchar(200)` | `varchar(200)` | Sí | — |
| `CapacidadVehiculos` | `int` | `integer` | No | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### TiposDeEstacionamientos

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdTipoEstacionamiento` | `int` | `integer` | No | PK |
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

### AccesosDeEstacionamientos

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdAccesoEstacionamiento` | `int` | `integer` | No | PK |
| `IdEstacionamiento` | `int` | `integer` | No | FK [Estacionamientos.IdEstacionamiento](transporte-y-estacionamiento.md#estacionamientos) |
| `Nombre` | `varchar(80)` | `varchar(80)` | No | — |
| `TipoAcceso` | `varchar(20)` | `varchar(20)` | No | — |
| `Ubicacion` | `varchar(160)` | `varchar(160)` | Sí | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### UsosDeEstacionamientos

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdUsoEstacionamiento` | `int` | `integer` | No | PK |
| `IdPasajero` | `int` | `integer` | No | FK [Pasajeros.IdPasajero](pasajeros-y-abordaje.md#pasajeros) |
| `IdEstacionamiento` | `int` | `integer` | No | FK [Estacionamientos.IdEstacionamiento](transporte-y-estacionamiento.md#estacionamientos) |
| `PlacaVehiculo` | `varchar(20)` | `varchar(20)` | No | — |
| `FechaHoraEntrada` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `FechaHoraSalida` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `ImporteCobrado` | `decimal(19,4)` | `numeric(19,4)` | Sí | — |
| `IdMoneda` | `int` | `integer` | No | FK [Monedas.IdMoneda](ventas-y-facturacion.md#monedas) |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### AbonosDeEstacionamientos

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdAbonoEstacionamiento` | `int` | `integer` | No | PK |
| `IdPasajero` | `int` | `integer` | No | FK [Pasajeros.IdPasajero](pasajeros-y-abordaje.md#pasajeros) |
| `IdEstacionamiento` | `int` | `integer` | No | FK [Estacionamientos.IdEstacionamiento](transporte-y-estacionamiento.md#estacionamientos) |
| `FechaInicio` | `date` | `date` | No | — |
| `FechaFin` | `date` | `date` | No | — |
| `Importe` | `decimal(19,4)` | `numeric(19,4)` | No | — |
| `NumeroAbono` | `varchar(40)` | `varchar(40)` | No | UQ |
| `IdMoneda` | `int` | `integer` | No | FK [Monedas.IdMoneda](ventas-y-facturacion.md#monedas) |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### TarifasDeEstacionamientos

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdTarifaEstacionamiento` | `int` | `integer` | No | PK |
| `IdEstacionamiento` | `int` | `integer` | No | FK [Estacionamientos.IdEstacionamiento](transporte-y-estacionamiento.md#estacionamientos) |
| `Nombre` | `varchar(80)` | `varchar(80)` | No | — |
| `UnidadCobro` | `varchar(20)` | `varchar(20)` | No | — |
| `Importe` | `decimal(19,4)` | `numeric(19,4)` | No | — |
| `VigenciaInicio` | `date` | `date` | No | — |
| `VigenciaFin` | `date` | `date` | Sí | — |
| `IdMoneda` | `int` | `integer` | No | FK [Monedas.IdMoneda](ventas-y-facturacion.md#monedas) |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### ConveniosDeEstacionamientos

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdConvenioEstacionamiento` | `int` | `integer` | No | PK |
| `IdEstacionamiento` | `int` | `integer` | No | FK [Estacionamientos.IdEstacionamiento](transporte-y-estacionamiento.md#estacionamientos) |
| `Nombre` | `varchar(120)` | `varchar(120)` | No | — |
| `Contraparte` | `varchar(180)` | `varchar(180)` | No | — |
| `FechaInicio` | `date` | `date` | No | — |
| `FechaFin` | `date` | `date` | Sí | — |
| `PorcentajeDescuento` | `decimal(5,2)` | `numeric(5,2)` | No | — |
| `Condiciones` | `varchar(500)` | `varchar(500)` | Sí | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### ReservasDeEstacionamientos

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdReservaEstacionamiento` | `int` | `integer` | No | PK |
| `IdPasajero` | `int` | `integer` | No | FK [Pasajeros.IdPasajero](pasajeros-y-abordaje.md#pasajeros) |
| `IdTarifaEstacionamiento` | `int` | `integer` | No | FK [TarifasDeEstacionamientos.IdTarifaEstacionamiento](transporte-y-estacionamiento.md#tarifasdeestacionamientos) |
| `IdReservaAgencia` | `int` | `integer` | Sí | FK [ReservasDeAgencias.IdReservaAgencia](agencias-y-seguros.md#reservasdeagencias) |
| `FechaHoraReserva` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `EntradaPrevista` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `SalidaPrevista` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `EstadoReserva` | `varchar(30)` | `varchar(30)` | No | — |
| `UnidadesCobradas` | `decimal(12,3)` | `numeric(12,3)` | No | — |
| `PrecioUnitarioPactado` | `decimal(19,4)` | `numeric(19,4)` | No | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |
