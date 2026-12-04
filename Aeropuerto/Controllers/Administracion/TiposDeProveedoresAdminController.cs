using Aeropuerto.Servicios;
using Microsoft.AspNetCore.Identity;
using Postgre = Aeropuerto.Datos.PostgreSql;
using Sql = Aeropuerto.Datos.SqlServer;

namespace Aeropuerto.Controllers.Administracion;

public sealed class TiposDeProveedoresAdminController(MotorDeDatos motor, IPasswordHasher<string> hasher)
    : TablaController<Sql.TiposDeProveedores, Postgre.TiposDeProveedores>(motor, hasher)
{
}
