namespace Aeropuerto.Datos.PostgreSql;

public partial class Pasajeros
{
    public int? IdUsuario { get; set; }
    public virtual Usuarios? UsuarioPortal { get; set; }
}

public partial class Pagos
{
    public bool? EsSimulado { get; set; }
}
