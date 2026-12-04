# Agencias y seguros

[Volver al modelo relacional](../modelo-relacional.md)

PK indica clave primaria, FK indica clave foránea y UQ indica una restricción de unicidad. Las restricciones compuestas se indican debajo de la ficha.

[AgenciasDeViajes](#agenciasdeviajes) · [Sucursales](#sucursales) · [AgentesDeViajes](#agentesdeviajes) · [PaquetesDeViajes](#paquetesdeviajes) · [ReservasDeAgencias](#reservasdeagencias) · [DetallesDeReservas](#detallesdereservas) · [ConveniosDeAgenciasConAerolineas](#conveniosdeagenciasconaerolineas) · [ComisionesDeAgencias](#comisionesdeagencias) · [Aseguradoras](#aseguradoras) · [TiposDeAseguradoras](#tiposdeaseguradoras) · [PolizasDeSeguros](#polizasdeseguros)

### AgenciasDeViajes

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdAgenciaViaje` | `int` | `integer` | No | PK |
| `Nombre` | `varchar(160)` | `varchar(160)` | No | — |
| `RFC` | `varchar(20)` | `varchar(20)` | Sí | — |
| `Telefono` | `varchar(25)` | `varchar(25)` | Sí | — |
| `Correo` | `varchar(150)` | `varchar(150)` | Sí | — |
| `Direccion` | `varchar(250)` | `varchar(250)` | Sí | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### Sucursales

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdSucursal` | `int` | `integer` | No | PK |
| `IdAgenciaViaje` | `int` | `integer` | No | FK [AgenciasDeViajes.IdAgenciaViaje](agencias-y-seguros.md#agenciasdeviajes) |
| `IdAeropuerto` | `int` | `integer` | No | FK [Aeropuertos.IdAeropuerto](geografia-e-infraestructura.md#aeropuertos) |
| `Nombre` | `varchar(100)` | `varchar(100)` | No | — |
| `Ubicacion` | `varchar(200)` | `varchar(200)` | Sí | — |
| `Telefono` | `varchar(25)` | `varchar(25)` | Sí | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### AgentesDeViajes

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdAgenteViaje` | `int` | `integer` | No | PK |
| `IdSucursal` | `int` | `integer` | No | FK [Sucursales.IdSucursal](agencias-y-seguros.md#sucursales) |
| `NombreCompleto` | `varchar(180)` | `varchar(180)` | No | — |
| `Correo` | `varchar(150)` | `varchar(150)` | Sí | — |
| `Telefono` | `varchar(25)` | `varchar(25)` | Sí | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### PaquetesDeViajes

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdPaqueteViaje` | `int` | `integer` | No | PK |
| `IdAgenciaViaje` | `int` | `integer` | No | FK [AgenciasDeViajes.IdAgenciaViaje](agencias-y-seguros.md#agenciasdeviajes) |
| `Nombre` | `varchar(140)` | `varchar(140)` | No | — |
| `Descripcion` | `varchar(600)` | `varchar(600)` | Sí | — |
| `Precio` | `decimal(19,4)` | `numeric(19,4)` | No | — |
| `IdMoneda` | `int` | `integer` | No | FK [Monedas.IdMoneda](ventas-y-facturacion.md#monedas) |
| `DuracionDias` | `int` | `integer` | Sí | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### ReservasDeAgencias

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdReservaAgencia` | `int` | `integer` | No | PK |
| `IdPasajero` | `int` | `integer` | No | FK [Pasajeros.IdPasajero](pasajeros-y-abordaje.md#pasajeros) |
| `IdAgenteViaje` | `int` | `integer` | No | FK [AgentesDeViajes.IdAgenteViaje](agencias-y-seguros.md#agentesdeviajes) |
| `IdPaqueteViaje` | `int` | `integer` | Sí | FK [PaquetesDeViajes.IdPaqueteViaje](agencias-y-seguros.md#paquetesdeviajes) |
| `Folio` | `varchar(40)` | `varchar(40)` | No | UQ |
| `FechaHoraReserva` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `EstadoReserva` | `varchar(30)` | `varchar(30)` | No | — |
| `IdMoneda` | `int` | `integer` | No | FK [Monedas.IdMoneda](ventas-y-facturacion.md#monedas) |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### DetallesDeReservas

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdDetalleReserva` | `int` | `integer` | No | PK |
| `IdReservaAgencia` | `int` | `integer` | No | FK [ReservasDeAgencias.IdReservaAgencia](agencias-y-seguros.md#reservasdeagencias) |
| `IdVuelo` | `int` | `integer` | No | FK [Vuelos.IdVuelo](operacion-aerea.md#vuelos) |
| `Cantidad` | `int` | `integer` | No | — |
| `PrecioUnitario` | `decimal(19,4)` | `numeric(19,4)` | No | — |
| `Descripcion` | `varchar(250)` | `varchar(250)` | Sí | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### ConveniosDeAgenciasConAerolineas

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdConvenioAgenciaAerolinea` | `int` | `integer` | No | PK |
| `IdAgenciaViaje` | `int` | `integer` | No | FK [AgenciasDeViajes.IdAgenciaViaje](agencias-y-seguros.md#agenciasdeviajes) |
| `IdAerolinea` | `int` | `integer` | No | FK [Aerolineas.IdAerolinea](operacion-aerea.md#aerolineas) |
| `FechaInicio` | `date` | `date` | No | — |
| `FechaFin` | `date` | `date` | Sí | — |
| `PorcentajeComision` | `decimal(5,2)` | `numeric(5,2)` | No | — |
| `Condiciones` | `varchar(500)` | `varchar(500)` | Sí | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### ComisionesDeAgencias

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdComisionAgencia` | `int` | `integer` | No | PK |
| `IdConvenioAgenciaAerolinea` | `int` | `integer` | No | FK [ConveniosDeAgenciasConAerolineas.IdConvenioAgenciaAerolinea](agencias-y-seguros.md#conveniosdeagenciasconaerolineas) |
| `IdVentaBoleto` | `int` | `integer` | No | FK [VentasDeBoletos.IdVentaBoleto](ventas-y-facturacion.md#ventasdeboletos) |
| `FechaHoraComision` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `PorcentajeAplicado` | `decimal(5,2)` | `numeric(5,2)` | No | — |
| `BaseComision` | `decimal(19,4)` | `numeric(19,4)` | No | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### Aseguradoras

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdAseguradora` | `int` | `integer` | No | PK |
| `IdTipoAseguradora` | `int` | `integer` | No | FK [TiposDeAseguradoras.IdTipoAseguradora](agencias-y-seguros.md#tiposdeaseguradoras) |
| `Nombre` | `varchar(160)` | `varchar(160)` | No | — |
| `Telefono` | `varchar(25)` | `varchar(25)` | Sí | — |
| `Correo` | `varchar(150)` | `varchar(150)` | Sí | — |
| `Direccion` | `varchar(250)` | `varchar(250)` | Sí | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### TiposDeAseguradoras

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdTipoAseguradora` | `int` | `integer` | No | PK |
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

### PolizasDeSeguros

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdPolizaSeguro` | `int` | `integer` | No | PK |
| `IdBoleto` | `int` | `integer` | No | FK [Boletos.IdBoleto](pasajeros-y-abordaje.md#boletos) |
| `IdAseguradora` | `int` | `integer` | No | FK [Aseguradoras.IdAseguradora](agencias-y-seguros.md#aseguradoras) |
| `NumeroPoliza` | `varchar(60)` | `varchar(60)` | No | — |
| `VigenciaInicio` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `VigenciaFin` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `Cobertura` | `varchar(500)` | `varchar(500)` | Sí | — |
| `Prima` | `decimal(19,4)` | `numeric(19,4)` | No | — |
| `IdMoneda` | `int` | `integer` | No | FK [Monedas.IdMoneda](ventas-y-facturacion.md#monedas) |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |
