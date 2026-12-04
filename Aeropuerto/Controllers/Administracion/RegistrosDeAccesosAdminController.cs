using Aeropuerto.Servicios;
using Microsoft.AspNetCore.Identity;
using Postgre = Aeropuerto.Datos.PostgreSql;
using Sql = Aeropuerto.Datos.SqlServer;

namespace Aeropuerto.Controllers.Administracion;

public sealed class RegistrosDeAccesosAdminController(MotorDeDatos motor, IPasswordHasher<string> hasher)
    : TablaController<Sql.RegistrosDeAccesos, Postgre.RegistrosDeAccesos>(motor, hasher)
{
}
