using Aeropuerto.Servicios;
using Microsoft.AspNetCore.Identity;
using Postgre = Aeropuerto.Datos.PostgreSql;
using Sql = Aeropuerto.Datos.SqlServer;

namespace Aeropuerto.Controllers.Administracion;

public sealed class DetallesDeComprasDeProductosAdminController(MotorDeDatos motor, IPasswordHasher<string> hasher)
    : TablaController<Sql.DetallesDeComprasDeProductos, Postgre.DetallesDeComprasDeProductos>(motor, hasher)
{
}
