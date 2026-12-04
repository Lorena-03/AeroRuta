using System.Data.Common;
using Aeropuerto.Models;
using Aeropuerto.Servicios;
using Microsoft.AspNetCore.Authentication;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.RateLimiting;
using Microsoft.EntityFrameworkCore;

namespace Aeropuerto.Controllers;

public sealed class CuentaController(MotorDeDatos motor, Acceso acceso, ILogger<CuentaController> logger) : Controller
{
    [HttpGet]
    public IActionResult Inicio()
    {
        if (User.IsInRole(Acceso.Administrador))
            return RedirectToAction("Index", "Administracion");
        if (User.IsInRole(Acceso.Cliente))
            return RedirectToAction("Index", "Vuelos");
        return View(new Entrada { Motor = motor.Actual });
    }

    [HttpGet]
    public IActionResult Entrar() => RedirectToAction(nameof(Inicio));

    [HttpPost, EnableRateLimiting("Acceso")]
    public async Task<IActionResult> Entrar(Entrada entrada, CancellationToken ct)
    {
        if (entrada.Motor != motor.Actual)
            return RedirectToAction(nameof(Inicio));

        if (!ModelState.IsValid)
            return View(nameof(Inicio), entrada);

        try
        {
            var cuenta = await acceso.Verificar(entrada.Usuario.Trim(), entrada.Contrasena, ct);
            if (cuenta?.Rol is not (Acceso.Cliente or Acceso.Administrador))
            {
                ModelState.AddModelError("", "El usuario o la contraseña son incorrectos.");
                return View(nameof(Inicio), entrada);
            }

            if (cuenta.Rol == Acceso.Cliente)
                await acceso.AsegurarPasajero(cuenta, ct);

            ct.ThrowIfCancellationRequested();
            await HttpContext.SignInAsync(acceso.Principal(cuenta));
            return RedirectToAction("Index", cuenta.Rol == Acceso.Administrador ? "Administracion" : "Vuelos");
        }
        catch (Exception ex) when (ex is OperationCanceledException or DbException or DbUpdateException)
        {
            if (ct.IsCancellationRequested)
                return StatusCode(StatusCodes.Status499ClientClosedRequest);

            var causa = ex.GetBaseException();
            logger.LogWarning("El inicio de sesión no pudo consultar {Motor}. Tipo {Tipo}, código {Codigo}",
                motor.Actual, causa.GetType().Name, (causa as DbException)?.SqlState);
            Response.StatusCode = StatusCodes.Status503ServiceUnavailable;
            ModelState.AddModelError("", "No se pudo consultar la base seleccionada. Vuelve a intentar iniciar sesión.");
            return View(nameof(Inicio), entrada);
        }
    }

    [HttpGet]
    public IActionResult Registro() => View(new Registro { Motor = motor.Actual });

    [HttpPost, EnableRateLimiting("Acceso")]
    public async Task<IActionResult> Registro(Registro entrada, CancellationToken ct)
    {
        if (entrada.Motor != motor.Actual)
            return RedirectToAction(nameof(Registro));

        if (entrada.Contrasena is not { Length: >= 10 } contrasena)
        {
            ModelState.AddModelError(nameof(entrada.Contrasena), "La contraseña debe tener al menos 10 caracteres.");
            return View(entrada);
        }
        if (!ModelState.IsValid)
            return View(entrada);

        try
        {
            var cuenta = await acceso.Registrar(entrada.Usuario.Trim(), entrada.Correo.Trim().ToLowerInvariant(),
                entrada.Nombres.Trim(), entrada.Apellidos.Trim(), contrasena, ct);
            if (cuenta is not null)
            {
                await HttpContext.SignInAsync(acceso.Principal(cuenta));
                TempData["Aviso"] = "Tu cuenta está lista.";
                return RedirectToAction("Index", "Vuelos");
            }
            ModelState.AddModelError("", "El usuario o el correo ya está registrado en este motor.");
        }
        catch (RegistroSinAuditoriaException ex)
        {
            logger.LogWarning("{Motivo}", ex.Message);
            ModelState.AddModelError("", "El registro está temporalmente fuera de servicio en esta base.");
        }
        catch (Exception ex) when (ex is DbUpdateException or DbException)
        {
            var causa = ex.GetBaseException();
            logger.LogWarning("Error de registro en {Motor}. Tipo {Tipo}, código {Codigo}",
                motor.Actual, causa.GetType().Name, (causa as DbException)?.SqlState);
            ModelState.AddModelError("", "No se pudo guardar la cuenta. Revisa los datos e inténtalo de nuevo.");
        }
        return View(entrada);
    }

    [Authorize, HttpPost]
    public async Task<IActionResult> Salir()
    {
        await HttpContext.SignOutAsync();
        return RedirectToAction(nameof(Inicio));
    }

    [HttpPost]
    public async Task<IActionResult> CambiarMotor(string? destino, CancellationToken ct)
    {
        if (!MotorDeDatos.Valido(destino) || destino == motor.Actual)
            return RedirectToAction(nameof(Inicio));

        if (!await motor.Para(destino!).Database.CanConnectAsync(ct))
        {
            TempData["Aviso"] = "No hay conexión con el motor seleccionado.";
            return RedirectToAction(nameof(Inicio));
        }

        await HttpContext.SignOutAsync();
        Response.Cookies.Append(MotorDeDatos.Cookie, destino!, new CookieOptions
        {
            HttpOnly = true,
            IsEssential = true,
            Secure = Request.IsHttps,
            SameSite = SameSiteMode.Lax,
            MaxAge = TimeSpan.FromDays(30)
        });
        TempData["Aviso"] = "Se cambió la base de datos.";
        return RedirectToAction(nameof(Inicio));
    }

    [HttpGet]
    public IActionResult Denegado()
    {
        Response.StatusCode = StatusCodes.Status403Forbidden;
        return View();
    }
}
