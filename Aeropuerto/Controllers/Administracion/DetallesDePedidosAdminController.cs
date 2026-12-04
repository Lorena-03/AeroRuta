using Aeropuerto.Servicios;
using Microsoft.AspNetCore.Identity;
using Postgre = Aeropuerto.Datos.PostgreSql;
using Sql = Aeropuerto.Datos.SqlServer;

namespace Aeropuerto.Controllers.Administracion;

public sealed class DetallesDePedidosAdminController(MotorDeDatos motor, IPasswordHasher<string> hasher)
    : TablaController<Sql.DetallesDePedidos, Postgre.DetallesDePedidos>(motor, hasher)
{
}
