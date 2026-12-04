namespace Aeropuerto.Datos.PostgreSql;

public partial class Boletos
{
    public int? IdTipoEquipajeReserva { get; set; }
    public decimal? PesoEquipajeReservaKg { get; set; }
    public decimal? ImporteEquipajeReserva { get; set; }
    public virtual TiposDeEquipajes? EquipajeReserva { get; set; }
}
