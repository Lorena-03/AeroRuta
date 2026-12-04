using Aeropuerto.Servicios;
using Microsoft.AspNetCore.Identity;
using Postgre = Aeropuerto.Datos.PostgreSql;
using Sql = Aeropuerto.Datos.SqlServer;

namespace Aeropuerto.Controllers.Administracion;

public sealed class TransportesAdminController(MotorDeDatos motor, IPasswordHasher<string> hasher)
    : TablaController<Sql.Transportes, Postgre.Transportes>(motor, hasher)
{
}
