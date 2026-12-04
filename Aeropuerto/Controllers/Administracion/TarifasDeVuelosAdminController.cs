using Aeropuerto.Servicios;
using Microsoft.AspNetCore.Identity;
using Postgre = Aeropuerto.Datos.PostgreSql;
using Sql = Aeropuerto.Datos.SqlServer;

namespace Aeropuerto.Controllers.Administracion;

public sealed class TarifasDeVuelosAdminController(MotorDeDatos motor, IPasswordHasher<string> hasher)
    : TablaController<Sql.TarifasDeVuelos, Postgre.TarifasDeVuelos>(motor, hasher)
{
}
