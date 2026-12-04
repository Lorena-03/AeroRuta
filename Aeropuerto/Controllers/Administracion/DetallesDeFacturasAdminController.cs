using Aeropuerto.Servicios;
using Microsoft.AspNetCore.Identity;
using Postgre = Aeropuerto.Datos.PostgreSql;
using Sql = Aeropuerto.Datos.SqlServer;

namespace Aeropuerto.Controllers.Administracion;

public sealed class DetallesDeFacturasAdminController(MotorDeDatos motor, IPasswordHasher<string> hasher)
    : TablaController<Sql.DetallesDeFacturas, Postgre.DetallesDeFacturas>(motor, hasher)
{
}
