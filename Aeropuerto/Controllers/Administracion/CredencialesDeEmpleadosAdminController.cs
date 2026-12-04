using Aeropuerto.Servicios;
using Microsoft.AspNetCore.Identity;
using Postgre = Aeropuerto.Datos.PostgreSql;
using Sql = Aeropuerto.Datos.SqlServer;

namespace Aeropuerto.Controllers.Administracion;

public sealed class CredencialesDeEmpleadosAdminController(MotorDeDatos motor, IPasswordHasher<string> hasher)
    : TablaController<Sql.CredencialesDeEmpleados, Postgre.CredencialesDeEmpleados>(motor, hasher)
{
}
