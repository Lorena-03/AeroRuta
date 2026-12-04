using Aeropuerto.Servicios;
using Microsoft.AspNetCore.Identity;
using Postgre = Aeropuerto.Datos.PostgreSql;
using Sql = Aeropuerto.Datos.SqlServer;

namespace Aeropuerto.Controllers.Administracion;

public sealed class VentasAdminController(MotorDeDatos motor, IPasswordHasher<string> hasher)
    : TablaController<Sql.Ventas, Postgre.Ventas>(motor, hasher)
{
}
