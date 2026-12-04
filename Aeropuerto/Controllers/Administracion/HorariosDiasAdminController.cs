using Aeropuerto.Servicios;
using Microsoft.AspNetCore.Identity;
using Postgre = Aeropuerto.Datos.PostgreSql;
using Sql = Aeropuerto.Datos.SqlServer;

namespace Aeropuerto.Controllers.Administracion;

public sealed class HorariosDiasAdminController(MotorDeDatos motor, IPasswordHasher<string> hasher)
    : TablaController<Sql.HorariosDias, Postgre.HorariosDias>(motor, hasher)
{
}
