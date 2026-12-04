# Telecomunicaciones y red

[Volver al modelo relacional](../modelo-relacional.md)

PK indica clave primaria, FK indica clave foránea y UQ indica una restricción de unicidad. Las restricciones compuestas se indican debajo de la ficha.

[ContratosDeTelecomunicaciones](#contratosdetelecomunicaciones) · [LineasTelefonicas](#lineastelefonicas) · [Telefonos](#telefonos) · [Llamadas](#llamadas) · [RedesDeInternet](#redesdeinternet) · [PuntosDeAcceso](#puntosdeacceso) · [PoliticasDeAccesos](#politicasdeaccesos) · [SesionesDeInternet](#sesionesdeinternet)

### ContratosDeTelecomunicaciones

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdContratoTelecomunicaciones` | `int` | `integer` | No | PK |
| `IdAeropuerto` | `int` | `integer` | No | FK [Aeropuertos.IdAeropuerto](geografia-e-infraestructura.md#aeropuertos) |
| `IdProveedor` | `int` | `integer` | No | FK [Proveedores.IdProveedor](comercio.md#proveedores) |
| `NumeroContrato` | `varchar(60)` | `varchar(60)` | No | — |
| `FechaInicio` | `date` | `date` | No | — |
| `FechaFin` | `date` | `date` | Sí | — |
| `ImporteMensual` | `decimal(19,4)` | `numeric(19,4)` | No | — |
| `Condiciones` | `varchar(500)` | `varchar(500)` | Sí | — |
| `IdMoneda` | `int` | `integer` | No | FK [Monedas.IdMoneda](ventas-y-facturacion.md#monedas) |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### LineasTelefonicas

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdLineaTelefonica` | `int` | `integer` | No | PK |
| `IdContratoTelecomunicaciones` | `int` | `integer` | No | FK [ContratosDeTelecomunicaciones.IdContratoTelecomunicaciones](telecomunicaciones-y-red.md#contratosdetelecomunicaciones) |
| `NumeroLinea` | `varchar(30)` | `varchar(30)` | No | UQ |
| `TipoLinea` | `varchar(40)` | `varchar(40)` | No | — |
| `FechaActivacion` | `date` | `date` | No | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### Telefonos

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdTelefono` | `int` | `integer` | No | PK |
| `IdLineaTelefonica` | `int` | `integer` | No | FK [LineasTelefonicas.IdLineaTelefonica](telecomunicaciones-y-red.md#lineastelefonicas) |
| `IdTerminal` | `int` | `integer` | No | FK [Terminales.IdTerminal](geografia-e-infraestructura.md#terminales) |
| `IdDepartamento` | `int` | `integer` | Sí | FK [Departamentos.IdDepartamento](personal-y-accesos.md#departamentos) |
| `NumeroInventario` | `varchar(40)` | `varchar(40)` | No | UQ |
| `Extension` | `varchar(15)` | `varchar(15)` | Sí | — |
| `Ubicacion` | `varchar(180)` | `varchar(180)` | Sí | — |
| `MarcaModelo` | `varchar(100)` | `varchar(100)` | Sí | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### Llamadas

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdLlamada` | `int` | `integer` | No | PK |
| `IdTelefono` | `int` | `integer` | No | FK [Telefonos.IdTelefono](telecomunicaciones-y-red.md#telefonos) |
| `NumeroDestino` | `varchar(30)` | `varchar(30)` | No | — |
| `FechaHoraInicio` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `FechaHoraFin` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `TipoLlamada` | `varchar(30)` | `varchar(30)` | Sí | — |
| `Costo` | `decimal(19,4)` | `numeric(19,4)` | Sí | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### RedesDeInternet

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdRedInternet` | `int` | `integer` | No | PK |
| `IdContratoTelecomunicaciones` | `int` | `integer` | No | FK [ContratosDeTelecomunicaciones.IdContratoTelecomunicaciones](telecomunicaciones-y-red.md#contratosdetelecomunicaciones) |
| `Nombre` | `varchar(100)` | `varchar(100)` | No | — |
| `TipoRed` | `varchar(20)` | `varchar(20)` | No | — |
| `AnchoBandaMbps` | `decimal(10,2)` | `numeric(10,2)` | No | — |
| `RangoIP` | `varchar(50)` | `varchar(50)` | Sí | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### PuntosDeAcceso

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdPuntoAcceso` | `int` | `integer` | No | PK |
| `IdRedInternet` | `int` | `integer` | No | FK [RedesDeInternet.IdRedInternet](telecomunicaciones-y-red.md#redesdeinternet) |
| `IdTerminal` | `int` | `integer` | No | FK [Terminales.IdTerminal](geografia-e-infraestructura.md#terminales) |
| `Nombre` | `varchar(80)` | `varchar(80)` | No | — |
| `DireccionMAC` | `varchar(17)` | `varchar(17)` | No | UQ |
| `Ubicacion` | `varchar(200)` | `varchar(200)` | Sí | — |
| `CapacidadConexiones` | `int` | `integer` | No | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### PoliticasDeAccesos

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdPoliticaAcceso` | `int` | `integer` | No | PK |
| `IdRedInternet` | `int` | `integer` | No | FK [RedesDeInternet.IdRedInternet](telecomunicaciones-y-red.md#redesdeinternet) |
| `Nombre` | `varchar(100)` | `varchar(100)` | No | — |
| `DuracionMaximaMinutos` | `int` | `integer` | Sí | — |
| `VelocidadMaximaMbps` | `decimal(10,2)` | `numeric(10,2)` | Sí | — |
| `RequiereAutenticacion` | `bit` | `boolean` | No | — |
| `Descripcion` | `varchar(400)` | `varchar(400)` | Sí | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### SesionesDeInternet

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdSesionInternet` | `int` | `integer` | No | PK |
| `IdCliente` | `int` | `integer` | No | FK [Clientes.IdCliente](ventas-y-facturacion.md#clientes) |
| `IdPuntoAcceso` | `int` | `integer` | No | FK [PuntosDeAcceso.IdPuntoAcceso](telecomunicaciones-y-red.md#puntosdeacceso) |
| `IdPoliticaAcceso` | `int` | `integer` | No | FK [PoliticasDeAccesos.IdPoliticaAcceso](telecomunicaciones-y-red.md#politicasdeaccesos) |
| `FechaHoraInicio` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `FechaHoraFin` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `DireccionIP` | `varchar(45)` | `varchar(45)` | Sí | — |
| `MACDispositivo` | `varchar(17)` | `varchar(17)` | Sí | — |
| `ConsumoMB` | `decimal(14,3)` | `numeric(14,3)` | No | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |
