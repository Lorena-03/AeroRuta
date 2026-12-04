# Personal y accesos

[Volver al modelo relacional](../modelo-relacional.md)

PK indica clave primaria, FK indica clave foránea y UQ indica una restricción de unicidad. Las restricciones compuestas se indican debajo de la ficha.

[Empleados](#empleados) · [Departamentos](#departamentos) · [Puestos](#puestos) · [DepartamentosPuestos](#departamentospuestos) · [EmpleadosPuestos](#empleadospuestos) · [CredencialesDeEmpleados](#credencialesdeempleados) · [RegistrosDeAccesos](#registrosdeaccesos)

### Empleados

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdEmpleado` | `int` | `integer` | No | PK |
| `IdAeropuerto` | `int` | `integer` | No | FK [Aeropuertos.IdAeropuerto](geografia-e-infraestructura.md#aeropuertos) |
| `IdHorario` | `int` | `integer` | No | FK [Horarios.IdHorario](operacion-aerea.md#horarios) |
| `NumeroEmpleado` | `varchar(30)` | `varchar(30)` | No | UQ |
| `Nombres` | `varchar(100)` | `varchar(100)` | No | — |
| `Apellidos` | `varchar(120)` | `varchar(120)` | No | — |
| `FechaContratacion` | `date` | `date` | No | — |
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

### Departamentos

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdDepartamento` | `int` | `integer` | No | PK |
| `Nombre` | `varchar(100)` | `varchar(100)` | No | — |
| `Descripcion` | `varchar(300)` | `varchar(300)` | Sí | — |
| `Ubicacion` | `varchar(160)` | `varchar(160)` | Sí | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### Puestos

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdPuesto` | `int` | `integer` | No | PK |
| `Nombre` | `varchar(100)` | `varchar(100)` | No | — |
| `Descripcion` | `varchar(300)` | `varchar(300)` | Sí | — |
| `SalarioBase` | `decimal(19,4)` | `numeric(19,4)` | Sí | — |
| `IdMoneda` | `int` | `integer` | Sí | FK [Monedas.IdMoneda](ventas-y-facturacion.md#monedas) |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### DepartamentosPuestos

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdDepartamentoPuesto` | `int` | `integer` | No | PK |
| `IdDepartamento` | `int` | `integer` | No | FK [Departamentos.IdDepartamento](personal-y-accesos.md#departamentos) |
| `IdPuesto` | `int` | `integer` | No | FK [Puestos.IdPuesto](personal-y-accesos.md#puestos) |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### EmpleadosPuestos

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdEmpleadoPuesto` | `int` | `integer` | No | PK |
| `IdEmpleado` | `int` | `integer` | No | FK [Empleados.IdEmpleado](personal-y-accesos.md#empleados) |
| `IdPuesto` | `int` | `integer` | No | FK [Puestos.IdPuesto](personal-y-accesos.md#puestos) |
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

### CredencialesDeEmpleados

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdCredencialEmpleado` | `int` | `integer` | No | PK |
| `IdEmpleado` | `int` | `integer` | No | UQ, FK [Empleados.IdEmpleado](personal-y-accesos.md#empleados) |
| `NumeroCredencial` | `varchar(50)` | `varchar(50)` | No | UQ |
| `FechaEmision` | `date` | `date` | No | — |
| `FechaVencimiento` | `date` | `date` | No | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |

### RegistrosDeAccesos

| Columna | SQL Server | PostgreSQL | Admite nulo | Claves |
| --- | --- | --- | --- | --- |
| `IdRegistroAcceso` | `int` | `integer` | No | PK |
| `IdCredencialEmpleado` | `int` | `integer` | No | FK [CredencialesDeEmpleados.IdCredencialEmpleado](personal-y-accesos.md#credencialesdeempleados) |
| `IdZonaRestringida` | `int` | `integer` | No | FK [ZonasRestringidas.IdZonaRestringida](geografia-e-infraestructura.md#zonasrestringidas) |
| `FechaHoraAcceso` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `TipoMovimiento` | `varchar(15)` | `varchar(15)` | No | — |
| `Resultado` | `varchar(30)` | `varchar(30)` | No | — |
| `CreadoPor` | `int` | `integer` | No | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaCreacion` | `datetime2(7)` | `timestamp(6) without time zone` | No | — |
| `ModificadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaModificacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `EliminadoPor` | `int` | `integer` | Sí | FK [Usuarios.IdUsuario](usuarios-y-auditoria.md#usuarios) |
| `FechaEliminacion` | `datetime2(7)` | `timestamp(6) without time zone` | Sí | — |
| `Estatus` | `bit` | `boolean` | No | — |
| `BajaLogica` | `bit` | `boolean` | No | — |
