using Aeropuerto.Models;
using Aeropuerto.Servicios;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;

namespace Aeropuerto.Controllers.Administracion;

[Authorize(Roles = Acceso.Administrador)]
public sealed class AdministracionController(MotorDeDatos motor, Acceso acceso) : Controller
{
    public async Task<IActionResult> Index(CancellationToken ct)
    {
        var tablas = motor.Base.Model.GetEntityTypes()
            .Where(entity => entity.GetTableName() != null)
            .Select(entity => entity.ClrType.Name)
            .Order()
            .ToArray();
        return View(new PanelAdministrativo(tablas, await acceso.Administradores(ct)));
    }
}
