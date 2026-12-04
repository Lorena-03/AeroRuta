# Operación aérea

[Volver al modelo relacional](../modelo-relacional.md)

PK indica clave primaria, FK indica clave foránea y UQ indica una restricción de unicidad. Las restricciones compuestas se indican debajo de la ficha.

[Aerolineas](#aerolineas) · [OperacionesDeAerolineasEnTerminales](#operacionesdeaerolineasenterminales) · [Aviones](#aviones) · [Asientos](#asientos) · [ClasesDeVuelos](#clasesdevuelos) · [TiposDeAsientos](#tiposdeasientos) · [Vuelos](#vuelos) · [Escalas](#escalas) · [AsignacionesDePuertas](#asignacionesdepuertas) · [TarifasDeVuelos](#tarifasdevuelos) · [Tripulaciones](#tripulaciones) · [Horarios](#horarios) · [HorariosDias](#horariosdias) · [DiasDeSemanas](#diasdesemanas)

### Aerolineas

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdAerolinea` | `int` | `integer` | No | PK |
| `Nombre` | `varchar(140)` | `varchar(140)` | No | — |
| `CodigoIATA` | `char(2)` | `char(2)` | No | UQ |
| `CodigoICAO` | `char(3)` | `char(3)` | No | UQ |
| `Telefono` | `varchar(25)` | `varchar(25)` | Sí | — |
| `Correo` | `varchar(150)` | `varchar(150)` | Sí | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### OperacionesDeAerolineasEnTerminales

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdOperacion` | `int` | `integer` | No | PK |
| `IdTerminal` | `int` | `integer` | No | FK [Terminales.IdTerminal](geografia-e-infraestructura.md#terminales) |
| `IdAerolinea` | `int` | `integer` | No | FK [Aerolineas.IdAerolinea](operacion-aerea.md#aerolineas) |
| `FechaInicio` | `date` | `date` | No | — |
| `FechaFin` | `date` | `date` | Sí | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### Aviones

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdAvion` | `int` | `integer` | No | PK |
| `Matricula` | `varchar(20)` | `varchar(20)` | No | UQ |
| `Modelo` | `varchar(100)` | `varchar(100)` | No | — |
| `CapacidadPasajeros` | `int` | `integer` | No | — |
| `AnioFabricacion` | `smallint` | `smallint` | Sí | — |
| `Descripcion` | `varchar(250)` | `varchar(250)` | Sí | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### Asientos

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdAsiento` | `int` | `integer` | No | PK |
| `IdAvion` | `int` | `integer` | No | FK [Aviones.IdAvion](operacion-aerea.md#aviones) |
| `IdTipoAsiento` | `int` | `integer` | No | FK [TiposDeAsientos.IdTipoAsiento](operacion-aerea.md#tiposdeasientos) |
| `IdClaseVuelo` | `int` | `integer` | No | FK [ClasesDeVuelos.IdClaseVuelo](operacion-aerea.md#clasesdevuelos) |
| `Numero` | `varchar(10)` | `varchar(10)` | No | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### ClasesDeVuelos

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdClaseVuelo` | `int` | `integer` | No | PK |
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

### TiposDeAsientos

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdTipoAsiento` | `int` | `integer` | No | PK |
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

### Vuelos

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdVuelo` | `int` | `integer` | No | PK |
| `IdAerolinea` | `int` | `integer` | No | FK [Aerolineas.IdAerolinea](operacion-aerea.md#aerolineas) |
| `IdAeropuertoOrigen` | `int` | `integer` | No | FK [Aeropuertos.IdAeropuerto](geografia-e-infraestructura.md#aeropuertos) |
| `IdAeropuertoDestino` | `int` | `integer` | No | FK [Aeropuertos.IdAeropuerto](geografia-e-infraestructura.md#aeropuertos) |
| `IdAvion` | `int` | `integer` | No | FK [Aviones.IdAvion](operacion-aerea.md#aviones) |
| `IdSala` | `int` | `integer` | Sí | FK [Salas.IdSala](geografia-e-infraestructura.md#salas) |
| `NumeroVuelo` | `varchar(15)` | `varchar(15)` | No | — |
| `SalidaProgramada` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `LlegadaProgramada` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `SalidaReal` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `LlegadaReal` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EstadoVuelo` | `varchar(30)` | `varchar(30)` | No | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### Escalas

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdEscala` | `int` | `integer` | No | PK |
| `IdVuelo` | `int` | `integer` | No | FK [Vuelos.IdVuelo](operacion-aerea.md#vuelos) |
| `Orden` | `smallint` | `smallint` | No | — |
| `Lugar` | `varchar(160)` | `varchar(160)` | No | — |
| `LlegadaProgramada` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `SalidaProgramada` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### AsignacionesDePuertas

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdAsignacionPuerta` | `int` | `integer` | No | PK |
| `IdVuelo` | `int` | `integer` | No | FK [Vuelos.IdVuelo](operacion-aerea.md#vuelos) |
| `IdPuerta` | `int` | `integer` | No | FK [Puertas.IdPuerta](geografia-e-infraestructura.md#puertas) |
| `FechaHoraInicio` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `FechaHoraFin` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `MotivoCambio` | `varchar(250)` | `varchar(250)` | Sí | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### TarifasDeVuelos

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdTarifaVuelo` | `int` | `integer` | No | PK |
| `IdVuelo` | `int` | `integer` | No | FK [Vuelos.IdVuelo](operacion-aerea.md#vuelos) |
| `Nombre` | `varchar(80)` | `varchar(80)` | No | — |
| `PrecioReferencia` | `decimal(19,4)` | `numeric(19,4)` | No | — |
| `IdMoneda` | `int` | `integer` | No | FK [Monedas.IdMoneda](ventas-y-facturacion.md#monedas) |
| `Condiciones` | `varchar(500)` | `varchar(500)` | Sí | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### Tripulaciones

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdTripulacion` | `int` | `integer` | No | PK |
| `IdEmpleado` | `int` | `integer` | No | FK [Empleados.IdEmpleado](personal-y-accesos.md#empleados) |
| `IdVuelo` | `int` | `integer` | No | FK [Vuelos.IdVuelo](operacion-aerea.md#vuelos) |
| `Funcion` | `varchar(80)` | `varchar(80)` | No | — |
| `FechaHoraAsignacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### Horarios

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdHorario` | `int` | `integer` | No | PK |
| `Nombre` | `varchar(80)` | `varchar(80)` | No | — |
| `HoraInicio` | `time(7)` | `time(6) without time zone` | No | — |
| `HoraFin` | `time(7)` | `time(6) without time zone` | No | — |
| `Descripcion` | `varchar(160)` | `varchar(160)` | Sí | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### HorariosDias

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdHorarioDia` | `int` | `integer` | No | PK |
| `IdHorario` | `int` | `integer` | No | FK [Horarios.IdHorario](operacion-aerea.md#horarios) |
| `IdDiaSemana` | `int` | `integer` | No | FK [DiasDeSemanas.IdDiaSemana](operacion-aerea.md#diasdesemanas) |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### DiasDeSemanas

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdDiaSemana` | `int` | `integer` | No | PK |
| `Numero` | `tinyint` | `smallint` | No | UQ |
| `Nombre` | `varchar(12)` | `varchar(12)` | No | UQ |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |
