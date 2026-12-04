using Aeropuerto.Servicios;
using Microsoft.AspNetCore.Identity;
using Postgre = Aeropuerto.Datos.PostgreSql;
using Sql = Aeropuerto.Datos.SqlServer;

namespace Aeropuerto.Controllers.Administracion;

public sealed class ContratosDeTelecomunicacionesAdminController(MotorDeDatos motor, IPasswordHasher<string> hasher)
    : TablaController<Sql.ContratosDeTelecomunicaciones, Postgre.ContratosDeTelecomunicaciones>(motor, hasher)
{
}
