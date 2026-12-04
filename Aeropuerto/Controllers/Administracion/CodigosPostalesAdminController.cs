using Aeropuerto.Servicios;
using Microsoft.AspNetCore.Identity;
using Postgre = Aeropuerto.Datos.PostgreSql;
using Sql = Aeropuerto.Datos.SqlServer;

namespace Aeropuerto.Controllers.Administracion;

public sealed class CodigosPostalesAdminController(MotorDeDatos motor, IPasswordHasher<string> hasher)
    : TablaController<Sql.CodigosPostales, Postgre.CodigosPostales>(motor, hasher)
{
}
