# Ventas y facturación

[Volver al modelo relacional](../modelo-relacional.md)

PK indica clave primaria, FK indica clave foránea y UQ indica una restricción de unicidad. Las restricciones compuestas se indican debajo de la ficha.

[Clientes](#clientes) · [TiposDeClientes](#tiposdeclientes) · [DatosFiscales](#datosfiscales) · [Ventas](#ventas) · [VentasDeBoletos](#ventasdeboletos) · [VentasDeProductos](#ventasdeproductos) · [Pagos](#pagos) · [TiposDePagos](#tiposdepagos) · [Monedas](#monedas) · [Facturas](#facturas) · [DetallesDeFacturas](#detallesdefacturas) · [NotasDeCreditos](#notasdecreditos) · [DetallesDeNotasDeCreditos](#detallesdenotasdecreditos) · [Impuestos](#impuestos) · [ImpuestosDeDetallesDeFacturas](#impuestosdedetallesdefacturas) · [DetallesDeVentasDeProductos](#detallesdeventasdeproductos)

### Clientes

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdCliente` | `int` | `integer` | No | PK |
| `IdTipoCliente` | `int` | `integer` | No | FK [TiposDeClientes.IdTipoCliente](ventas-y-facturacion.md#tiposdeclientes) |
| `IdDatosFiscales` | `int` | `integer` | Sí | FK [DatosFiscales.IdDatosFiscales](ventas-y-facturacion.md#datosfiscales) |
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

### TiposDeClientes

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdTipoCliente` | `int` | `integer` | No | PK |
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

### DatosFiscales

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdDatosFiscales` | `int` | `integer` | No | PK |
| `RFC` | `varchar(20)` | `varchar(20)` | No | UQ |
| `RazonSocial` | `varchar(200)` | `varchar(200)` | No | — |
| `DireccionFiscal` | `varchar(300)` | `varchar(300)` | Sí | — |
| `CodigoPostal` | `varchar(15)` | `varchar(15)` | Sí | — |
| `CorreoFacturacion` | `varchar(150)` | `varchar(150)` | Sí | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### Ventas

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdVenta` | `int` | `integer` | No | PK |
| `IdCliente` | `int` | `integer` | No | FK [Clientes.IdCliente](ventas-y-facturacion.md#clientes) |
| `FechaHoraVenta` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `EstadoVenta` | `varchar(15)` | `varchar(15)` | No | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### VentasDeBoletos

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdVentaBoleto` | `int` | `integer` | No | PK |
| `IdVuelo` | `int` | `integer` | No | FK [Vuelos.IdVuelo](operacion-aerea.md#vuelos) |
| `IdPago` | `int` | `integer` | No | FK [Pagos.IdPago](ventas-y-facturacion.md#pagos) |
| `IdVenta` | `int` | `integer` | No | UQ, FK [Ventas.IdVenta](ventas-y-facturacion.md#ventas) |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### VentasDeProductos

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdVentaProducto` | `int` | `integer` | No | PK |
| `IdVenta` | `int` | `integer` | No | UQ, FK [Ventas.IdVenta](ventas-y-facturacion.md#ventas) |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### Pagos

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdPago` | `int` | `integer` | No | PK |
| `IdTipoPago` | `int` | `integer` | No | FK [TiposDePagos.IdTipoPago](ventas-y-facturacion.md#tiposdepagos) |
| `FechaHoraPago` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `Monto` | `decimal(19,4)` | `numeric(19,4)` | No | — |
| `IdMoneda` | `int` | `integer` | No | FK [Monedas.IdMoneda](ventas-y-facturacion.md#monedas) |
| `Referencia` | `varchar(100)` | `varchar(100)` | Sí | — |
| `EstadoPago` | `varchar(30)` | `varchar(30)` | No | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `EsSimulado` | `bit` | `boolean` | Sí | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### TiposDePagos

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdTipoPago` | `int` | `integer` | No | PK |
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

### Monedas

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdMoneda` | `int` | `integer` | No | PK |
| `CodigoISO3` | `char(3)` | `char(3)` | No | UQ |
| `Nombre` | `varchar(80)` | `varchar(80)` | No | — |
| `Decimales` | `tinyint` | `smallint` | No | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### Facturas

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdFactura` | `int` | `integer` | No | PK |
| `IdDatosFiscales` | `int` | `integer` | No | FK [DatosFiscales.IdDatosFiscales](ventas-y-facturacion.md#datosfiscales) |
| `Folio` | `varchar(40)` | `varchar(40)` | No | UQ |
| `FechaHoraEmision` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `IdMoneda` | `int` | `integer` | No | FK [Monedas.IdMoneda](ventas-y-facturacion.md#monedas) |
| `IdVenta` | `int` | `integer` | No | UQ, FK [Ventas.IdVenta](ventas-y-facturacion.md#ventas) |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### DetallesDeFacturas

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdDetalleFactura` | `int` | `integer` | No | PK |
| `IdFactura` | `int` | `integer` | No | FK [Facturas.IdFactura](ventas-y-facturacion.md#facturas) |
| `NumeroLinea` | `int` | `integer` | No | — |
| `Descripcion` | `varchar(300)` | `varchar(300)` | No | — |
| `Cantidad` | `decimal(12,3)` | `numeric(12,3)` | No | — |
| `PrecioUnitario` | `decimal(19,4)` | `numeric(19,4)` | No | — |
| `Descuento` | `decimal(19,4)` | `numeric(19,4)` | No | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### NotasDeCreditos

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdNotaCredito` | `int` | `integer` | No | PK |
| `IdFactura` | `int` | `integer` | No | FK [Facturas.IdFactura](ventas-y-facturacion.md#facturas) |
| `Folio` | `varchar(40)` | `varchar(40)` | No | UQ |
| `FechaHoraEmision` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `Motivo` | `varchar(300)` | `varchar(300)` | No | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### DetallesDeNotasDeCreditos

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdDetalleNotaCredito` | `int` | `integer` | No | PK |
| `IdNotaCredito` | `int` | `integer` | No | FK [NotasDeCreditos.IdNotaCredito](ventas-y-facturacion.md#notasdecreditos) |
| `IdDetalleFactura` | `int` | `integer` | No | FK [DetallesDeFacturas.IdDetalleFactura](ventas-y-facturacion.md#detallesdefacturas) |
| `Cantidad` | `decimal(12,3)` | `numeric(12,3)` | No | — |
| `Descripcion` | `varchar(300)` | `varchar(300)` | Sí | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### Impuestos

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdImpuesto` | `int` | `integer` | No | PK |
| `Nombre` | `varchar(80)` | `varchar(80)` | No | — |
| `Tasa` | `decimal(9,6)` | `numeric(9,6)` | No | — |
| `Descripcion` | `varchar(250)` | `varchar(250)` | Sí | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### ImpuestosDeDetallesDeFacturas

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdImpuestoDetalleFactura` | `int` | `integer` | No | PK |
| `IdDetalleFactura` | `int` | `integer` | No | FK [DetallesDeFacturas.IdDetalleFactura](ventas-y-facturacion.md#detallesdefacturas) |
| `IdImpuesto` | `int` | `integer` | No | FK [Impuestos.IdImpuesto](ventas-y-facturacion.md#impuestos) |
| `BaseGravable` | `decimal(19,4)` | `numeric(19,4)` | No | — |
| `TasaAplicada` | `decimal(9,6)` | `numeric(9,6)` | No | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### DetallesDeVentasDeProductos

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdDetalleVentaProducto` | `int` | `integer` | No | PK |
| `IdVentaProducto` | `int` | `integer` | No | FK [VentasDeProductos.IdVentaProducto](ventas-y-facturacion.md#ventasdeproductos) |
| `IdProducto` | `int` | `integer` | No | FK [Productos.IdProducto](comercio.md#productos) |
| `Cantidad` | `decimal(12,3)` | `numeric(12,3)` | No | — |
| `PrecioUnitario` | `decimal(19,4)` | `numeric(19,4)` | No | — |
| `Descuento` | `decimal(19,4)` | `numeric(19,4)` | No | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |
