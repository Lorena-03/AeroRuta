namespace Aeropuerto.Models;

public sealed record PanelAdministrativo(string[] Tablas, string[] Administradores);

public sealed record CampoDeTabla(
    string Nombre, string Etiqueta, string Tipo, string Valor, bool Obligatorio,
    int? Longitud, string? Referencia, string? Zona = null);
public sealed record FilaDeTabla(string Id, IReadOnlyList<string> Valores, bool Estatus, bool BajaLogica);
public sealed record ListaDeTabla(string Tabla, string[] Columnas, FilaDeTabla[] Filas, int Pagina, int Total, int Tamano,
    string Motor, int? IdBuscado);
public sealed record RegistroDeTabla(string Tabla, string? Id, IReadOnlyList<CampoDeTabla> Campos, string Motor, bool Estatus, bool BajaLogica)
{
    public OpcionCatalogo[] Roles { get; init; } = [];
}

