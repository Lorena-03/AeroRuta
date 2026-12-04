
create database Aeropuerto

USE Aeropuerto;

CREATE TABLE [Usuarios] (
  [IdUsuario] int PRIMARY KEY IDENTITY(1, 1),
  [NombreUsuario] varchar(50) UNIQUE NOT NULL,
  [Correo] varchar(150) UNIQUE NOT NULL,
  [ContrasenaHash] varchar(255) NOT NULL,
  [NombreCompleto] varchar(180) NOT NULL,
  [UltimoAcceso] datetime2,
  [CreadoPor] int,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [Roles] (
  [IdRol] int PRIMARY KEY IDENTITY(1, 1),
  [IdUsuario] int NOT NULL,
  [Nombre] varchar(80) NOT NULL,
  [Descripcion] varchar(250),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [Permisos] (
  [IdPermiso] int PRIMARY KEY IDENTITY(1, 1),
  [IdRol] int NOT NULL,
  [IdDefinicionPermiso] int NOT NULL,
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [BitacorasDeCambios] (
  [IdCambio] int PRIMARY KEY IDENTITY(1, 1),
  [UsuarioAccion] int NOT NULL,
  [TablaAfectada] varchar(128) NOT NULL,
  [IdRegistroAfectado] int NOT NULL,
  [Accion] varchar(10) NOT NULL CHECK (Accion IN ('CREA', 'MODIFICA', 'ELIMINA')),
  [FechaHoraAccion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [Motivo] varchar(300),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [Paises] (
  [IdPais] int PRIMARY KEY IDENTITY(1, 1),
  [Nombre] varchar(100) NOT NULL,
  [CodigoISO2] char(2) UNIQUE NOT NULL,
  [CodigoISO3] char(3) UNIQUE NOT NULL,
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [Estados] (
  [IdEstado] int PRIMARY KEY IDENTITY(1, 1),
  [IdPais] int NOT NULL,
  [Nombre] varchar(100) NOT NULL,
  [Codigo] varchar(10),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [Ciudades] (
  [IdCiudad] int PRIMARY KEY IDENTITY(1, 1),
  [IdEstado] int NOT NULL,
  [Nombre] varchar(120) NOT NULL,
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [Aeropuertos] (
  [IdAeropuerto] int PRIMARY KEY IDENTITY(1, 1),
  [IdCiudad] int NOT NULL,
  [Nombre] varchar(160) NOT NULL,
  [CodigoIATA] char(3) UNIQUE NOT NULL,
  [CodigoICAO] char(4) UNIQUE NOT NULL,
  [Direccion] varchar(250),
  [Telefono] varchar(25),
  [ZonaHoraria] varchar(80) NOT NULL,
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [Terminales] (
  [IdTerminal] int PRIMARY KEY IDENTITY(1, 1),
  [IdAeropuerto] int NOT NULL,
  [Nombre] varchar(80) NOT NULL,
  [Descripcion] varchar(250),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [Salas] (
  [IdSala] int PRIMARY KEY IDENTITY(1, 1),
  [IdTerminal] int NOT NULL,
  [Nombre] varchar(60) NOT NULL,
  [Capacidad] int NOT NULL CHECK (Capacidad > 0),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [Puertas] (
  [IdPuerta] int PRIMARY KEY IDENTITY(1, 1),
  [IdSala] int NOT NULL,
  [Codigo] varchar(20) NOT NULL,
  [Descripcion] varchar(200),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [Pistas] (
  [IdPista] int PRIMARY KEY IDENTITY(1, 1),
  [IdAeropuerto] int NOT NULL,
  [Codigo] varchar(15) NOT NULL,
  [LongitudMetros] decimal(9,2) NOT NULL CHECK (LongitudMetros > 0),
  [AnchoMetros] decimal(7,2) NOT NULL CHECK (AnchoMetros > 0),
  [Superficie] varchar(60),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [ZonasRestringidas] (
  [IdZonaRestringida] int PRIMARY KEY IDENTITY(1, 1),
  [IdAeropuerto] int NOT NULL,
  [Nombre] varchar(100) NOT NULL,
  [Descripcion] varchar(250),
  [NivelAcceso] int NOT NULL DEFAULT (1),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [TiposDeAsientos] (
  [IdTipoAsiento] int PRIMARY KEY IDENTITY(1, 1),
  [Nombre] varchar(80) UNIQUE NOT NULL,
  [Descripcion] varchar(250),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [ClasesDeVuelos] (
  [IdClaseVuelo] int PRIMARY KEY IDENTITY(1, 1),
  [Nombre] varchar(80) UNIQUE NOT NULL,
  [Descripcion] varchar(250),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [TiposDeEquipajes] (
  [IdTipoEquipaje] int PRIMARY KEY IDENTITY(1, 1),
  [Nombre] varchar(80) UNIQUE NOT NULL,
  [Descripcion] varchar(250),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [TiposDeDocumentaciones] (
  [IdTipoDocumentacion] int PRIMARY KEY IDENTITY(1, 1),
  [Nombre] varchar(80) UNIQUE NOT NULL,
  [Descripcion] varchar(250),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [TiposDeCheckIns] (
  [IdTipoCheckIn] int PRIMARY KEY IDENTITY(1, 1),
  [Nombre] varchar(80) UNIQUE NOT NULL,
  [Descripcion] varchar(250),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [TiposDePagos] (
  [IdTipoPago] int PRIMARY KEY IDENTITY(1, 1),
  [Nombre] varchar(80) UNIQUE NOT NULL,
  [Descripcion] varchar(250),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [TiposDeAseguradoras] (
  [IdTipoAseguradora] int PRIMARY KEY IDENTITY(1, 1),
  [Nombre] varchar(80) UNIQUE NOT NULL,
  [Descripcion] varchar(250),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [TiposDeEstacionamientos] (
  [IdTipoEstacionamiento] int PRIMARY KEY IDENTITY(1, 1),
  [Nombre] varchar(80) UNIQUE NOT NULL,
  [Descripcion] varchar(250),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [TiposDeTransportes] (
  [IdTipoTransporte] int PRIMARY KEY IDENTITY(1, 1),
  [Nombre] varchar(80) UNIQUE NOT NULL,
  [Descripcion] varchar(250),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [TiposDeTiendas] (
  [IdTipoTienda] int PRIMARY KEY IDENTITY(1, 1),
  [Nombre] varchar(80) UNIQUE NOT NULL,
  [Descripcion] varchar(250),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [TiposDeClientes] (
  [IdTipoCliente] int PRIMARY KEY IDENTITY(1, 1),
  [Nombre] varchar(80) UNIQUE NOT NULL,
  [Descripcion] varchar(250),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [TiposDeProductos] (
  [IdTipoProducto] int PRIMARY KEY IDENTITY(1, 1),
  [Nombre] varchar(80) UNIQUE NOT NULL,
  [Descripcion] varchar(250),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [TiposDeProveedores] (
  [IdTipoProveedor] int PRIMARY KEY IDENTITY(1, 1),
  [Nombre] varchar(80) UNIQUE NOT NULL,
  [Descripcion] varchar(250),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [Aerolineas] (
  [IdAerolinea] int PRIMARY KEY IDENTITY(1, 1),
  [Nombre] varchar(140) NOT NULL,
  [CodigoIATA] char(2) UNIQUE NOT NULL,
  [CodigoICAO] char(3) UNIQUE NOT NULL,
  [Telefono] varchar(25),
  [Correo] varchar(150),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [OperacionesDeAerolineasEnTerminales] (
  [IdOperacion] int PRIMARY KEY IDENTITY(1, 1),
  [IdTerminal] int NOT NULL,
  [IdAerolinea] int NOT NULL,
  [FechaInicio] date NOT NULL,
  [FechaFin] date,
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [Aviones] (
  [IdAvion] int PRIMARY KEY IDENTITY(1, 1),
  [Matricula] varchar(20) UNIQUE NOT NULL,
  [Modelo] varchar(100) NOT NULL,
  [CapacidadPasajeros] int NOT NULL CHECK (CapacidadPasajeros > 0),
  [AnioFabricacion] smallint,
  [Descripcion] varchar(250),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [Asientos] (
  [IdAsiento] int PRIMARY KEY IDENTITY(1, 1),
  [IdAvion] int NOT NULL,
  [IdTipoAsiento] int NOT NULL,
  [IdClaseVuelo] int NOT NULL,
  [Numero] varchar(10) NOT NULL,
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [Vuelos] (
  [IdVuelo] int PRIMARY KEY IDENTITY(1, 1),
  [IdAerolinea] int NOT NULL,
  [IdAeropuertoOrigen] int NOT NULL,
  [IdAeropuertoDestino] int NOT NULL,
  [IdAvion] int NOT NULL,
  [IdSala] int,
  [NumeroVuelo] varchar(15) NOT NULL,
  [SalidaProgramada] datetime2 NOT NULL,
  [LlegadaProgramada] datetime2 NOT NULL,
  [SalidaReal] datetime2,
  [LlegadaReal] datetime2,
  [EstadoVuelo] varchar(30) NOT NULL DEFAULT 'PROGRAMADO',
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO',
  CHECK (IdAeropuertoOrigen <> IdAeropuertoDestino),
  CHECK (LlegadaProgramada > SalidaProgramada)
)
GO

CREATE TABLE [Escalas] (
  [IdEscala] int PRIMARY KEY IDENTITY(1, 1),
  [IdVuelo] int NOT NULL,
  [Orden] smallint NOT NULL,
  [Lugar] varchar(160) NOT NULL,
  [LlegadaProgramada] datetime2,
  [SalidaProgramada] datetime2,
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [TarifasDeVuelos] (
  [IdTarifaVuelo] int PRIMARY KEY IDENTITY(1, 1),
  [IdVuelo] int NOT NULL,
  [Nombre] varchar(80) NOT NULL,
  [PrecioReferencia] decimal(19,4) NOT NULL CHECK (PrecioReferencia >= 0),
  [IdMoneda] int NOT NULL,
  [Condiciones] varchar(500),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [AsignacionesDePuertas] (
  [IdAsignacionPuerta] int PRIMARY KEY IDENTITY(1, 1),
  [IdVuelo] int NOT NULL,
  [IdPuerta] int NOT NULL,
  [FechaHoraInicio] datetime2 NOT NULL,
  [FechaHoraFin] datetime2,
  [MotivoCambio] varchar(250),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO',
  CHECK (FechaHoraFin IS NULL OR FechaHoraFin > FechaHoraInicio)
)
GO

CREATE TABLE [DatosFiscales] (
  [IdDatosFiscales] int PRIMARY KEY IDENTITY(1, 1),
  [RFC] varchar(20) UNIQUE NOT NULL,
  [RazonSocial] varchar(200) NOT NULL,
  [DireccionFiscal] varchar(300),
  [CodigoPostal] varchar(15),
  [CorreoFacturacion] varchar(150),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [Pasajeros] (
  [IdPasajero] int PRIMARY KEY IDENTITY(1, 1),
  [IdDatosFiscales] int,
  [Nombres] varchar(100) NOT NULL,
  [Apellidos] varchar(120) NOT NULL,
  [FechaNacimiento] date,
  [Correo] varchar(150),
  [Telefono] varchar(25),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [MotivosDeViajes] (
  [IdMotivoViaje] int PRIMARY KEY IDENTITY(1, 1),
  [IdPasajero] int NOT NULL,
  [Motivo] varchar(100) NOT NULL,
  [Descripcion] varchar(300),
  [FechaRegistro] date NOT NULL,
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [Equipajes] (
  [IdEquipaje] int PRIMARY KEY IDENTITY(1, 1),
  [IdCheckIn] int NOT NULL,
  [IdTipoEquipaje] int NOT NULL,
  [Etiqueta] varchar(40) UNIQUE NOT NULL,
  [PesoKg] decimal(7,2) NOT NULL CHECK (PesoKg >= 0),
  [ModalidadTransporte] varchar(10) NOT NULL CHECK (ModalidadTransporte IN ('CABINA', 'BODEGA')),
  [LargoCm] decimal(7,2) CHECK (LargoCm IS NULL OR LargoCm > 0),
  [AnchoCm] decimal(7,2) CHECK (AnchoCm IS NULL OR AnchoCm > 0),
  [AltoCm] decimal(7,2) CHECK (AltoCm IS NULL OR AltoCm > 0),
  [Descripcion] varchar(250),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [Documentaciones] (
  [IdDocumentacion] int PRIMARY KEY IDENTITY(1, 1),
  [IdBoleto] int NOT NULL,
  [IdTipoDocumentacion] int NOT NULL,
  [CodigoDocumentacion] varchar(50) UNIQUE NOT NULL,
  [Descripcion] varchar(300) NOT NULL,
  [Cantidad] smallint NOT NULL CHECK (Cantidad > 0) DEFAULT (1),
  [PesoTotalKg] decimal(9,2) CHECK (PesoTotalKg IS NULL OR PesoTotalKg >= 0),
  [LargoCm] decimal(7,2) CHECK (LargoCm IS NULL OR LargoCm > 0),
  [AnchoCm] decimal(7,2) CHECK (AnchoCm IS NULL OR AnchoCm > 0),
  [AltoCm] decimal(7,2) CHECK (AltoCm IS NULL OR AltoCm > 0),
  [RequiereAutorizacion] bit NOT NULL DEFAULT (0),
  [EstadoRevision] varchar(12) NOT NULL CHECK (EstadoRevision IN ('PENDIENTE', 'AUTORIZADA', 'RECHAZADA')) DEFAULT 'PENDIENTE',
  [Observaciones] varchar(400),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [Boletos] (
  [IdBoleto] int PRIMARY KEY IDENTITY(1, 1),
  [IdPasajero] int NOT NULL,
  [IdVentaBoleto] int NOT NULL,
  [IdTarifaVuelo] int NOT NULL,
  [IdAsiento] int,
  [CodigoBoleto] varchar(40) UNIQUE NOT NULL,
  [FechaEmision] datetime2 NOT NULL,
  [PrecioPactado] decimal(19,4) NOT NULL CHECK (PrecioPactado >= 0),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [CheckIns] (
  [IdCheckIn] int PRIMARY KEY IDENTITY(1, 1),
  [IdBoleto] int UNIQUE NOT NULL,
  [IdTipoCheckIn] int NOT NULL,
  [FechaHoraCheckIn] datetime2 NOT NULL,
  [CodigoEmbarque] varchar(50) UNIQUE NOT NULL,
  [Observaciones] varchar(250),
  [IdIdentificacionPasajero] int NOT NULL,
  [IdentidadVerificada] bit NOT NULL DEFAULT (0),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [FiltrosDeSeguridad] (
  [IdFiltroSeguridad] int PRIMARY KEY IDENTITY(1, 1),
  [IdPasajero] int NOT NULL,
  [FechaHoraRevision] datetime2 NOT NULL,
  [Resultado] varchar(40) NOT NULL,
  [Observaciones] varchar(400),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [Migraciones] (
  [IdMigracion] int PRIMARY KEY IDENTITY(1, 1),
  [IdPasajero] int NOT NULL,
  [FechaHoraControl] datetime2 NOT NULL,
  [TipoMovimiento] varchar(20) NOT NULL,
  [Resultado] varchar(40) NOT NULL,
  [Observaciones] varchar(400),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [Aseguradoras] (
  [IdAseguradora] int PRIMARY KEY IDENTITY(1, 1),
  [IdTipoAseguradora] int NOT NULL,
  [Nombre] varchar(160) NOT NULL,
  [Telefono] varchar(25),
  [Correo] varchar(150),
  [Direccion] varchar(250),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [PolizasDeSeguros] (
  [IdPolizaSeguro] int PRIMARY KEY IDENTITY(1, 1),
  [IdBoleto] int NOT NULL,
  [IdAseguradora] int NOT NULL,
  [NumeroPoliza] varchar(60) NOT NULL,
  [VigenciaInicio] datetime2 NOT NULL,
  [VigenciaFin] datetime2 NOT NULL,
  [Cobertura] varchar(500),
  [Prima] decimal(19,4) NOT NULL CHECK (Prima >= 0),
  [IdMoneda] int NOT NULL,
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [Pagos] (
  [IdPago] int PRIMARY KEY IDENTITY(1, 1),
  [IdTipoPago] int NOT NULL,
  [FechaHoraPago] datetime2 NOT NULL,
  [Monto] decimal(19,4) NOT NULL CHECK (Monto > 0),
  [IdMoneda] int NOT NULL,
  [Referencia] varchar(100),
  [EstadoPago] varchar(30) NOT NULL DEFAULT 'REGISTRADO',
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [Facturas] (
  [IdFactura] int PRIMARY KEY IDENTITY(1, 1),
  [IdDatosFiscales] int NOT NULL,
  [Folio] varchar(40) UNIQUE NOT NULL,
  [FechaHoraEmision] datetime2 NOT NULL,
  [IdMoneda] int NOT NULL,
  [IdVenta] int UNIQUE NOT NULL,
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [VentasDeBoletos] (
  [IdVentaBoleto] int PRIMARY KEY IDENTITY(1, 1),
  [IdVuelo] int NOT NULL,
  [IdPago] int NOT NULL,
  [IdVenta] int UNIQUE NOT NULL,
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [Aduanas] (
  [IdAduana] int PRIMARY KEY IDENTITY(1, 1),
  [IdTerminal] int NOT NULL,
  [Nombre] varchar(100) NOT NULL,
  [Ubicacion] varchar(160),
  [DeclaracionAduanera] varchar(500),
  [HorarioAtencion] varchar(100),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [Estacionamientos] (
  [IdEstacionamiento] int PRIMARY KEY IDENTITY(1, 1),
  [IdAeropuerto] int NOT NULL,
  [IdTipoEstacionamiento] int NOT NULL,
  [Nombre] varchar(100) NOT NULL,
  [Ubicacion] varchar(200),
  [CapacidadVehiculos] int NOT NULL CHECK (CapacidadVehiculos > 0),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [UsosDeEstacionamientos] (
  [IdUsoEstacionamiento] int PRIMARY KEY IDENTITY(1, 1),
  [IdPasajero] int NOT NULL,
  [IdEstacionamiento] int NOT NULL,
  [PlacaVehiculo] varchar(20) NOT NULL,
  [FechaHoraEntrada] datetime2 NOT NULL,
  [FechaHoraSalida] datetime2,
  [ImporteCobrado] decimal(19,4),
  [IdMoneda] int NOT NULL,
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO',
  CHECK (FechaHoraSalida IS NULL OR FechaHoraSalida >= FechaHoraEntrada)
)
GO

CREATE TABLE [AbonosDeEstacionamientos] (
  [IdAbonoEstacionamiento] int PRIMARY KEY IDENTITY(1, 1),
  [IdPasajero] int NOT NULL,
  [IdEstacionamiento] int NOT NULL,
  [FechaInicio] date NOT NULL,
  [FechaFin] date NOT NULL,
  [Importe] decimal(19,4) NOT NULL CHECK (Importe >= 0),
  [NumeroAbono] varchar(40) UNIQUE NOT NULL,
  [IdMoneda] int NOT NULL,
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [TarifasDeEstacionamientos] (
  [IdTarifaEstacionamiento] int PRIMARY KEY IDENTITY(1, 1),
  [IdEstacionamiento] int NOT NULL,
  [Nombre] varchar(80) NOT NULL,
  [UnidadCobro] varchar(20) NOT NULL,
  [Importe] decimal(19,4) NOT NULL CHECK (Importe >= 0),
  [VigenciaInicio] date NOT NULL,
  [VigenciaFin] date,
  [IdMoneda] int NOT NULL,
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [AccesosDeEstacionamientos] (
  [IdAccesoEstacionamiento] int PRIMARY KEY IDENTITY(1, 1),
  [IdEstacionamiento] int NOT NULL,
  [Nombre] varchar(80) NOT NULL,
  [TipoAcceso] varchar(20) NOT NULL,
  [Ubicacion] varchar(160),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [ConveniosDeEstacionamientos] (
  [IdConvenioEstacionamiento] int PRIMARY KEY IDENTITY(1, 1),
  [IdEstacionamiento] int NOT NULL,
  [Nombre] varchar(120) NOT NULL,
  [Contraparte] varchar(180) NOT NULL,
  [FechaInicio] date NOT NULL,
  [FechaFin] date,
  [PorcentajeDescuento] decimal(5,2) NOT NULL CHECK (PorcentajeDescuento BETWEEN 0 AND 100) DEFAULT (0),
  [Condiciones] varchar(500),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [Transportes] (
  [IdTransporte] int PRIMARY KEY IDENTITY(1, 1),
  [IdTipoTransporte] int NOT NULL,
  [Placa] varchar(20) NOT NULL,
  [Marca] varchar(60),
  [Modelo] varchar(80),
  [CapacidadPasajeros] int NOT NULL CHECK (CapacidadPasajeros > 0),
  [NumeroEconomico] varchar(30),
  [IdPaisRegistro] int NOT NULL,
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [Conductores] (
  [IdConductor] int PRIMARY KEY IDENTITY(1, 1),
  [IdTransporte] int NOT NULL,
  [NombreCompleto] varchar(180) NOT NULL,
  [NumeroLicencia] varchar(50) NOT NULL,
  [VencimientoLicencia] date NOT NULL,
  [Telefono] varchar(25),
  [IdPaisEmisor] int NOT NULL,
  [AutoridadEmisora] varchar(100) NOT NULL,
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [RutasDeTransportes] (
  [IdRutaTransporte] int PRIMARY KEY IDENTITY(1, 1),
  [IdAeropuerto] int NOT NULL,
  [Nombre] varchar(120) NOT NULL,
  [Origen] varchar(160) NOT NULL,
  [Destino] varchar(160) NOT NULL,
  [DuracionMinutos] int,
  [DistanciaKm] decimal(9,2),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [ParadasDeTransportes] (
  [IdParadaTransporte] int PRIMARY KEY IDENTITY(1, 1),
  [IdRutaTransporte] int NOT NULL,
  [IdCiudad] int NOT NULL,
  [Nombre] varchar(120) NOT NULL,
  [Direccion] varchar(250),
  [Orden] smallint NOT NULL,
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [TarifasDeTransportes] (
  [IdTarifaTransporte] int PRIMARY KEY IDENTITY(1, 1),
  [IdRutaTransporte] int NOT NULL,
  [Nombre] varchar(80) NOT NULL,
  [Precio] decimal(19,4) NOT NULL CHECK (Precio >= 0),
  [IdMoneda] int NOT NULL,
  [VigenciaInicio] date NOT NULL,
  [VigenciaFin] date,
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [ServiciosDeTransportes] (
  [IdServicioTransporte] int PRIMARY KEY IDENTITY(1, 1),
  [IdTransporte] int NOT NULL,
  [IdRutaTransporte] int NOT NULL,
  [SalidaProgramada] datetime2 NOT NULL,
  [LlegadaProgramada] datetime2,
  [EstadoServicio] varchar(30) NOT NULL DEFAULT 'PROGRAMADO',
  [Observaciones] varchar(300),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [AutorizacionesDeTransportes] (
  [IdAutorizacionTransporte] int PRIMARY KEY IDENTITY(1, 1),
  [IdTransporte] int NOT NULL,
  [IdAeropuerto] int NOT NULL,
  [NumeroAutorizacion] varchar(50) NOT NULL,
  [FechaInicio] date NOT NULL,
  [FechaFin] date NOT NULL,
  [Observaciones] varchar(300),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [AgenciasDeViajes] (
  [IdAgenciaViaje] int PRIMARY KEY IDENTITY(1, 1),
  [Nombre] varchar(160) NOT NULL,
  [RFC] varchar(20),
  [Telefono] varchar(25),
  [Correo] varchar(150),
  [Direccion] varchar(250),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [Sucursales] (
  [IdSucursal] int PRIMARY KEY IDENTITY(1, 1),
  [IdAgenciaViaje] int NOT NULL,
  [IdAeropuerto] int NOT NULL,
  [Nombre] varchar(100) NOT NULL,
  [Ubicacion] varchar(200),
  [Telefono] varchar(25),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [AgentesDeViajes] (
  [IdAgenteViaje] int PRIMARY KEY IDENTITY(1, 1),
  [IdSucursal] int NOT NULL,
  [NombreCompleto] varchar(180) NOT NULL,
  [Correo] varchar(150),
  [Telefono] varchar(25),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [PaquetesDeViajes] (
  [IdPaqueteViaje] int PRIMARY KEY IDENTITY(1, 1),
  [IdAgenciaViaje] int NOT NULL,
  [Nombre] varchar(140) NOT NULL,
  [Descripcion] varchar(600),
  [Precio] decimal(19,4) NOT NULL CHECK (Precio >= 0),
  [IdMoneda] int NOT NULL,
  [DuracionDias] int,
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [ReservasDeAgencias] (
  [IdReservaAgencia] int PRIMARY KEY IDENTITY(1, 1),
  [IdPasajero] int NOT NULL,
  [IdAgenteViaje] int NOT NULL,
  [IdPaqueteViaje] int,
  [Folio] varchar(40) UNIQUE NOT NULL,
  [FechaHoraReserva] datetime2 NOT NULL,
  [EstadoReserva] varchar(30) NOT NULL DEFAULT 'PENDIENTE',
  [IdMoneda] int NOT NULL,
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [DetallesDeReservas] (
  [IdDetalleReserva] int PRIMARY KEY IDENTITY(1, 1),
  [IdReservaAgencia] int NOT NULL,
  [IdVuelo] int NOT NULL,
  [Cantidad] int NOT NULL CHECK (Cantidad > 0),
  [PrecioUnitario] decimal(19,4) NOT NULL CHECK (PrecioUnitario >= 0),
  [Descripcion] varchar(250),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [ConveniosDeAgenciasConAerolineas] (
  [IdConvenioAgenciaAerolinea] int PRIMARY KEY IDENTITY(1, 1),
  [IdAgenciaViaje] int NOT NULL,
  [IdAerolinea] int NOT NULL,
  [FechaInicio] date NOT NULL,
  [FechaFin] date,
  [PorcentajeComision] decimal(5,2) NOT NULL CHECK (PorcentajeComision BETWEEN 0 AND 100),
  [Condiciones] varchar(500),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [ComisionesDeAgencias] (
  [IdComisionAgencia] int PRIMARY KEY IDENTITY(1, 1),
  [IdConvenioAgenciaAerolinea] int NOT NULL,
  [IdVentaBoleto] int NOT NULL,
  [FechaHoraComision] datetime2 NOT NULL,
  [PorcentajeAplicado] decimal(5,2) NOT NULL CHECK (PorcentajeAplicado BETWEEN 0 AND 100),
  [BaseComision] decimal(19,4) NOT NULL CHECK (BaseComision >= 0),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [ConveniosDeTransportes] (
  [IdConvenioTransporte] int PRIMARY KEY IDENTITY(1, 1),
  [IdTransporte] int NOT NULL,
  [IdAgenciaViaje] int NOT NULL,
  [FechaInicio] date NOT NULL,
  [FechaFin] date,
  [Condiciones] varchar(500),
  [DescuentoPorcentaje] decimal(5,2) NOT NULL CHECK (DescuentoPorcentaje BETWEEN 0 AND 100) DEFAULT (0),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [ReservasDeTransportes] (
  [IdReservaTransporte] int PRIMARY KEY IDENTITY(1, 1),
  [IdPasajero] int NOT NULL,
  [IdServicioTransporte] int NOT NULL,
  [IdTarifaTransporte] int NOT NULL,
  [IdReservaAgencia] int,
  [FechaHoraReserva] datetime2 NOT NULL,
  [CantidadPasajeros] int NOT NULL CHECK (CantidadPasajeros > 0),
  [EstadoReserva] varchar(30) NOT NULL DEFAULT 'PENDIENTE',
  [PrecioUnitarioPactado] decimal(19,4) NOT NULL CHECK (PrecioUnitarioPactado >= 0),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [ReservasDeEstacionamientos] (
  [IdReservaEstacionamiento] int PRIMARY KEY IDENTITY(1, 1),
  [IdPasajero] int NOT NULL,
  [IdTarifaEstacionamiento] int NOT NULL,
  [IdReservaAgencia] int,
  [FechaHoraReserva] datetime2 NOT NULL,
  [EntradaPrevista] datetime2 NOT NULL,
  [SalidaPrevista] datetime2 NOT NULL,
  [EstadoReserva] varchar(30) NOT NULL DEFAULT 'PENDIENTE',
  [UnidadesCobradas] decimal(12,3) NOT NULL CHECK (UnidadesCobradas > 0),
  [PrecioUnitarioPactado] decimal(19,4) NOT NULL CHECK (PrecioUnitarioPactado >= 0),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO',
  CHECK (SalidaPrevista > EntradaPrevista)
)
GO

CREATE TABLE [Horarios] (
  [IdHorario] int PRIMARY KEY IDENTITY(1, 1),
  [Nombre] varchar(80) NOT NULL,
  [HoraInicio] time NOT NULL,
  [HoraFin] time NOT NULL,
  [Descripcion] varchar(160),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO',
  CHECK (HoraInicio <> HoraFin)
)
GO

CREATE TABLE [Empleados] (
  [IdEmpleado] int PRIMARY KEY IDENTITY(1, 1),
  [IdAeropuerto] int NOT NULL,
  [IdHorario] int NOT NULL,
  [NumeroEmpleado] varchar(30) UNIQUE NOT NULL,
  [Nombres] varchar(100) NOT NULL,
  [Apellidos] varchar(120) NOT NULL,
  [FechaContratacion] date NOT NULL,
  [Correo] varchar(150),
  [Telefono] varchar(25),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [Departamentos] (
  [IdDepartamento] int PRIMARY KEY IDENTITY(1, 1),
  [Nombre] varchar(100) NOT NULL,
  [Descripcion] varchar(300),
  [Ubicacion] varchar(160),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [Puestos] (
  [IdPuesto] int PRIMARY KEY IDENTITY(1, 1),
  [Nombre] varchar(100) NOT NULL,
  [Descripcion] varchar(300),
  [SalarioBase] decimal(19,4) CHECK (SalarioBase IS NULL OR SalarioBase >= 0),
  [IdMoneda] int,
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO',
  CHECK ((SalarioBase IS NULL AND IdMoneda IS NULL) OR (SalarioBase IS NOT NULL AND IdMoneda IS NOT NULL))
)
GO

CREATE TABLE [DepartamentosPuestos] (
  [IdDepartamentoPuesto] int PRIMARY KEY IDENTITY(1, 1),
  [IdDepartamento] int NOT NULL,
  [IdPuesto] int NOT NULL,
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [EmpleadosPuestos] (
  [IdEmpleadoPuesto] int PRIMARY KEY IDENTITY(1, 1),
  [IdEmpleado] int NOT NULL,
  [IdPuesto] int NOT NULL,
  [FechaInicio] date NOT NULL,
  [FechaFin] date,
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [CredencialesDeEmpleados] (
  [IdCredencialEmpleado] int PRIMARY KEY IDENTITY(1, 1),
  [IdEmpleado] int UNIQUE NOT NULL,
  [NumeroCredencial] varchar(50) UNIQUE NOT NULL,
  [FechaEmision] date NOT NULL,
  [FechaVencimiento] date NOT NULL,
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [RegistrosDeAccesos] (
  [IdRegistroAcceso] int PRIMARY KEY IDENTITY(1, 1),
  [IdCredencialEmpleado] int NOT NULL,
  [IdZonaRestringida] int NOT NULL,
  [FechaHoraAcceso] datetime2 NOT NULL,
  [TipoMovimiento] varchar(15) NOT NULL,
  [Resultado] varchar(30) NOT NULL,
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [Tripulaciones] (
  [IdTripulacion] int PRIMARY KEY IDENTITY(1, 1),
  [IdEmpleado] int NOT NULL,
  [IdVuelo] int NOT NULL,
  [Funcion] varchar(80) NOT NULL,
  [FechaHoraAsignacion] datetime2 NOT NULL,
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [Tiendas] (
  [IdTienda] int PRIMARY KEY IDENTITY(1, 1),
  [IdAeropuerto] int NOT NULL,
  [IdTipoTienda] int NOT NULL,
  [IdEmpleadoResponsable] int,
  [Nombre] varchar(140) NOT NULL,
  [NumeroLocal] varchar(30),
  [Ubicacion] varchar(200),
  [Telefono] varchar(25),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [Clientes] (
  [IdCliente] int PRIMARY KEY IDENTITY(1, 1),
  [IdTipoCliente] int NOT NULL,
  [IdDatosFiscales] int,
  [NombreCompleto] varchar(180) NOT NULL,
  [Correo] varchar(150),
  [Telefono] varchar(25),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [Productos] (
  [IdProducto] int PRIMARY KEY IDENTITY(1, 1),
  [IdTipoProducto] int NOT NULL,
  [Codigo] varchar(40) UNIQUE NOT NULL,
  [Nombre] varchar(140) NOT NULL,
  [Descripcion] varchar(300),
  [UnidadMedida] varchar(30) NOT NULL,
  [PrecioVenta] decimal(19,4) NOT NULL CHECK (PrecioVenta >= 0),
  [IdMoneda] int NOT NULL,
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [Proveedores] (
  [IdProveedor] int PRIMARY KEY IDENTITY(1, 1),
  [IdTipoProveedor] int NOT NULL,
  [RazonSocial] varchar(180) NOT NULL,
  [RFC] varchar(20),
  [Telefono] varchar(25),
  [Correo] varchar(150),
  [Direccion] varchar(250),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [ComprasDeProductos] (
  [IdCompraProducto] int PRIMARY KEY IDENTITY(1, 1),
  [IdProveedor] int NOT NULL,
  [Folio] varchar(40) UNIQUE NOT NULL,
  [FechaHoraCompra] datetime2 NOT NULL,
  [IdMoneda] int NOT NULL,
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [DetallesDePedidos] (
  [IdDetallePedido] int PRIMARY KEY IDENTITY(1, 1),
  [IdTienda] int NOT NULL,
  [IdCompraProducto] int NOT NULL,
  [FechaHoraAsignacion] datetime2 NOT NULL,
  [ImporteAsignado] decimal(19,4) CHECK (ImporteAsignado IS NULL OR ImporteAsignado >= 0),
  [Observaciones] varchar(300),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [DetallesDeComprasDeProductos] (
  [IdDetalleCompraProducto] int PRIMARY KEY IDENTITY(1, 1),
  [IdCompraProducto] int NOT NULL,
  [IdProducto] int NOT NULL,
  [Cantidad] decimal(12,3) NOT NULL CHECK (Cantidad > 0),
  [CostoUnitario] decimal(19,4) NOT NULL CHECK (CostoUnitario >= 0),
  [Descuento] decimal(19,4) NOT NULL CHECK (Descuento >= 0) DEFAULT (0),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [VentasDeProductos] (
  [IdVentaProducto] int PRIMARY KEY IDENTITY(1, 1),
  [IdVenta] int UNIQUE NOT NULL,
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [DetallesDeVentasDeProductos] (
  [IdDetalleVentaProducto] int PRIMARY KEY IDENTITY(1, 1),
  [IdVentaProducto] int NOT NULL,
  [IdProducto] int NOT NULL,
  [Cantidad] decimal(12,3) NOT NULL CHECK (Cantidad > 0),
  [PrecioUnitario] decimal(19,4) NOT NULL CHECK (PrecioUnitario >= 0),
  [Descuento] decimal(19,4) NOT NULL CHECK (Descuento >= 0) DEFAULT (0),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [DetallesDeFacturas] (
  [IdDetalleFactura] int PRIMARY KEY IDENTITY(1, 1),
  [IdFactura] int NOT NULL,
  [NumeroLinea] int NOT NULL,
  [Descripcion] varchar(300) NOT NULL,
  [Cantidad] decimal(12,3) NOT NULL CHECK (Cantidad > 0),
  [PrecioUnitario] decimal(19,4) NOT NULL CHECK (PrecioUnitario >= 0),
  [Descuento] decimal(19,4) NOT NULL CHECK (Descuento >= 0) DEFAULT (0),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [NotasDeCreditos] (
  [IdNotaCredito] int PRIMARY KEY IDENTITY(1, 1),
  [IdFactura] int NOT NULL,
  [Folio] varchar(40) UNIQUE NOT NULL,
  [FechaHoraEmision] datetime2 NOT NULL,
  [Motivo] varchar(300) NOT NULL,
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [DetallesDeNotasDeCreditos] (
  [IdDetalleNotaCredito] int PRIMARY KEY IDENTITY(1, 1),
  [IdNotaCredito] int NOT NULL,
  [IdDetalleFactura] int NOT NULL,
  [Cantidad] decimal(12,3) NOT NULL CHECK (Cantidad > 0),
  [Descripcion] varchar(300),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [Impuestos] (
  [IdImpuesto] int PRIMARY KEY IDENTITY(1, 1),
  [Nombre] varchar(80) NOT NULL,
  [Tasa] decimal(9,6) NOT NULL CHECK (Tasa >= 0),
  [Descripcion] varchar(250),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [ImpuestosDeDetallesDeFacturas] (
  [IdImpuestoDetalleFactura] int PRIMARY KEY IDENTITY(1, 1),
  [IdDetalleFactura] int NOT NULL,
  [IdImpuesto] int NOT NULL,
  [BaseGravable] decimal(19,4) NOT NULL CHECK (BaseGravable >= 0),
  [TasaAplicada] decimal(9,6) NOT NULL CHECK (TasaAplicada >= 0),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [ContratosDeTelecomunicaciones] (
  [IdContratoTelecomunicaciones] int PRIMARY KEY IDENTITY(1, 1),
  [IdAeropuerto] int NOT NULL,
  [IdProveedor] int NOT NULL,
  [NumeroContrato] varchar(60) NOT NULL,
  [FechaInicio] date NOT NULL,
  [FechaFin] date,
  [ImporteMensual] decimal(19,4) NOT NULL CHECK (ImporteMensual >= 0),
  [Condiciones] varchar(500),
  [IdMoneda] int NOT NULL,
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [LineasTelefonicas] (
  [IdLineaTelefonica] int PRIMARY KEY IDENTITY(1, 1),
  [IdContratoTelecomunicaciones] int NOT NULL,
  [NumeroLinea] varchar(30) UNIQUE NOT NULL,
  [TipoLinea] varchar(40) NOT NULL,
  [FechaActivacion] date NOT NULL,
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [Telefonos] (
  [IdTelefono] int PRIMARY KEY IDENTITY(1, 1),
  [IdLineaTelefonica] int NOT NULL,
  [IdTerminal] int NOT NULL,
  [IdDepartamento] int,
  [NumeroInventario] varchar(40) UNIQUE NOT NULL,
  [Extension] varchar(15),
  [Ubicacion] varchar(180),
  [MarcaModelo] varchar(100),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [Llamadas] (
  [IdLlamada] int PRIMARY KEY IDENTITY(1, 1),
  [IdTelefono] int NOT NULL,
  [NumeroDestino] varchar(30) NOT NULL,
  [FechaHoraInicio] datetime2 NOT NULL,
  [FechaHoraFin] datetime2,
  [TipoLlamada] varchar(30),
  [Costo] decimal(19,4) CHECK (Costo IS NULL OR Costo >= 0),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [RedesDeInternet] (
  [IdRedInternet] int PRIMARY KEY IDENTITY(1, 1),
  [IdContratoTelecomunicaciones] int NOT NULL,
  [Nombre] varchar(100) NOT NULL,
  [TipoRed] varchar(20) NOT NULL,
  [AnchoBandaMbps] decimal(10,2) NOT NULL CHECK (AnchoBandaMbps > 0),
  [RangoIP] varchar(50),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [PuntosDeAcceso] (
  [IdPuntoAcceso] int PRIMARY KEY IDENTITY(1, 1),
  [IdRedInternet] int NOT NULL,
  [IdTerminal] int NOT NULL,
  [Nombre] varchar(80) NOT NULL,
  [DireccionMAC] varchar(17) UNIQUE NOT NULL,
  [Ubicacion] varchar(200),
  [CapacidadConexiones] int NOT NULL CHECK (CapacidadConexiones > 0),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [PoliticasDeAccesos] (
  [IdPoliticaAcceso] int PRIMARY KEY IDENTITY(1, 1),
  [IdRedInternet] int NOT NULL,
  [Nombre] varchar(100) NOT NULL,
  [DuracionMaximaMinutos] int,
  [VelocidadMaximaMbps] decimal(10,2),
  [RequiereAutenticacion] bit NOT NULL DEFAULT (1),
  [Descripcion] varchar(400),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [SesionesDeInternet] (
  [IdSesionInternet] int PRIMARY KEY IDENTITY(1, 1),
  [IdCliente] int NOT NULL,
  [IdPuntoAcceso] int NOT NULL,
  [IdPoliticaAcceso] int NOT NULL,
  [FechaHoraInicio] datetime2 NOT NULL,
  [FechaHoraFin] datetime2,
  [DireccionIP] varchar(45),
  [MACDispositivo] varchar(17),
  [ConsumoMB] decimal(14,3) NOT NULL CHECK (ConsumoMB >= 0) DEFAULT (0),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [DefinicionesDePermisos] (
  [IdDefinicionPermiso] int PRIMARY KEY IDENTITY(1, 1),
  [Codigo] varchar(80) UNIQUE NOT NULL,
  [Nombre] varchar(100) NOT NULL,
  [Descripcion] varchar(250),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [DetallesDeCambios] (
  [IdDetalleCambio] int PRIMARY KEY IDENTITY(1, 1),
  [IdCambio] int NOT NULL,
  [NombreColumna] varchar(128) NOT NULL,
  [ValorAnterior] nvarchar(max),
  [ValorNuevo] nvarchar(max),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [Ventas] (
  [IdVenta] int PRIMARY KEY IDENTITY(1, 1),
  [IdCliente] int NOT NULL,
  [FechaHoraVenta] datetime2 NOT NULL,
  [EstadoVenta] varchar(15) NOT NULL CHECK (EstadoVenta IN ('BORRADOR', 'CONFIRMADA', 'ANULADA')) DEFAULT 'BORRADOR',
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [DiasDeSemanas] (
  [IdDiaSemana] int PRIMARY KEY IDENTITY(1, 1),
  [Numero] tinyint UNIQUE NOT NULL CHECK (Numero BETWEEN 1 AND 7),
  [Nombre] varchar(12) UNIQUE NOT NULL,
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [HorariosDias] (
  [IdHorarioDia] int PRIMARY KEY IDENTITY(1, 1),
  [IdHorario] int NOT NULL,
  [IdDiaSemana] int NOT NULL,
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [CodigosPostales] (
  [IdCodigoPostal] int PRIMARY KEY IDENTITY(1, 1),
  [IdCiudad] int NOT NULL,
  [Codigo] varchar(15) NOT NULL,
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [Monedas] (
  [IdMoneda] int PRIMARY KEY IDENTITY(1, 1),
  [CodigoISO3] char(3) UNIQUE NOT NULL,
  [Nombre] varchar(80) NOT NULL,
  [Decimales] tinyint NOT NULL CHECK (Decimales BETWEEN 0 AND 4),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [TiposDeIdentificaciones] (
  [IdTipoIdentificacion] int PRIMARY KEY IDENTITY(1, 1),
  [Nombre] varchar(80) UNIQUE NOT NULL,
  [Descripcion] varchar(250),
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO'
)
GO

CREATE TABLE [IdentificacionesDePasajeros] (
  [IdIdentificacionPasajero] int PRIMARY KEY IDENTITY(1, 1),
  [IdPasajero] int NOT NULL,
  [IdTipoIdentificacion] int NOT NULL,
  [IdPaisEmisor] int NOT NULL,
  [AutoridadEmisora] varchar(100) NOT NULL,
  [NumeroIdentificacion] varchar(60) NOT NULL,
  [FechaExpedicion] date,
  [FechaVencimiento] date,
  [CreadoPor] int NOT NULL,
  [FechaCreacion] datetime2 NOT NULL DEFAULT (sysutcdatetime()),
  [ModificadoPor] int,
  [FechaModificacion] datetime2,
  [EliminadoPor] int,
  [FechaEliminacion] datetime2,
  [Estatus] varchar(10) NOT NULL CHECK (Estatus IN ('ACTIVO', 'INACTIVO', 'ELIMINADO')) DEFAULT 'ACTIVO',
  CHECK (FechaVencimiento IS NULL OR FechaExpedicion IS NULL OR FechaVencimiento > FechaExpedicion)
)
GO

CREATE UNIQUE INDEX [Roles_index_0] ON [Roles] ("IdUsuario", "Nombre")
GO

CREATE UNIQUE INDEX [Permisos_index_1] ON [Permisos] ("IdRol", "IdDefinicionPermiso")
GO

CREATE UNIQUE INDEX [Estados_index_2] ON [Estados] ("IdPais", "Nombre")
GO

CREATE UNIQUE INDEX [Ciudades_index_3] ON [Ciudades] ("IdEstado", "Nombre")
GO

CREATE UNIQUE INDEX [Terminales_index_4] ON [Terminales] ("IdAeropuerto", "Nombre")
GO

CREATE UNIQUE INDEX [Salas_index_5] ON [Salas] ("IdTerminal", "Nombre")
GO

CREATE UNIQUE INDEX [Puertas_index_6] ON [Puertas] ("IdSala", "Codigo")
GO

CREATE UNIQUE INDEX [Pistas_index_7] ON [Pistas] ("IdAeropuerto", "Codigo")
GO

CREATE UNIQUE INDEX [OperacionesDeAerolineasEnTerminales_index_8] ON [OperacionesDeAerolineasEnTerminales] ("IdTerminal", "IdAerolinea", "FechaInicio")
GO

CREATE UNIQUE INDEX [Asientos_index_9] ON [Asientos] ("IdAvion", "Numero")
GO

CREATE UNIQUE INDEX [Vuelos_index_10] ON [Vuelos] ("IdAerolinea", "NumeroVuelo", "SalidaProgramada")
GO

CREATE UNIQUE INDEX [Escalas_index_11] ON [Escalas] ("IdVuelo", "Orden")
GO

CREATE UNIQUE INDEX [PolizasDeSeguros_index_12] ON [PolizasDeSeguros] ("IdAseguradora", "NumeroPoliza")
GO

CREATE UNIQUE INDEX [Transportes_index_13] ON [Transportes] ("IdPaisRegistro", "Placa")
GO

CREATE UNIQUE INDEX [Conductores_index_14] ON [Conductores] ("IdPaisEmisor", "AutoridadEmisora", "NumeroLicencia")
GO

CREATE UNIQUE INDEX [ParadasDeTransportes_index_15] ON [ParadasDeTransportes] ("IdRutaTransporte", "Orden")
GO

CREATE UNIQUE INDEX [AutorizacionesDeTransportes_index_16] ON [AutorizacionesDeTransportes] ("IdAeropuerto", "NumeroAutorizacion")
GO

CREATE UNIQUE INDEX [DepartamentosPuestos_index_17] ON [DepartamentosPuestos] ("IdDepartamento", "IdPuesto")
GO

CREATE UNIQUE INDEX [EmpleadosPuestos_index_18] ON [EmpleadosPuestos] ("IdEmpleado", "IdPuesto", "FechaInicio")
GO

CREATE UNIQUE INDEX [Tripulaciones_index_19] ON [Tripulaciones] ("IdEmpleado", "IdVuelo")
GO

CREATE UNIQUE INDEX [DetallesDePedidos_index_20] ON [DetallesDePedidos] ("IdTienda", "IdCompraProducto")
GO

CREATE UNIQUE INDEX [DetallesDeFacturas_index_21] ON [DetallesDeFacturas] ("IdFactura", "NumeroLinea")
GO

CREATE UNIQUE INDEX [DetallesDeNotasDeCreditos_index_22] ON [DetallesDeNotasDeCreditos] ("IdNotaCredito", "IdDetalleFactura")
GO

CREATE UNIQUE INDEX [ImpuestosDeDetallesDeFacturas_index_23] ON [ImpuestosDeDetallesDeFacturas] ("IdDetalleFactura", "IdImpuesto")
GO

CREATE UNIQUE INDEX [ContratosDeTelecomunicaciones_index_24] ON [ContratosDeTelecomunicaciones] ("IdProveedor", "NumeroContrato")
GO

CREATE UNIQUE INDEX [DetallesDeCambios_index_25] ON [DetallesDeCambios] ("IdCambio", "NombreColumna")
GO

CREATE UNIQUE INDEX [HorariosDias_index_26] ON [HorariosDias] ("IdHorario", "IdDiaSemana")
GO

CREATE UNIQUE INDEX [CodigosPostales_index_27] ON [CodigosPostales] ("IdCiudad", "Codigo")
GO

CREATE UNIQUE INDEX [IdentificacionesDePasajeros_index_28] ON [IdentificacionesDePasajeros] ("IdTipoIdentificacion", "IdPaisEmisor", "AutoridadEmisora", "NumeroIdentificacion")
GO

EXEC sp_addextendedproperty
@name = N'Column_Description',
@value = 'Hash seguro; nunca contrasena en texto plano',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'Usuarios',
@level2type = N'Column', @level2name = 'ContrasenaHash';
GO

EXEC sp_addextendedproperty
@name = N'Column_Description',
@value = 'NULL solo para inicializar el primer usuario; despues asignar su propio IdUsuario',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'Usuarios',
@level2type = N'Column', @level2name = 'CreadoPor';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Cada rol pertenece a un solo usuario, segun la regla confirmada.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'Roles';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Cada fila es un permiso asignado a un solo rol. Su definicion compartida se referencia sin duplicar su significado.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'Permisos';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Cabecera inmutable del evento. TablaAfectada e IdRegistroAfectado son una referencia generica, no una FK universal. No auditar recursivamente esta bitacora.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'BitacorasDeCambios';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Clasificacion propuesta 1:N; cada registro de negocio pertenece a un tipo y un tipo puede clasificar varios registros.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'TiposDeAsientos';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Clasificacion propuesta 1:N; cada registro de negocio pertenece a un tipo y un tipo puede clasificar varios registros.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'ClasesDeVuelos';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Clasificacion propuesta 1:N; cada registro de negocio pertenece a un tipo y un tipo puede clasificar varios registros.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'TiposDeEquipajes';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Catalogo de documentaciones especiales: mascotas, instrumentos y paquetes grandes. No clasifica pasaportes ni identificaciones personales.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'TiposDeDocumentaciones';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Clasificacion propuesta 1:N; cada registro de negocio pertenece a un tipo y un tipo puede clasificar varios registros.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'TiposDeCheckIns';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Clasificacion propuesta 1:N; cada registro de negocio pertenece a un tipo y un tipo puede clasificar varios registros.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'TiposDePagos';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Clasificacion propuesta 1:N; cada registro de negocio pertenece a un tipo y un tipo puede clasificar varios registros.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'TiposDeAseguradoras';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Clasificacion propuesta 1:N; cada registro de negocio pertenece a un tipo y un tipo puede clasificar varios registros.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'TiposDeEstacionamientos';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Clasificacion propuesta 1:N; cada registro de negocio pertenece a un tipo y un tipo puede clasificar varios registros.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'TiposDeTransportes';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Clasificacion propuesta 1:N; cada registro de negocio pertenece a un tipo y un tipo puede clasificar varios registros.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'TiposDeTiendas';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Clasificacion propuesta 1:N; cada registro de negocio pertenece a un tipo y un tipo puede clasificar varios registros.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'TiposDeClientes';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Clasificacion propuesta 1:N; cada registro de negocio pertenece a un tipo y un tipo puede clasificar varios registros.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'TiposDeProductos';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Clasificacion propuesta 1:N; cada registro de negocio pertenece a un tipo y un tipo puede clasificar varios registros.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'TiposDeProveedores';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Tabla intermedia entre Terminales y Aerolineas.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'OperacionesDeAerolineasEnTerminales';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Numero identifica un asiento dentro de su avion. No se almacenan componentes derivados Fila/Letra. La clase es fija para el asiento, segun la regla confirmada. No se afirma que un mismo modelo de avion tenga siempre la misma capacidad.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'Asientos';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Regla adoptada: Aviones 1:N Vuelos y la conexion directa IdSala. Cada fila representa una salida concreta, no solo un numero recurrente de vuelo.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'Vuelos';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Lugar conserva el nombre de la escala; una FK adicional a Aeropuertos queda como mejora pendiente de confirmar.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'Escalas';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Cada tarifa pertenece a un vuelo. PrecioReferencia puede variar: no determina el precio historico pactado de cada boleto. Moneda debe coincidir con la de la factura de la venta.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'TarifasDeVuelos';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Historial confirmado. Al cambiar la puerta, cerrar la asignacion anterior e insertar otra. Evitar asignaciones simultaneas incompatibles mediante aplicacion o trigger.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'AsignacionesDePuertas';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Se conserva DatosFiscales 1:N Pasajeros. Clientes y Pasajeros son independientes.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'Pasajeros';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Registro historico por pasajero, no un catalogo compartido.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'MotivosDeViajes';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Una fila por maleta, mochila o pieza de equipaje personal presentada en un check-in. Pasajero y vuelo se obtienen del check-in y su boleto; no duplicar IdPasajero.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'Equipajes';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Mascotas, instrumentos y paquetes especiales externos al equipaje personal. Se vinculan al boleto, incluso antes del check-in. No son documentos de identidad. PesoTotalKg corresponde a todas las unidades de la fila.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'Documentaciones';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'El vuelo se obtiene de TarifasDeVuelos y debe coincidir con el de VentasDeBoletos. PrecioPactado es el precio neto efectivamente acordado, no una copia obligatoria del precio de referencia actual. Asiento opcional; compatibilidad y no duplicacion se controlan en el complemento SQL.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'Boletos';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Registro de check-in: identifica el boleto y la identificacion presentada; agrupa equipaje personal en Equipajes. La identificacion debe pertenecer al pasajero del boleto. Documentaciones especiales se vinculan por separado al boleto.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'CheckIns';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Regla adoptada: se propone como evento de revision por pasajero, no como instalacion fisica.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'FiltrosDeSeguridad';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Regla adoptada: cardinalidad propuesta Pasajeros 1:N Migraciones.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'Migraciones';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Regla adoptada: se propone Boletos 1:N PolizasDeSeguros; conexion confirmada, cardinalidad pendiente.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'PolizasDeSeguros';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Un pago puede cubrir varias VentasDeBoletos. Validar que los importes asignados no excedan el pago.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'Pagos';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Cada factura pertenece a una venta; una venta confirmada debe tener exactamente una factura. El receptor fiscal es una eleccion de facturacion, no necesariamente los datos actuales del comprador. Consultar vTotalesDeFacturas.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'Facturas';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Subtipo disjunto de Ventas. Una venta agrupa boletos de un vuelo. IdPago referencia el pago que puede cubrir varias ventas. El comprador se obtiene mediante Ventas.IdCliente.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'VentasDeBoletos';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Regla adoptada: tabla asociativa propuesta entre Pasajeros y Estacionamientos.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'UsosDeEstacionamientos';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Conexiones confirmadas con Pasajeros y Estacionamientos; no tiene FK a ReservasDeEstacionamientos. REVISAR sus cardinalidades 1:N propuestas.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'AbonosDeEstacionamientos';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Regla adoptada: Estacionamientos 1:N TarifasDeEstacionamientos.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'TarifasDeEstacionamientos';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Regla adoptada: cardinalidad 1:N propuesta.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'AccesosDeEstacionamientos';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Regla adoptada: cardinalidad propuesta desde Estacionamientos.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'ConveniosDeEstacionamientos';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Cada fila representa un vehiculo.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'Transportes';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Regla adoptada: se conserva la propuesta de un transporte con varios conductores; no conserva historial de reasignaciones.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'Conductores';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Regla adoptada: conexion y cardinalidad con Aeropuertos.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'RutasDeTransportes';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Se conserva una ruta por parada; compartir una parada entre rutas requeriria revisar el modelo.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'ParadasDeTransportes';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Viaje en fecha y horario determinados. Regla adoptada para las cardinalidades con Transportes y RutasDeTransportes.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'ServiciosDeTransportes';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Regla adoptada: conexion con Aeropuertos.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'AutorizacionesDeTransportes';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Regla adoptada: conexion Pasajeros-ReservasDeAgencias. El paquete es opcional como propuesta.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'ReservasDeAgencias';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Regla adoptada: el extremo de la linea entre DetallesDeReservas y Vuelos.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'DetallesDeReservas';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Regla adoptada: confirmar los dos extremos propuestos del convenio.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'ConveniosDeAgenciasConAerolineas';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'BaseComision es el importe elegible para comision y no necesariamente el total facturado. PorcentajeAplicado es una condicion historica que puede negociarse por comision.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'ComisionesDeAgencias';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Servicio de fecha y horario determinados. La tarifa y el servicio deben referirse a la misma ruta. IdPasajero es el beneficiario y puede diferir del titular de la reserva de agencia.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'ReservasDeTransportes';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Estacionamiento derivado de la tarifa. IdPasajero es el beneficiario y puede diferir del titular de la reserva de agencia; esta regla evita inferir una DF inexistente. El total se calcula en una vista.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'ReservasDeEstacionamientos';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'La FK unica conserva Empleados-CredencialesDeEmpleados 1:1.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'CredencialesDeEmpleados';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Cada fila asigna un empleado a un vuelo; respeta Tripulaciones N:1 Empleados y N:1 Vuelos.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'Tripulaciones';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Regla adoptada: la conexion Empleados-Tiendas se propone como responsable de tienda.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'Tiendas';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Puede comprar o usar internet sin ser pasajero. No tiene FK a Pasajeros.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'Clientes';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Distribuye una compra entre tiendas. El reparto de unidades por producto necesita una decision posterior; esta tabla registra el destino global de cada compra.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'DetallesDePedidos';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Subtipo disjunto de Ventas. Tiendas no se agrega aqui porque esa conexion no fue confirmada; la normalizacion no resuelve por si sola ese alcance operativo.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'VentasDeProductos';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Se acredita una cantidad al precio neto proporcional del detalle original. Descripcion es una observacion libre del abono, no una copia obligatoria de la descripcion facturada. Los abonos no pueden exceder la cantidad original.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'DetallesDeNotasDeCreditos';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'BaseGravable se declara independiente por impuesto (pueden existir bases distintas en una linea). TasaAplicada es la tasa historica acordada, no depende de la tasa de referencia actual. Importe no se almacena.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'ImpuestosDeDetallesDeFacturas';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Regla adoptada: cardinalidades con LineasTelefonicas y Departamentos.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'Telefonos';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Regla adoptada: cardinalidad propuesta RedesDeInternet 1:N PoliticasDeAccesos.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'PoliticasDeAccesos';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Regla adoptada: cardinalidad Clientes 1:N SesionesDeInternet. Validar que politica y punto de acceso pertenezcan a la misma red.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'SesionesDeInternet';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Un codigo tiene un significado global: regla adoptada pendiente de confirmacion expresa.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'DefinicionesDePermisos';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Un valor escalar anterior y nuevo por atributo; no guardar listas ni objetos anidados como sustituto de relaciones.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'DetallesDeCambios';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Supertipo de VentasDeBoletos y VentasDeProductos. Especializacion disjunta y total al confirmar; BORRADOR es un estado transitorio. No unifica Clientes con Pasajeros.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'Ventas';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Numero ISO: lunes=1 a domingo=7. Cada fila representa un dia; no guardar una lista en Horarios.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'DiasDeSemanas';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Tabla asociativa que representa los dias aplicables a cada horario.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'HorariosDias';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Una ciudad admite varios codigos postales. No se supone que un codigo determine globalmente una ciudad o un pais.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'CodigosPostales';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Monedas admitidas. Codigos y precision se consideran inmutables una vez usados. La carga futura podra incluir MXN, USD, EUR, CAD y otras monedas.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'Monedas';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Tipos de identificacion personal presentada: pasaporte, identificacion oficial, permiso de residencia.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'TiposDeIdentificaciones';
GO

EXEC sp_addextendedproperty
@name = N'Table_Description',
@value = 'Datos de identificacion personal independientes del equipaje y de mascotas o paquetes. Una identificacion puede presentarse en varios check-ins del mismo pasajero; no repetir sus atributos en cada check-in.',
@level0type = N'Schema', @level0name = 'dbo',
@level1type = N'Table',  @level1name = 'IdentificacionesDePasajeros';
GO

ALTER TABLE [Usuarios] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Roles] ADD FOREIGN KEY ([IdUsuario]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Permisos] ADD FOREIGN KEY ([IdRol]) REFERENCES [Roles] ([IdRol])
GO

ALTER TABLE [Permisos] ADD FOREIGN KEY ([IdDefinicionPermiso]) REFERENCES [DefinicionesDePermisos] ([IdDefinicionPermiso])
GO

ALTER TABLE [BitacorasDeCambios] ADD FOREIGN KEY ([UsuarioAccion]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Estados] ADD FOREIGN KEY ([IdPais]) REFERENCES [Paises] ([IdPais])
GO

ALTER TABLE [Ciudades] ADD FOREIGN KEY ([IdEstado]) REFERENCES [Estados] ([IdEstado])
GO

ALTER TABLE [Aeropuertos] ADD FOREIGN KEY ([IdCiudad]) REFERENCES [Ciudades] ([IdCiudad])
GO

ALTER TABLE [Terminales] ADD FOREIGN KEY ([IdAeropuerto]) REFERENCES [Aeropuertos] ([IdAeropuerto])
GO

ALTER TABLE [Salas] ADD FOREIGN KEY ([IdTerminal]) REFERENCES [Terminales] ([IdTerminal])
GO

ALTER TABLE [Puertas] ADD FOREIGN KEY ([IdSala]) REFERENCES [Salas] ([IdSala])
GO

ALTER TABLE [Pistas] ADD FOREIGN KEY ([IdAeropuerto]) REFERENCES [Aeropuertos] ([IdAeropuerto])
GO

ALTER TABLE [ZonasRestringidas] ADD FOREIGN KEY ([IdAeropuerto]) REFERENCES [Aeropuertos] ([IdAeropuerto])
GO

ALTER TABLE [OperacionesDeAerolineasEnTerminales] ADD FOREIGN KEY ([IdTerminal]) REFERENCES [Terminales] ([IdTerminal])
GO

ALTER TABLE [OperacionesDeAerolineasEnTerminales] ADD FOREIGN KEY ([IdAerolinea]) REFERENCES [Aerolineas] ([IdAerolinea])
GO

ALTER TABLE [Asientos] ADD FOREIGN KEY ([IdAvion]) REFERENCES [Aviones] ([IdAvion])
GO

ALTER TABLE [Asientos] ADD FOREIGN KEY ([IdTipoAsiento]) REFERENCES [TiposDeAsientos] ([IdTipoAsiento])
GO

ALTER TABLE [Asientos] ADD FOREIGN KEY ([IdClaseVuelo]) REFERENCES [ClasesDeVuelos] ([IdClaseVuelo])
GO

ALTER TABLE [Vuelos] ADD FOREIGN KEY ([IdAerolinea]) REFERENCES [Aerolineas] ([IdAerolinea])
GO

ALTER TABLE [Vuelos] ADD FOREIGN KEY ([IdAeropuertoOrigen]) REFERENCES [Aeropuertos] ([IdAeropuerto])
GO

ALTER TABLE [Vuelos] ADD FOREIGN KEY ([IdAeropuertoDestino]) REFERENCES [Aeropuertos] ([IdAeropuerto])
GO

ALTER TABLE [Vuelos] ADD FOREIGN KEY ([IdAvion]) REFERENCES [Aviones] ([IdAvion])
GO

ALTER TABLE [Vuelos] ADD FOREIGN KEY ([IdSala]) REFERENCES [Salas] ([IdSala])
GO

ALTER TABLE [Escalas] ADD FOREIGN KEY ([IdVuelo]) REFERENCES [Vuelos] ([IdVuelo])
GO

ALTER TABLE [TarifasDeVuelos] ADD FOREIGN KEY ([IdVuelo]) REFERENCES [Vuelos] ([IdVuelo])
GO

ALTER TABLE [TarifasDeVuelos] ADD FOREIGN KEY ([IdMoneda]) REFERENCES [Monedas] ([IdMoneda])
GO

ALTER TABLE [AsignacionesDePuertas] ADD FOREIGN KEY ([IdVuelo]) REFERENCES [Vuelos] ([IdVuelo])
GO

ALTER TABLE [AsignacionesDePuertas] ADD FOREIGN KEY ([IdPuerta]) REFERENCES [Puertas] ([IdPuerta])
GO

ALTER TABLE [Pasajeros] ADD FOREIGN KEY ([IdDatosFiscales]) REFERENCES [DatosFiscales] ([IdDatosFiscales])
GO

ALTER TABLE [MotivosDeViajes] ADD FOREIGN KEY ([IdPasajero]) REFERENCES [Pasajeros] ([IdPasajero])
GO

ALTER TABLE [Equipajes] ADD FOREIGN KEY ([IdCheckIn]) REFERENCES [CheckIns] ([IdCheckIn])
GO

ALTER TABLE [Equipajes] ADD FOREIGN KEY ([IdTipoEquipaje]) REFERENCES [TiposDeEquipajes] ([IdTipoEquipaje])
GO

ALTER TABLE [Documentaciones] ADD FOREIGN KEY ([IdBoleto]) REFERENCES [Boletos] ([IdBoleto])
GO

ALTER TABLE [Documentaciones] ADD FOREIGN KEY ([IdTipoDocumentacion]) REFERENCES [TiposDeDocumentaciones] ([IdTipoDocumentacion])
GO

ALTER TABLE [Boletos] ADD FOREIGN KEY ([IdPasajero]) REFERENCES [Pasajeros] ([IdPasajero])
GO

ALTER TABLE [Boletos] ADD FOREIGN KEY ([IdVentaBoleto]) REFERENCES [VentasDeBoletos] ([IdVentaBoleto])
GO

ALTER TABLE [Boletos] ADD FOREIGN KEY ([IdTarifaVuelo]) REFERENCES [TarifasDeVuelos] ([IdTarifaVuelo])
GO

ALTER TABLE [Boletos] ADD FOREIGN KEY ([IdAsiento]) REFERENCES [Asientos] ([IdAsiento])
GO

ALTER TABLE [CheckIns] ADD FOREIGN KEY ([IdBoleto]) REFERENCES [Boletos] ([IdBoleto])
GO

ALTER TABLE [CheckIns] ADD FOREIGN KEY ([IdTipoCheckIn]) REFERENCES [TiposDeCheckIns] ([IdTipoCheckIn])
GO

ALTER TABLE [CheckIns] ADD FOREIGN KEY ([IdIdentificacionPasajero]) REFERENCES [IdentificacionesDePasajeros] ([IdIdentificacionPasajero])
GO

ALTER TABLE [FiltrosDeSeguridad] ADD FOREIGN KEY ([IdPasajero]) REFERENCES [Pasajeros] ([IdPasajero])
GO

ALTER TABLE [Migraciones] ADD FOREIGN KEY ([IdPasajero]) REFERENCES [Pasajeros] ([IdPasajero])
GO

ALTER TABLE [Aseguradoras] ADD FOREIGN KEY ([IdTipoAseguradora]) REFERENCES [TiposDeAseguradoras] ([IdTipoAseguradora])
GO

ALTER TABLE [PolizasDeSeguros] ADD FOREIGN KEY ([IdBoleto]) REFERENCES [Boletos] ([IdBoleto])
GO

ALTER TABLE [PolizasDeSeguros] ADD FOREIGN KEY ([IdAseguradora]) REFERENCES [Aseguradoras] ([IdAseguradora])
GO

ALTER TABLE [PolizasDeSeguros] ADD FOREIGN KEY ([IdMoneda]) REFERENCES [Monedas] ([IdMoneda])
GO

ALTER TABLE [Pagos] ADD FOREIGN KEY ([IdTipoPago]) REFERENCES [TiposDePagos] ([IdTipoPago])
GO

ALTER TABLE [Pagos] ADD FOREIGN KEY ([IdMoneda]) REFERENCES [Monedas] ([IdMoneda])
GO

ALTER TABLE [Facturas] ADD FOREIGN KEY ([IdDatosFiscales]) REFERENCES [DatosFiscales] ([IdDatosFiscales])
GO

ALTER TABLE [Facturas] ADD FOREIGN KEY ([IdMoneda]) REFERENCES [Monedas] ([IdMoneda])
GO

ALTER TABLE [Facturas] ADD FOREIGN KEY ([IdVenta]) REFERENCES [Ventas] ([IdVenta])
GO

ALTER TABLE [VentasDeBoletos] ADD FOREIGN KEY ([IdVuelo]) REFERENCES [Vuelos] ([IdVuelo])
GO

ALTER TABLE [VentasDeBoletos] ADD FOREIGN KEY ([IdPago]) REFERENCES [Pagos] ([IdPago])
GO

ALTER TABLE [VentasDeBoletos] ADD FOREIGN KEY ([IdVenta]) REFERENCES [Ventas] ([IdVenta])
GO

ALTER TABLE [Aduanas] ADD FOREIGN KEY ([IdTerminal]) REFERENCES [Terminales] ([IdTerminal])
GO

ALTER TABLE [Estacionamientos] ADD FOREIGN KEY ([IdAeropuerto]) REFERENCES [Aeropuertos] ([IdAeropuerto])
GO

ALTER TABLE [Estacionamientos] ADD FOREIGN KEY ([IdTipoEstacionamiento]) REFERENCES [TiposDeEstacionamientos] ([IdTipoEstacionamiento])
GO

ALTER TABLE [UsosDeEstacionamientos] ADD FOREIGN KEY ([IdPasajero]) REFERENCES [Pasajeros] ([IdPasajero])
GO

ALTER TABLE [UsosDeEstacionamientos] ADD FOREIGN KEY ([IdEstacionamiento]) REFERENCES [Estacionamientos] ([IdEstacionamiento])
GO

ALTER TABLE [UsosDeEstacionamientos] ADD FOREIGN KEY ([IdMoneda]) REFERENCES [Monedas] ([IdMoneda])
GO

ALTER TABLE [AbonosDeEstacionamientos] ADD FOREIGN KEY ([IdPasajero]) REFERENCES [Pasajeros] ([IdPasajero])
GO

ALTER TABLE [AbonosDeEstacionamientos] ADD FOREIGN KEY ([IdEstacionamiento]) REFERENCES [Estacionamientos] ([IdEstacionamiento])
GO

ALTER TABLE [AbonosDeEstacionamientos] ADD FOREIGN KEY ([IdMoneda]) REFERENCES [Monedas] ([IdMoneda])
GO

ALTER TABLE [TarifasDeEstacionamientos] ADD FOREIGN KEY ([IdEstacionamiento]) REFERENCES [Estacionamientos] ([IdEstacionamiento])
GO

ALTER TABLE [TarifasDeEstacionamientos] ADD FOREIGN KEY ([IdMoneda]) REFERENCES [Monedas] ([IdMoneda])
GO

ALTER TABLE [AccesosDeEstacionamientos] ADD FOREIGN KEY ([IdEstacionamiento]) REFERENCES [Estacionamientos] ([IdEstacionamiento])
GO

ALTER TABLE [ConveniosDeEstacionamientos] ADD FOREIGN KEY ([IdEstacionamiento]) REFERENCES [Estacionamientos] ([IdEstacionamiento])
GO

ALTER TABLE [Transportes] ADD FOREIGN KEY ([IdTipoTransporte]) REFERENCES [TiposDeTransportes] ([IdTipoTransporte])
GO

ALTER TABLE [Transportes] ADD FOREIGN KEY ([IdPaisRegistro]) REFERENCES [Paises] ([IdPais])
GO

ALTER TABLE [Conductores] ADD FOREIGN KEY ([IdTransporte]) REFERENCES [Transportes] ([IdTransporte])
GO

ALTER TABLE [Conductores] ADD FOREIGN KEY ([IdPaisEmisor]) REFERENCES [Paises] ([IdPais])
GO

ALTER TABLE [RutasDeTransportes] ADD FOREIGN KEY ([IdAeropuerto]) REFERENCES [Aeropuertos] ([IdAeropuerto])
GO

ALTER TABLE [ParadasDeTransportes] ADD FOREIGN KEY ([IdRutaTransporte]) REFERENCES [RutasDeTransportes] ([IdRutaTransporte])
GO

ALTER TABLE [ParadasDeTransportes] ADD FOREIGN KEY ([IdCiudad]) REFERENCES [Ciudades] ([IdCiudad])
GO

ALTER TABLE [TarifasDeTransportes] ADD FOREIGN KEY ([IdRutaTransporte]) REFERENCES [RutasDeTransportes] ([IdRutaTransporte])
GO

ALTER TABLE [TarifasDeTransportes] ADD FOREIGN KEY ([IdMoneda]) REFERENCES [Monedas] ([IdMoneda])
GO

ALTER TABLE [ServiciosDeTransportes] ADD FOREIGN KEY ([IdTransporte]) REFERENCES [Transportes] ([IdTransporte])
GO

ALTER TABLE [ServiciosDeTransportes] ADD FOREIGN KEY ([IdRutaTransporte]) REFERENCES [RutasDeTransportes] ([IdRutaTransporte])
GO

ALTER TABLE [AutorizacionesDeTransportes] ADD FOREIGN KEY ([IdTransporte]) REFERENCES [Transportes] ([IdTransporte])
GO

ALTER TABLE [AutorizacionesDeTransportes] ADD FOREIGN KEY ([IdAeropuerto]) REFERENCES [Aeropuertos] ([IdAeropuerto])
GO

ALTER TABLE [Sucursales] ADD FOREIGN KEY ([IdAgenciaViaje]) REFERENCES [AgenciasDeViajes] ([IdAgenciaViaje])
GO

ALTER TABLE [Sucursales] ADD FOREIGN KEY ([IdAeropuerto]) REFERENCES [Aeropuertos] ([IdAeropuerto])
GO

ALTER TABLE [AgentesDeViajes] ADD FOREIGN KEY ([IdSucursal]) REFERENCES [Sucursales] ([IdSucursal])
GO

ALTER TABLE [PaquetesDeViajes] ADD FOREIGN KEY ([IdAgenciaViaje]) REFERENCES [AgenciasDeViajes] ([IdAgenciaViaje])
GO

ALTER TABLE [PaquetesDeViajes] ADD FOREIGN KEY ([IdMoneda]) REFERENCES [Monedas] ([IdMoneda])
GO

ALTER TABLE [ReservasDeAgencias] ADD FOREIGN KEY ([IdPasajero]) REFERENCES [Pasajeros] ([IdPasajero])
GO

ALTER TABLE [ReservasDeAgencias] ADD FOREIGN KEY ([IdAgenteViaje]) REFERENCES [AgentesDeViajes] ([IdAgenteViaje])
GO

ALTER TABLE [ReservasDeAgencias] ADD FOREIGN KEY ([IdPaqueteViaje]) REFERENCES [PaquetesDeViajes] ([IdPaqueteViaje])
GO

ALTER TABLE [ReservasDeAgencias] ADD FOREIGN KEY ([IdMoneda]) REFERENCES [Monedas] ([IdMoneda])
GO

ALTER TABLE [DetallesDeReservas] ADD FOREIGN KEY ([IdReservaAgencia]) REFERENCES [ReservasDeAgencias] ([IdReservaAgencia])
GO

ALTER TABLE [DetallesDeReservas] ADD FOREIGN KEY ([IdVuelo]) REFERENCES [Vuelos] ([IdVuelo])
GO

ALTER TABLE [ConveniosDeAgenciasConAerolineas] ADD FOREIGN KEY ([IdAgenciaViaje]) REFERENCES [AgenciasDeViajes] ([IdAgenciaViaje])
GO

ALTER TABLE [ConveniosDeAgenciasConAerolineas] ADD FOREIGN KEY ([IdAerolinea]) REFERENCES [Aerolineas] ([IdAerolinea])
GO

ALTER TABLE [ComisionesDeAgencias] ADD FOREIGN KEY ([IdConvenioAgenciaAerolinea]) REFERENCES [ConveniosDeAgenciasConAerolineas] ([IdConvenioAgenciaAerolinea])
GO

ALTER TABLE [ComisionesDeAgencias] ADD FOREIGN KEY ([IdVentaBoleto]) REFERENCES [VentasDeBoletos] ([IdVentaBoleto])
GO

ALTER TABLE [ConveniosDeTransportes] ADD FOREIGN KEY ([IdTransporte]) REFERENCES [Transportes] ([IdTransporte])
GO

ALTER TABLE [ConveniosDeTransportes] ADD FOREIGN KEY ([IdAgenciaViaje]) REFERENCES [AgenciasDeViajes] ([IdAgenciaViaje])
GO

ALTER TABLE [ReservasDeTransportes] ADD FOREIGN KEY ([IdPasajero]) REFERENCES [Pasajeros] ([IdPasajero])
GO

ALTER TABLE [ReservasDeTransportes] ADD FOREIGN KEY ([IdServicioTransporte]) REFERENCES [ServiciosDeTransportes] ([IdServicioTransporte])
GO

ALTER TABLE [ReservasDeTransportes] ADD FOREIGN KEY ([IdTarifaTransporte]) REFERENCES [TarifasDeTransportes] ([IdTarifaTransporte])
GO

ALTER TABLE [ReservasDeTransportes] ADD FOREIGN KEY ([IdReservaAgencia]) REFERENCES [ReservasDeAgencias] ([IdReservaAgencia])
GO

ALTER TABLE [ReservasDeEstacionamientos] ADD FOREIGN KEY ([IdPasajero]) REFERENCES [Pasajeros] ([IdPasajero])
GO

ALTER TABLE [ReservasDeEstacionamientos] ADD FOREIGN KEY ([IdTarifaEstacionamiento]) REFERENCES [TarifasDeEstacionamientos] ([IdTarifaEstacionamiento])
GO

ALTER TABLE [ReservasDeEstacionamientos] ADD FOREIGN KEY ([IdReservaAgencia]) REFERENCES [ReservasDeAgencias] ([IdReservaAgencia])
GO

ALTER TABLE [Empleados] ADD FOREIGN KEY ([IdAeropuerto]) REFERENCES [Aeropuertos] ([IdAeropuerto])
GO

ALTER TABLE [Empleados] ADD FOREIGN KEY ([IdHorario]) REFERENCES [Horarios] ([IdHorario])
GO

ALTER TABLE [Puestos] ADD FOREIGN KEY ([IdMoneda]) REFERENCES [Monedas] ([IdMoneda])
GO

ALTER TABLE [DepartamentosPuestos] ADD FOREIGN KEY ([IdDepartamento]) REFERENCES [Departamentos] ([IdDepartamento])
GO

ALTER TABLE [DepartamentosPuestos] ADD FOREIGN KEY ([IdPuesto]) REFERENCES [Puestos] ([IdPuesto])
GO

ALTER TABLE [EmpleadosPuestos] ADD FOREIGN KEY ([IdEmpleado]) REFERENCES [Empleados] ([IdEmpleado])
GO

ALTER TABLE [EmpleadosPuestos] ADD FOREIGN KEY ([IdPuesto]) REFERENCES [Puestos] ([IdPuesto])
GO

ALTER TABLE [CredencialesDeEmpleados] ADD FOREIGN KEY ([IdEmpleado]) REFERENCES [Empleados] ([IdEmpleado])
GO

ALTER TABLE [RegistrosDeAccesos] ADD FOREIGN KEY ([IdCredencialEmpleado]) REFERENCES [CredencialesDeEmpleados] ([IdCredencialEmpleado])
GO

ALTER TABLE [RegistrosDeAccesos] ADD FOREIGN KEY ([IdZonaRestringida]) REFERENCES [ZonasRestringidas] ([IdZonaRestringida])
GO

ALTER TABLE [Tripulaciones] ADD FOREIGN KEY ([IdEmpleado]) REFERENCES [Empleados] ([IdEmpleado])
GO

ALTER TABLE [Tripulaciones] ADD FOREIGN KEY ([IdVuelo]) REFERENCES [Vuelos] ([IdVuelo])
GO

ALTER TABLE [Tiendas] ADD FOREIGN KEY ([IdAeropuerto]) REFERENCES [Aeropuertos] ([IdAeropuerto])
GO

ALTER TABLE [Tiendas] ADD FOREIGN KEY ([IdTipoTienda]) REFERENCES [TiposDeTiendas] ([IdTipoTienda])
GO

ALTER TABLE [Tiendas] ADD FOREIGN KEY ([IdEmpleadoResponsable]) REFERENCES [Empleados] ([IdEmpleado])
GO

ALTER TABLE [Clientes] ADD FOREIGN KEY ([IdTipoCliente]) REFERENCES [TiposDeClientes] ([IdTipoCliente])
GO

ALTER TABLE [Clientes] ADD FOREIGN KEY ([IdDatosFiscales]) REFERENCES [DatosFiscales] ([IdDatosFiscales])
GO

ALTER TABLE [Productos] ADD FOREIGN KEY ([IdTipoProducto]) REFERENCES [TiposDeProductos] ([IdTipoProducto])
GO

ALTER TABLE [Productos] ADD FOREIGN KEY ([IdMoneda]) REFERENCES [Monedas] ([IdMoneda])
GO

ALTER TABLE [Proveedores] ADD FOREIGN KEY ([IdTipoProveedor]) REFERENCES [TiposDeProveedores] ([IdTipoProveedor])
GO

ALTER TABLE [ComprasDeProductos] ADD FOREIGN KEY ([IdProveedor]) REFERENCES [Proveedores] ([IdProveedor])
GO

ALTER TABLE [ComprasDeProductos] ADD FOREIGN KEY ([IdMoneda]) REFERENCES [Monedas] ([IdMoneda])
GO

ALTER TABLE [DetallesDePedidos] ADD FOREIGN KEY ([IdTienda]) REFERENCES [Tiendas] ([IdTienda])
GO

ALTER TABLE [DetallesDePedidos] ADD FOREIGN KEY ([IdCompraProducto]) REFERENCES [ComprasDeProductos] ([IdCompraProducto])
GO

ALTER TABLE [DetallesDeComprasDeProductos] ADD FOREIGN KEY ([IdCompraProducto]) REFERENCES [ComprasDeProductos] ([IdCompraProducto])
GO

ALTER TABLE [DetallesDeComprasDeProductos] ADD FOREIGN KEY ([IdProducto]) REFERENCES [Productos] ([IdProducto])
GO

ALTER TABLE [VentasDeProductos] ADD FOREIGN KEY ([IdVenta]) REFERENCES [Ventas] ([IdVenta])
GO

ALTER TABLE [DetallesDeVentasDeProductos] ADD FOREIGN KEY ([IdVentaProducto]) REFERENCES [VentasDeProductos] ([IdVentaProducto])
GO

ALTER TABLE [DetallesDeVentasDeProductos] ADD FOREIGN KEY ([IdProducto]) REFERENCES [Productos] ([IdProducto])
GO

ALTER TABLE [DetallesDeFacturas] ADD FOREIGN KEY ([IdFactura]) REFERENCES [Facturas] ([IdFactura])
GO

ALTER TABLE [NotasDeCreditos] ADD FOREIGN KEY ([IdFactura]) REFERENCES [Facturas] ([IdFactura])
GO

ALTER TABLE [DetallesDeNotasDeCreditos] ADD FOREIGN KEY ([IdNotaCredito]) REFERENCES [NotasDeCreditos] ([IdNotaCredito])
GO

ALTER TABLE [DetallesDeNotasDeCreditos] ADD FOREIGN KEY ([IdDetalleFactura]) REFERENCES [DetallesDeFacturas] ([IdDetalleFactura])
GO

ALTER TABLE [ImpuestosDeDetallesDeFacturas] ADD FOREIGN KEY ([IdDetalleFactura]) REFERENCES [DetallesDeFacturas] ([IdDetalleFactura])
GO

ALTER TABLE [ImpuestosDeDetallesDeFacturas] ADD FOREIGN KEY ([IdImpuesto]) REFERENCES [Impuestos] ([IdImpuesto])
GO

ALTER TABLE [ContratosDeTelecomunicaciones] ADD FOREIGN KEY ([IdAeropuerto]) REFERENCES [Aeropuertos] ([IdAeropuerto])
GO

ALTER TABLE [ContratosDeTelecomunicaciones] ADD FOREIGN KEY ([IdProveedor]) REFERENCES [Proveedores] ([IdProveedor])
GO

ALTER TABLE [ContratosDeTelecomunicaciones] ADD FOREIGN KEY ([IdMoneda]) REFERENCES [Monedas] ([IdMoneda])
GO

ALTER TABLE [LineasTelefonicas] ADD FOREIGN KEY ([IdContratoTelecomunicaciones]) REFERENCES [ContratosDeTelecomunicaciones] ([IdContratoTelecomunicaciones])
GO

ALTER TABLE [Telefonos] ADD FOREIGN KEY ([IdLineaTelefonica]) REFERENCES [LineasTelefonicas] ([IdLineaTelefonica])
GO

ALTER TABLE [Telefonos] ADD FOREIGN KEY ([IdTerminal]) REFERENCES [Terminales] ([IdTerminal])
GO

ALTER TABLE [Telefonos] ADD FOREIGN KEY ([IdDepartamento]) REFERENCES [Departamentos] ([IdDepartamento])
GO

ALTER TABLE [Llamadas] ADD FOREIGN KEY ([IdTelefono]) REFERENCES [Telefonos] ([IdTelefono])
GO

ALTER TABLE [RedesDeInternet] ADD FOREIGN KEY ([IdContratoTelecomunicaciones]) REFERENCES [ContratosDeTelecomunicaciones] ([IdContratoTelecomunicaciones])
GO

ALTER TABLE [PuntosDeAcceso] ADD FOREIGN KEY ([IdRedInternet]) REFERENCES [RedesDeInternet] ([IdRedInternet])
GO

ALTER TABLE [PuntosDeAcceso] ADD FOREIGN KEY ([IdTerminal]) REFERENCES [Terminales] ([IdTerminal])
GO

ALTER TABLE [PoliticasDeAccesos] ADD FOREIGN KEY ([IdRedInternet]) REFERENCES [RedesDeInternet] ([IdRedInternet])
GO

ALTER TABLE [SesionesDeInternet] ADD FOREIGN KEY ([IdCliente]) REFERENCES [Clientes] ([IdCliente])
GO

ALTER TABLE [SesionesDeInternet] ADD FOREIGN KEY ([IdPuntoAcceso]) REFERENCES [PuntosDeAcceso] ([IdPuntoAcceso])
GO

ALTER TABLE [SesionesDeInternet] ADD FOREIGN KEY ([IdPoliticaAcceso]) REFERENCES [PoliticasDeAccesos] ([IdPoliticaAcceso])
GO

ALTER TABLE [DetallesDeCambios] ADD FOREIGN KEY ([IdCambio]) REFERENCES [BitacorasDeCambios] ([IdCambio])
GO

ALTER TABLE [Ventas] ADD FOREIGN KEY ([IdCliente]) REFERENCES [Clientes] ([IdCliente])
GO

ALTER TABLE [HorariosDias] ADD FOREIGN KEY ([IdHorario]) REFERENCES [Horarios] ([IdHorario])
GO

ALTER TABLE [HorariosDias] ADD FOREIGN KEY ([IdDiaSemana]) REFERENCES [DiasDeSemanas] ([IdDiaSemana])
GO

ALTER TABLE [CodigosPostales] ADD FOREIGN KEY ([IdCiudad]) REFERENCES [Ciudades] ([IdCiudad])
GO

ALTER TABLE [IdentificacionesDePasajeros] ADD FOREIGN KEY ([IdPasajero]) REFERENCES [Pasajeros] ([IdPasajero])
GO

ALTER TABLE [IdentificacionesDePasajeros] ADD FOREIGN KEY ([IdTipoIdentificacion]) REFERENCES [TiposDeIdentificaciones] ([IdTipoIdentificacion])
GO

ALTER TABLE [IdentificacionesDePasajeros] ADD FOREIGN KEY ([IdPaisEmisor]) REFERENCES [Paises] ([IdPais])
GO

ALTER TABLE [Usuarios] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Usuarios] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Roles] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Roles] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Roles] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Permisos] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Permisos] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Permisos] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [BitacorasDeCambios] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [BitacorasDeCambios] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [BitacorasDeCambios] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Paises] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Paises] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Paises] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Estados] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Estados] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Estados] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Ciudades] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Ciudades] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Ciudades] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Aeropuertos] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Aeropuertos] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Aeropuertos] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Terminales] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Terminales] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Terminales] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Salas] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Salas] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Salas] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Puertas] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Puertas] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Puertas] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Pistas] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Pistas] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Pistas] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [ZonasRestringidas] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [ZonasRestringidas] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [ZonasRestringidas] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [TiposDeAsientos] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [TiposDeAsientos] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [TiposDeAsientos] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [ClasesDeVuelos] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [ClasesDeVuelos] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [ClasesDeVuelos] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [TiposDeEquipajes] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [TiposDeEquipajes] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [TiposDeEquipajes] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [TiposDeDocumentaciones] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [TiposDeDocumentaciones] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [TiposDeDocumentaciones] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [TiposDeCheckIns] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [TiposDeCheckIns] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [TiposDeCheckIns] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [TiposDePagos] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [TiposDePagos] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [TiposDePagos] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [TiposDeAseguradoras] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [TiposDeAseguradoras] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [TiposDeAseguradoras] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [TiposDeEstacionamientos] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [TiposDeEstacionamientos] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [TiposDeEstacionamientos] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [TiposDeTransportes] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [TiposDeTransportes] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [TiposDeTransportes] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [TiposDeTiendas] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [TiposDeTiendas] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [TiposDeTiendas] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [TiposDeClientes] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [TiposDeClientes] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [TiposDeClientes] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [TiposDeProductos] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [TiposDeProductos] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [TiposDeProductos] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [TiposDeProveedores] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [TiposDeProveedores] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [TiposDeProveedores] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Aerolineas] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Aerolineas] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Aerolineas] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [OperacionesDeAerolineasEnTerminales] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [OperacionesDeAerolineasEnTerminales] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [OperacionesDeAerolineasEnTerminales] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Aviones] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Aviones] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Aviones] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Asientos] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Asientos] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Asientos] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Vuelos] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Vuelos] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Vuelos] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Escalas] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Escalas] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Escalas] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [TarifasDeVuelos] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [TarifasDeVuelos] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [TarifasDeVuelos] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [AsignacionesDePuertas] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [AsignacionesDePuertas] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [AsignacionesDePuertas] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [DatosFiscales] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [DatosFiscales] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [DatosFiscales] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Pasajeros] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Pasajeros] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Pasajeros] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [MotivosDeViajes] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [MotivosDeViajes] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [MotivosDeViajes] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Equipajes] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Equipajes] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Equipajes] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Documentaciones] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Documentaciones] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Documentaciones] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Boletos] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Boletos] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Boletos] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [CheckIns] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [CheckIns] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [CheckIns] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [FiltrosDeSeguridad] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [FiltrosDeSeguridad] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [FiltrosDeSeguridad] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Migraciones] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Migraciones] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Migraciones] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Aseguradoras] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Aseguradoras] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Aseguradoras] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [PolizasDeSeguros] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [PolizasDeSeguros] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [PolizasDeSeguros] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Pagos] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Pagos] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Pagos] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Facturas] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Facturas] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Facturas] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [VentasDeBoletos] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [VentasDeBoletos] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [VentasDeBoletos] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Aduanas] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Aduanas] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Aduanas] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Estacionamientos] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Estacionamientos] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Estacionamientos] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [UsosDeEstacionamientos] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [UsosDeEstacionamientos] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [UsosDeEstacionamientos] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [AbonosDeEstacionamientos] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [AbonosDeEstacionamientos] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [AbonosDeEstacionamientos] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [TarifasDeEstacionamientos] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [TarifasDeEstacionamientos] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [TarifasDeEstacionamientos] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [AccesosDeEstacionamientos] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [AccesosDeEstacionamientos] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [AccesosDeEstacionamientos] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [ConveniosDeEstacionamientos] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [ConveniosDeEstacionamientos] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [ConveniosDeEstacionamientos] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Transportes] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Transportes] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Transportes] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Conductores] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Conductores] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Conductores] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [RutasDeTransportes] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [RutasDeTransportes] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [RutasDeTransportes] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [ParadasDeTransportes] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [ParadasDeTransportes] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [ParadasDeTransportes] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [TarifasDeTransportes] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [TarifasDeTransportes] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [TarifasDeTransportes] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [ServiciosDeTransportes] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [ServiciosDeTransportes] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [ServiciosDeTransportes] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [AutorizacionesDeTransportes] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [AutorizacionesDeTransportes] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [AutorizacionesDeTransportes] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [AgenciasDeViajes] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [AgenciasDeViajes] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [AgenciasDeViajes] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Sucursales] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Sucursales] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Sucursales] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [AgentesDeViajes] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [AgentesDeViajes] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [AgentesDeViajes] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [PaquetesDeViajes] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [PaquetesDeViajes] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [PaquetesDeViajes] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [ReservasDeAgencias] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [ReservasDeAgencias] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [ReservasDeAgencias] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [DetallesDeReservas] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [DetallesDeReservas] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [DetallesDeReservas] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [ConveniosDeAgenciasConAerolineas] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [ConveniosDeAgenciasConAerolineas] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [ConveniosDeAgenciasConAerolineas] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [ComisionesDeAgencias] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [ComisionesDeAgencias] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [ComisionesDeAgencias] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [ConveniosDeTransportes] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [ConveniosDeTransportes] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [ConveniosDeTransportes] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [ReservasDeTransportes] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [ReservasDeTransportes] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [ReservasDeTransportes] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [ReservasDeEstacionamientos] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [ReservasDeEstacionamientos] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [ReservasDeEstacionamientos] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Horarios] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Horarios] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Horarios] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Empleados] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Empleados] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Empleados] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Departamentos] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Departamentos] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Departamentos] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Puestos] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Puestos] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Puestos] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [DepartamentosPuestos] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [DepartamentosPuestos] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [DepartamentosPuestos] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [EmpleadosPuestos] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [EmpleadosPuestos] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [EmpleadosPuestos] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [CredencialesDeEmpleados] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [CredencialesDeEmpleados] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [CredencialesDeEmpleados] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [RegistrosDeAccesos] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [RegistrosDeAccesos] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [RegistrosDeAccesos] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Tripulaciones] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Tripulaciones] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Tripulaciones] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Tiendas] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Tiendas] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Tiendas] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Clientes] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Clientes] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Clientes] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Productos] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Productos] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Productos] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Proveedores] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Proveedores] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Proveedores] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [ComprasDeProductos] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [ComprasDeProductos] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [ComprasDeProductos] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [DetallesDePedidos] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [DetallesDePedidos] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [DetallesDePedidos] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [DetallesDeComprasDeProductos] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [DetallesDeComprasDeProductos] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [DetallesDeComprasDeProductos] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [VentasDeProductos] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [VentasDeProductos] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [VentasDeProductos] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [DetallesDeVentasDeProductos] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [DetallesDeVentasDeProductos] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [DetallesDeVentasDeProductos] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [DetallesDeFacturas] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [DetallesDeFacturas] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [DetallesDeFacturas] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [NotasDeCreditos] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [NotasDeCreditos] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [NotasDeCreditos] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [DetallesDeNotasDeCreditos] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [DetallesDeNotasDeCreditos] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [DetallesDeNotasDeCreditos] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Impuestos] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Impuestos] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Impuestos] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [ImpuestosDeDetallesDeFacturas] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [ImpuestosDeDetallesDeFacturas] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [ImpuestosDeDetallesDeFacturas] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [ContratosDeTelecomunicaciones] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [ContratosDeTelecomunicaciones] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [ContratosDeTelecomunicaciones] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [LineasTelefonicas] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [LineasTelefonicas] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [LineasTelefonicas] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Telefonos] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Telefonos] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Telefonos] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Llamadas] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Llamadas] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Llamadas] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [RedesDeInternet] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [RedesDeInternet] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [RedesDeInternet] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [PuntosDeAcceso] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [PuntosDeAcceso] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [PuntosDeAcceso] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [PoliticasDeAccesos] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [PoliticasDeAccesos] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [PoliticasDeAccesos] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [SesionesDeInternet] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [SesionesDeInternet] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [SesionesDeInternet] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [DefinicionesDePermisos] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [DefinicionesDePermisos] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [DefinicionesDePermisos] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [DetallesDeCambios] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [DetallesDeCambios] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [DetallesDeCambios] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Ventas] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Ventas] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Ventas] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [DiasDeSemanas] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [DiasDeSemanas] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [DiasDeSemanas] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [HorariosDias] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [HorariosDias] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [HorariosDias] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [CodigosPostales] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [CodigosPostales] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [CodigosPostales] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Monedas] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Monedas] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [Monedas] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [TiposDeIdentificaciones] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [TiposDeIdentificaciones] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [TiposDeIdentificaciones] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [IdentificacionesDePasajeros] ADD FOREIGN KEY ([CreadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [IdentificacionesDePasajeros] ADD FOREIGN KEY ([ModificadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO

ALTER TABLE [IdentificacionesDePasajeros] ADD FOREIGN KEY ([EliminadoPor]) REFERENCES [Usuarios] ([IdUsuario])
GO
