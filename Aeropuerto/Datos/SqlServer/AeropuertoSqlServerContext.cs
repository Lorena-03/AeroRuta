using System;
using System.Collections.Generic;
using Microsoft.EntityFrameworkCore;

namespace Aeropuerto.Datos.SqlServer;

public partial class AeropuertoSqlServerContext : DbContext
{
    public AeropuertoSqlServerContext(DbContextOptions<AeropuertoSqlServerContext> options)
        : base(options)
    {
    }

    public virtual DbSet<AbonosDeEstacionamientos> AbonosDeEstacionamientos { get; set; }

    public virtual DbSet<AccesosDeEstacionamientos> AccesosDeEstacionamientos { get; set; }

    public virtual DbSet<Aduanas> Aduanas { get; set; }

    public virtual DbSet<Aerolineas> Aerolineas { get; set; }

    public virtual DbSet<Aeropuertos> Aeropuertos { get; set; }

    public virtual DbSet<AgenciasDeViajes> AgenciasDeViajes { get; set; }

    public virtual DbSet<AgentesDeViajes> AgentesDeViajes { get; set; }

    public virtual DbSet<Aseguradoras> Aseguradoras { get; set; }

    public virtual DbSet<Asientos> Asientos { get; set; }

    public virtual DbSet<AsignacionesDePuertas> AsignacionesDePuertas { get; set; }

    public virtual DbSet<AutorizacionesDeTransportes> AutorizacionesDeTransportes { get; set; }

    public virtual DbSet<Aviones> Aviones { get; set; }

    public virtual DbSet<BitacorasDeCambios> BitacorasDeCambios { get; set; }

    public virtual DbSet<Boletos> Boletos { get; set; }

    public virtual DbSet<CheckIns> CheckIns { get; set; }

    public virtual DbSet<Ciudades> Ciudades { get; set; }

    public virtual DbSet<ClasesDeVuelos> ClasesDeVuelos { get; set; }

    public virtual DbSet<Clientes> Clientes { get; set; }

    public virtual DbSet<CodigosPostales> CodigosPostales { get; set; }

    public virtual DbSet<ComisionesDeAgencias> ComisionesDeAgencias { get; set; }

    public virtual DbSet<ComprasDeProductos> ComprasDeProductos { get; set; }

    public virtual DbSet<Conductores> Conductores { get; set; }

    public virtual DbSet<ContratosDeTelecomunicaciones> ContratosDeTelecomunicaciones { get; set; }

    public virtual DbSet<ConveniosDeAgenciasConAerolineas> ConveniosDeAgenciasConAerolineas { get; set; }

    public virtual DbSet<ConveniosDeEstacionamientos> ConveniosDeEstacionamientos { get; set; }

    public virtual DbSet<ConveniosDeTransportes> ConveniosDeTransportes { get; set; }

    public virtual DbSet<CredencialesDeEmpleados> CredencialesDeEmpleados { get; set; }

    public virtual DbSet<DatosFiscales> DatosFiscales { get; set; }

    public virtual DbSet<DefinicionesDePermisos> DefinicionesDePermisos { get; set; }

    public virtual DbSet<Departamentos> Departamentos { get; set; }

    public virtual DbSet<DepartamentosPuestos> DepartamentosPuestos { get; set; }

    public virtual DbSet<DetallesDeCambios> DetallesDeCambios { get; set; }

    public virtual DbSet<DetallesDeComprasDeProductos> DetallesDeComprasDeProductos { get; set; }

    public virtual DbSet<DetallesDeFacturas> DetallesDeFacturas { get; set; }

    public virtual DbSet<DetallesDeNotasDeCreditos> DetallesDeNotasDeCreditos { get; set; }

    public virtual DbSet<DetallesDePedidos> DetallesDePedidos { get; set; }

    public virtual DbSet<DetallesDeReservas> DetallesDeReservas { get; set; }

    public virtual DbSet<DetallesDeVentasDeProductos> DetallesDeVentasDeProductos { get; set; }

    public virtual DbSet<DiasDeSemanas> DiasDeSemanas { get; set; }

    public virtual DbSet<Documentaciones> Documentaciones { get; set; }

    public virtual DbSet<Empleados> Empleados { get; set; }

    public virtual DbSet<EmpleadosPuestos> EmpleadosPuestos { get; set; }

    public virtual DbSet<Equipajes> Equipajes { get; set; }

    public virtual DbSet<Escalas> Escalas { get; set; }

    public virtual DbSet<Estacionamientos> Estacionamientos { get; set; }

    public virtual DbSet<Estados> Estados { get; set; }

    public virtual DbSet<Facturas> Facturas { get; set; }

    public virtual DbSet<FiltrosDeSeguridad> FiltrosDeSeguridad { get; set; }

    public virtual DbSet<Horarios> Horarios { get; set; }

    public virtual DbSet<HorariosDias> HorariosDias { get; set; }

    public virtual DbSet<IdentificacionesDePasajeros> IdentificacionesDePasajeros { get; set; }

    public virtual DbSet<Impuestos> Impuestos { get; set; }

    public virtual DbSet<ImpuestosDeDetallesDeFacturas> ImpuestosDeDetallesDeFacturas { get; set; }

    public virtual DbSet<LineasTelefonicas> LineasTelefonicas { get; set; }

    public virtual DbSet<Llamadas> Llamadas { get; set; }

    public virtual DbSet<Migraciones> Migraciones { get; set; }

    public virtual DbSet<Monedas> Monedas { get; set; }

    public virtual DbSet<MotivosDeViajes> MotivosDeViajes { get; set; }

    public virtual DbSet<NotasDeCreditos> NotasDeCreditos { get; set; }

    public virtual DbSet<OperacionesDeAerolineasEnTerminales> OperacionesDeAerolineasEnTerminales { get; set; }

    public virtual DbSet<Pagos> Pagos { get; set; }

    public virtual DbSet<Paises> Paises { get; set; }

    public virtual DbSet<PaquetesDeViajes> PaquetesDeViajes { get; set; }

    public virtual DbSet<ParadasDeTransportes> ParadasDeTransportes { get; set; }

    public virtual DbSet<Pasajeros> Pasajeros { get; set; }

    public virtual DbSet<Permisos> Permisos { get; set; }

    public virtual DbSet<Pistas> Pistas { get; set; }

    public virtual DbSet<PoliticasDeAccesos> PoliticasDeAccesos { get; set; }

    public virtual DbSet<PolizasDeSeguros> PolizasDeSeguros { get; set; }

    public virtual DbSet<Productos> Productos { get; set; }

    public virtual DbSet<Proveedores> Proveedores { get; set; }

    public virtual DbSet<Puertas> Puertas { get; set; }

    public virtual DbSet<Puestos> Puestos { get; set; }

    public virtual DbSet<PuntosDeAcceso> PuntosDeAcceso { get; set; }

    public virtual DbSet<RedesDeInternet> RedesDeInternet { get; set; }

    public virtual DbSet<RegistrosDeAccesos> RegistrosDeAccesos { get; set; }

    public virtual DbSet<ReservasDeAgencias> ReservasDeAgencias { get; set; }

    public virtual DbSet<ReservasDeEstacionamientos> ReservasDeEstacionamientos { get; set; }

    public virtual DbSet<ReservasDeTransportes> ReservasDeTransportes { get; set; }

    public virtual DbSet<Roles> Roles { get; set; }

    public virtual DbSet<RutasDeTransportes> RutasDeTransportes { get; set; }

    public virtual DbSet<Salas> Salas { get; set; }

    public virtual DbSet<ServiciosDeTransportes> ServiciosDeTransportes { get; set; }

    public virtual DbSet<SesionesDeInternet> SesionesDeInternet { get; set; }

    public virtual DbSet<Sucursales> Sucursales { get; set; }

    public virtual DbSet<TarifasDeEstacionamientos> TarifasDeEstacionamientos { get; set; }

    public virtual DbSet<TarifasDeTransportes> TarifasDeTransportes { get; set; }

    public virtual DbSet<TarifasDeVuelos> TarifasDeVuelos { get; set; }

    public virtual DbSet<Telefonos> Telefonos { get; set; }

    public virtual DbSet<Terminales> Terminales { get; set; }

    public virtual DbSet<Tiendas> Tiendas { get; set; }

    public virtual DbSet<TiposDeAseguradoras> TiposDeAseguradoras { get; set; }

    public virtual DbSet<TiposDeAsientos> TiposDeAsientos { get; set; }

    public virtual DbSet<TiposDeCheckIns> TiposDeCheckIns { get; set; }

    public virtual DbSet<TiposDeClientes> TiposDeClientes { get; set; }

    public virtual DbSet<TiposDeDocumentaciones> TiposDeDocumentaciones { get; set; }

    public virtual DbSet<TiposDeEquipajes> TiposDeEquipajes { get; set; }

    public virtual DbSet<TiposDeEstacionamientos> TiposDeEstacionamientos { get; set; }

    public virtual DbSet<TiposDeIdentificaciones> TiposDeIdentificaciones { get; set; }

    public virtual DbSet<TiposDePagos> TiposDePagos { get; set; }

    public virtual DbSet<TiposDeProductos> TiposDeProductos { get; set; }

    public virtual DbSet<TiposDeProveedores> TiposDeProveedores { get; set; }

    public virtual DbSet<TiposDeTiendas> TiposDeTiendas { get; set; }

    public virtual DbSet<TiposDeTransportes> TiposDeTransportes { get; set; }

    public virtual DbSet<Transportes> Transportes { get; set; }

    public virtual DbSet<Tripulaciones> Tripulaciones { get; set; }

    public virtual DbSet<UsosDeEstacionamientos> UsosDeEstacionamientos { get; set; }

    public virtual DbSet<Usuarios> Usuarios { get; set; }

    public virtual DbSet<Ventas> Ventas { get; set; }

    public virtual DbSet<VentasDeBoletos> VentasDeBoletos { get; set; }

    public virtual DbSet<VentasDeProductos> VentasDeProductos { get; set; }

    public virtual DbSet<Vuelos> Vuelos { get; set; }

    public virtual DbSet<ZonasRestringidas> ZonasRestringidas { get; set; }

    public virtual DbSet<vAsientosConComponentes> vAsientosConComponentes { get; set; }

    public virtual DbSet<vBoletosConContexto> vBoletosConContexto { get; set; }

    public virtual DbSet<vCheckInsConContexto> vCheckInsConContexto { get; set; }

    public virtual DbSet<vComisionesConImportes> vComisionesConImportes { get; set; }

    public virtual DbSet<vComprasConTotales> vComprasConTotales { get; set; }

    public virtual DbSet<vDocumentacionesConContexto> vDocumentacionesConContexto { get; set; }

    public virtual DbSet<vEquipajesConContexto> vEquipajesConContexto { get; set; }

    public virtual DbSet<vHorariosConCruce> vHorariosConCruce { get; set; }

    public virtual DbSet<vImportesDeDetallesDeFacturas> vImportesDeDetallesDeFacturas { get; set; }

    public virtual DbSet<vImportesDeImpuestos> vImportesDeImpuestos { get; set; }

    public virtual DbSet<vNotasDeCreditosConTotales> vNotasDeCreditosConTotales { get; set; }

    public virtual DbSet<vReservasDeAgenciasConTotales> vReservasDeAgenciasConTotales { get; set; }

    public virtual DbSet<vReservasDeEstacionamientosConTotales> vReservasDeEstacionamientosConTotales { get; set; }

    public virtual DbSet<vReservasDeTransportesConTotales> vReservasDeTransportesConTotales { get; set; }

    public virtual DbSet<vTotalesDeFacturas> vTotalesDeFacturas { get; set; }

    public virtual DbSet<vVentasFacturadas> vVentasFacturadas { get; set; }

    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        modelBuilder.Entity<AbonosDeEstacionamientos>(entity =>
        {
            entity.HasKey(e => e.IdAbonoEstacionamiento).HasName("PK__AbonosDe__A3CC8D79184347D0");

            entity.HasIndex(e => e.NumeroAbono, "UQ__AbonosDe__361DD5D669364A5B").IsUnique();

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.Importe).HasColumnType("decimal(19, 4)");
            entity.Property(e => e.NumeroAbono)
                .HasMaxLength(40)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.AbonosDeEstacionamientosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__AbonosDeE__Cread__24D2692A");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.AbonosDeEstacionamientosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__AbonosDeE__Elimi__26BAB19C");

            entity.HasOne(d => d.IdEstacionamientoNavigation).WithMany(p => p.AbonosDeEstacionamientos)
                .HasForeignKey(d => d.IdEstacionamiento)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__AbonosDeE__IdEst__338A9CD5");

            entity.HasOne(d => d.IdMonedaNavigation).WithMany(p => p.AbonosDeEstacionamientos)
                .HasForeignKey(d => d.IdMoneda)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__AbonosDeE__IdMon__347EC10E");

            entity.HasOne(d => d.IdPasajeroNavigation).WithMany(p => p.AbonosDeEstacionamientos)
                .HasForeignKey(d => d.IdPasajero)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__AbonosDeE__IdPas__3296789C");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.AbonosDeEstacionamientosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__AbonosDeE__Modif__25C68D63");
        });

        modelBuilder.Entity<AccesosDeEstacionamientos>(entity =>
        {
            entity.HasKey(e => e.IdAccesoEstacionamiento).HasName("PK__AccesosD__E7330FFA5C9B18B1");

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.Nombre)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.TipoAcceso)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.Ubicacion)
                .HasMaxLength(160)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.AccesosDeEstacionamientosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__AccesosDe__Cread__2A8B4280");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.AccesosDeEstacionamientosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__AccesosDe__Elimi__2C738AF2");

            entity.HasOne(d => d.IdEstacionamientoNavigation).WithMany(p => p.AccesosDeEstacionamientos)
                .HasForeignKey(d => d.IdEstacionamiento)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__AccesosDe__IdEst__375B2DB9");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.AccesosDeEstacionamientosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__AccesosDe__Modif__2B7F66B9");
        });

        modelBuilder.Entity<Aduanas>(entity =>
        {
            entity.HasKey(e => e.IdAduana).HasName("PK__Aduanas__4966A5A7888F4BB8");

            entity.Property(e => e.DeclaracionAduanera)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.HorarioAtencion)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.Nombre)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.Ubicacion)
                .HasMaxLength(160)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.AduanasCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Aduanas__CreadoP__1C3D2329");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.AduanasEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__Aduanas__Elimina__1E256B9B");

            entity.HasOne(d => d.IdTerminalNavigation).WithMany(p => p.Aduanas)
                .HasForeignKey(d => d.IdTerminal)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Aduanas__IdTermi__2CDD9F46");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.AduanasModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__Aduanas__Modific__1D314762");
        });

        modelBuilder.Entity<Aerolineas>(entity =>
        {
            entity.HasKey(e => e.IdAerolinea).HasName("PK__Aeroline__FE89E8DFAA8125DC");

            entity.HasIndex(e => e.CodigoIATA, "UQ__Aeroline__B84809287EB9B659").IsUnique();

            entity.HasIndex(e => e.CodigoICAO, "UQ__Aeroline__BAD50346812AF8E4").IsUnique();

            entity.Property(e => e.CodigoIATA)
                .HasMaxLength(2)
                .IsUnicode(false)
                .IsFixedLength();
            entity.Property(e => e.CodigoICAO)
                .HasMaxLength(3)
                .IsUnicode(false)
                .IsFixedLength();
            entity.Property(e => e.Correo)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.Nombre)
                .HasMaxLength(140)
                .IsUnicode(false);
            entity.Property(e => e.Telefono)
                .HasMaxLength(25)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.AerolineasCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Aerolinea__Cread__5D4BCC77");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.AerolineasEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__Aerolinea__Elimi__5F3414E9");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.AerolineasModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__Aerolinea__Modif__5E3FF0B0");
        });

        modelBuilder.Entity<Aeropuertos>(entity =>
        {
            entity.HasKey(e => e.IdAeropuerto).HasName("PK__Aeropuer__02A32F692E8E0DDE");

            entity.HasIndex(e => e.CodigoIATA, "UQ__Aeropuer__B84809283A0C2E10").IsUnique();

            entity.HasIndex(e => e.CodigoICAO, "UQ__Aeropuer__BAD50346F59F1213").IsUnique();

            entity.Property(e => e.CodigoIATA)
                .HasMaxLength(3)
                .IsUnicode(false)
                .IsFixedLength();
            entity.Property(e => e.CodigoICAO)
                .HasMaxLength(4)
                .IsUnicode(false)
                .IsFixedLength();
            entity.Property(e => e.Direccion)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.Nombre)
                .HasMaxLength(160)
                .IsUnicode(false);
            entity.Property(e => e.Telefono)
                .HasMaxLength(25)
                .IsUnicode(false);
            entity.Property(e => e.ZonaHoraria)
                .HasMaxLength(80)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.AeropuertosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Aeropuert__Cread__26EFBBC6");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.AeropuertosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__Aeropuert__Elimi__28D80438");

            entity.HasOne(d => d.IdCiudadNavigation).WithMany(p => p.Aeropuertos)
                .HasForeignKey(d => d.IdCiudad)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Aeropuert__IdCiu__7F16D496");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.AeropuertosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__Aeropuert__Modif__27E3DFFF");
        });

        modelBuilder.Entity<AgenciasDeViajes>(entity =>
        {
            entity.HasKey(e => e.IdAgenciaViaje).HasName("PK__Agencias__483023062F4AF0F9");

            entity.Property(e => e.Correo)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.Direccion)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.Nombre)
                .HasMaxLength(160)
                .IsUnicode(false);
            entity.Property(e => e.RFC)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.Telefono)
                .HasMaxLength(25)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.AgenciasDeViajesCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__AgenciasD__Cread__444B1483");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.AgenciasDeViajesEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__AgenciasD__Elimi__46335CF5");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.AgenciasDeViajesModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__AgenciasD__Modif__453F38BC");
        });

        modelBuilder.Entity<AgentesDeViajes>(entity =>
        {
            entity.HasKey(e => e.IdAgenteViaje).HasName("PK__AgentesD__F8B3F05234F4AD1B");

            entity.Property(e => e.Correo)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.NombreCompleto)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.Telefono)
                .HasMaxLength(25)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.AgentesDeViajesCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__AgentesDe__Cread__4A03EDD9");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.AgentesDeViajesEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__AgentesDe__Elimi__4BEC364B");

            entity.HasOne(d => d.IdSucursalNavigation).WithMany(p => p.AgentesDeViajes)
                .HasForeignKey(d => d.IdSucursal)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__AgentesDe__IdSuc__47919582");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.AgentesDeViajesModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__AgentesDe__Modif__4AF81212");
        });

        modelBuilder.Entity<Aseguradoras>(entity =>
        {
            entity.HasKey(e => e.IdAseguradora).HasName("PK__Asegurad__8FA1C59755FCA663");

            entity.Property(e => e.Correo)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.Direccion)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.Nombre)
                .HasMaxLength(160)
                .IsUnicode(false);
            entity.Property(e => e.Telefono)
                .HasMaxLength(25)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.AseguradorasCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Asegurado__Cread__0DEF03D2");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.AseguradorasEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__Asegurado__Elimi__0FD74C44");

            entity.HasOne(d => d.IdTipoAseguradoraNavigation).WithMany(p => p.Aseguradoras)
                .HasForeignKey(d => d.IdTipoAseguradora)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Asegurado__IdTip__216BEC9A");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.AseguradorasModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__Asegurado__Modif__0EE3280B");
        });

        modelBuilder.Entity<Asientos>(entity =>
        {
            entity.HasKey(e => e.IdAsiento).HasName("PK__Asientos__F5678721D697C579");

            entity.ToTable(tb => tb.HasTrigger("TR_NF_Asientos"));

            entity.HasIndex(e => new { e.IdAvion, e.Numero }, "Asientos_index_9").IsUnique();

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.Numero)
                .HasMaxLength(10)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.AsientosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Asientos__Creado__65E11278");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.AsientosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__Asientos__Elimin__67C95AEA");

            entity.HasOne(d => d.IdAvionNavigation).WithMany(p => p.Asientos)
                .HasForeignKey(d => d.IdAvion)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Asientos__IdAvio__06B7F65E");

            entity.HasOne(d => d.IdClaseVueloNavigation).WithMany(p => p.Asientos)
                .HasForeignKey(d => d.IdClaseVuelo)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Asientos__IdClas__08A03ED0");

            entity.HasOne(d => d.IdTipoAsientoNavigation).WithMany(p => p.Asientos)
                .HasForeignKey(d => d.IdTipoAsiento)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Asientos__IdTipo__07AC1A97");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.AsientosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__Asientos__Modifi__66D536B1");
        });

        modelBuilder.Entity<AsignacionesDePuertas>(entity =>
        {
            entity.HasKey(e => e.IdAsignacionPuerta).HasName("PK__Asignaci__4E5A8EA8A67BDA9A");

            entity.ToTable(tb => tb.HasTrigger("TR_NF_AsignacionesDePuertas"));

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.MotivoCambio)
                .HasMaxLength(250)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.AsignacionesDePuertasCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Asignacio__Cread__7152C524");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.AsignacionesDePuertasEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__Asignacio__Elimi__733B0D96");

            entity.HasOne(d => d.IdPuertaNavigation).WithMany(p => p.AsignacionesDePuertas)
                .HasForeignKey(d => d.IdPuerta)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Asignacio__IdPue__1229A90A");

            entity.HasOne(d => d.IdVueloNavigation).WithMany(p => p.AsignacionesDePuertas)
                .HasForeignKey(d => d.IdVuelo)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Asignacio__IdVue__113584D1");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.AsignacionesDePuertasModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__Asignacio__Modif__7246E95D");
        });

        modelBuilder.Entity<AutorizacionesDeTransportes>(entity =>
        {
            entity.HasKey(e => e.IdAutorizacionTransporte).HasName("PK__Autoriza__555F03E09499B49D");

            entity.HasIndex(e => new { e.IdAeropuerto, e.NumeroAutorizacion }, "AutorizacionesDeTransportes_index_16").IsUnique();

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.NumeroAutorizacion)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.Observaciones)
                .HasMaxLength(300)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.AutorizacionesDeTransportesCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Autorizac__Cread__416EA7D8");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.AutorizacionesDeTransportesEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__Autorizac__Elimi__4356F04A");

            entity.HasOne(d => d.IdAeropuertoNavigation).WithMany(p => p.AutorizacionesDeTransportes)
                .HasForeignKey(d => d.IdAeropuerto)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Autorizac__IdAer__44B528D7");

            entity.HasOne(d => d.IdTransporteNavigation).WithMany(p => p.AutorizacionesDeTransportes)
                .HasForeignKey(d => d.IdTransporte)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Autorizac__IdTra__43C1049E");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.AutorizacionesDeTransportesModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__Autorizac__Modif__4262CC11");
        });

        modelBuilder.Entity<Aviones>(entity =>
        {
            entity.HasKey(e => e.IdAvion).HasName("PK__Aviones__5CBC7B3FF493376C");

            entity.HasIndex(e => e.Matricula, "UQ__Aviones__0FB9FB4F59E356C7").IsUnique();

            entity.Property(e => e.Descripcion)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.Matricula)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.Modelo)
                .HasMaxLength(100)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.AvionesCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Aviones__CreadoP__6304A5CD");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.AvionesEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__Aviones__Elimina__64ECEE3F");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.AvionesModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__Aviones__Modific__63F8CA06");
        });

        modelBuilder.Entity<BitacorasDeCambios>(entity =>
        {
            entity.HasKey(e => e.IdCambio).HasName("PK__Bitacora__B4BBA86E79188E41");

            entity.Property(e => e.Accion)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.FechaHoraAccion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.Motivo)
                .HasMaxLength(300)
                .IsUnicode(false);
            entity.Property(e => e.TablaAfectada)
                .HasMaxLength(128)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.BitacorasDeCambiosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Bitacoras__Cread__1B7E091A");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.BitacorasDeCambiosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__Bitacoras__Elimi__1D66518C");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.BitacorasDeCambiosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__Bitacoras__Modif__1C722D53");

            entity.HasOne(d => d.UsuarioAccionNavigation).WithMany(p => p.BitacorasDeCambiosUsuarioAccionNavigation)
                .HasForeignKey(d => d.UsuarioAccion)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Bitacoras__Usuar__7C3A67EB");
        });

        modelBuilder.Entity<Boletos>(entity =>
        {
            entity.HasKey(e => e.IdBoleto).HasName("PK__Boletos__362F6EA00B76FD63");

            entity.ToTable(tb => tb.HasTrigger("TR_NF_Boletos"));

            entity.HasIndex(e => e.CodigoBoleto, "UQ__Boletos__154EC08247410A41").IsUnique();

            entity.Property(e => e.CodigoBoleto)
                .HasMaxLength(40)
                .IsUnicode(false);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.PrecioPactado).HasColumnType("decimal(19, 4)");

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.BoletosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Boletos__CreadoP__027D5126");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.BoletosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__Boletos__Elimina__04659998");

            entity.HasOne(d => d.IdAsientoNavigation).WithMany(p => p.Boletos)
                .HasForeignKey(d => d.IdAsiento)
                .HasConstraintName("FK__Boletos__IdAsien__1BB31344");

            entity.HasOne(d => d.IdPasajeroNavigation).WithMany(p => p.Boletos)
                .HasForeignKey(d => d.IdPasajero)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Boletos__IdPasaj__18D6A699");

            entity.HasOne(d => d.IdTarifaVueloNavigation).WithMany(p => p.Boletos)
                .HasForeignKey(d => d.IdTarifaVuelo)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Boletos__IdTarif__1ABEEF0B");

            entity.HasOne(d => d.IdVentaBoletoNavigation).WithMany(p => p.Boletos)
                .HasForeignKey(d => d.IdVentaBoleto)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Boletos__IdVenta__19CACAD2");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.BoletosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__Boletos__Modific__0371755F");
        });

        modelBuilder.Entity<CheckIns>(entity =>
        {
            entity.HasKey(e => e.IdCheckIn).HasName("PK__CheckIns__0C3EEE7A8D2C40BC");

            entity.ToTable(tb => tb.HasTrigger("TR_NF_CheckIns"));

            entity.HasIndex(e => e.IdBoleto, "UQ__CheckIns__362F6EA16CB6B421").IsUnique();

            entity.HasIndex(e => e.CodigoEmbarque, "UQ__CheckIns__DE043E701B29E0DE").IsUnique();

            entity.Property(e => e.CodigoEmbarque)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.Observaciones)
                .HasMaxLength(250)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.CheckInsCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__CheckIns__Creado__0559BDD1");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.CheckInsEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__CheckIns__Elimin__07420643");

            entity.HasOne(d => d.IdBoletoNavigation).WithOne(p => p.CheckIns)
                .HasForeignKey<CheckIns>(d => d.IdBoleto)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__CheckIns__IdBole__1CA7377D");

            entity.HasOne(d => d.IdIdentificacionPasajeroNavigation).WithMany(p => p.CheckIns)
                .HasForeignKey(d => d.IdIdentificacionPasajero)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__CheckIns__IdIden__1E8F7FEF");

            entity.HasOne(d => d.IdTipoCheckInNavigation).WithMany(p => p.CheckIns)
                .HasForeignKey(d => d.IdTipoCheckIn)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__CheckIns__IdTipo__1D9B5BB6");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.CheckInsModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__CheckIns__Modifi__064DE20A");
        });

        modelBuilder.Entity<Ciudades>(entity =>
        {
            entity.HasKey(e => e.IdCiudad).HasName("PK__Ciudades__D4D3CCB08557CC84");

            entity.HasIndex(e => new { e.IdEstado, e.Nombre }, "Ciudades_index_3").IsUnique();

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.Nombre)
                .HasMaxLength(120)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.CiudadesCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Ciudades__Creado__24134F1B");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.CiudadesEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__Ciudades__Elimin__25FB978D");

            entity.HasOne(d => d.IdEstadoNavigation).WithMany(p => p.Ciudades)
                .HasForeignKey(d => d.IdEstado)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Ciudades__IdEsta__7E22B05D");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.CiudadesModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__Ciudades__Modifi__25077354");
        });

        modelBuilder.Entity<ClasesDeVuelos>(entity =>
        {
            entity.HasKey(e => e.IdClaseVuelo).HasName("PK__ClasesDe__8639412643748967");

            entity.HasIndex(e => e.Nombre, "UQ__ClasesDe__75E3EFCF37F01A81").IsUnique();

            entity.Property(e => e.Descripcion)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.Nombre)
                .HasMaxLength(80)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.ClasesDeVuelosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__ClasesDeV__Cread__3AF6B473");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.ClasesDeVuelosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__ClasesDeV__Elimi__3CDEFCE5");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.ClasesDeVuelosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__ClasesDeV__Modif__3BEAD8AC");
        });

        modelBuilder.Entity<Clientes>(entity =>
        {
            entity.HasKey(e => e.IdCliente).HasName("PK__Clientes__D5946642A98D28BD");

            entity.Property(e => e.Correo)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.NombreCompleto)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.Telefono)
                .HasMaxLength(25)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.ClientesCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Clientes__Creado__005FFE8A");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.ClientesEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__Clientes__Elimin__024846FC");

            entity.HasOne(d => d.IdDatosFiscalesNavigation).WithMany(p => p.Clientes)
                .HasForeignKey(d => d.IdDatosFiscales)
                .HasConstraintName("FK__Clientes__IdDato__6BCEF5F8");

            entity.HasOne(d => d.IdTipoClienteNavigation).WithMany(p => p.Clientes)
                .HasForeignKey(d => d.IdTipoCliente)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Clientes__IdTipo__6ADAD1BF");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.ClientesModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__Clientes__Modifi__015422C3");
        });

        modelBuilder.Entity<CodigosPostales>(entity =>
        {
            entity.HasKey(e => e.IdCodigoPostal).HasName("PK__CodigosP__4D148960744C4DE0");

            entity.HasIndex(e => new { e.IdCiudad, e.Codigo }, "CodigosPostales_index_27").IsUnique();

            entity.Property(e => e.Codigo)
                .HasMaxLength(15)
                .IsUnicode(false);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.CodigosPostalesCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__CodigosPo__Cread__4AC307E8");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.CodigosPostalesEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__CodigosPo__Elimi__4CAB505A");

            entity.HasOne(d => d.IdCiudadNavigation).WithMany(p => p.CodigosPostales)
                .HasForeignKey(d => d.IdCiudad)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__CodigosPo__IdCiu__100C566E");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.CodigosPostalesModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__CodigosPo__Modif__4BB72C21");
        });

        modelBuilder.Entity<ComisionesDeAgencias>(entity =>
        {
            entity.HasKey(e => e.IdComisionAgencia).HasName("PK__Comision__AB01F8FAFEE568CC");

            entity.Property(e => e.BaseComision).HasColumnType("decimal(19, 4)");
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.PorcentajeAplicado).HasColumnType("decimal(5, 2)");

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.ComisionesDeAgenciasCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Comisione__Cread__58520D30");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.ComisionesDeAgenciasEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__Comisione__Elimi__5A3A55A2");

            entity.HasOne(d => d.IdConvenioAgenciaAerolineaNavigation).WithMany(p => p.ComisionesDeAgencias)
                .HasForeignKey(d => d.IdConvenioAgenciaAerolinea)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Comisione__IdCon__520F23F5");

            entity.HasOne(d => d.IdVentaBoletoNavigation).WithMany(p => p.ComisionesDeAgencias)
                .HasForeignKey(d => d.IdVentaBoleto)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Comisione__IdVen__5303482E");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.ComisionesDeAgenciasModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__Comisione__Modif__59463169");
        });

        modelBuilder.Entity<ComprasDeProductos>(entity =>
        {
            entity.HasKey(e => e.IdCompraProducto).HasName("PK__ComprasD__442EED7BE8BFF7DB");

            entity.HasIndex(e => e.Folio, "UQ__ComprasD__BAB84EF7EBC92F27").IsUnique();

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.Folio)
                .HasMaxLength(40)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.ComprasDeProductosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__ComprasDe__Cread__08F5448B");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.ComprasDeProductosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__ComprasDe__Elimi__0ADD8CFD");

            entity.HasOne(d => d.IdMonedaNavigation).WithMany(p => p.ComprasDeProductos)
                .HasForeignKey(d => d.IdMoneda)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__ComprasDe__IdMon__7093AB15");

            entity.HasOne(d => d.IdProveedorNavigation).WithMany(p => p.ComprasDeProductos)
                .HasForeignKey(d => d.IdProveedor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__ComprasDe__IdPro__6F9F86DC");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.ComprasDeProductosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__ComprasDe__Modif__09E968C4");
        });

        modelBuilder.Entity<Conductores>(entity =>
        {
            entity.HasKey(e => e.IdConductor).HasName("PK__Conducto__D6D2960364535BB1");

            entity.HasIndex(e => new { e.IdPaisEmisor, e.AutoridadEmisora, e.NumeroLicencia }, "Conductores_index_14").IsUnique();

            entity.Property(e => e.AutoridadEmisora)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.NombreCompleto)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.NumeroLicencia)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.Telefono)
                .HasMaxLength(25)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.ConductoresCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Conductor__Cread__33208881");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.ConductoresEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__Conductor__Elimi__3508D0F3");

            entity.HasOne(d => d.IdPaisEmisorNavigation).WithMany(p => p.Conductores)
                .HasForeignKey(d => d.IdPaisEmisor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Conductor__IdPai__3C1FE2D6");

            entity.HasOne(d => d.IdTransporteNavigation).WithMany(p => p.Conductores)
                .HasForeignKey(d => d.IdTransporte)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Conductor__IdTra__3B2BBE9D");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.ConductoresModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__Conductor__Modif__3414ACBA");
        });

        modelBuilder.Entity<ContratosDeTelecomunicaciones>(entity =>
        {
            entity.HasKey(e => e.IdContratoTelecomunicaciones).HasName("PK__Contrato__EA8CBAB98EB183B5");

            entity.HasIndex(e => new { e.IdProveedor, e.NumeroContrato }, "ContratosDeTelecomunicaciones_index_24").IsUnique();

            entity.Property(e => e.Condiciones)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.ImporteMensual).HasColumnType("decimal(19, 4)");
            entity.Property(e => e.NumeroContrato)
                .HasMaxLength(60)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.ContratosDeTelecomunicacionesCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Contratos__Cread__25918339");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.ContratosDeTelecomunicacionesEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__Contratos__Elimi__2779CBAB");

            entity.HasOne(d => d.IdAeropuertoNavigation).WithMany(p => p.ContratosDeTelecomunicaciones)
                .HasForeignKey(d => d.IdAeropuerto)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Contratos__IdAer__7DEDA633");

            entity.HasOne(d => d.IdMonedaNavigation).WithMany(p => p.ContratosDeTelecomunicaciones)
                .HasForeignKey(d => d.IdMoneda)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Contratos__IdMon__7FD5EEA5");

            entity.HasOne(d => d.IdProveedorNavigation).WithMany(p => p.ContratosDeTelecomunicaciones)
                .HasForeignKey(d => d.IdProveedor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Contratos__IdPro__7EE1CA6C");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.ContratosDeTelecomunicacionesModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__Contratos__Modif__2685A772");
        });

        modelBuilder.Entity<ConveniosDeAgenciasConAerolineas>(entity =>
        {
            entity.HasKey(e => e.IdConvenioAgenciaAerolinea).HasName("PK__Convenio__E2ED63D5FA66355E");

            entity.Property(e => e.Condiciones)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.PorcentajeComision).HasColumnType("decimal(5, 2)");

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.ConveniosDeAgenciasConAerolineasCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Convenios__Cread__5575A085");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.ConveniosDeAgenciasConAerolineasEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__Convenios__Elimi__575DE8F7");

            entity.HasOne(d => d.IdAerolineaNavigation).WithMany(p => p.ConveniosDeAgenciasConAerolineas)
                .HasForeignKey(d => d.IdAerolinea)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Convenios__IdAer__511AFFBC");

            entity.HasOne(d => d.IdAgenciaViajeNavigation).WithMany(p => p.ConveniosDeAgenciasConAerolineas)
                .HasForeignKey(d => d.IdAgenciaViaje)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Convenios__IdAge__5026DB83");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.ConveniosDeAgenciasConAerolineasModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__Convenios__Modif__5669C4BE");
        });

        modelBuilder.Entity<ConveniosDeEstacionamientos>(entity =>
        {
            entity.HasKey(e => e.IdConvenioEstacionamiento).HasName("PK__Convenio__EC9EE04FAEAC8FC1");

            entity.Property(e => e.Condiciones)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.Contraparte)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.Nombre)
                .HasMaxLength(120)
                .IsUnicode(false);
            entity.Property(e => e.PorcentajeDescuento).HasColumnType("decimal(5, 2)");

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.ConveniosDeEstacionamientosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Convenios__Cread__2D67AF2B");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.ConveniosDeEstacionamientosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__Convenios__Elimi__2F4FF79D");

            entity.HasOne(d => d.IdEstacionamientoNavigation).WithMany(p => p.ConveniosDeEstacionamientos)
                .HasForeignKey(d => d.IdEstacionamiento)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Convenios__IdEst__384F51F2");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.ConveniosDeEstacionamientosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__Convenios__Modif__2E5BD364");
        });

        modelBuilder.Entity<ConveniosDeTransportes>(entity =>
        {
            entity.HasKey(e => e.IdConvenioTransporte).HasName("PK__Convenio__98A7E340E2051038");

            entity.Property(e => e.Condiciones)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.DescuentoPorcentaje).HasColumnType("decimal(5, 2)");
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.ConveniosDeTransportesCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Convenios__Cread__5B2E79DB");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.ConveniosDeTransportesEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__Convenios__Elimi__5D16C24D");

            entity.HasOne(d => d.IdAgenciaViajeNavigation).WithMany(p => p.ConveniosDeTransportes)
                .HasForeignKey(d => d.IdAgenciaViaje)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Convenios__IdAge__54EB90A0");

            entity.HasOne(d => d.IdTransporteNavigation).WithMany(p => p.ConveniosDeTransportes)
                .HasForeignKey(d => d.IdTransporte)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Convenios__IdTra__53F76C67");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.ConveniosDeTransportesModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__Convenios__Modif__5C229E14");
        });

        modelBuilder.Entity<CredencialesDeEmpleados>(entity =>
        {
            entity.HasKey(e => e.IdCredencialEmpleado).HasName("PK__Credenci__603B812B6B9F0BEB");

            entity.HasIndex(e => e.NumeroCredencial, "UQ__Credenci__3C78E0D487835D65").IsUnique();

            entity.HasIndex(e => e.IdEmpleado, "UQ__Credenci__CE6D8B9F1DFB0E14").IsUnique();

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.NumeroCredencial)
                .HasMaxLength(50)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.CredencialesDeEmpleadosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Credencia__Cread__74EE4BDE");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.CredencialesDeEmpleadosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__Credencia__Elimi__76D69450");

            entity.HasOne(d => d.IdEmpleadoNavigation).WithOne(p => p.CredencialesDeEmpleados)
                .HasForeignKey<CredencialesDeEmpleados>(d => d.IdEmpleado)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Credencia__IdEmp__6339AFF7");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.CredencialesDeEmpleadosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__Credencia__Modif__75E27017");
        });

        modelBuilder.Entity<DatosFiscales>(entity =>
        {
            entity.HasKey(e => e.IdDatosFiscales).HasName("PK__DatosFis__39B35C4F4F152BB0");

            entity.HasIndex(e => e.RFC, "UQ__DatosFis__CAFFA85E0A96D291").IsUnique();

            entity.Property(e => e.CodigoPostal)
                .HasMaxLength(15)
                .IsUnicode(false);
            entity.Property(e => e.CorreoFacturacion)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.DireccionFiscal)
                .HasMaxLength(300)
                .IsUnicode(false);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.RFC)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.RazonSocial)
                .HasMaxLength(200)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.DatosFiscalesCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__DatosFisc__Cread__742F31CF");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.DatosFiscalesEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__DatosFisc__Elimi__76177A41");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.DatosFiscalesModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__DatosFisc__Modif__75235608");
        });

        modelBuilder.Entity<DefinicionesDePermisos>(entity =>
        {
            entity.HasKey(e => e.IdDefinicionPermiso).HasName("PK__Definici__565FCF97FF0A9B1B");

            entity.HasIndex(e => e.Codigo, "UQ__Definici__06370DACA9B2ADCB").IsUnique();

            entity.Property(e => e.Codigo)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.Descripcion)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.Nombre)
                .HasMaxLength(100)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.DefinicionesDePermisosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Definicio__Cread__3C74E891");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.DefinicionesDePermisosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__Definicio__Elimi__3E5D3103");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.DefinicionesDePermisosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__Definicio__Modif__3D690CCA");
        });

        modelBuilder.Entity<Departamentos>(entity =>
        {
            entity.HasKey(e => e.IdDepartamento).HasName("PK__Departam__787A433D8EF6C80D");

            entity.Property(e => e.Descripcion)
                .HasMaxLength(300)
                .IsUnicode(false);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.Nombre)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.Ubicacion)
                .HasMaxLength(160)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.DepartamentosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Departame__Cread__697C9932");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.DepartamentosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__Departame__Elimi__6B64E1A4");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.DepartamentosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__Departame__Modif__6A70BD6B");
        });

        modelBuilder.Entity<DepartamentosPuestos>(entity =>
        {
            entity.HasKey(e => e.IdDepartamentoPuesto).HasName("PK__Departam__6C1F034EE38E4401");

            entity.HasIndex(e => new { e.IdDepartamento, e.IdPuesto }, "DepartamentosPuestos_index_17").IsUnique();

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.DepartamentosPuestosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Departame__Cread__6F357288");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.DepartamentosPuestosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__Departame__Elimi__711DBAFA");

            entity.HasOne(d => d.IdDepartamentoNavigation).WithMany(p => p.DepartamentosPuestos)
                .HasForeignKey(d => d.IdDepartamento)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Departame__IdDep__5F691F13");

            entity.HasOne(d => d.IdPuestoNavigation).WithMany(p => p.DepartamentosPuestos)
                .HasForeignKey(d => d.IdPuesto)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Departame__IdPue__605D434C");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.DepartamentosPuestosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__Departame__Modif__702996C1");
        });

        modelBuilder.Entity<DetallesDeCambios>(entity =>
        {
            entity.HasKey(e => e.IdDetalleCambio).HasName("PK__Detalles__06342EAC7D122EA7");

            entity.HasIndex(e => new { e.IdCambio, e.NombreColumna }, "DetallesDeCambios_index_25").IsUnique();

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.NombreColumna)
                .HasMaxLength(128)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.DetallesDeCambiosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__DetallesD__Cread__3F51553C");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.DetallesDeCambiosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__DetallesD__Elimi__41399DAE");

            entity.HasOne(d => d.IdCambioNavigation).WithMany(p => p.DetallesDeCambios)
                .HasForeignKey(d => d.IdCambio)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__DetallesD__IdCam__0C3BC58A");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.DetallesDeCambiosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__DetallesD__Modif__40457975");
        });

        modelBuilder.Entity<DetallesDeComprasDeProductos>(entity =>
        {
            entity.HasKey(e => e.IdDetalleCompraProducto).HasName("PK__Detalles__6498EB00AE443AE4");

            entity.Property(e => e.Cantidad).HasColumnType("decimal(12, 3)");
            entity.Property(e => e.CostoUnitario).HasColumnType("decimal(19, 4)");
            entity.Property(e => e.Descuento).HasColumnType("decimal(19, 4)");
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.DetallesDeComprasDeProductosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__DetallesD__Cread__0EAE1DE1");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.DetallesDeComprasDeProductosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__DetallesD__Elimi__10966653");

            entity.HasOne(d => d.IdCompraProductoNavigation).WithMany(p => p.DetallesDeComprasDeProductos)
                .HasForeignKey(d => d.IdCompraProducto)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__DetallesD__IdCom__737017C0");

            entity.HasOne(d => d.IdProductoNavigation).WithMany(p => p.DetallesDeComprasDeProductos)
                .HasForeignKey(d => d.IdProducto)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__DetallesD__IdPro__74643BF9");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.DetallesDeComprasDeProductosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__DetallesD__Modif__0FA2421A");
        });

        modelBuilder.Entity<DetallesDeFacturas>(entity =>
        {
            entity.HasKey(e => e.IdDetalleFactura).HasName("PK__Detalles__DB5F4631CE05FA25");

            entity.ToTable(tb => tb.HasTrigger("TR_NF_DetallesDeFacturas"));

            entity.HasIndex(e => new { e.IdFactura, e.NumeroLinea }, "DetallesDeFacturas_index_21").IsUnique();

            entity.Property(e => e.Cantidad).HasColumnType("decimal(12, 3)");
            entity.Property(e => e.Descripcion)
                .HasMaxLength(300)
                .IsUnicode(false);
            entity.Property(e => e.Descuento).HasColumnType("decimal(19, 4)");
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.PrecioUnitario).HasColumnType("decimal(19, 4)");

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.DetallesDeFacturasCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__DetallesD__Cread__174363E2");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.DetallesDeFacturasEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__DetallesD__Elimi__192BAC54");

            entity.HasOne(d => d.IdFacturaNavigation).WithMany(p => p.DetallesDeFacturas)
                .HasForeignKey(d => d.IdFactura)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__DetallesD__IdFac__7834CCDD");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.DetallesDeFacturasModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__DetallesD__Modif__1837881B");
        });

        modelBuilder.Entity<DetallesDeNotasDeCreditos>(entity =>
        {
            entity.HasKey(e => e.IdDetalleNotaCredito).HasName("PK__Detalles__76C655A5F9179F6F");

            entity.ToTable(tb => tb.HasTrigger("TR_NF_DetallesDeNotasDeCreditos"));

            entity.HasIndex(e => new { e.IdNotaCredito, e.IdDetalleFactura }, "DetallesDeNotasDeCreditos_index_22").IsUnique();

            entity.Property(e => e.Cantidad).HasColumnType("decimal(12, 3)");
            entity.Property(e => e.Descripcion)
                .HasMaxLength(300)
                .IsUnicode(false);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.DetallesDeNotasDeCreditosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__DetallesD__Cread__1CFC3D38");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.DetallesDeNotasDeCreditosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__DetallesD__Elimi__1EE485AA");

            entity.HasOne(d => d.IdDetalleFacturaNavigation).WithMany(p => p.DetallesDeNotasDeCreditos)
                .HasForeignKey(d => d.IdDetalleFactura)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__DetallesD__IdDet__7B113988");

            entity.HasOne(d => d.IdNotaCreditoNavigation).WithMany(p => p.DetallesDeNotasDeCreditos)
                .HasForeignKey(d => d.IdNotaCredito)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__DetallesD__IdNot__7A1D154F");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.DetallesDeNotasDeCreditosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__DetallesD__Modif__1DF06171");
        });

        modelBuilder.Entity<DetallesDePedidos>(entity =>
        {
            entity.HasKey(e => e.IdDetallePedido).HasName("PK__Detalles__48AFFD956FB6C1E9");

            entity.HasIndex(e => new { e.IdTienda, e.IdCompraProducto }, "DetallesDePedidos_index_20").IsUnique();

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.ImporteAsignado).HasColumnType("decimal(19, 4)");
            entity.Property(e => e.Observaciones)
                .HasMaxLength(300)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.DetallesDePedidosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__DetallesD__Cread__0BD1B136");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.DetallesDePedidosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__DetallesD__Elimi__0DB9F9A8");

            entity.HasOne(d => d.IdCompraProductoNavigation).WithMany(p => p.DetallesDePedidos)
                .HasForeignKey(d => d.IdCompraProducto)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__DetallesD__IdCom__727BF387");

            entity.HasOne(d => d.IdTiendaNavigation).WithMany(p => p.DetallesDePedidos)
                .HasForeignKey(d => d.IdTienda)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__DetallesD__IdTie__7187CF4E");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.DetallesDePedidosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__DetallesD__Modif__0CC5D56F");
        });

        modelBuilder.Entity<DetallesDeReservas>(entity =>
        {
            entity.HasKey(e => e.IdDetalleReserva).HasName("PK__Detalles__388ACBC77541B5B8");

            entity.Property(e => e.Descripcion)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.PrecioUnitario).HasColumnType("decimal(19, 4)");

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.DetallesDeReservasCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__DetallesD__Cread__529933DA");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.DetallesDeReservasEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__DetallesD__Elimi__54817C4C");

            entity.HasOne(d => d.IdReservaAgenciaNavigation).WithMany(p => p.DetallesDeReservas)
                .HasForeignKey(d => d.IdReservaAgencia)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__DetallesD__IdRes__4E3E9311");

            entity.HasOne(d => d.IdVueloNavigation).WithMany(p => p.DetallesDeReservas)
                .HasForeignKey(d => d.IdVuelo)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__DetallesD__IdVue__4F32B74A");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.DetallesDeReservasModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__DetallesD__Modif__538D5813");
        });

        modelBuilder.Entity<DetallesDeVentasDeProductos>(entity =>
        {
            entity.HasKey(e => e.IdDetalleVentaProducto).HasName("PK__Detalles__AFD8DFAAC4AEB055");

            entity.ToTable(tb => tb.HasTrigger("TR_NF_DetallesDeVentasDeProductos"));

            entity.Property(e => e.Cantidad).HasColumnType("decimal(12, 3)");
            entity.Property(e => e.Descuento).HasColumnType("decimal(19, 4)");
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.PrecioUnitario).HasColumnType("decimal(19, 4)");

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.DetallesDeVentasDeProductosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__DetallesD__Cread__1466F737");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.DetallesDeVentasDeProductosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__DetallesD__Elimi__164F3FA9");

            entity.HasOne(d => d.IdProductoNavigation).WithMany(p => p.DetallesDeVentasDeProductos)
                .HasForeignKey(d => d.IdProducto)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__DetallesD__IdPro__7740A8A4");

            entity.HasOne(d => d.IdVentaProductoNavigation).WithMany(p => p.DetallesDeVentasDeProductos)
                .HasForeignKey(d => d.IdVentaProducto)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__DetallesD__IdVen__764C846B");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.DetallesDeVentasDeProductosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__DetallesD__Modif__155B1B70");
        });

        modelBuilder.Entity<DiasDeSemanas>(entity =>
        {
            entity.HasKey(e => e.IdDiaSemana).HasName("PK__DiasDeSe__7A209B4E261307CF");

            entity.HasIndex(e => e.Nombre, "UQ__DiasDeSe__75E3EFCF4517695A").IsUnique();

            entity.HasIndex(e => e.Numero, "UQ__DiasDeSe__7E532BC67024AA7F").IsUnique();

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.Nombre)
                .HasMaxLength(12)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.DiasDeSemanasCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__DiasDeSem__Cread__450A2E92");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.DiasDeSemanasEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__DiasDeSem__Elimi__46F27704");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.DiasDeSemanasModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__DiasDeSem__Modif__45FE52CB");
        });

        modelBuilder.Entity<Documentaciones>(entity =>
        {
            entity.HasKey(e => e.IdDocumentacion).HasName("PK__Document__CDDA2010FA583868");

            entity.HasIndex(e => e.CodigoDocumentacion, "UQ__Document__6C3E51FFADB1CF60").IsUnique();

            entity.Property(e => e.AltoCm).HasColumnType("decimal(7, 2)");
            entity.Property(e => e.AnchoCm).HasColumnType("decimal(7, 2)");
            entity.Property(e => e.Cantidad).HasDefaultValue((short)1);
            entity.Property(e => e.CodigoDocumentacion)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.Descripcion)
                .HasMaxLength(300)
                .IsUnicode(false);
            entity.Property(e => e.EstadoRevision)
                .HasMaxLength(12)
                .IsUnicode(false)
                .HasDefaultValue("PENDIENTE");
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.LargoCm).HasColumnType("decimal(7, 2)");
            entity.Property(e => e.Observaciones)
                .HasMaxLength(400)
                .IsUnicode(false);
            entity.Property(e => e.PesoTotalKg).HasColumnType("decimal(9, 2)");

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.DocumentacionesCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Documenta__Cread__7FA0E47B");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.DocumentacionesEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__Documenta__Elimi__01892CED");

            entity.HasOne(d => d.IdBoletoNavigation).WithMany(p => p.Documentaciones)
                .HasForeignKey(d => d.IdBoleto)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Documenta__IdBol__16EE5E27");

            entity.HasOne(d => d.IdTipoDocumentacionNavigation).WithMany(p => p.Documentaciones)
                .HasForeignKey(d => d.IdTipoDocumentacion)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Documenta__IdTip__17E28260");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.DocumentacionesModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__Documenta__Modif__009508B4");
        });

        modelBuilder.Entity<Empleados>(entity =>
        {
            entity.HasKey(e => e.IdEmpleado).HasName("PK__Empleado__CE6D8B9EE4E061B8");

            entity.HasIndex(e => e.NumeroEmpleado, "UQ__Empleado__44F848FD74A09F35").IsUnique();

            entity.Property(e => e.Apellidos)
                .HasMaxLength(120)
                .IsUnicode(false);
            entity.Property(e => e.Correo)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.Nombres)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.NumeroEmpleado)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.Telefono)
                .HasMaxLength(25)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.EmpleadosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Empleados__Cread__66A02C87");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.EmpleadosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__Empleados__Elimi__688874F9");

            entity.HasOne(d => d.IdAeropuertoNavigation).WithMany(p => p.Empleados)
                .HasForeignKey(d => d.IdAeropuerto)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Empleados__IdAer__5C8CB268");

            entity.HasOne(d => d.IdHorarioNavigation).WithMany(p => p.Empleados)
                .HasForeignKey(d => d.IdHorario)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Empleados__IdHor__5D80D6A1");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.EmpleadosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__Empleados__Modif__679450C0");
        });

        modelBuilder.Entity<EmpleadosPuestos>(entity =>
        {
            entity.HasKey(e => e.IdEmpleadoPuesto).HasName("PK__Empleado__B595AF2678657A48");

            entity.HasIndex(e => new { e.IdEmpleado, e.IdPuesto, e.FechaInicio }, "EmpleadosPuestos_index_18").IsUnique();

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.EmpleadosPuestosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Empleados__Cread__7211DF33");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.EmpleadosPuestosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__Empleados__Elimi__73FA27A5");

            entity.HasOne(d => d.IdEmpleadoNavigation).WithMany(p => p.EmpleadosPuestos)
                .HasForeignKey(d => d.IdEmpleado)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Empleados__IdEmp__61516785");

            entity.HasOne(d => d.IdPuestoNavigation).WithMany(p => p.EmpleadosPuestos)
                .HasForeignKey(d => d.IdPuesto)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Empleados__IdPue__62458BBE");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.EmpleadosPuestosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__Empleados__Modif__7306036C");
        });

        modelBuilder.Entity<Equipajes>(entity =>
        {
            entity.HasKey(e => e.IdEquipaje).HasName("PK__Equipaje__B0A413229CC6224A");

            entity.HasIndex(e => e.Etiqueta, "UQ__Equipaje__27F9B01DED50808A").IsUnique();

            entity.Property(e => e.AltoCm).HasColumnType("decimal(7, 2)");
            entity.Property(e => e.AnchoCm).HasColumnType("decimal(7, 2)");
            entity.Property(e => e.Descripcion)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.Etiqueta)
                .HasMaxLength(40)
                .IsUnicode(false);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.LargoCm).HasColumnType("decimal(7, 2)");
            entity.Property(e => e.ModalidadTransporte)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.PesoKg).HasColumnType("decimal(7, 2)");

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.EquipajesCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Equipajes__Cread__7CC477D0");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.EquipajesEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__Equipajes__Elimi__7EACC042");

            entity.HasOne(d => d.IdCheckInNavigation).WithMany(p => p.Equipajes)
                .HasForeignKey(d => d.IdCheckIn)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Equipajes__IdChe__150615B5");

            entity.HasOne(d => d.IdTipoEquipajeNavigation).WithMany(p => p.Equipajes)
                .HasForeignKey(d => d.IdTipoEquipaje)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Equipajes__IdTip__15FA39EE");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.EquipajesModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__Equipajes__Modif__7DB89C09");
        });

        modelBuilder.Entity<Escalas>(entity =>
        {
            entity.HasKey(e => e.IdEscala).HasName("PK__Escalas__4D56F6D361A869B5");

            entity.HasIndex(e => new { e.IdVuelo, e.Orden }, "Escalas_index_11").IsUnique();

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.Lugar)
                .HasMaxLength(160)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.EscalasCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Escalas__CreadoP__6B99EBCE");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.EscalasEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__Escalas__Elimina__6D823440");

            entity.HasOne(d => d.IdVueloNavigation).WithMany(p => p.Escalas)
                .HasForeignKey(d => d.IdVuelo)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Escalas__IdVuelo__0E591826");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.EscalasModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__Escalas__Modific__6C8E1007");
        });

        modelBuilder.Entity<Estacionamientos>(entity =>
        {
            entity.HasKey(e => e.IdEstacionamiento).HasName("PK__Estacion__7A439E807C6A2FBD");

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.Nombre)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.Ubicacion)
                .HasMaxLength(200)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.EstacionamientosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Estaciona__Cread__1F198FD4");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.EstacionamientosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__Estaciona__Elimi__2101D846");

            entity.HasOne(d => d.IdAeropuertoNavigation).WithMany(p => p.Estacionamientos)
                .HasForeignKey(d => d.IdAeropuerto)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Estaciona__IdAer__2DD1C37F");

            entity.HasOne(d => d.IdTipoEstacionamientoNavigation).WithMany(p => p.Estacionamientos)
                .HasForeignKey(d => d.IdTipoEstacionamiento)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Estaciona__IdTip__2EC5E7B8");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.EstacionamientosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__Estaciona__Modif__200DB40D");
        });

        modelBuilder.Entity<Estados>(entity =>
        {
            entity.HasKey(e => e.IdEstado).HasName("PK__Estados__FBB0EDC1E2E9A88E");

            entity.HasIndex(e => new { e.IdPais, e.Nombre }, "Estados_index_2").IsUnique();

            entity.Property(e => e.Codigo)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.Nombre)
                .HasMaxLength(100)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.EstadosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Estados__CreadoP__2136E270");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.EstadosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__Estados__Elimina__231F2AE2");

            entity.HasOne(d => d.IdPaisNavigation).WithMany(p => p.Estados)
                .HasForeignKey(d => d.IdPais)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Estados__IdPais__7D2E8C24");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.EstadosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__Estados__Modific__222B06A9");
        });

        modelBuilder.Entity<Facturas>(entity =>
        {
            entity.HasKey(e => e.IdFactura).HasName("PK__Facturas__50E7BAF14A7D1F14");

            entity.ToTable(tb =>
                {
                    tb.HasTrigger("TR_NF_Facturas");
                    tb.HasTrigger("TR_NF_FacturasMonedaHistorica");
                });

            entity.HasIndex(e => e.Folio, "UQ__Facturas__BAB84EF7F93A6B71").IsUnique();

            entity.HasIndex(e => e.IdVenta, "UQ__Facturas__BC1240BCF65D3311").IsUnique();

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.Folio)
                .HasMaxLength(40)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.FacturasCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Facturas__Creado__168449D3");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.FacturasEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__Facturas__Elimin__186C9245");

            entity.HasOne(d => d.IdDatosFiscalesNavigation).WithMany(p => p.Facturas)
                .HasForeignKey(d => d.IdDatosFiscales)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Facturas__IdDato__2724C5F0");

            entity.HasOne(d => d.IdMonedaNavigation).WithMany(p => p.Facturas)
                .HasForeignKey(d => d.IdMoneda)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Facturas__IdMone__2818EA29");

            entity.HasOne(d => d.IdVentaNavigation).WithOne(p => p.Facturas)
                .HasForeignKey<Facturas>(d => d.IdVenta)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Facturas__IdVent__290D0E62");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.FacturasModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__Facturas__Modifi__17786E0C");
        });

        modelBuilder.Entity<FiltrosDeSeguridad>(entity =>
        {
            entity.HasKey(e => e.IdFiltroSeguridad).HasName("PK__FiltrosD__DCE5F569E4E14D50");

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.Observaciones)
                .HasMaxLength(400)
                .IsUnicode(false);
            entity.Property(e => e.Resultado)
                .HasMaxLength(40)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.FiltrosDeSeguridadCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__FiltrosDe__Cread__08362A7C");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.FiltrosDeSeguridadEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__FiltrosDe__Elimi__0A1E72EE");

            entity.HasOne(d => d.IdPasajeroNavigation).WithMany(p => p.FiltrosDeSeguridad)
                .HasForeignKey(d => d.IdPasajero)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__FiltrosDe__IdPas__1F83A428");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.FiltrosDeSeguridadModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__FiltrosDe__Modif__092A4EB5");
        });

        modelBuilder.Entity<Horarios>(entity =>
        {
            entity.HasKey(e => e.IdHorario).HasName("PK__Horarios__1539229B9715C9F3");

            entity.Property(e => e.Descripcion)
                .HasMaxLength(160)
                .IsUnicode(false);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.Nombre)
                .HasMaxLength(80)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.HorariosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Horarios__Creado__63C3BFDC");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.HorariosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__Horarios__Elimin__65AC084E");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.HorariosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__Horarios__Modifi__64B7E415");
        });

        modelBuilder.Entity<HorariosDias>(entity =>
        {
            entity.HasKey(e => e.IdHorarioDia).HasName("PK__Horarios__AD3D428EF0565212");

            entity.HasIndex(e => new { e.IdHorario, e.IdDiaSemana }, "HorariosDias_index_26").IsUnique();

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.HorariosDiasCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__HorariosD__Cread__47E69B3D");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.HorariosDiasEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__HorariosD__Elimi__49CEE3AF");

            entity.HasOne(d => d.IdDiaSemanaNavigation).WithMany(p => p.HorariosDias)
                .HasForeignKey(d => d.IdDiaSemana)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__HorariosD__IdDia__0F183235");

            entity.HasOne(d => d.IdHorarioNavigation).WithMany(p => p.HorariosDias)
                .HasForeignKey(d => d.IdHorario)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__HorariosD__IdHor__0E240DFC");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.HorariosDiasModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__HorariosD__Modif__48DABF76");
        });

        modelBuilder.Entity<IdentificacionesDePasajeros>(entity =>
        {
            entity.HasKey(e => e.IdIdentificacionPasajero).HasName("PK__Identifi__1A38B958FB2B276F");

            entity.ToTable(tb => tb.HasTrigger("TR_NF_IdentificacionesDePasajeros"));

            entity.HasIndex(e => new { e.IdTipoIdentificacion, e.IdPaisEmisor, e.AutoridadEmisora, e.NumeroIdentificacion }, "IdentificacionesDePasajeros_index_28").IsUnique();

            entity.Property(e => e.AutoridadEmisora)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.NumeroIdentificacion)
                .HasMaxLength(60)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.IdentificacionesDePasajerosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Identific__Cread__53584DE9");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.IdentificacionesDePasajerosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__Identific__Elimi__5540965B");

            entity.HasOne(d => d.IdPaisEmisorNavigation).WithMany(p => p.IdentificacionesDePasajeros)
                .HasForeignKey(d => d.IdPaisEmisor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Identific__IdPai__12E8C319");

            entity.HasOne(d => d.IdPasajeroNavigation).WithMany(p => p.IdentificacionesDePasajeros)
                .HasForeignKey(d => d.IdPasajero)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Identific__IdPas__11007AA7");

            entity.HasOne(d => d.IdTipoIdentificacionNavigation).WithMany(p => p.IdentificacionesDePasajeros)
                .HasForeignKey(d => d.IdTipoIdentificacion)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Identific__IdTip__11F49EE0");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.IdentificacionesDePasajerosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__Identific__Modif__544C7222");
        });

        modelBuilder.Entity<Impuestos>(entity =>
        {
            entity.HasKey(e => e.IdImpuesto).HasName("PK__Impuesto__A9B88928033ABD43");

            entity.Property(e => e.Descripcion)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.Nombre)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.Tasa).HasColumnType("decimal(9, 6)");

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.ImpuestosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Impuestos__Cread__1FD8A9E3");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.ImpuestosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__Impuestos__Elimi__21C0F255");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.ImpuestosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__Impuestos__Modif__20CCCE1C");
        });

        modelBuilder.Entity<ImpuestosDeDetallesDeFacturas>(entity =>
        {
            entity.HasKey(e => e.IdImpuestoDetalleFactura).HasName("PK__Impuesto__7683DC61E3974725");

            entity.HasIndex(e => new { e.IdDetalleFactura, e.IdImpuesto }, "ImpuestosDeDetallesDeFacturas_index_23").IsUnique();

            entity.Property(e => e.BaseGravable).HasColumnType("decimal(19, 4)");
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.TasaAplicada).HasColumnType("decimal(9, 6)");

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.ImpuestosDeDetallesDeFacturasCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Impuestos__Cread__22B5168E");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.ImpuestosDeDetallesDeFacturasEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__Impuestos__Elimi__249D5F00");

            entity.HasOne(d => d.IdDetalleFacturaNavigation).WithMany(p => p.ImpuestosDeDetallesDeFacturas)
                .HasForeignKey(d => d.IdDetalleFactura)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Impuestos__IdDet__7C055DC1");

            entity.HasOne(d => d.IdImpuestoNavigation).WithMany(p => p.ImpuestosDeDetallesDeFacturas)
                .HasForeignKey(d => d.IdImpuesto)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Impuestos__IdImp__7CF981FA");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.ImpuestosDeDetallesDeFacturasModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__Impuestos__Modif__23A93AC7");
        });

        modelBuilder.Entity<LineasTelefonicas>(entity =>
        {
            entity.HasKey(e => e.IdLineaTelefonica).HasName("PK__LineasTe__BDA591A871E58DFC");

            entity.HasIndex(e => e.NumeroLinea, "UQ__LineasTe__D83033CA309888B1").IsUnique();

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.NumeroLinea)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.TipoLinea)
                .HasMaxLength(40)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.LineasTelefonicasCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__LineasTel__Cread__286DEFE4");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.LineasTelefonicasEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__LineasTel__Elimi__2A563856");

            entity.HasOne(d => d.IdContratoTelecomunicacionesNavigation).WithMany(p => p.LineasTelefonicas)
                .HasForeignKey(d => d.IdContratoTelecomunicaciones)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__LineasTel__IdCon__00CA12DE");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.LineasTelefonicasModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__LineasTel__Modif__2962141D");
        });

        modelBuilder.Entity<Llamadas>(entity =>
        {
            entity.HasKey(e => e.IdLlamada).HasName("PK__Llamadas__5C4B3E235035E801");

            entity.Property(e => e.Costo).HasColumnType("decimal(19, 4)");
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.NumeroDestino)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.TipoLlamada)
                .HasMaxLength(30)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.LlamadasCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Llamadas__Creado__2E26C93A");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.LlamadasEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__Llamadas__Elimin__300F11AC");

            entity.HasOne(d => d.IdTelefonoNavigation).WithMany(p => p.Llamadas)
                .HasForeignKey(d => d.IdTelefono)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Llamadas__IdTele__049AA3C2");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.LlamadasModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__Llamadas__Modifi__2F1AED73");
        });

        modelBuilder.Entity<Migraciones>(entity =>
        {
            entity.HasKey(e => e.IdMigracion).HasName("PK__Migracio__A9D27AF5D2D61401");

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.Observaciones)
                .HasMaxLength(400)
                .IsUnicode(false);
            entity.Property(e => e.Resultado)
                .HasMaxLength(40)
                .IsUnicode(false);
            entity.Property(e => e.TipoMovimiento)
                .HasMaxLength(20)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.MigracionesCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Migracion__Cread__0B129727");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.MigracionesEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__Migracion__Elimi__0CFADF99");

            entity.HasOne(d => d.IdPasajeroNavigation).WithMany(p => p.Migraciones)
                .HasForeignKey(d => d.IdPasajero)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Migracion__IdPas__2077C861");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.MigracionesModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__Migracion__Modif__0C06BB60");
        });

        modelBuilder.Entity<Monedas>(entity =>
        {
            entity.HasKey(e => e.IdMoneda).HasName("PK__Monedas__AA690671E5C29454");

            entity.ToTable(tb => tb.HasTrigger("TR_NF_MonedasInmutables"));

            entity.HasIndex(e => e.CodigoISO3, "UQ__Monedas__BE942982C450793A").IsUnique();

            entity.Property(e => e.CodigoISO3)
                .HasMaxLength(3)
                .IsUnicode(false)
                .IsFixedLength();
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.Nombre)
                .HasMaxLength(80)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.MonedasCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Monedas__CreadoP__4D9F7493");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.MonedasEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__Monedas__Elimina__4F87BD05");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.MonedasModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__Monedas__Modific__4E9398CC");
        });

        modelBuilder.Entity<MotivosDeViajes>(entity =>
        {
            entity.HasKey(e => e.IdMotivoViaje).HasName("PK__MotivosD__940A4CC29FE2EC8C");

            entity.Property(e => e.Descripcion)
                .HasMaxLength(300)
                .IsUnicode(false);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.Motivo)
                .HasMaxLength(100)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.MotivosDeViajesCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__MotivosDe__Cread__79E80B25");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.MotivosDeViajesEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__MotivosDe__Elimi__7BD05397");

            entity.HasOne(d => d.IdPasajeroNavigation).WithMany(p => p.MotivosDeViajes)
                .HasForeignKey(d => d.IdPasajero)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__MotivosDe__IdPas__1411F17C");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.MotivosDeViajesModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__MotivosDe__Modif__7ADC2F5E");
        });

        modelBuilder.Entity<NotasDeCreditos>(entity =>
        {
            entity.HasKey(e => e.IdNotaCredito).HasName("PK__NotasDeC__B2E9DEB7302BBE52");

            entity.ToTable(tb => tb.HasTrigger("TR_NF_NotasDeCreditos"));

            entity.HasIndex(e => e.Folio, "UQ__NotasDeC__BAB84EF732D3DA46").IsUnique();

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.Folio)
                .HasMaxLength(40)
                .IsUnicode(false);
            entity.Property(e => e.Motivo)
                .HasMaxLength(300)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.NotasDeCreditosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__NotasDeCr__Cread__1A1FD08D");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.NotasDeCreditosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__NotasDeCr__Elimi__1C0818FF");

            entity.HasOne(d => d.IdFacturaNavigation).WithMany(p => p.NotasDeCreditos)
                .HasForeignKey(d => d.IdFactura)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__NotasDeCr__IdFac__7928F116");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.NotasDeCreditosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__NotasDeCr__Modif__1B13F4C6");
        });

        modelBuilder.Entity<OperacionesDeAerolineasEnTerminales>(entity =>
        {
            entity.HasKey(e => e.IdOperacion).HasName("PK__Operacio__7778456B051721E2");

            entity.HasIndex(e => new { e.IdTerminal, e.IdAerolinea, e.FechaInicio }, "OperacionesDeAerolineasEnTerminales_index_8").IsUnique();

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.OperacionesDeAerolineasEnTerminalesCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Operacion__Cread__60283922");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.OperacionesDeAerolineasEnTerminalesEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__Operacion__Elimi__62108194");

            entity.HasOne(d => d.IdAerolineaNavigation).WithMany(p => p.OperacionesDeAerolineasEnTerminales)
                .HasForeignKey(d => d.IdAerolinea)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Operacion__IdAer__05C3D225");

            entity.HasOne(d => d.IdTerminalNavigation).WithMany(p => p.OperacionesDeAerolineasEnTerminales)
                .HasForeignKey(d => d.IdTerminal)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Operacion__IdTer__04CFADEC");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.OperacionesDeAerolineasEnTerminalesModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__Operacion__Modif__611C5D5B");
        });

        modelBuilder.Entity<Pagos>(entity =>
        {
            entity.HasKey(e => e.IdPago).HasName("PK__Pagos__FC851A3A7DC63CAE");

            entity.ToTable(tb => tb.HasTrigger("TR_NF_Pagos"));

            entity.Property(e => e.EstadoPago)
                .HasMaxLength(30)
                .IsUnicode(false)
                .HasDefaultValue("REGISTRADO");
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.Monto).HasColumnType("decimal(19, 4)");
            entity.Property(e => e.Referencia)
                .HasMaxLength(100)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.PagosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Pagos__CreadoPor__13A7DD28");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.PagosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__Pagos__Eliminado__1590259A");

            entity.HasOne(d => d.IdMonedaNavigation).WithMany(p => p.Pagos)
                .HasForeignKey(d => d.IdMoneda)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Pagos__IdMoneda__2630A1B7");

            entity.HasOne(d => d.IdTipoPagoNavigation).WithMany(p => p.Pagos)
                .HasForeignKey(d => d.IdTipoPago)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Pagos__IdTipoPag__253C7D7E");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.PagosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__Pagos__Modificad__149C0161");
        });

        modelBuilder.Entity<Paises>(entity =>
        {
            entity.HasKey(e => e.IdPais).HasName("PK__Paises__FC850A7B876C4B57");

            entity.HasIndex(e => e.CodigoISO3, "UQ__Paises__BE942982209748BE").IsUnique();

            entity.HasIndex(e => e.CodigoISO2, "UQ__Paises__BE9429853AAD4C9E").IsUnique();

            entity.Property(e => e.CodigoISO2)
                .HasMaxLength(2)
                .IsUnicode(false)
                .IsFixedLength();
            entity.Property(e => e.CodigoISO3)
                .HasMaxLength(3)
                .IsUnicode(false)
                .IsFixedLength();
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.Nombre)
                .HasMaxLength(100)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.PaisesCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Paises__CreadoPo__1E5A75C5");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.PaisesEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__Paises__Eliminad__2042BE37");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.PaisesModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__Paises__Modifica__1F4E99FE");
        });

        modelBuilder.Entity<PaquetesDeViajes>(entity =>
        {
            entity.HasKey(e => e.IdPaqueteViaje).HasName("PK__Paquetes__0E33BC301189F697");

            entity.Property(e => e.Descripcion)
                .HasMaxLength(600)
                .IsUnicode(false);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.Nombre)
                .HasMaxLength(140)
                .IsUnicode(false);
            entity.Property(e => e.Precio).HasColumnType("decimal(19, 4)");

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.PaquetesDeViajesCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__PaquetesD__Cread__4CE05A84");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.PaquetesDeViajesEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__PaquetesD__Elimi__4EC8A2F6");

            entity.HasOne(d => d.IdAgenciaViajeNavigation).WithMany(p => p.PaquetesDeViajes)
                .HasForeignKey(d => d.IdAgenciaViaje)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__PaquetesD__IdAge__4885B9BB");

            entity.HasOne(d => d.IdMonedaNavigation).WithMany(p => p.PaquetesDeViajes)
                .HasForeignKey(d => d.IdMoneda)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__PaquetesD__IdMon__4979DDF4");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.PaquetesDeViajesModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__PaquetesD__Modif__4DD47EBD");
        });

        modelBuilder.Entity<ParadasDeTransportes>(entity =>
        {
            entity.HasKey(e => e.IdParadaTransporte).HasName("PK__ParadasD__C93038EEB38F76BF");

            entity.HasIndex(e => new { e.IdRutaTransporte, e.Orden }, "ParadasDeTransportes_index_15").IsUnique();

            entity.Property(e => e.Direccion)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.Nombre)
                .HasMaxLength(120)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.ParadasDeTransportesCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__ParadasDe__Cread__38D961D7");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.ParadasDeTransportesEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__ParadasDe__Elimi__3AC1AA49");

            entity.HasOne(d => d.IdCiudadNavigation).WithMany(p => p.ParadasDeTransportes)
                .HasForeignKey(d => d.IdCiudad)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__ParadasDe__IdCiu__3EFC4F81");

            entity.HasOne(d => d.IdRutaTransporteNavigation).WithMany(p => p.ParadasDeTransportes)
                .HasForeignKey(d => d.IdRutaTransporte)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__ParadasDe__IdRut__3E082B48");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.ParadasDeTransportesModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__ParadasDe__Modif__39CD8610");
        });

        modelBuilder.Entity<Pasajeros>(entity =>
        {
            entity.HasKey(e => e.IdPasajero).HasName("PK__Pasajero__78E232CBFC537A41");

            entity.Property(e => e.Apellidos)
                .HasMaxLength(120)
                .IsUnicode(false);
            entity.Property(e => e.Correo)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.Nombres)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.Telefono)
                .HasMaxLength(25)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.PasajerosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Pasajeros__Cread__770B9E7A");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.PasajerosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__Pasajeros__Elimi__78F3E6EC");

            entity.HasOne(d => d.IdDatosFiscalesNavigation).WithMany(p => p.Pasajeros)
                .HasForeignKey(d => d.IdDatosFiscales)
                .HasConstraintName("FK__Pasajeros__IdDat__131DCD43");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.PasajerosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__Pasajeros__Modif__77FFC2B3");
        });

        modelBuilder.Entity<Permisos>(entity =>
        {
            entity.HasKey(e => e.IdPermiso).HasName("PK__Permisos__0D626EC878F65961");

            entity.HasIndex(e => new { e.IdRol, e.IdDefinicionPermiso }, "Permisos_index_1").IsUnique();

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.PermisosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Permisos__Creado__18A19C6F");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.PermisosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__Permisos__Elimin__1A89E4E1");

            entity.HasOne(d => d.IdDefinicionPermisoNavigation).WithMany(p => p.Permisos)
                .HasForeignKey(d => d.IdDefinicionPermiso)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Permisos__IdDefi__7B4643B2");

            entity.HasOne(d => d.IdRolNavigation).WithMany(p => p.Permisos)
                .HasForeignKey(d => d.IdRol)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Permisos__IdRol__7A521F79");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.PermisosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__Permisos__Modifi__1995C0A8");
        });

        modelBuilder.Entity<Pistas>(entity =>
        {
            entity.HasKey(e => e.IdPista).HasName("PK__Pistas__6C55F02C9283AFF1");

            entity.HasIndex(e => new { e.IdAeropuerto, e.Codigo }, "Pistas_index_7").IsUnique();

            entity.Property(e => e.AnchoMetros).HasColumnType("decimal(7, 2)");
            entity.Property(e => e.Codigo)
                .HasMaxLength(15)
                .IsUnicode(false);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.LongitudMetros).HasColumnType("decimal(9, 2)");
            entity.Property(e => e.Superficie)
                .HasMaxLength(60)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.PistasCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Pistas__CreadoPo__32616E72");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.PistasEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__Pistas__Eliminad__3449B6E4");

            entity.HasOne(d => d.IdAeropuertoNavigation).WithMany(p => p.Pistas)
                .HasForeignKey(d => d.IdAeropuerto)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Pistas__IdAeropu__02E7657A");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.PistasModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__Pistas__Modifica__335592AB");
        });

        modelBuilder.Entity<PoliticasDeAccesos>(entity =>
        {
            entity.HasKey(e => e.IdPoliticaAcceso).HasName("PK__Politica__74E9A329EEA50F06");

            entity.ToTable(tb => tb.HasTrigger("TR_NF_PoliticasDeAccesos"));

            entity.Property(e => e.Descripcion)
                .HasMaxLength(400)
                .IsUnicode(false);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.Nombre)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.RequiereAutenticacion).HasDefaultValue(true);
            entity.Property(e => e.VelocidadMaximaMbps).HasColumnType("decimal(10, 2)");

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.PoliticasDeAccesosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Politicas__Cread__36BC0F3B");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.PoliticasDeAccesosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__Politicas__Elimi__38A457AD");

            entity.HasOne(d => d.IdRedInternetNavigation).WithMany(p => p.PoliticasDeAccesos)
                .HasForeignKey(d => d.IdRedInternet)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Politicas__IdRed__086B34A6");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.PoliticasDeAccesosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__Politicas__Modif__37B03374");
        });

        modelBuilder.Entity<PolizasDeSeguros>(entity =>
        {
            entity.HasKey(e => e.IdPolizaSeguro).HasName("PK__PolizasD__A453CDF2D1A7C0F2");

            entity.HasIndex(e => new { e.IdAseguradora, e.NumeroPoliza }, "PolizasDeSeguros_index_12").IsUnique();

            entity.Property(e => e.Cobertura)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.NumeroPoliza)
                .HasMaxLength(60)
                .IsUnicode(false);
            entity.Property(e => e.Prima).HasColumnType("decimal(19, 4)");

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.PolizasDeSegurosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__PolizasDe__Cread__10CB707D");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.PolizasDeSegurosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__PolizasDe__Elimi__12B3B8EF");

            entity.HasOne(d => d.IdAseguradoraNavigation).WithMany(p => p.PolizasDeSeguros)
                .HasForeignKey(d => d.IdAseguradora)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__PolizasDe__IdAse__2354350C");

            entity.HasOne(d => d.IdBoletoNavigation).WithMany(p => p.PolizasDeSeguros)
                .HasForeignKey(d => d.IdBoleto)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__PolizasDe__IdBol__226010D3");

            entity.HasOne(d => d.IdMonedaNavigation).WithMany(p => p.PolizasDeSeguros)
                .HasForeignKey(d => d.IdMoneda)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__PolizasDe__IdMon__24485945");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.PolizasDeSegurosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__PolizasDe__Modif__11BF94B6");
        });

        modelBuilder.Entity<Productos>(entity =>
        {
            entity.HasKey(e => e.IdProducto).HasName("PK__Producto__09889210E5040783");

            entity.HasIndex(e => e.Codigo, "UQ__Producto__06370DACE5F04F92").IsUnique();

            entity.Property(e => e.Codigo)
                .HasMaxLength(40)
                .IsUnicode(false);
            entity.Property(e => e.Descripcion)
                .HasMaxLength(300)
                .IsUnicode(false);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.Nombre)
                .HasMaxLength(140)
                .IsUnicode(false);
            entity.Property(e => e.PrecioVenta).HasColumnType("decimal(19, 4)");
            entity.Property(e => e.UnidadMedida)
                .HasMaxLength(30)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.ProductosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Productos__Cread__033C6B35");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.ProductosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__Productos__Elimi__0524B3A7");

            entity.HasOne(d => d.IdMonedaNavigation).WithMany(p => p.Productos)
                .HasForeignKey(d => d.IdMoneda)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Productos__IdMon__6DB73E6A");

            entity.HasOne(d => d.IdTipoProductoNavigation).WithMany(p => p.Productos)
                .HasForeignKey(d => d.IdTipoProducto)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Productos__IdTip__6CC31A31");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.ProductosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__Productos__Modif__04308F6E");
        });

        modelBuilder.Entity<Proveedores>(entity =>
        {
            entity.HasKey(e => e.IdProveedor).HasName("PK__Proveedo__E8B631AF85BA2D19");

            entity.Property(e => e.Correo)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.Direccion)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.RFC)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.RazonSocial)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.Telefono)
                .HasMaxLength(25)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.ProveedoresCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Proveedor__Cread__0618D7E0");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.ProveedoresEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__Proveedor__Elimi__08012052");

            entity.HasOne(d => d.IdTipoProveedorNavigation).WithMany(p => p.Proveedores)
                .HasForeignKey(d => d.IdTipoProveedor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Proveedor__IdTip__6EAB62A3");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.ProveedoresModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__Proveedor__Modif__070CFC19");
        });

        modelBuilder.Entity<Puertas>(entity =>
        {
            entity.HasKey(e => e.IdPuerta).HasName("PK__Puertas__4A275A43BA0A5BCD");

            entity.ToTable(tb => tb.HasTrigger("TR_NF_Puertas"));

            entity.HasIndex(e => new { e.IdSala, e.Codigo }, "Puertas_index_6").IsUnique();

            entity.Property(e => e.Codigo)
                .HasMaxLength(20)
                .IsUnicode(false);
            entity.Property(e => e.Descripcion)
                .HasMaxLength(200)
                .IsUnicode(false);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.PuertasCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Puertas__CreadoP__2F8501C7");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.PuertasEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__Puertas__Elimina__316D4A39");

            entity.HasOne(d => d.IdSalaNavigation).WithMany(p => p.Puertas)
                .HasForeignKey(d => d.IdSala)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Puertas__IdSala__01F34141");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.PuertasModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__Puertas__Modific__30792600");
        });

        modelBuilder.Entity<Puestos>(entity =>
        {
            entity.HasKey(e => e.IdPuesto).HasName("PK__Puestos__ADAC6B9C6051C46F");

            entity.Property(e => e.Descripcion)
                .HasMaxLength(300)
                .IsUnicode(false);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.Nombre)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.SalarioBase).HasColumnType("decimal(19, 4)");

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.PuestosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Puestos__CreadoP__6C5905DD");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.PuestosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__Puestos__Elimina__6E414E4F");

            entity.HasOne(d => d.IdMonedaNavigation).WithMany(p => p.Puestos)
                .HasForeignKey(d => d.IdMoneda)
                .HasConstraintName("FK__Puestos__IdMoned__5E74FADA");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.PuestosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__Puestos__Modific__6D4D2A16");
        });

        modelBuilder.Entity<PuntosDeAcceso>(entity =>
        {
            entity.HasKey(e => e.IdPuntoAcceso).HasName("PK__PuntosDe__5910DD635094D6C4");

            entity.ToTable(tb => tb.HasTrigger("TR_NF_PuntosDeAcceso"));

            entity.HasIndex(e => e.DireccionMAC, "UQ__PuntosDe__A06F69DBC5D10C3E").IsUnique();

            entity.Property(e => e.DireccionMAC)
                .HasMaxLength(17)
                .IsUnicode(false);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.Nombre)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.Ubicacion)
                .HasMaxLength(200)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.PuntosDeAccesoCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__PuntosDeA__Cread__33DFA290");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.PuntosDeAccesoEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__PuntosDeA__Elimi__35C7EB02");

            entity.HasOne(d => d.IdRedInternetNavigation).WithMany(p => p.PuntosDeAcceso)
                .HasForeignKey(d => d.IdRedInternet)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__PuntosDeA__IdRed__0682EC34");

            entity.HasOne(d => d.IdTerminalNavigation).WithMany(p => p.PuntosDeAcceso)
                .HasForeignKey(d => d.IdTerminal)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__PuntosDeA__IdTer__0777106D");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.PuntosDeAccesoModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__PuntosDeA__Modif__34D3C6C9");
        });

        modelBuilder.Entity<RedesDeInternet>(entity =>
        {
            entity.HasKey(e => e.IdRedInternet).HasName("PK__RedesDeI__4850A4CE259C9041");

            entity.Property(e => e.AnchoBandaMbps).HasColumnType("decimal(10, 2)");
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.Nombre)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.RangoIP)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.TipoRed)
                .HasMaxLength(20)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.RedesDeInternetCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__RedesDeIn__Cread__310335E5");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.RedesDeInternetEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__RedesDeIn__Elimi__32EB7E57");

            entity.HasOne(d => d.IdContratoTelecomunicacionesNavigation).WithMany(p => p.RedesDeInternet)
                .HasForeignKey(d => d.IdContratoTelecomunicaciones)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__RedesDeIn__IdCon__058EC7FB");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.RedesDeInternetModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__RedesDeIn__Modif__31F75A1E");
        });

        modelBuilder.Entity<RegistrosDeAccesos>(entity =>
        {
            entity.HasKey(e => e.IdRegistroAcceso).HasName("PK__Registro__74EF688107ECF9D0");

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.Resultado)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.TipoMovimiento)
                .HasMaxLength(15)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.RegistrosDeAccesosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Registros__Cread__77CAB889");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.RegistrosDeAccesosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__Registros__Elimi__79B300FB");

            entity.HasOne(d => d.IdCredencialEmpleadoNavigation).WithMany(p => p.RegistrosDeAccesos)
                .HasForeignKey(d => d.IdCredencialEmpleado)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Registros__IdCre__642DD430");

            entity.HasOne(d => d.IdZonaRestringidaNavigation).WithMany(p => p.RegistrosDeAccesos)
                .HasForeignKey(d => d.IdZonaRestringida)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Registros__IdZon__6521F869");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.RegistrosDeAccesosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__Registros__Modif__78BEDCC2");
        });

        modelBuilder.Entity<ReservasDeAgencias>(entity =>
        {
            entity.HasKey(e => e.IdReservaAgencia).HasName("PK__Reservas__8758631C16F4A31A");

            entity.ToTable(tb => tb.HasTrigger("TR_NF_ReservasDeAgencias"));

            entity.HasIndex(e => e.Folio, "UQ__Reservas__BAB84EF7D8A6108A").IsUnique();

            entity.Property(e => e.EstadoReserva)
                .HasMaxLength(30)
                .IsUnicode(false)
                .HasDefaultValue("PENDIENTE");
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.Folio)
                .HasMaxLength(40)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.ReservasDeAgenciasCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__ReservasD__Cread__4FBCC72F");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.ReservasDeAgenciasEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__ReservasD__Elimi__51A50FA1");

            entity.HasOne(d => d.IdAgenteViajeNavigation).WithMany(p => p.ReservasDeAgencias)
                .HasForeignKey(d => d.IdAgenteViaje)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__ReservasD__IdAge__4B622666");

            entity.HasOne(d => d.IdMonedaNavigation).WithMany(p => p.ReservasDeAgencias)
                .HasForeignKey(d => d.IdMoneda)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__ReservasD__IdMon__4D4A6ED8");

            entity.HasOne(d => d.IdPaqueteViajeNavigation).WithMany(p => p.ReservasDeAgencias)
                .HasForeignKey(d => d.IdPaqueteViaje)
                .HasConstraintName("FK__ReservasD__IdPaq__4C564A9F");

            entity.HasOne(d => d.IdPasajeroNavigation).WithMany(p => p.ReservasDeAgencias)
                .HasForeignKey(d => d.IdPasajero)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__ReservasD__IdPas__4A6E022D");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.ReservasDeAgenciasModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__ReservasD__Modif__50B0EB68");
        });

        modelBuilder.Entity<ReservasDeEstacionamientos>(entity =>
        {
            entity.HasKey(e => e.IdReservaEstacionamiento).HasName("PK__Reservas__765045D63BF0DE32");

            entity.ToTable(tb => tb.HasTrigger("TR_NF_ReservasDeEstacionamientos"));

            entity.Property(e => e.EstadoReserva)
                .HasMaxLength(30)
                .IsUnicode(false)
                .HasDefaultValue("PENDIENTE");
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.PrecioUnitarioPactado).HasColumnType("decimal(19, 4)");
            entity.Property(e => e.UnidadesCobradas).HasColumnType("decimal(12, 3)");

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.ReservasDeEstacionamientosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__ReservasD__Cread__60E75331");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.ReservasDeEstacionamientosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__ReservasD__Elimi__62CF9BA3");

            entity.HasOne(d => d.IdPasajeroNavigation).WithMany(p => p.ReservasDeEstacionamientos)
                .HasForeignKey(d => d.IdPasajero)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__ReservasD__IdPas__59B045BD");

            entity.HasOne(d => d.IdReservaAgenciaNavigation).WithMany(p => p.ReservasDeEstacionamientos)
                .HasForeignKey(d => d.IdReservaAgencia)
                .HasConstraintName("FK__ReservasD__IdRes__5B988E2F");

            entity.HasOne(d => d.IdTarifaEstacionamientoNavigation).WithMany(p => p.ReservasDeEstacionamientos)
                .HasForeignKey(d => d.IdTarifaEstacionamiento)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__ReservasD__IdTar__5AA469F6");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.ReservasDeEstacionamientosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__ReservasD__Modif__61DB776A");
        });

        modelBuilder.Entity<ReservasDeTransportes>(entity =>
        {
            entity.HasKey(e => e.IdReservaTransporte).HasName("PK__Reservas__00DBAA6BE895ACFE");

            entity.ToTable(tb => tb.HasTrigger("TR_NF_ReservasDeTransportes"));

            entity.Property(e => e.EstadoReserva)
                .HasMaxLength(30)
                .IsUnicode(false)
                .HasDefaultValue("PENDIENTE");
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.PrecioUnitarioPactado).HasColumnType("decimal(19, 4)");

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.ReservasDeTransportesCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__ReservasD__Cread__5E0AE686");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.ReservasDeTransportesEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__ReservasD__Elimi__5FF32EF8");

            entity.HasOne(d => d.IdPasajeroNavigation).WithMany(p => p.ReservasDeTransportes)
                .HasForeignKey(d => d.IdPasajero)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__ReservasD__IdPas__55DFB4D9");

            entity.HasOne(d => d.IdReservaAgenciaNavigation).WithMany(p => p.ReservasDeTransportes)
                .HasForeignKey(d => d.IdReservaAgencia)
                .HasConstraintName("FK__ReservasD__IdRes__58BC2184");

            entity.HasOne(d => d.IdServicioTransporteNavigation).WithMany(p => p.ReservasDeTransportes)
                .HasForeignKey(d => d.IdServicioTransporte)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__ReservasD__IdSer__56D3D912");

            entity.HasOne(d => d.IdTarifaTransporteNavigation).WithMany(p => p.ReservasDeTransportes)
                .HasForeignKey(d => d.IdTarifaTransporte)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__ReservasD__IdTar__57C7FD4B");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.ReservasDeTransportesModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__ReservasD__Modif__5EFF0ABF");
        });

        modelBuilder.Entity<Roles>(entity =>
        {
            entity.HasKey(e => e.IdRol).HasName("PK__Roles__2A49584C621ECD05");

            entity.Property(e => e.Descripcion)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.Nombre)
                .HasMaxLength(80)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.RolesCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Roles__CreadoPor__15C52FC4");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.RolesEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__Roles__Eliminado__17AD7836");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.RolesModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__Roles__Modificad__16B953FD");
        });

        modelBuilder.Entity<RutasDeTransportes>(entity =>
        {
            entity.HasKey(e => e.IdRutaTransporte).HasName("PK__RutasDeT__1AAD92F5C14A2ACC");

            entity.Property(e => e.Destino)
                .HasMaxLength(160)
                .IsUnicode(false);
            entity.Property(e => e.DistanciaKm).HasColumnType("decimal(9, 2)");
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.Nombre)
                .HasMaxLength(120)
                .IsUnicode(false);
            entity.Property(e => e.Origen)
                .HasMaxLength(160)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.RutasDeTransportesCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__RutasDeTr__Cread__35FCF52C");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.RutasDeTransportesEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__RutasDeTr__Elimi__37E53D9E");

            entity.HasOne(d => d.IdAeropuertoNavigation).WithMany(p => p.RutasDeTransportes)
                .HasForeignKey(d => d.IdAeropuerto)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__RutasDeTr__IdAer__3D14070F");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.RutasDeTransportesModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__RutasDeTr__Modif__36F11965");
        });

        modelBuilder.Entity<Salas>(entity =>
        {
            entity.HasKey(e => e.IdSala).HasName("PK__Salas__A04F9B3B429AFF75");

            entity.ToTable(tb => tb.HasTrigger("TR_NF_Salas"));

            entity.HasIndex(e => new { e.IdTerminal, e.Nombre }, "Salas_index_5").IsUnique();

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.Nombre)
                .HasMaxLength(60)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.SalasCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Salas__CreadoPor__2CA8951C");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.SalasEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__Salas__Eliminado__2E90DD8E");

            entity.HasOne(d => d.IdTerminalNavigation).WithMany(p => p.Salas)
                .HasForeignKey(d => d.IdTerminal)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Salas__IdTermina__00FF1D08");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.SalasModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__Salas__Modificad__2D9CB955");
        });

        modelBuilder.Entity<ServiciosDeTransportes>(entity =>
        {
            entity.HasKey(e => e.IdServicioTransporte).HasName("PK__Servicio__9F77492B7B2A3DD9");

            entity.ToTable(tb => tb.HasTrigger("TR_NF_ServiciosDeTransportes"));

            entity.Property(e => e.EstadoServicio)
                .HasMaxLength(30)
                .IsUnicode(false)
                .HasDefaultValue("PROGRAMADO");
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.Observaciones)
                .HasMaxLength(300)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.ServiciosDeTransportesCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Servicios__Cread__3E923B2D");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.ServiciosDeTransportesEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__Servicios__Elimi__407A839F");

            entity.HasOne(d => d.IdRutaTransporteNavigation).WithMany(p => p.ServiciosDeTransportes)
                .HasForeignKey(d => d.IdRutaTransporte)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Servicios__IdRut__42CCE065");

            entity.HasOne(d => d.IdTransporteNavigation).WithMany(p => p.ServiciosDeTransportes)
                .HasForeignKey(d => d.IdTransporte)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Servicios__IdTra__41D8BC2C");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.ServiciosDeTransportesModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__Servicios__Modif__3F865F66");
        });

        modelBuilder.Entity<SesionesDeInternet>(entity =>
        {
            entity.HasKey(e => e.IdSesionInternet).HasName("PK__Sesiones__DE3A0D8ADA8C3408");

            entity.ToTable(tb => tb.HasTrigger("TR_NF_SesionesDeInternet"));

            entity.Property(e => e.ConsumoMB).HasColumnType("decimal(14, 3)");
            entity.Property(e => e.DireccionIP)
                .HasMaxLength(45)
                .IsUnicode(false);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.MACDispositivo)
                .HasMaxLength(17)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.SesionesDeInternetCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__SesionesD__Cread__39987BE6");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.SesionesDeInternetEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__SesionesD__Elimi__3B80C458");

            entity.HasOne(d => d.IdClienteNavigation).WithMany(p => p.SesionesDeInternet)
                .HasForeignKey(d => d.IdCliente)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__SesionesD__IdCli__095F58DF");

            entity.HasOne(d => d.IdPoliticaAccesoNavigation).WithMany(p => p.SesionesDeInternet)
                .HasForeignKey(d => d.IdPoliticaAcceso)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__SesionesD__IdPol__0B47A151");

            entity.HasOne(d => d.IdPuntoAccesoNavigation).WithMany(p => p.SesionesDeInternet)
                .HasForeignKey(d => d.IdPuntoAcceso)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__SesionesD__IdPun__0A537D18");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.SesionesDeInternetModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__SesionesD__Modif__3A8CA01F");
        });

        modelBuilder.Entity<Sucursales>(entity =>
        {
            entity.HasKey(e => e.IdSucursal).HasName("PK__Sucursal__BFB6CD992F55AE32");

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.Nombre)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.Telefono)
                .HasMaxLength(25)
                .IsUnicode(false);
            entity.Property(e => e.Ubicacion)
                .HasMaxLength(200)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.SucursalesCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Sucursale__Cread__4727812E");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.SucursalesEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__Sucursale__Elimi__490FC9A0");

            entity.HasOne(d => d.IdAeropuertoNavigation).WithMany(p => p.Sucursales)
                .HasForeignKey(d => d.IdAeropuerto)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Sucursale__IdAer__469D7149");

            entity.HasOne(d => d.IdAgenciaViajeNavigation).WithMany(p => p.Sucursales)
                .HasForeignKey(d => d.IdAgenciaViaje)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Sucursale__IdAge__45A94D10");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.SucursalesModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__Sucursale__Modif__481BA567");
        });

        modelBuilder.Entity<TarifasDeEstacionamientos>(entity =>
        {
            entity.HasKey(e => e.IdTarifaEstacionamiento).HasName("PK__TarifasD__EB9C93E851646820");

            entity.ToTable(tb =>
                {
                    tb.HasTrigger("TR_NF_TarifasDeEstacionamientos");
                    tb.HasTrigger("TR_NF_TarifasEstMoneda");
                });

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.Importe).HasColumnType("decimal(19, 4)");
            entity.Property(e => e.Nombre)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.UnidadCobro)
                .HasMaxLength(20)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.TarifasDeEstacionamientosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__TarifasDe__Cread__27AED5D5");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.TarifasDeEstacionamientosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__TarifasDe__Elimi__29971E47");

            entity.HasOne(d => d.IdEstacionamientoNavigation).WithMany(p => p.TarifasDeEstacionamientos)
                .HasForeignKey(d => d.IdEstacionamiento)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__TarifasDe__IdEst__3572E547");

            entity.HasOne(d => d.IdMonedaNavigation).WithMany(p => p.TarifasDeEstacionamientos)
                .HasForeignKey(d => d.IdMoneda)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__TarifasDe__IdMon__36670980");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.TarifasDeEstacionamientosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__TarifasDe__Modif__28A2FA0E");
        });

        modelBuilder.Entity<TarifasDeTransportes>(entity =>
        {
            entity.HasKey(e => e.IdTarifaTransporte).HasName("PK__TarifasD__CB2944B8ED669914");

            entity.ToTable(tb =>
                {
                    tb.HasTrigger("TR_NF_TarifasDeTransportes");
                    tb.HasTrigger("TR_NF_TarifasTransMoneda");
                });

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.Nombre)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.Precio).HasColumnType("decimal(19, 4)");

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.TarifasDeTransportesCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__TarifasDe__Cread__3BB5CE82");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.TarifasDeTransportesEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__TarifasDe__Elimi__3D9E16F4");

            entity.HasOne(d => d.IdMonedaNavigation).WithMany(p => p.TarifasDeTransportes)
                .HasForeignKey(d => d.IdMoneda)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__TarifasDe__IdMon__40E497F3");

            entity.HasOne(d => d.IdRutaTransporteNavigation).WithMany(p => p.TarifasDeTransportes)
                .HasForeignKey(d => d.IdRutaTransporte)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__TarifasDe__IdRut__3FF073BA");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.TarifasDeTransportesModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__TarifasDe__Modif__3CA9F2BB");
        });

        modelBuilder.Entity<TarifasDeVuelos>(entity =>
        {
            entity.HasKey(e => e.IdTarifaVuelo).HasName("PK__TarifasD__0119F9815087D8CB");

            entity.ToTable(tb => tb.HasTrigger("TR_NF_TarifasDeVuelos"));

            entity.Property(e => e.Condiciones)
                .HasMaxLength(500)
                .IsUnicode(false);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.Nombre)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.PrecioReferencia).HasColumnType("decimal(19, 4)");

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.TarifasDeVuelosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__TarifasDe__Cread__6E765879");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.TarifasDeVuelosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__TarifasDe__Elimi__705EA0EB");

            entity.HasOne(d => d.IdMonedaNavigation).WithMany(p => p.TarifasDeVuelos)
                .HasForeignKey(d => d.IdMoneda)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__TarifasDe__IdMon__10416098");

            entity.HasOne(d => d.IdVueloNavigation).WithMany(p => p.TarifasDeVuelos)
                .HasForeignKey(d => d.IdVuelo)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__TarifasDe__IdVue__0F4D3C5F");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.TarifasDeVuelosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__TarifasDe__Modif__6F6A7CB2");
        });

        modelBuilder.Entity<Telefonos>(entity =>
        {
            entity.HasKey(e => e.IdTelefono).HasName("PK__Telefono__9B8AC753C0CF5083");

            entity.HasIndex(e => e.NumeroInventario, "UQ__Telefono__6C2DC59C9CB34DAE").IsUnique();

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.Extension)
                .HasMaxLength(15)
                .IsUnicode(false);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.MarcaModelo)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.NumeroInventario)
                .HasMaxLength(40)
                .IsUnicode(false);
            entity.Property(e => e.Ubicacion)
                .HasMaxLength(180)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.TelefonosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Telefonos__Cread__2B4A5C8F");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.TelefonosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__Telefonos__Elimi__2D32A501");

            entity.HasOne(d => d.IdDepartamentoNavigation).WithMany(p => p.Telefonos)
                .HasForeignKey(d => d.IdDepartamento)
                .HasConstraintName("FK__Telefonos__IdDep__03A67F89");

            entity.HasOne(d => d.IdLineaTelefonicaNavigation).WithMany(p => p.Telefonos)
                .HasForeignKey(d => d.IdLineaTelefonica)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Telefonos__IdLin__01BE3717");

            entity.HasOne(d => d.IdTerminalNavigation).WithMany(p => p.Telefonos)
                .HasForeignKey(d => d.IdTerminal)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Telefonos__IdTer__02B25B50");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.TelefonosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__Telefonos__Modif__2C3E80C8");
        });

        modelBuilder.Entity<Terminales>(entity =>
        {
            entity.HasKey(e => e.IdTerminal).HasName("PK__Terminal__D9005501419060A1");

            entity.ToTable(tb => tb.HasTrigger("TR_NF_Terminales"));

            entity.HasIndex(e => new { e.IdAeropuerto, e.Nombre }, "Terminales_index_4").IsUnique();

            entity.Property(e => e.Descripcion)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.Nombre)
                .HasMaxLength(80)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.TerminalesCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Terminale__Cread__29CC2871");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.TerminalesEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__Terminale__Elimi__2BB470E3");

            entity.HasOne(d => d.IdAeropuertoNavigation).WithMany(p => p.Terminales)
                .HasForeignKey(d => d.IdAeropuerto)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Terminale__IdAer__000AF8CF");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.TerminalesModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__Terminale__Modif__2AC04CAA");
        });

        modelBuilder.Entity<Tiendas>(entity =>
        {
            entity.HasKey(e => e.IdTienda).HasName("PK__Tiendas__5A1EB96B15B70C92");

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.Nombre)
                .HasMaxLength(140)
                .IsUnicode(false);
            entity.Property(e => e.NumeroLocal)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.Telefono)
                .HasMaxLength(25)
                .IsUnicode(false);
            entity.Property(e => e.Ubicacion)
                .HasMaxLength(200)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.TiendasCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Tiendas__CreadoP__7D8391DF");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.TiendasEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__Tiendas__Elimina__7F6BDA51");

            entity.HasOne(d => d.IdAeropuertoNavigation).WithMany(p => p.Tiendas)
                .HasForeignKey(d => d.IdAeropuerto)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Tiendas__IdAerop__67FE6514");

            entity.HasOne(d => d.IdEmpleadoResponsableNavigation).WithMany(p => p.Tiendas)
                .HasForeignKey(d => d.IdEmpleadoResponsable)
                .HasConstraintName("FK__Tiendas__IdEmple__69E6AD86");

            entity.HasOne(d => d.IdTipoTiendaNavigation).WithMany(p => p.Tiendas)
                .HasForeignKey(d => d.IdTipoTienda)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Tiendas__IdTipoT__68F2894D");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.TiendasModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__Tiendas__Modific__7E77B618");
        });

        modelBuilder.Entity<TiposDeAseguradoras>(entity =>
        {
            entity.HasKey(e => e.IdTipoAseguradora).HasName("PK__TiposDeA__BC16EA8AAE993319");

            entity.HasIndex(e => e.Nombre, "UQ__TiposDeA__75E3EFCFB1ADB979").IsUnique();

            entity.Property(e => e.Descripcion)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.Nombre)
                .HasMaxLength(80)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.TiposDeAseguradorasCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__TiposDeAs__Cread__4944D3CA");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.TiposDeAseguradorasEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__TiposDeAs__Elimi__4B2D1C3C");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.TiposDeAseguradorasModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__TiposDeAs__Modif__4A38F803");
        });

        modelBuilder.Entity<TiposDeAsientos>(entity =>
        {
            entity.HasKey(e => e.IdTipoAsiento).HasName("PK__TiposDeA__8820FB4000B7A182");

            entity.HasIndex(e => e.Nombre, "UQ__TiposDeA__75E3EFCFAF2CF428").IsUnique();

            entity.Property(e => e.Descripcion)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.Nombre)
                .HasMaxLength(80)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.TiposDeAsientosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__TiposDeAs__Cread__381A47C8");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.TiposDeAsientosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__TiposDeAs__Elimi__3A02903A");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.TiposDeAsientosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__TiposDeAs__Modif__390E6C01");
        });

        modelBuilder.Entity<TiposDeCheckIns>(entity =>
        {
            entity.HasKey(e => e.IdTipoCheckIn).HasName("PK__TiposDeC__4EFC0160019343AF");

            entity.HasIndex(e => e.Nombre, "UQ__TiposDeC__75E3EFCFECD40E98").IsUnique();

            entity.Property(e => e.Descripcion)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.Nombre)
                .HasMaxLength(80)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.TiposDeCheckInsCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__TiposDeCh__Cread__438BFA74");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.TiposDeCheckInsEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__TiposDeCh__Elimi__457442E6");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.TiposDeCheckInsModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__TiposDeCh__Modif__44801EAD");
        });

        modelBuilder.Entity<TiposDeClientes>(entity =>
        {
            entity.HasKey(e => e.IdTipoCliente).HasName("PK__TiposDeC__F173C7FA645A8E83");

            entity.HasIndex(e => e.Nombre, "UQ__TiposDeC__75E3EFCFF2EE55EB").IsUnique();

            entity.Property(e => e.Descripcion)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.Nombre)
                .HasMaxLength(80)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.TiposDeClientesCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__TiposDeCl__Cread__54B68676");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.TiposDeClientesEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__TiposDeCl__Elimi__569ECEE8");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.TiposDeClientesModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__TiposDeCl__Modif__55AAAAAF");
        });

        modelBuilder.Entity<TiposDeDocumentaciones>(entity =>
        {
            entity.HasKey(e => e.IdTipoDocumentacion).HasName("PK__TiposDeD__71C7101DA77735BF");

            entity.HasIndex(e => e.Nombre, "UQ__TiposDeD__75E3EFCF669A43C7").IsUnique();

            entity.Property(e => e.Descripcion)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.Nombre)
                .HasMaxLength(80)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.TiposDeDocumentacionesCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__TiposDeDo__Cread__40AF8DC9");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.TiposDeDocumentacionesEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__TiposDeDo__Elimi__4297D63B");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.TiposDeDocumentacionesModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__TiposDeDo__Modif__41A3B202");
        });

        modelBuilder.Entity<TiposDeEquipajes>(entity =>
        {
            entity.HasKey(e => e.IdTipoEquipaje).HasName("PK__TiposDeE__DE604B03E1642A57");

            entity.HasIndex(e => e.Nombre, "UQ__TiposDeE__75E3EFCF367411AB").IsUnique();

            entity.Property(e => e.Descripcion)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.Nombre)
                .HasMaxLength(80)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.TiposDeEquipajesCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__TiposDeEq__Cread__3DD3211E");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.TiposDeEquipajesEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__TiposDeEq__Elimi__3FBB6990");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.TiposDeEquipajesModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__TiposDeEq__Modif__3EC74557");
        });

        modelBuilder.Entity<TiposDeEstacionamientos>(entity =>
        {
            entity.HasKey(e => e.IdTipoEstacionamiento).HasName("PK__TiposDeE__3405DD31C40D2DC7");

            entity.HasIndex(e => e.Nombre, "UQ__TiposDeE__75E3EFCFB5359831").IsUnique();

            entity.Property(e => e.Descripcion)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.Nombre)
                .HasMaxLength(80)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.TiposDeEstacionamientosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__TiposDeEs__Cread__4C214075");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.TiposDeEstacionamientosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__TiposDeEs__Elimi__4E0988E7");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.TiposDeEstacionamientosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__TiposDeEs__Modif__4D1564AE");
        });

        modelBuilder.Entity<TiposDeIdentificaciones>(entity =>
        {
            entity.HasKey(e => e.IdTipoIdentificacion).HasName("PK__TiposDeI__F521C6A8F4F40990");

            entity.HasIndex(e => e.Nombre, "UQ__TiposDeI__75E3EFCFCC5CEDD3").IsUnique();

            entity.Property(e => e.Descripcion)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.Nombre)
                .HasMaxLength(80)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.TiposDeIdentificacionesCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__TiposDeId__Cread__507BE13E");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.TiposDeIdentificacionesEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__TiposDeId__Elimi__526429B0");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.TiposDeIdentificacionesModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__TiposDeId__Modif__51700577");
        });

        modelBuilder.Entity<TiposDePagos>(entity =>
        {
            entity.HasKey(e => e.IdTipoPago).HasName("PK__TiposDeP__EB0AA9E74BAC6891");

            entity.HasIndex(e => e.Nombre, "UQ__TiposDeP__75E3EFCF720E1203").IsUnique();

            entity.Property(e => e.Descripcion)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.Nombre)
                .HasMaxLength(80)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.TiposDePagosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__TiposDePa__Cread__4668671F");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.TiposDePagosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__TiposDePa__Elimi__4850AF91");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.TiposDePagosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__TiposDePa__Modif__475C8B58");
        });

        modelBuilder.Entity<TiposDeProductos>(entity =>
        {
            entity.HasKey(e => e.IdTipoProducto).HasName("PK__TiposDeP__A974F920903BE7CE");

            entity.HasIndex(e => e.Nombre, "UQ__TiposDeP__75E3EFCF5C098FAE").IsUnique();

            entity.Property(e => e.Descripcion)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.Nombre)
                .HasMaxLength(80)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.TiposDeProductosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__TiposDePr__Cread__5792F321");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.TiposDeProductosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__TiposDePr__Elimi__597B3B93");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.TiposDeProductosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__TiposDePr__Modif__5887175A");
        });

        modelBuilder.Entity<TiposDeProveedores>(entity =>
        {
            entity.HasKey(e => e.IdTipoProveedor).HasName("PK__TiposDeP__4802DAA9A96B07EF");

            entity.HasIndex(e => e.Nombre, "UQ__TiposDeP__75E3EFCF3CBA9450").IsUnique();

            entity.Property(e => e.Descripcion)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.Nombre)
                .HasMaxLength(80)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.TiposDeProveedoresCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__TiposDePr__Cread__5A6F5FCC");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.TiposDeProveedoresEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__TiposDePr__Elimi__5C57A83E");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.TiposDeProveedoresModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__TiposDePr__Modif__5B638405");
        });

        modelBuilder.Entity<TiposDeTiendas>(entity =>
        {
            entity.HasKey(e => e.IdTipoTienda).HasName("PK__TiposDeT__3ABE00935231027F");

            entity.HasIndex(e => e.Nombre, "UQ__TiposDeT__75E3EFCF4A03C3E5").IsUnique();

            entity.Property(e => e.Descripcion)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.Nombre)
                .HasMaxLength(80)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.TiposDeTiendasCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__TiposDeTi__Cread__51DA19CB");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.TiposDeTiendasEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__TiposDeTi__Elimi__53C2623D");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.TiposDeTiendasModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__TiposDeTi__Modif__52CE3E04");
        });

        modelBuilder.Entity<TiposDeTransportes>(entity =>
        {
            entity.HasKey(e => e.IdTipoTransporte).HasName("PK__TiposDeT__BB6828020739A187");

            entity.HasIndex(e => e.Nombre, "UQ__TiposDeT__75E3EFCF81D0E354").IsUnique();

            entity.Property(e => e.Descripcion)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.Nombre)
                .HasMaxLength(80)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.TiposDeTransportesCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__TiposDeTr__Cread__4EFDAD20");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.TiposDeTransportesEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__TiposDeTr__Elimi__50E5F592");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.TiposDeTransportesModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__TiposDeTr__Modif__4FF1D159");
        });

        modelBuilder.Entity<Transportes>(entity =>
        {
            entity.HasKey(e => e.IdTransporte).HasName("PK__Transpor__E4C426F58459D3A0");

            entity.HasIndex(e => new { e.IdPaisRegistro, e.Placa }, "Transportes_index_13").IsUnique();

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.Marca)
                .HasMaxLength(60)
                .IsUnicode(false);
            entity.Property(e => e.Modelo)
                .HasMaxLength(80)
                .IsUnicode(false);
            entity.Property(e => e.NumeroEconomico)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.Placa)
                .HasMaxLength(20)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.TransportesCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Transport__Cread__30441BD6");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.TransportesEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__Transport__Elimi__322C6448");

            entity.HasOne(d => d.IdPaisRegistroNavigation).WithMany(p => p.Transportes)
                .HasForeignKey(d => d.IdPaisRegistro)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Transport__IdPai__3A379A64");

            entity.HasOne(d => d.IdTipoTransporteNavigation).WithMany(p => p.Transportes)
                .HasForeignKey(d => d.IdTipoTransporte)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Transport__IdTip__3943762B");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.TransportesModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__Transport__Modif__3138400F");
        });

        modelBuilder.Entity<Tripulaciones>(entity =>
        {
            entity.HasKey(e => e.IdTripulacion).HasName("PK__Tripulac__CC02D177D26DAFFE");

            entity.HasIndex(e => new { e.IdEmpleado, e.IdVuelo }, "Tripulaciones_index_19").IsUnique();

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.Funcion)
                .HasMaxLength(80)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.TripulacionesCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Tripulaci__Cread__7AA72534");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.TripulacionesEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__Tripulaci__Elimi__7C8F6DA6");

            entity.HasOne(d => d.IdEmpleadoNavigation).WithMany(p => p.Tripulaciones)
                .HasForeignKey(d => d.IdEmpleado)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Tripulaci__IdEmp__66161CA2");

            entity.HasOne(d => d.IdVueloNavigation).WithMany(p => p.Tripulaciones)
                .HasForeignKey(d => d.IdVuelo)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Tripulaci__IdVue__670A40DB");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.TripulacionesModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__Tripulaci__Modif__7B9B496D");
        });

        modelBuilder.Entity<UsosDeEstacionamientos>(entity =>
        {
            entity.HasKey(e => e.IdUsoEstacionamiento).HasName("PK__UsosDeEs__4974614FFAAE45A8");

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.ImporteCobrado).HasColumnType("decimal(19, 4)");
            entity.Property(e => e.PlacaVehiculo)
                .HasMaxLength(20)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.UsosDeEstacionamientosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__UsosDeEst__Cread__21F5FC7F");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.UsosDeEstacionamientosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__UsosDeEst__Elimi__23DE44F1");

            entity.HasOne(d => d.IdEstacionamientoNavigation).WithMany(p => p.UsosDeEstacionamientos)
                .HasForeignKey(d => d.IdEstacionamiento)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__UsosDeEst__IdEst__30AE302A");

            entity.HasOne(d => d.IdMonedaNavigation).WithMany(p => p.UsosDeEstacionamientos)
                .HasForeignKey(d => d.IdMoneda)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__UsosDeEst__IdMon__31A25463");

            entity.HasOne(d => d.IdPasajeroNavigation).WithMany(p => p.UsosDeEstacionamientos)
                .HasForeignKey(d => d.IdPasajero)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__UsosDeEst__IdPas__2FBA0BF1");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.UsosDeEstacionamientosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__UsosDeEst__Modif__22EA20B8");
        });

        modelBuilder.Entity<Usuarios>(entity =>
        {
            entity.HasIndex(e => e.IdRol, "IX_Usuarios_IdRol");
            entity.HasOne(d => d.RolAsignado).WithMany(p => p.Usuarios)
                .HasForeignKey(d => d.IdRol)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK_Usuarios_Roles");

            entity.HasKey(e => e.IdUsuario).HasName("PK__Usuarios__5B65BF972BC7D929");

            entity.HasIndex(e => e.Correo, "UQ__Usuarios__60695A19F45AFFD1").IsUnique();

            entity.HasIndex(e => e.NombreUsuario, "UQ__Usuarios__6B0F5AE0E939A2DB").IsUnique();

            entity.Property(e => e.ContrasenaHash)
                .HasMaxLength(255)
                .IsUnicode(false);
            entity.Property(e => e.Correo)
                .HasMaxLength(150)
                .IsUnicode(false);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.NombreCompleto)
                .HasMaxLength(180)
                .IsUnicode(false);
            entity.Property(e => e.NombreUsuario)
                .HasMaxLength(50)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.InverseCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .HasConstraintName("FK__Usuarios__Creado__7869D707");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.InverseEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__Usuarios__Elimin__14D10B8B");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.InverseModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__Usuarios__Modifi__13DCE752");
        });

        modelBuilder.Entity<Ventas>(entity =>
        {
            entity.HasKey(e => e.IdVenta).HasName("PK__Ventas__BC1240BDAF90ADCF");

            entity.ToTable(tb => tb.HasTrigger("TR_NF_Ventas"));

            entity.Property(e => e.EstadoVenta)
                .HasMaxLength(15)
                .IsUnicode(false)
                .HasDefaultValue("BORRADOR");
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.VentasCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Ventas__CreadoPo__422DC1E7");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.VentasEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__Ventas__Eliminad__44160A59");

            entity.HasOne(d => d.IdClienteNavigation).WithMany(p => p.Ventas)
                .HasForeignKey(d => d.IdCliente)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Ventas__IdClient__0D2FE9C3");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.VentasModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__Ventas__Modifica__4321E620");
        });

        modelBuilder.Entity<VentasDeBoletos>(entity =>
        {
            entity.HasKey(e => e.IdVentaBoleto).HasName("PK__VentasDe__A48BA44AB2C6D095");

            entity.ToTable(tb => tb.HasTrigger("TR_NF_VentasDeBoletos"));

            entity.HasIndex(e => e.IdVenta, "UQ__VentasDe__BC1240BCD0252E99").IsUnique();

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.VentasDeBoletosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__VentasDeB__Cread__1960B67E");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.VentasDeBoletosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__VentasDeB__Elimi__1B48FEF0");

            entity.HasOne(d => d.IdPagoNavigation).WithMany(p => p.VentasDeBoletos)
                .HasForeignKey(d => d.IdPago)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__VentasDeB__IdPag__2AF556D4");

            entity.HasOne(d => d.IdVentaNavigation).WithOne(p => p.VentasDeBoletos)
                .HasForeignKey<VentasDeBoletos>(d => d.IdVenta)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__VentasDeB__IdVen__2BE97B0D");

            entity.HasOne(d => d.IdVueloNavigation).WithMany(p => p.VentasDeBoletos)
                .HasForeignKey(d => d.IdVuelo)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__VentasDeB__IdVue__2A01329B");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.VentasDeBoletosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__VentasDeB__Modif__1A54DAB7");
        });

        modelBuilder.Entity<VentasDeProductos>(entity =>
        {
            entity.HasKey(e => e.IdVentaProducto).HasName("PK__VentasDe__E4CB509907DABD3A");

            entity.ToTable(tb => tb.HasTrigger("TR_NF_VentasDeProductos"));

            entity.HasIndex(e => e.IdVenta, "UQ__VentasDe__BC1240BC980B8E83").IsUnique();

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.VentasDeProductosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__VentasDeP__Cread__118A8A8C");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.VentasDeProductosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__VentasDeP__Elimi__1372D2FE");

            entity.HasOne(d => d.IdVentaNavigation).WithOne(p => p.VentasDeProductos)
                .HasForeignKey<VentasDeProductos>(d => d.IdVenta)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__VentasDeP__IdVen__75586032");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.VentasDeProductosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__VentasDeP__Modif__127EAEC5");
        });

        modelBuilder.Entity<Vuelos>(entity =>
        {
            entity.HasKey(e => e.IdVuelo).HasName("PK__Vuelos__2176172615CC1E30");

            entity.ToTable(tb => tb.HasTrigger("TR_NF_Vuelos"));

            entity.HasIndex(e => new { e.IdAerolinea, e.NumeroVuelo, e.SalidaProgramada }, "Vuelos_index_10").IsUnique();

            entity.Property(e => e.EstadoVuelo)
                .HasMaxLength(30)
                .IsUnicode(false)
                .HasDefaultValue("PROGRAMADO");
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.NumeroVuelo)
                .HasMaxLength(15)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.VuelosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Vuelos__CreadoPo__68BD7F23");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.VuelosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__Vuelos__Eliminad__6AA5C795");

            entity.HasOne(d => d.IdAerolineaNavigation).WithMany(p => p.Vuelos)
                .HasForeignKey(d => d.IdAerolinea)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Vuelos__IdAeroli__09946309");

            entity.HasOne(d => d.IdAeropuertoDestinoNavigation).WithMany(p => p.VuelosIdAeropuertoDestinoNavigation)
                .HasForeignKey(d => d.IdAeropuertoDestino)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Vuelos__IdAeropu__0B7CAB7B");

            entity.HasOne(d => d.IdAeropuertoOrigenNavigation).WithMany(p => p.VuelosIdAeropuertoOrigenNavigation)
                .HasForeignKey(d => d.IdAeropuertoOrigen)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Vuelos__IdAeropu__0A888742");

            entity.HasOne(d => d.IdAvionNavigation).WithMany(p => p.Vuelos)
                .HasForeignKey(d => d.IdAvion)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__Vuelos__IdAvion__0C70CFB4");

            entity.HasOne(d => d.IdSalaNavigation).WithMany(p => p.Vuelos)
                .HasForeignKey(d => d.IdSala)
                .HasConstraintName("FK__Vuelos__IdSala__0D64F3ED");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.VuelosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__Vuelos__Modifica__69B1A35C");
        });

        modelBuilder.Entity<ZonasRestringidas>(entity =>
        {
            entity.HasKey(e => e.IdZonaRestringida).HasName("PK__ZonasRes__3394A9060D9E2310");

            entity.Property(e => e.Descripcion)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion).HasDefaultValueSql("(sysutcdatetime())");
            entity.Property(e => e.NivelAcceso).HasDefaultValue(1);
            entity.Property(e => e.Nombre)
                .HasMaxLength(100)
                .IsUnicode(false);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.ZonasRestringidasCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__ZonasRest__Cread__353DDB1D");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.ZonasRestringidasEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("FK__ZonasRest__Elimi__3726238F");

            entity.HasOne(d => d.IdAeropuertoNavigation).WithMany(p => p.ZonasRestringidas)
                .HasForeignKey(d => d.IdAeropuerto)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK__ZonasRest__IdAer__03DB89B3");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.ZonasRestringidasModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("FK__ZonasRest__Modif__3631FF56");
        });

        modelBuilder.Entity<vAsientosConComponentes>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("vAsientosConComponentes");

            entity.Property(e => e.Estatus)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.IdAsiento).ValueGeneratedOnAdd();
            entity.Property(e => e.Letra)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.Numero)
                .HasMaxLength(10)
                .IsUnicode(false);
        });

        modelBuilder.Entity<vBoletosConContexto>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("vBoletosConContexto");

            entity.Property(e => e.CodigoBoleto)
                .HasMaxLength(40)
                .IsUnicode(false);
            entity.Property(e => e.Estatus)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.Moneda)
                .HasMaxLength(3)
                .IsUnicode(false)
                .IsFixedLength();
            entity.Property(e => e.PrecioPactado).HasColumnType("decimal(19, 4)");
        });

        modelBuilder.Entity<vCheckInsConContexto>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("vCheckInsConContexto");

            entity.Property(e => e.CodigoEmbarque)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.Estatus)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.NumeroIdentificacion)
                .HasMaxLength(60)
                .IsUnicode(false);
            entity.Property(e => e.Observaciones)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.TipoIdentificacion)
                .HasMaxLength(80)
                .IsUnicode(false);
        });

        modelBuilder.Entity<vComisionesConImportes>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("vComisionesConImportes");

            entity.Property(e => e.BaseComision).HasColumnType("decimal(19, 4)");
            entity.Property(e => e.Estatus)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.Importe).HasColumnType("decimal(19, 4)");
            entity.Property(e => e.PorcentajeAplicado).HasColumnType("decimal(5, 2)");
        });

        modelBuilder.Entity<vComprasConTotales>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("vComprasConTotales");

            entity.Property(e => e.Estatus)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.Folio)
                .HasMaxLength(40)
                .IsUnicode(false);
            entity.Property(e => e.Total).HasColumnType("decimal(19, 4)");
        });

        modelBuilder.Entity<vDocumentacionesConContexto>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("vDocumentacionesConContexto");

            entity.Property(e => e.AltoCm).HasColumnType("decimal(7, 2)");
            entity.Property(e => e.AnchoCm).HasColumnType("decimal(7, 2)");
            entity.Property(e => e.CodigoDocumentacion)
                .HasMaxLength(50)
                .IsUnicode(false);
            entity.Property(e => e.Descripcion)
                .HasMaxLength(300)
                .IsUnicode(false);
            entity.Property(e => e.EstadoRevision)
                .HasMaxLength(12)
                .IsUnicode(false);
            entity.Property(e => e.Estatus)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.LargoCm).HasColumnType("decimal(7, 2)");
            entity.Property(e => e.Observaciones)
                .HasMaxLength(400)
                .IsUnicode(false);
            entity.Property(e => e.PesoTotalKg).HasColumnType("decimal(9, 2)");
        });

        modelBuilder.Entity<vEquipajesConContexto>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("vEquipajesConContexto");

            entity.Property(e => e.AltoCm).HasColumnType("decimal(7, 2)");
            entity.Property(e => e.AnchoCm).HasColumnType("decimal(7, 2)");
            entity.Property(e => e.Descripcion)
                .HasMaxLength(250)
                .IsUnicode(false);
            entity.Property(e => e.Estatus)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.Etiqueta)
                .HasMaxLength(40)
                .IsUnicode(false);
            entity.Property(e => e.LargoCm).HasColumnType("decimal(7, 2)");
            entity.Property(e => e.ModalidadTransporte)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.PesoKg).HasColumnType("decimal(7, 2)");
        });

        modelBuilder.Entity<vHorariosConCruce>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("vHorariosConCruce");

            entity.Property(e => e.Descripcion)
                .HasMaxLength(160)
                .IsUnicode(false);
            entity.Property(e => e.Estatus)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.IdHorario).ValueGeneratedOnAdd();
            entity.Property(e => e.Nombre)
                .HasMaxLength(80)
                .IsUnicode(false);
        });

        modelBuilder.Entity<vImportesDeDetallesDeFacturas>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("vImportesDeDetallesDeFacturas");

            entity.Property(e => e.Cantidad).HasColumnType("decimal(12, 3)");
            entity.Property(e => e.Descripcion)
                .HasMaxLength(300)
                .IsUnicode(false);
            entity.Property(e => e.Descuento).HasColumnType("decimal(19, 4)");
            entity.Property(e => e.Estatus)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.PrecioUnitario).HasColumnType("decimal(19, 4)");
            entity.Property(e => e.SubtotalLinea).HasColumnType("decimal(19, 4)");
        });

        modelBuilder.Entity<vImportesDeImpuestos>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("vImportesDeImpuestos");

            entity.Property(e => e.BaseGravable).HasColumnType("decimal(19, 4)");
            entity.Property(e => e.Estatus)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.Importe).HasColumnType("decimal(19, 4)");
            entity.Property(e => e.TasaAplicada).HasColumnType("decimal(9, 6)");
        });

        modelBuilder.Entity<vNotasDeCreditosConTotales>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("vNotasDeCreditosConTotales");

            entity.Property(e => e.Estatus)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.Folio)
                .HasMaxLength(40)
                .IsUnicode(false);
            entity.Property(e => e.Motivo)
                .HasMaxLength(300)
                .IsUnicode(false);
            entity.Property(e => e.Total).HasColumnType("decimal(19, 4)");
        });

        modelBuilder.Entity<vReservasDeAgenciasConTotales>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("vReservasDeAgenciasConTotales");

            entity.Property(e => e.EstadoReserva)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.Estatus)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.Folio)
                .HasMaxLength(40)
                .IsUnicode(false);
            entity.Property(e => e.Total).HasColumnType("decimal(19, 4)");
        });

        modelBuilder.Entity<vReservasDeEstacionamientosConTotales>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("vReservasDeEstacionamientosConTotales");

            entity.Property(e => e.EstadoReserva)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.Estatus)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.PrecioUnitarioPactado).HasColumnType("decimal(19, 4)");
            entity.Property(e => e.Total).HasColumnType("decimal(19, 4)");
            entity.Property(e => e.UnidadesCobradas).HasColumnType("decimal(12, 3)");
        });

        modelBuilder.Entity<vReservasDeTransportesConTotales>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("vReservasDeTransportesConTotales");

            entity.Property(e => e.EstadoReserva)
                .HasMaxLength(30)
                .IsUnicode(false);
            entity.Property(e => e.Estatus)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.PrecioUnitarioPactado).HasColumnType("decimal(19, 4)");
            entity.Property(e => e.Total).HasColumnType("decimal(19, 4)");
        });

        modelBuilder.Entity<vTotalesDeFacturas>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("vTotalesDeFacturas");

            entity.Property(e => e.Estatus)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.Folio)
                .HasMaxLength(40)
                .IsUnicode(false);
            entity.Property(e => e.Subtotal).HasColumnType("decimal(19, 4)");
            entity.Property(e => e.Total).HasColumnType("decimal(19, 4)");
            entity.Property(e => e.TotalImpuestos).HasColumnType("decimal(19, 4)");
        });

        modelBuilder.Entity<vVentasFacturadas>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("vVentasFacturadas");

            entity.Property(e => e.EstadoVenta)
                .HasMaxLength(15)
                .IsUnicode(false);
            entity.Property(e => e.Estatus)
                .HasMaxLength(10)
                .IsUnicode(false);
            entity.Property(e => e.Moneda)
                .HasMaxLength(3)
                .IsUnicode(false)
                .IsFixedLength();
            entity.Property(e => e.Subtotal).HasColumnType("decimal(19, 4)");
            entity.Property(e => e.TipoVenta)
                .HasMaxLength(9)
                .IsUnicode(false);
            entity.Property(e => e.Total).HasColumnType("decimal(19, 4)");
            entity.Property(e => e.TotalImpuestos).HasColumnType("decimal(19, 4)");
        });

        OnModelCreatingPartial(modelBuilder);
    }

    partial void OnModelCreatingPartial(ModelBuilder modelBuilder);
}
