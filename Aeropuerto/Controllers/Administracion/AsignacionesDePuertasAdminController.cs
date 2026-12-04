using Aeropuerto.Servicios;
using Microsoft.AspNetCore.Identity;
using Postgre = Aeropuerto.Datos.PostgreSql;
using Sql = Aeropuerto.Datos.SqlServer;

namespace Aeropuerto.Controllers.Administracion;

public sealed class AsignacionesDePuertasAdminController(MotorDeDatos motor, IPasswordHasher<string> hasher)
    : TablaController<Sql.AsignacionesDePuertas, Postgre.AsignacionesDePuertas>(motor, hasher)
{
}
