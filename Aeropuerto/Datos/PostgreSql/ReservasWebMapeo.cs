using Microsoft.EntityFrameworkCore;

namespace Aeropuerto.Datos.PostgreSql;

public partial class AeropuertoPostgreSqlContext
{
    partial void OnModelCreatingPartial(ModelBuilder modelBuilder)
    {
        var boletos = modelBuilder.Entity<Boletos>();
        boletos.Property(b => b.PesoEquipajeReservaKg).HasPrecision(8, 2);
        boletos.Property(b => b.ImporteEquipajeReserva).HasPrecision(19, 4);
        boletos.HasOne(b => b.EquipajeReserva).WithMany().HasForeignKey(b => b.IdTipoEquipajeReserva);

        var pasajeros = modelBuilder.Entity<Pasajeros>();
        pasajeros.HasOne(p => p.UsuarioPortal).WithOne().HasForeignKey<Pasajeros>(p => p.IdUsuario);
        pasajeros.HasIndex(p => p.IdUsuario).IsUnique().HasDatabaseName("UX_Pasajeros_IdUsuario");
    }
}
