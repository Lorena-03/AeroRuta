using System.ComponentModel.DataAnnotations;
using System.Globalization;

namespace Aeropuerto.Models;

public sealed record AeropuertoDeViaje(int Id, string Nombre, string Codigo, string Zona);
public sealed record AerolineaDeViaje(int Id, string Nombre, string Codigo);
public sealed record SelectorAerolinea(AerolineaDeViaje[] Opciones, int? Seleccionada);

public sealed class Busqueda
{
    [Range(1, int.MaxValue)] public int Origen { get; set; }
    [Range(1, int.MaxValue)] public int Destino { get; set; }
    [Range(1, int.MaxValue)] public int? Aerolinea { get; set; }
    public DateOnly Salida { get; set; }
    public DateOnly? Regreso { get; set; }
    [Range(0, 23)] public int? HoraSalida { get; set; }
    [Range(0, 23)] public int? HoraRegreso { get; set; }
    public string Viaje { get; set; } = "ida";
    [Range(1, 9)] public int Cantidad { get; set; } = 1;
    public string Motor { get; set; } = "";
}

public sealed record Buscador(Busqueda Datos, AeropuertoDeViaje[] Aeropuertos, AerolineaDeViaje[] Aerolineas,
    DateOnly Desde, DateOnly Hasta, string? Aviso = null);
public sealed record ResultadosDeVuelo(Busqueda Datos, Oferta[] Ida, Oferta[] Regreso, AerolineaDeViaje[] Aerolineas, string? Motivo = null);
public sealed record SelectorDeFecha(string Nombre, string Etiqueta, DateOnly? Valor, DateOnly Desde, DateOnly Hasta, bool Requerido);
public sealed record EscalaDelVuelo(int Vuelo, string Lugar);
public sealed record AbordajeDeVuelo(string Terminal, string Sala, bool EsPrevisto);

public sealed class Oferta
{
    public const string PrefijoBajoDemanda = "ARH";
    public int Tarifa { get; init; }
    public int Vuelo { get; init; }
    public int Avion { get; init; }
    public string Numero { get; init; } = "";
    public int? IdAerolinea { get; init; }
    public string Aerolinea { get; init; } = "";
    public string TarifaNombre { get; init; } = "";
    public string? Condiciones { get; init; }
    public int Origen { get; init; }
    public int Destino { get; init; }
    public string OrigenIata { get; init; } = "";
    public string DestinoIata { get; init; } = "";
    public string ZonaOrigen { get; init; } = "";
    public string ZonaDestino { get; init; } = "";
    public DateTime Salida { get; init; }
    public DateTime Llegada { get; init; }
    public decimal Precio { get; init; }
    public int MonedaId { get; init; }
    public string Moneda { get; init; } = "";
    public int Disponibles { get; set; }
    public EscalaDelVuelo[] Escalas { get; set; } = [];
    internal int? IdSala { get; init; }
    public AbordajeDeVuelo? Abordaje { get; internal set; }
    public Oferta[] Conexiones { get; init; } = [];
    public string? SeleccionBajoDemanda { get; init; }
    public bool EsBajoDemanda => SeleccionBajoDemanda is not null || Numero.StartsWith(PrefijoBajoDemanda, StringComparison.Ordinal);
    public Oferta[] Tramos => Conexiones.Length > 0 ? Conexiones : [this];
    public string Opcion => SeleccionBajoDemanda ?? string.Join("-", Tramos.Select(t => t.Tarifa.ToString(CultureInfo.InvariantCulture)));
}

public sealed record AsientoDeCabina(int Id, string Numero, string Clase, string Tipo, bool Ocupado)
{
    private int CantidadDigitos => Numero.TakeWhile(char.IsAsciiDigit).Count();
    public int Fila => int.TryParse(Numero.AsSpan(0, CantidadDigitos), out var fila) ? fila : Id;
    public string Columna => CantidadDigitos == 0 ? "" : Numero[CantidadDigitos..].ToUpperInvariant();
}

public sealed record EquipajeContratable(int Id, string Nombre, decimal Peso, decimal Precio);
public sealed record OpcionCatalogo(int Id, string Nombre);

public sealed class PasajeroDeCompra
{
    [Required, StringLength(100)] public string Nombres { get; set; } = "";
    [Required, StringLength(100)] public string Apellidos { get; set; } = "";
    [Required, DataType(DataType.Date), Display(Name = "Fecha de nacimiento")]
    public DateOnly? FechaNacimiento { get; set; }
    [Required, Phone, StringLength(25), Display(Name = "Teléfono")]
    public string Telefono { get; set; } = "";
    [Required, EmailAddress, StringLength(150), Display(Name = "Correo electrónico")]
    public string Correo { get; set; } = "";
    public List<SeleccionDeTramo> Tramos { get; set; } = [];
}

public sealed class SeleccionDeTramo
{
    [Range(0, int.MaxValue)] public int Asiento { get; set; }
    public int? Equipaje { get; set; }
}

public sealed class FormularioDeCompra
{
    [Required] public string Cotizacion { get; set; } = "";
    public List<PasajeroDeCompra> Pasajeros { get; set; } = [];
    public int? IdTipoTransporteLlegada { get; set; }
    public bool AceptaTerminos { get; set; }
    public decimal ImporteAsientos { get; set; }
    public decimal? TotalMostradoMxn { get; set; }
}

public sealed class FormularioEquipaje
{
    [Required] public string Cotizacion { get; set; } = "";
    public List<EquipajeDePasajero> Pasajeros { get; set; } = [];
}

public sealed class EquipajeDePasajero
{
    public List<int?> Trayectos { get; set; } = [];
}

public sealed record PasoEquipaje(FormularioEquipaje Datos, Oferta[] Trayectos, EquipajeContratable[] Opciones);
public sealed record TramoDeCompra(Oferta Oferta, AsientoDeCabina[] Cabina, string Nombre, int Indice)
{
    public AsientoDeCabina[]? Asignados { get; init; }
    public bool CobraEquipaje { get; init; } = true;
}
public sealed record SelectorDeAsiento(TramoDeCompra Tramo, int Pasajero, int Seleccionado);

public sealed record TarifaDeTraslado(decimal Precio, string Moneda, int Decimales, string Destino)
{
    public string Formatear(decimal importe) => $"{importe.ToString($"N{Math.Clamp(Decimales, 0, 4)}")} {Moneda.Trim()}";
}

public sealed record TransporteDeCompra(int Id, string Nombre, string? Conductor, bool ConducePasajero,
    TarifaDeTraslado? Tarifa, int? CapacidadPasajeros, decimal? TasaAMxn)
{
    public decimal? ImporteEnPesos(int pasajeros) =>
        UnidadesPara(pasajeros) is int unidades && Tarifa is { } tarifa && TasaAMxn is decimal tasa
            ? ImportesDeCompra.EnPesos(unidades * tarifa.Precio, tasa) : null;

    public int? UnidadesPara(int pasajeros)
    {
        if (ConducePasajero)
            return 1;
        if (Nombre != "Taxi")
            return pasajeros;
        return CapacidadPasajeros is > 0 ? (int)Math.Ceiling((decimal)pasajeros / CapacidadPasajeros.Value)
            : pasajeros == 1 ? 1 : null;
    }

    public string EtiquetaResumen(int? unidades)
    {
        if (unidades is not int cantidad)
            return Nombre;
        var unidad = ConducePasajero ? "día"
            : Nombre == "Taxi" ? (cantidad == 1 ? "vehículo" : "vehículos")
            : (cantidad == 1 ? "pasajero" : "pasajeros");
        return $"{Nombre} · {cantidad} {unidad}";
    }

    public string PrecioVisible
    {
        get
        {
            if (Tarifa is null)
                return "Sin tarifa vigente";
            var unidad = ConducePasajero ? "por día" : Nombre == "Taxi" ? "por vehículo" : "por pasajero";
            return $"{Tarifa.Formatear(Tarifa.Precio)} {unidad}";
        }
    }
}

public sealed record ResumenDeCompra(FormularioDeCompra Datos, TramoDeCompra[] Tramos, EquipajeContratable[] Equipajes,
    string AvisoPago, TransporteDeCompra[] Transportes, string AeropuertoDeTraslado, decimal? TasaVueloAMxn)
{
    public decimal TotalTarifas => Tramos.Sum(t => t.Oferta.Precio) * Datos.Pasajeros.Count;
    public decimal TotalEquipaje => Tramos.Where(t => t.CobraEquipaje).Sum(tramo => Datos.Pasajeros.Sum(p =>
        Equipajes.FirstOrDefault(e => e.Id == p.Tramos.ElementAtOrDefault(tramo.Indice)?.Equipaje)?.Precio ?? 0));
    public decimal TotalAsientos => Tramos.Sum(tramo => Datos.Pasajeros.Sum(p =>
        tramo.Cabina.FirstOrDefault(a => a.Id == p.Tramos.ElementAtOrDefault(tramo.Indice)?.Asiento) is { } asiento
            ? AsignacionDeAsientos.Suplemento(tramo.Oferta.Precio, asiento) : 0));
}

internal static class ImportesDeCompra
{
    public static decimal EnPesos(decimal importe, decimal tasa) =>
        decimal.Round(importe * tasa, 2, MidpointRounding.AwayFromZero);
}

public sealed class BoletoComprado
{
    public int Id { get; init; }
    public int IdPasajero { get; init; }
    public string Codigo { get; init; } = "";
    public string Referencia { get; init; } = "";
    public string Pasajero { get; init; } = "";
    public DateOnly? FechaNacimiento { get; init; }
    public string Vuelo { get; init; } = "";
    public string Aerolinea { get; init; } = "";
    public string Origen { get; init; } = "";
    public string Destino { get; init; } = "";
    public DateTime Salida { get; init; }
    public string Zona { get; init; } = "";
    public decimal Precio { get; init; }
    public string Moneda { get; init; } = "";
    public bool Estatus { get; init; }
    public string EstadoPago { get; init; } = "";
    public bool PagoSimulado { get; init; }
    public string EstadoVuelo { get; init; } = "";
    public int? IdAsiento { get; init; }
    public string? Asiento { get; init; }
    public string? Clase { get; init; }
    public string? Equipaje { get; init; }
    public decimal? PesoEquipaje { get; init; }
    public decimal? PrecioEquipaje { get; init; }
    public string? Pase { get; init; }
    internal int IdOrigen { get; init; }
    internal int IdDestino { get; init; }
    internal int? IdSala { get; init; }
    public AbordajeDeVuelo? Abordaje { get; internal set; }
}

public sealed class FormularioCheckIn
{
    [Range(1, int.MaxValue)] public int IdBoleto { get; set; }
    public bool ConfirmaDatos { get; set; }
    [Range(1, int.MaxValue)] public int? PaisEmisor { get; set; }
    [StringLength(60)] public string? NumeroPasaporte { get; set; }
    public DateOnly? Vencimiento { get; set; }
}

public sealed record CheckInDeVuelo(BoletoComprado Boleto, FormularioCheckIn Datos, bool EsInternacional, OpcionCatalogo[] Paises);

