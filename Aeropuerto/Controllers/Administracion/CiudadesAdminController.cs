using Aeropuerto.Servicios;
using Microsoft.AspNetCore.Identity;
using Postgre = Aeropuerto.Datos.PostgreSql;
using Sql = Aeropuerto.Datos.SqlServer;

namespace Aeropuerto.Controllers.Administracion;

public sealed class CiudadesAdminController(MotorDeDatos motor, IPasswordHasher<string> hasher)
    : TablaController<Sql.Ciudades, Postgre.Ciudades>(motor, hasher)
{
}
