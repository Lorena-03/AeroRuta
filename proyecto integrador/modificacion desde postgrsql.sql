USE [Aeropuerto];

SELECT
    IdTipoEquipaje,
    Nombre,
    Descripcion,
    Estatus,
    CreadoPor,
    FechaCreacion,
    ModificadoPor,
    FechaModificacion,
    EliminadoPor,
    FechaEliminacion
FROM dbo.TiposDeEquipajes
WHERE Nombre LIKE 'Prueba puente %'
ORDER BY IdTipoEquipaje DESC;

USE [Aeropuerto];

-- Registro creado y modificado desde PostgreSQL.
SELECT *
FROM dbo.TiposDeEquipajes
WHERE IdTipoEquipaje = 4;

-- Eventos de auditoría de ese registro.
SELECT
    IdCambio,
    TablaAfectada,
    IdRegistroAfectado,
    Accion,
    UsuarioAccion,
    FechaHoraAccion,
    Motivo
FROM dbo.BitacorasDeCambios
WHERE TablaAfectada = 'TiposDeEquipajes'
  AND IdRegistroAfectado = 4
ORDER BY IdCambio;

select * from Usuarios
select * from Roles
select * from Permisos
select * from DefinicionesDePermisos