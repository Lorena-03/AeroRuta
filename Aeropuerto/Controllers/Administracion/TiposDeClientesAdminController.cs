using Aeropuerto.Servicios;
using Microsoft.AspNetCore.Identity;
using Postgre = Aeropuerto.Datos.PostgreSql;
using Sql = Aeropuerto.Datos.SqlServer;

namespace Aeropuerto.Controllers.Administracion;

public sealed class TiposDeClientesAdminController(MotorDeDatos motor, IPasswordHasher<string> hasher)
    : TablaController<Sql.TiposDeClientes, Postgre.TiposDeClientes>(motor, hasher)
{
}
