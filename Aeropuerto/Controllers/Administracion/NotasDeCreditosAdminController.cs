using Aeropuerto.Servicios;
using Microsoft.AspNetCore.Identity;
using Postgre = Aeropuerto.Datos.PostgreSql;
using Sql = Aeropuerto.Datos.SqlServer;

namespace Aeropuerto.Controllers.Administracion;

public sealed class NotasDeCreditosAdminController(MotorDeDatos motor, IPasswordHasher<string> hasher)
    : TablaController<Sql.NotasDeCreditos, Postgre.NotasDeCreditos>(motor, hasher)
{
}
