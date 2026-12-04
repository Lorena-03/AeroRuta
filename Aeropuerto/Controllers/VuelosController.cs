using System.Data.Common;
using System.Security.Cryptography;
using System.Text.Json;
using Aeropuerto.Models;
using Aeropuerto.Servicios;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.DataProtection;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;

namespace Aeropuerto.Controllers;

[Authorize(Roles = Acceso.Cliente)]
public sealed class VuelosController(MotorDeDatos motor, CompraDeVuelos vuelos, Acceso acceso,
    InventarioDeVuelos inventario, ViajesDelCliente viajes, VuelosBajoDemanda demanda, IConfiguration config,
    IDataProtectionProvider proteccion, ILogger<VuelosController> logger) : Controller
{
    private readonly ITimeLimitedDataProtector cotizaciones = proteccion.CreateProtector("CotizacionDeVuelo.v5").ToTimeLimitedDataProtector();
    private static DateOnly Hoy => CalendarioDeVuelos.Hoy;

    [HttpGet]
    public Task<IActionResult> Index(CancellationToken ct) =>
        Portada(new Busqueda { Salida = Hoy, Motor = motor.Actual }, ct);

    [HttpGet]
    public async Task<IActionResult> Resultados(Busqueda datos, CancellationToken ct)
    {
        try
        {
            return await ConsultarResultados(datos, ct);
        }
        catch (OperationCanceledException) when (ct.IsCancellationRequested)
        {
            return StatusCode(StatusCodes.Status499ClientClosedRequest);
        }
    }

    private async Task<IActionResult> ConsultarResultados(Busqueda datos, CancellationToken ct)
    {
        if (datos.Motor != motor.Actual)
            return RedirectToAction(nameof(Index));

        var hoy = Hoy;
        var limite = CalendarioDeVuelos.UltimaFecha(hoy);
        var redondo = datos.Viaje == "redondo";
        if (datos.Salida < hoy || datos.Salida > limite)
            ModelState.AddModelError(nameof(datos.Salida), $"Elige una salida entre hoy ({hoy:dd/MM/yyyy}) y el {limite:dd/MM/yyyy}.");
        if (redondo)
        {
            if (datos.Regreso is not DateOnly regreso)
                ModelState.AddModelError(nameof(datos.Regreso), "Elige la fecha de regreso para un viaje de ida y vuelta.");
            else if (regreso < datos.Salida || regreso > limite)
                ModelState.AddModelError(nameof(datos.Regreso), $"Elige un regreso entre el {datos.Salida:dd/MM/yyyy} y el {limite:dd/MM/yyyy}.");
        }
        if (datos.Origen == datos.Destino)
            ModelState.AddModelError(nameof(datos.Destino), "El origen y el destino deben ser distintos.");
        if (datos.Viaje is not ("ida" or "redondo"))
            ModelState.AddModelError(nameof(datos.Viaje), "Elige solo ida o ida y vuelta.");
        if (!ModelState.IsValid)
            return await Portada(datos, ct);

        var aeropuertos = await vuelos.Aeropuertos(ct);
        var aerolineas = await vuelos.Aerolineas(ct);
        if (datos.Aerolinea is int aerolinea && !aerolineas.Any(a => a.Id == aerolinea))
        {
            ModelState.AddModelError(nameof(datos.Aerolinea), "Elige una aerolínea disponible en esta base.");
            return View("Index", new Buscador(datos, aeropuertos, aerolineas, hoy, limite));
        }
        var origen = aeropuertos.FirstOrDefault(a => a.Id == datos.Origen);
        var destino = aeropuertos.FirstOrDefault(a => a.Id == datos.Destino);
        if (origen is null || destino is null)
        {
            ModelState.AddModelError("", "Elige dos aeropuertos disponibles en esta base.");
            return View("Index", new Buscador(datos, aeropuertos, aerolineas, hoy, limite));
        }

        var usuario = Acceso.Id(User);
        var ida = await vuelos.Buscar(origen, destino, datos.Salida, datos.HoraSalida, datos.Cantidad, ct, datos.Aerolinea);
        ida = await demanda.Completar(ida, origen, destino, aeropuertos, aerolineas, datos.Aerolinea,
            datos.Salida, datos.HoraSalida, redondo, usuario, ct);
        var vuelta = redondo
            ? await vuelos.Buscar(destino, origen, datos.Regreso!.Value, datos.HoraRegreso, datos.Cantidad, ct, datos.Aerolinea)
            : [];
        if (redondo)
            vuelta = await demanda.Completar(vuelta, destino, origen, aeropuertos, aerolineas, datos.Aerolinea, datos.Regreso!.Value,
                datos.HoraRegreso, true, usuario, ct);

        string? motivo = null;
        if (ida.Length == 0 && (!redondo || vuelta.Length > 0))
            motivo = $"No hay vuelos de {origen.Codigo} a {destino.Codigo} con cupo para el {datos.Salida:dd/MM/yyyy}.";

        if (redondo)
        {
            if (vuelta.Length == 0)
                motivo = ida.Length == 0
                    ? "No hay vuelos con cupo en ninguno de los dos tramos para esas fechas."
                    : $"No hay vuelos de regreso de {destino.Codigo} a {origen.Codigo} con cupo para el {datos.Regreso:dd/MM/yyyy}.";

            ida = ida.Where(i => vuelta.Any(v => vuelos.Compatibles(i, v))).ToArray();
            vuelta = vuelta.Where(v => ida.Any(i => vuelos.Compatibles(i, v))).ToArray();
            if (ida.Length == 0 && motivo is null)
                motivo = "Los vuelos de ida y regreso de esas fechas no se pueden combinar por horario o moneda.";
        }
        await vuelos.AnexarAbordaje(ida.Concat(vuelta), ct);
        return View(new ResultadosDeVuelo(datos, ida, vuelta, aerolineas, motivo));
    }

    [HttpPost]
    public async Task<IActionResult> Seleccionar(string? ida, string? regreso, int cantidad, string? baseDatos, CancellationToken ct)
    {
        if (baseDatos != motor.Actual || string.IsNullOrEmpty(ida) || cantidad is < 1 or > 9)
            return RedirectToAction(nameof(Index));

        if (!VuelosBajoDemanda.EsSeleccion(ida) && !VuelosBajoDemanda.EsSeleccion(regreso))
            return RedirectToAction(nameof(Equipaje), new { ida, regreso, cantidad, baseDatos });

        try
        {
            if (await demanda.Preparar(ida, regreso, cantidad, Acceso.Id(User), ct) is { } seleccion)
                return RedirectToAction(nameof(Equipaje), new { ida = seleccion.Ida, regreso = seleccion.Regreso, cantidad, baseDatos });
        }
        catch (Exception ex) when (ex is DbException or DbUpdateException)
        {
            logger.LogWarning("Fallo al preparar un vuelo bajo demanda en {Motor}. Tipo {Tipo}", motor.Actual, ex.GetType().Name);
        }

        TempData["Aviso"] = "La salida bajo demanda cambió o ya no está disponible. Vuelve a buscar para elegir un horario.";
        return RedirectToAction(nameof(Index));
    }

    [Authorize(Roles = Acceso.Cliente), HttpGet]
    public async Task<IActionResult> Equipaje(string? ida, string? regreso, int cantidad, string? baseDatos, CancellationToken ct)
    {
        if (baseDatos != motor.Actual || ida is null || cantidad is < 1 or > 9)
            return RedirectToAction(nameof(Index));

        var salida = await vuelos.Resolver(ida, ct);
        var vuelta = regreso is null ? null : await vuelos.Resolver(regreso, ct);
        if (salida is null || salida.Disponibles < cantidad ||
            (regreso is not null && (vuelta is null || !vuelos.Compatibles(salida, vuelta) || vuelta.Disponibles < cantidad)))
        {
            TempData["Aviso"] = "El itinerario seleccionado no está disponible. Elige otro vuelo.";
            return RedirectToAction(nameof(Index));
        }

        var equipajes = await inventario.Equipaje(salida.Moneda, ct);
        var valor = new CompraDeVuelos.Cotizacion(motor.Actual, Acceso.Id(User), ida, regreso, cantidad,
            salida.Precio, vuelta?.Precio, salida.MonedaId, equipajes, Guid.NewGuid());
        var trayectos = TrayectosDe(salida, vuelta);
        var datos = new FormularioEquipaje
        {
            Cotizacion = Proteger(valor),
            Pasajeros = Enumerable.Range(0, cantidad)
                .Select(_ => new EquipajeDePasajero { Trayectos = new int?[trayectos.Length].ToList() }).ToList()
        };
        return View(new PasoEquipaje(datos, trayectos, equipajes));
    }

    [HttpPost]
    public async Task<IActionResult> Equipaje([Bind(Prefix = "Datos")] FormularioEquipaje datos, CancellationToken ct)
    {
        var valor = LeerCotizacion(datos.Cotizacion);
        if (valor is null)
            return CotizacionVencida();

        var ida = await vuelos.Resolver(valor.Ida, ct);
        var vuelta = valor.Regreso is string regreso ? await vuelos.Resolver(regreso, ct) : null;
        if (ida is null || !CoincideItinerario(valor, ida, vuelta))
            return CotizacionVencida();

        var trayectos = TrayectosDe(ida, vuelta);
        if (datos.Pasajeros.Count != valor.Cantidad || datos.Pasajeros.Any(p => p.Trayectos.Count != trayectos.Length))
            return RedirectToAction(nameof(Equipaje), new { ida = valor.Ida, regreso = valor.Regreso, cantidad = valor.Cantidad, baseDatos = motor.Actual });
        if (datos.Pasajeros.SelectMany(p => p.Trayectos).Any(id => id.HasValue && !valor.Equipajes.Any(e => e.Id == id)))
            ModelState.AddModelError("", "Selecciona una opción de equipaje disponible para cada trayecto.");
        if (!ModelState.IsValid)
            return View(new PasoEquipaje(datos, trayectos, valor.Equipajes));

        valor = valor with
        {
            EquipajePorTrayecto = true,
            EquipajeElegido = datos.Pasajeros.Select(p => trayectos.SelectMany((oferta, indice) =>
                Enumerable.Repeat(p.Trayectos[indice], oferta.Tramos.Length)).ToArray()).ToArray()
        };
        var compra = new FormularioDeCompra
        {
            Cotizacion = Proteger(valor),
            Pasajeros = valor.EquipajeElegido.Select(tramosDePasajero => new PasajeroDeCompra
            {
                Tramos = tramosDePasajero.Select(id => new SeleccionDeTramo { Equipaje = id }).ToList()
            }).ToList()
        };
        if (await acceso.Pasajero(valor.Usuario, ct) is { } pasajero)
        {
            compra.Pasajeros[0].Nombres = pasajero.Nombres;
            compra.Pasajeros[0].Apellidos = pasajero.Apellidos;
            compra.Pasajeros[0].FechaNacimiento = pasajero.FechaNacimiento;
            compra.Pasajeros[0].Telefono = pasajero.Telefono ?? "";
            compra.Pasajeros[0].Correo = pasajero.Correo ?? "";
        }
        ModelState.Clear();
        return View(nameof(Compra), await PrepararCompra(compra, ida, vuelta, valor, ct));
    }

    [HttpGet]
    public IActionResult Compra(string? ida, string? regreso, int cantidad, string? baseDatos) =>
        RedirectToAction(nameof(Equipaje), new { ida, regreso, cantidad, baseDatos });

    [Authorize(Roles = Acceso.Cliente), HttpPost]
    public async Task<IActionResult> Compra([Bind(Prefix = "Datos")] FormularioDeCompra datos, CancellationToken ct)
    {
        var valor = LeerCotizacion(datos.Cotizacion);
        if (valor?.EquipajeElegido is not { } equipaje)
            return CotizacionVencida();

        if (datos.Pasajeros.Count != valor.Cantidad ||
            datos.Pasajeros.Where((pasajero, i) => pasajero.Tramos.Count != equipaje[i].Length).Any())
            return BadRequest();
        for (var i = 0; i < datos.Pasajeros.Count; i++)
            for (var tramo = 0; tramo < equipaje[i].Length; tramo++)
                datos.Pasajeros[i].Tramos[tramo].Equipaje = equipaje[i][tramo];

        var id = Acceso.Id(User);
        if (!datos.AceptaTerminos)
            ModelState.AddModelError("Datos.AceptaTerminos", "Acepta los términos y condiciones para continuar.");
        for (var i = 0; i < datos.Pasajeros.Count; i++)
            if (datos.Pasajeros[i].FechaNacimiento > Hoy)
                ModelState.AddModelError($"Datos.Pasajeros[{i}].FechaNacimiento", "La fecha de nacimiento debe ser hoy o anterior.");

        if (ModelState.IsValid)
        {
            var cuenta = await acceso.Buscar(id, ct);
            if (cuenta is null)
                return Challenge();
            try
            {
                var metodoPago = config["Aeropuerto:TipoPagoSimulado"] ?? "Tarjeta";
                var error = await vuelos.Registrar(valor, cuenta, datos, metodoPago, ct);
                if (error is null)
                {
                    TempData["Aviso"] = "Pago simulado aprobado. Tus pasajeros, boletos y asientos quedaron registrados.";
                    return RedirectToAction(nameof(MisBoletos), new { referencia = valor.Referencia });
                }

                ModelState.AddModelError("", error);
            }
            catch (Exception ex) when (ex is DbUpdateException or DbException)
            {
                logger.LogWarning("No se pudo registrar la compra en {Motor}. Tipo {Tipo}", motor.Actual, ex.GetBaseException().GetType().Name);
                ModelState.AddModelError("", "La base no pudo completar la operación. Inténtalo nuevamente.");
            }
        }

        var ida = await vuelos.Resolver(valor.Ida, ct);
        var vuelta = valor.Regreso is string regreso ? await vuelos.Resolver(regreso, ct) : null;
        if (ida is null || !CoincideItinerario(valor, ida, vuelta))
            return CotizacionVencida();

        return View(await PrepararCompra(datos, ida, vuelta, valor, ct));
    }

    private string Proteger(CompraDeVuelos.Cotizacion valor) =>
        cotizaciones.Protect(JsonSerializer.Serialize(valor), TimeSpan.FromMinutes(20));

    private CompraDeVuelos.Cotizacion? LeerCotizacion(string token)
    {
        if (string.IsNullOrWhiteSpace(token) || token.Length > 12000)
            return null;
        try
        {
            var valor = JsonSerializer.Deserialize<CompraDeVuelos.Cotizacion>(cotizaciones.Unprotect(token));
            return valor?.Motor == motor.Actual && valor.Usuario == Acceso.Id(User) ? valor : null;
        }
        catch (Exception ex) when (ex is CryptographicException or JsonException or ArgumentException)
        {
            return null;
        }
    }

    private IActionResult CotizacionVencida()
    {
        TempData["Aviso"] = "La cotización venció o cambió. Vuelve a elegir vuelos para continuar.";
        return RedirectToAction(nameof(Index));
    }

    private bool CoincideItinerario(CompraDeVuelos.Cotizacion valor, Oferta ida, Oferta? vuelta) =>
        ida.Precio == valor.PrecioIda && ida.MonedaId == valor.Moneda && vuelta?.Precio == valor.PrecioRegreso &&
        (valor.Regreso is null || (vuelta is not null && vuelos.Compatibles(ida, vuelta)));

    private static Oferta[] TrayectosDe(Oferta ida, Oferta? vuelta) => vuelta is null ? [ida] : [ida, vuelta];

    [Authorize(Roles = Acceso.Cliente), HttpGet]
    public async Task<IActionResult> MisBoletos(string? referencia, CancellationToken ct)
    {
        var datos = await viajes.Listar(Acceso.Id(User), referencia, ct);
        return referencia != null && datos.Length == 0 ? NotFound() : View(datos);
    }

    [HttpGet]
    public async Task<IActionResult> CheckIn(int id, CancellationToken ct)
    {
        var boleto = await viajes.Buscar(Acceso.Id(User), id, ct);
        if (boleto is null)
            return NotFound();
        if (boleto.Pase is not null)
            return RedirectToAction(nameof(Pase), new { id });
        if (viajes.EstadoCheckIn(boleto) is { } razon)
        {
            TempData["Aviso"] = razon;
            return RedirectToAction(nameof(MisBoletos));
        }
        return View(await viajes.PrepararCheckIn(boleto, new FormularioCheckIn { IdBoleto = id }, ct));
    }

    [HttpPost]
    public async Task<IActionResult> CheckIn([Bind(Prefix = "Datos")] FormularioCheckIn datos, CancellationToken ct)
    {
        var usuario = Acceso.Id(User);
        var boleto = await viajes.Buscar(usuario, datos.IdBoleto, ct);
        if (boleto is null)
            return NotFound();

        if (ModelState.IsValid)
        {
            try
            {
                var error = await viajes.RegistrarCheckIn(usuario, datos, ct);
                if (error is null)
                    return RedirectToAction(nameof(Pase), new { id = datos.IdBoleto });
                ModelState.AddModelError("", error);
            }
            catch (Exception ex) when (ex is DbUpdateException or DbException)
            {
                logger.LogWarning("Error al guardar el check-in en {Motor}. Tipo {Tipo}", motor.Actual, ex.GetBaseException().GetType().Name);
                ModelState.AddModelError("", "No se pudo realizar el check-in. Revisa los datos e inténtalo de nuevo.");
            }
        }
        return View(await viajes.PrepararCheckIn(boleto, datos, ct));
    }

    [HttpGet]
    public async Task<IActionResult> Pase(int id, CancellationToken ct)
    {
        var boleto = await viajes.Buscar(Acceso.Id(User), id, ct);
        return boleto is { Pase: not null, Estatus: MotorDeDatos.Activo, EstadoPago: "CONFIRMADO" } ? View(boleto) : NotFound();
    }

    private async Task<ResumenDeCompra> PrepararCompra(FormularioDeCompra datos, Oferta ida, Oferta? regreso,
        CompraDeVuelos.Cotizacion cotizacion, CancellationToken ct)
    {
        await vuelos.AnexarAbordaje(TrayectosDe(ida, regreso), ct);
        var tramos = new List<TramoDeCompra>();
        await Agregar(ida, "Ida");
        if (regreso is not null)
            await Agregar(regreso, "Regreso");
        var llegada = ida.Tramos[^1];
        var transportes = await vuelos.TransporteLlegada(llegada, datos.Pasajeros.Count, ct);
        return new ResumenDeCompra(datos, [.. tramos], cotizacion.Equipajes,
            "El pago se simula con una tarjeta de demostración. Tus boletos y asientos se registran en esta base.",
            transportes, llegada.DestinoIata, vuelos.TasaAMxn(ida.Moneda));

        async Task Agregar(Oferta itinerario, string direccion)
        {
            var vuelos = itinerario.Tramos;
            for (var i = 0; i < vuelos.Length; i++)
            {
                var nombre = vuelos.Length == 1 ? direccion : $"{direccion} · tramo {i + 1} de {vuelos.Length}";
                var indice = tramos.Count;
                var cabina = await inventario.Cabina(vuelos[i], ct);
                var elegidos = datos.Pasajeros.Select(p => p.Tramos[indice].Asiento).ToArray();
                var asignados = AsignacionDeAsientos.Asignar(cabina, elegidos);
                if (asignados is null)
                {
                    foreach (var pasajero in datos.Pasajeros)
                        pasajero.Tramos[indice].Asiento = 0;
                    asignados = AsignacionDeAsientos.Asignar(cabina, new int[elegidos.Length]);
                    ModelState.AddModelError("", $"Revisa los asientos de {nombre}. Cambió su disponibilidad.");
                }
                tramos.Add(new(vuelos[i], cabina, nombre, indice)
                {
                    Asignados = asignados, CobraEquipaje = cotizacion.CobraEquipaje(indice, ida.Tramos.Length)
                });
            }
        }
    }

    [Route("/Vuelos/Error"), AllowAnonymous, IgnoreAntiforgeryToken]
    public IActionResult Error() => View();

    private async Task<IActionResult> Portada(Busqueda datos, CancellationToken ct)
    {
        var hoy = Hoy;
        var limite = CalendarioDeVuelos.UltimaFecha(hoy);
        try
        {
            return View("Index", new Buscador(datos, await vuelos.Aeropuertos(ct), await vuelos.Aerolineas(ct), hoy, limite));
        }
        catch (OperationCanceledException) when (ct.IsCancellationRequested)
        {
            return StatusCode(StatusCodes.Status499ClientClosedRequest);
        }
        catch (DbException ex)
        {
            logger.LogWarning("No se pudo consultar aeropuertos en {Motor}. Código {Codigo}", motor.Actual, ex.SqlState);
            return View("Index", new Buscador(datos, [], [], hoy, limite, "No se pudieron consultar los aeropuertos y aerolíneas de la base seleccionada."));
        }
        catch (InvalidOperationException ex)
        {
            logger.LogWarning("Motor {Motor} sin conexión disponible. Tipo {Tipo}", motor.Actual, ex.GetType().Name);
            return View("Index", new Buscador(datos, [], [], hoy, limite, "No se pudo consultar la base seleccionada. Revisa su configuración."));
        }
    }
}
