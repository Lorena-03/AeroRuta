# Comercio

[Volver al modelo relacional](../modelo-relacional.md)

PK indica clave primaria, FK indica clave foránea y UQ indica una restricción de unicidad. Las restricciones compuestas se indican debajo de la ficha.

[Tiendas](#tiendas) · [TiposDeTiendas](#tiposdetiendas) · [Productos](#productos) · [TiposDeProductos](#tiposdeproductos) · [Proveedores](#proveedores) · [TiposDeProveedores](#tiposdeproveedores) · [ComprasDeProductos](#comprasdeproductos) · [DetallesDePedidos](#detallesdepedidos) · [DetallesDeComprasDeProductos](#detallesdecomprasdeproductos)

### Tiendas

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdTienda` | `int` | `integer` | No | PK |
| `IdAeropuerto` | `int` | `integer` | No | FK [Aeropuertos.IdAeropuerto](geografia-e-infraestructura.md#aeropuertos) |
| `IdTipoTienda` | `int` | `integer` | No | FK [TiposDeTiendas.IdTipoTienda](comercio.md#tiposdetiendas) |
| `IdEmpleadoResponsable` | `int` | `integer` | Sí | FK [Empleados.IdEmpleado](personal-y-accesos.md#empleados) |
| `Nombre` | `varchar(140)` | `varchar(140)` | No | — |
| `NumeroLocal` | `varchar(30)` | `varchar(30)` | Sí | — |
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

### TiposDeTiendas

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdTipoTienda` | `int` | `integer` | No | PK |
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

### Productos

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdProducto` | `int` | `integer` | No | PK |
| `IdTipoProducto` | `int` | `integer` | No | FK [TiposDeProductos.IdTipoProducto](comercio.md#tiposdeproductos) |
| `Codigo` | `varchar(40)` | `varchar(40)` | No | UQ |
| `Nombre` | `varchar(140)` | `varchar(140)` | No | — |
| `Descripcion` | `varchar(300)` | `varchar(300)` | Sí | — |
| `UnidadMedida` | `varchar(30)` | `varchar(30)` | No | — |
| `PrecioVenta` | `decimal(19,4)` | `numeric(19,4)` | No | — |
| `IdMoneda` | `int` | `integer` | No | FK [Monedas.IdMoneda](ventas-y-facturacion.md#monedas) |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### TiposDeProductos

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdTipoProducto` | `int` | `integer` | No | PK |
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

### Proveedores

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdProveedor` | `int` | `integer` | No | PK |
| `IdTipoProveedor` | `int` | `integer` | No | FK [TiposDeProveedores.IdTipoProveedor](comercio.md#tiposdeproveedores) |
| `RazonSocial` | `varchar(180)` | `varchar(180)` | No | — |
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

### TiposDeProveedores

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdTipoProveedor` | `int` | `integer` | No | PK |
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

### ComprasDeProductos

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdCompraProducto` | `int` | `integer` | No | PK |
| `IdProveedor` | `int` | `integer` | No | FK [Proveedores.IdProveedor](comercio.md#proveedores) |
| `Folio` | `varchar(40)` | `varchar(40)` | No | UQ |
| `FechaHoraCompra` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `IdMoneda` | `int` | `integer` | No | FK [Monedas.IdMoneda](ventas-y-facturacion.md#monedas) |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### DetallesDePedidos

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdDetallePedido` | `int` | `integer` | No | PK |
| `IdTienda` | `int` | `integer` | No | FK [Tiendas.IdTienda](comercio.md#tiendas) |
| `IdCompraProducto` | `int` | `integer` | No | FK [ComprasDeProductos.IdCompraProducto](comercio.md#comprasdeproductos) |
| `FechaHoraAsignacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ImporteAsignado` | `decimal(19,4)` | `numeric(19,4)` | Sí | — |
| `Observaciones` | `varchar(300)` | `varchar(300)` | Sí | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### DetallesDeComprasDeProductos

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdDetalleCompraProducto` | `int` | `integer` | No | PK |
| `IdCompraProducto` | `int` | `integer` | No | FK [ComprasDeProductos.IdCompraProducto](comercio.md#comprasdeproductos) |
| `IdProducto` | `int` | `integer` | No | FK [Productos.IdProducto](comercio.md#productos) |
| `Cantidad` | `decimal(12,3)` | `numeric(12,3)` | No | — |
| `CostoUnitario` | `decimal(19,4)` | `numeric(19,4)` | No | — |
| `Descuento` | `decimal(19,4)` | `numeric(19,4)` | No | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |
