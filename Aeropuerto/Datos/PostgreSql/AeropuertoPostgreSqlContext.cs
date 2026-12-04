using System;
using System.Collections.Generic;
using Microsoft.EntityFrameworkCore;

namespace Aeropuerto.Datos.PostgreSql;

public partial class AeropuertoPostgreSqlContext : DbContext
{
    public AeropuertoPostgreSqlContext(DbContextOptions<AeropuertoPostgreSqlContext> options)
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
            entity.HasKey(e => e.IdAbonoEstacionamiento).HasName("AbonosDeEstacionamientos_pkey");

            entity.ToTable("AbonosDeEstacionamientos", "dbo", tb => tb.HasComment("Conexiones confirmadas con Pasajeros y Estacionamientos; no tiene FK a ReservasDeEstacionamientos. REVISAR sus cardinalidades 1:N propuestas."));

            entity.HasIndex(e => e.NumeroAbono, "AbonosDeEstacionamientos_NumeroAbono_key").IsUnique();

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Importe).HasPrecision(19, 4);
            entity.Property(e => e.NumeroAbono).HasMaxLength(40);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.AbonosDeEstacionamientosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_316");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.AbonosDeEstacionamientosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_318");

            entity.HasOne(d => d.IdEstacionamientoNavigation).WithMany(p => p.AbonosDeEstacionamientos)
                .HasForeignKey(d => d.IdEstacionamiento)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_063");

            entity.HasOne(d => d.IdMonedaNavigation).WithMany(p => p.AbonosDeEstacionamientos)
                .HasForeignKey(d => d.IdMoneda)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_064");

            entity.HasOne(d => d.IdPasajeroNavigation).WithMany(p => p.AbonosDeEstacionamientos)
                .HasForeignKey(d => d.IdPasajero)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_062");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.AbonosDeEstacionamientosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_317");
        });

        modelBuilder.Entity<AccesosDeEstacionamientos>(entity =>
        {
            entity.HasKey(e => e.IdAccesoEstacionamiento).HasName("AccesosDeEstacionamientos_pkey");

            entity.ToTable("AccesosDeEstacionamientos", "dbo", tb => tb.HasComment("Regla adoptada: cardinalidad 1:N propuesta."));

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Nombre).HasMaxLength(80);
            entity.Property(e => e.TipoAcceso).HasMaxLength(20);
            entity.Property(e => e.Ubicacion).HasMaxLength(160);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.AccesosDeEstacionamientosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_322");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.AccesosDeEstacionamientosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_324");

            entity.HasOne(d => d.IdEstacionamientoNavigation).WithMany(p => p.AccesosDeEstacionamientos)
                .HasForeignKey(d => d.IdEstacionamiento)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_067");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.AccesosDeEstacionamientosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_323");
        });

        modelBuilder.Entity<Aduanas>(entity =>
        {
            entity.HasKey(e => e.IdAduana).HasName("Aduanas_pkey");

            entity.ToTable("Aduanas", "dbo");

            entity.Property(e => e.DeclaracionAduanera).HasMaxLength(500);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.HorarioAtencion).HasMaxLength(100);
            entity.Property(e => e.Nombre).HasMaxLength(100);
            entity.Property(e => e.Ubicacion).HasMaxLength(160);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.AduanasCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_307");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.AduanasEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_309");

            entity.HasOne(d => d.IdTerminalNavigation).WithMany(p => p.Aduanas)
                .HasForeignKey(d => d.IdTerminal)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_056");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.AduanasModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_308");
        });

        modelBuilder.Entity<Aerolineas>(entity =>
        {
            entity.HasKey(e => e.IdAerolinea).HasName("Aerolineas_pkey");

            entity.ToTable("Aerolineas", "dbo");

            entity.HasIndex(e => e.CodigoIATA, "Aerolineas_CodigoIATA_key").IsUnique();

            entity.HasIndex(e => e.CodigoICAO, "Aerolineas_CodigoICAO_key").IsUnique();

            entity.Property(e => e.CodigoIATA)
                .HasMaxLength(2)
                .IsFixedLength();
            entity.Property(e => e.CodigoICAO)
                .HasMaxLength(3)
                .IsFixedLength();
            entity.Property(e => e.Correo).HasMaxLength(150);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Nombre).HasMaxLength(140);
            entity.Property(e => e.Telefono).HasMaxLength(25);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.AerolineasCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_241");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.AerolineasEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_243");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.AerolineasModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_242");
        });

        modelBuilder.Entity<Aeropuertos>(entity =>
        {
            entity.HasKey(e => e.IdAeropuerto).HasName("Aeropuertos_pkey");

            entity.ToTable("Aeropuertos", "dbo");

            entity.HasIndex(e => e.CodigoIATA, "Aeropuertos_CodigoIATA_key").IsUnique();

            entity.HasIndex(e => e.CodigoICAO, "Aeropuertos_CodigoICAO_key").IsUnique();

            entity.Property(e => e.CodigoIATA)
                .HasMaxLength(3)
                .IsFixedLength();
            entity.Property(e => e.CodigoICAO)
                .HasMaxLength(4)
                .IsFixedLength();
            entity.Property(e => e.Direccion).HasMaxLength(250);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Nombre).HasMaxLength(160);
            entity.Property(e => e.Telefono).HasMaxLength(25);
            entity.Property(e => e.ZonaHoraria).HasMaxLength(80);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.AeropuertosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_184");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.AeropuertosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_186");

            entity.HasOne(d => d.IdCiudadNavigation).WithMany(p => p.Aeropuertos)
                .HasForeignKey(d => d.IdCiudad)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_008");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.AeropuertosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_185");
        });

        modelBuilder.Entity<AgenciasDeViajes>(entity =>
        {
            entity.HasKey(e => e.IdAgenciaViaje).HasName("AgenciasDeViajes_pkey");

            entity.ToTable("AgenciasDeViajes", "dbo");

            entity.Property(e => e.Correo).HasMaxLength(150);
            entity.Property(e => e.Direccion).HasMaxLength(250);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Nombre).HasMaxLength(160);
            entity.Property(e => e.RFC).HasMaxLength(20);
            entity.Property(e => e.Telefono).HasMaxLength(25);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.AgenciasDeViajesCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_349");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.AgenciasDeViajesEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_351");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.AgenciasDeViajesModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_350");
        });

        modelBuilder.Entity<AgentesDeViajes>(entity =>
        {
            entity.HasKey(e => e.IdAgenteViaje).HasName("AgentesDeViajes_pkey");

            entity.ToTable("AgentesDeViajes", "dbo");

            entity.Property(e => e.Correo).HasMaxLength(150);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.NombreCompleto).HasMaxLength(180);
            entity.Property(e => e.Telefono).HasMaxLength(25);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.AgentesDeViajesCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_355");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.AgentesDeViajesEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_357");

            entity.HasOne(d => d.IdSucursalNavigation).WithMany(p => p.AgentesDeViajes)
                .HasForeignKey(d => d.IdSucursal)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_084");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.AgentesDeViajesModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_356");
        });

        modelBuilder.Entity<Aseguradoras>(entity =>
        {
            entity.HasKey(e => e.IdAseguradora).HasName("Aseguradoras_pkey");

            entity.ToTable("Aseguradoras", "dbo");

            entity.Property(e => e.Correo).HasMaxLength(150);
            entity.Property(e => e.Direccion).HasMaxLength(250);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Nombre).HasMaxLength(160);
            entity.Property(e => e.Telefono).HasMaxLength(25);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.AseguradorasCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_292");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.AseguradorasEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_294");

            entity.HasOne(d => d.IdTipoAseguradoraNavigation).WithMany(p => p.Aseguradoras)
                .HasForeignKey(d => d.IdTipoAseguradora)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_044");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.AseguradorasModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_293");
        });

        modelBuilder.Entity<Asientos>(entity =>
        {
            entity.HasKey(e => e.IdAsiento).HasName("Asientos_pkey");

            entity.ToTable("Asientos", "dbo", tb => tb.HasComment("Numero identifica un asiento dentro de su avion. No se almacenan componentes derivados Fila/Letra. La clase es fija para el asiento, segun la regla confirmada. No se afirma que un mismo modelo de avion tenga siempre la misma capacidad."));

            entity.HasIndex(e => new { e.IdAvion, e.Numero }, "ix_30_0")
                .IsUnique()
                .AreNullsDistinct(false);

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Numero).HasMaxLength(10);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.AsientosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_250");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.AsientosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_252");

            entity.HasOne(d => d.IdAvionNavigation).WithMany(p => p.Asientos)
                .HasForeignKey(d => d.IdAvion)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_016");

            entity.HasOne(d => d.IdClaseVueloNavigation).WithMany(p => p.Asientos)
                .HasForeignKey(d => d.IdClaseVuelo)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_018");

            entity.HasOne(d => d.IdTipoAsientoNavigation).WithMany(p => p.Asientos)
                .HasForeignKey(d => d.IdTipoAsiento)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_017");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.AsientosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_251");
        });

        modelBuilder.Entity<AsignacionesDePuertas>(entity =>
        {
            entity.HasKey(e => e.IdAsignacionPuerta).HasName("AsignacionesDePuertas_pkey");

            entity.ToTable("AsignacionesDePuertas", "dbo", tb => tb.HasComment("Historial confirmado. Al cambiar la puerta, cerrar la asignacion anterior e insertar otra. Evitar asignaciones simultaneas incompatibles mediante aplicacion o trigger."));

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaHoraFin).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaHoraInicio).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.MotivoCambio).HasMaxLength(250);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.AsignacionesDePuertasCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_262");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.AsignacionesDePuertasEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_264");

            entity.HasOne(d => d.IdPuertaNavigation).WithMany(p => p.AsignacionesDePuertas)
                .HasForeignKey(d => d.IdPuerta)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_028");

            entity.HasOne(d => d.IdVueloNavigation).WithMany(p => p.AsignacionesDePuertas)
                .HasForeignKey(d => d.IdVuelo)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_027");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.AsignacionesDePuertasModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_263");
        });

        modelBuilder.Entity<AutorizacionesDeTransportes>(entity =>
        {
            entity.HasKey(e => e.IdAutorizacionTransporte).HasName("AutorizacionesDeTransportes_pkey");

            entity.ToTable("AutorizacionesDeTransportes", "dbo", tb => tb.HasComment("Regla adoptada: conexion con Aeropuertos."));

            entity.HasIndex(e => new { e.IdAeropuerto, e.NumeroAutorizacion }, "ix_62_0")
                .IsUnique()
                .AreNullsDistinct(false);

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.NumeroAutorizacion).HasMaxLength(50);
            entity.Property(e => e.Observaciones).HasMaxLength(300);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.AutorizacionesDeTransportesCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_346");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.AutorizacionesDeTransportesEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_348");

            entity.HasOne(d => d.IdAeropuertoNavigation).WithMany(p => p.AutorizacionesDeTransportes)
                .HasForeignKey(d => d.IdAeropuerto)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_081");

            entity.HasOne(d => d.IdTransporteNavigation).WithMany(p => p.AutorizacionesDeTransportes)
                .HasForeignKey(d => d.IdTransporte)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_080");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.AutorizacionesDeTransportesModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_347");
        });

        modelBuilder.Entity<Aviones>(entity =>
        {
            entity.HasKey(e => e.IdAvion).HasName("Aviones_pkey");

            entity.ToTable("Aviones", "dbo");

            entity.HasIndex(e => e.Matricula, "Aviones_Matricula_key").IsUnique();

            entity.Property(e => e.Descripcion).HasMaxLength(250);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Matricula).HasMaxLength(20);
            entity.Property(e => e.Modelo).HasMaxLength(100);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.AvionesCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_247");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.AvionesEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_249");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.AvionesModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_248");
        });

        modelBuilder.Entity<BitacorasDeCambios>(entity =>
        {
            entity.HasKey(e => e.IdCambio).HasName("BitacorasDeCambios_pkey");

            entity.ToTable("BitacorasDeCambios", "dbo", tb => tb.HasComment("Cabecera inmutable del evento. TablaAfectada e IdRegistroAfectado son una referencia generica, no una FK universal. No auditar recursivamente esta bitacora."));

            entity.Property(e => e.Accion).HasMaxLength(10);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaHoraAccion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Motivo).HasMaxLength(300);
            entity.Property(e => e.TablaAfectada).HasMaxLength(128);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.BitacorasDeCambiosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_172");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.BitacorasDeCambiosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_174");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.BitacorasDeCambiosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_173");

            entity.HasOne(d => d.UsuarioAccionNavigation).WithMany(p => p.BitacorasDeCambiosUsuarioAccionNavigation)
                .HasForeignKey(d => d.UsuarioAccion)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_005");
        });

        modelBuilder.Entity<Boletos>(entity =>
        {
            entity.HasKey(e => e.IdBoleto).HasName("Boletos_pkey");

            entity.ToTable("Boletos", "dbo", tb => tb.HasComment("El vuelo se obtiene de TarifasDeVuelos y debe coincidir con el de VentasDeBoletos. PrecioPactado es el precio neto efectivamente acordado, no una copia obligatoria del precio de referencia actual. Asiento opcional; compatibilidad y no duplicacion se controlan en el complemento SQL."));

            entity.HasIndex(e => e.CodigoBoleto, "Boletos_CodigoBoleto_key").IsUnique();

            entity.Property(e => e.CodigoBoleto).HasMaxLength(40);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEmision).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.PrecioPactado).HasPrecision(19, 4);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.BoletosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_280");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.BoletosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_282");

            entity.HasOne(d => d.IdAsientoNavigation).WithMany(p => p.Boletos)
                .HasForeignKey(d => d.IdAsiento)
                .HasConstraintName("fk_038");

            entity.HasOne(d => d.IdPasajeroNavigation).WithMany(p => p.Boletos)
                .HasForeignKey(d => d.IdPasajero)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_035");

            entity.HasOne(d => d.IdTarifaVueloNavigation).WithMany(p => p.Boletos)
                .HasForeignKey(d => d.IdTarifaVuelo)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_037");

            entity.HasOne(d => d.IdVentaBoletoNavigation).WithMany(p => p.Boletos)
                .HasForeignKey(d => d.IdVentaBoleto)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_036");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.BoletosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_281");
        });

        modelBuilder.Entity<CheckIns>(entity =>
        {
            entity.HasKey(e => e.IdCheckIn).HasName("CheckIns_pkey");

            entity.ToTable("CheckIns", "dbo", tb => tb.HasComment("Registro de check-in: identifica el boleto y la identificacion presentada; agrupa equipaje personal en Equipajes. La identificacion debe pertenecer al pasajero del boleto. Documentaciones especiales se vinculan por separado al boleto."));

            entity.HasIndex(e => e.CodigoEmbarque, "CheckIns_CodigoEmbarque_key").IsUnique();

            entity.HasIndex(e => e.IdBoleto, "CheckIns_IdBoleto_key").IsUnique();

            entity.Property(e => e.CodigoEmbarque).HasMaxLength(50);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaHoraCheckIn).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Observaciones).HasMaxLength(250);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.CheckInsCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_283");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.CheckInsEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_285");

            entity.HasOne(d => d.IdBoletoNavigation).WithOne(p => p.CheckIns)
                .HasForeignKey<CheckIns>(d => d.IdBoleto)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_039");

            entity.HasOne(d => d.IdIdentificacionPasajeroNavigation).WithMany(p => p.CheckIns)
                .HasForeignKey(d => d.IdIdentificacionPasajero)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_041");

            entity.HasOne(d => d.IdTipoCheckInNavigation).WithMany(p => p.CheckIns)
                .HasForeignKey(d => d.IdTipoCheckIn)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_040");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.CheckInsModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_284");
        });

        modelBuilder.Entity<Ciudades>(entity =>
        {
            entity.HasKey(e => e.IdCiudad).HasName("Ciudades_pkey");

            entity.ToTable("Ciudades", "dbo");

            entity.HasIndex(e => new { e.IdEstado, e.Nombre }, "ix_7_0")
                .IsUnique()
                .AreNullsDistinct(false);

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Nombre).HasMaxLength(120);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.CiudadesCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_181");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.CiudadesEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_183");

            entity.HasOne(d => d.IdEstadoNavigation).WithMany(p => p.Ciudades)
                .HasForeignKey(d => d.IdEstado)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_007");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.CiudadesModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_182");
        });

        modelBuilder.Entity<ClasesDeVuelos>(entity =>
        {
            entity.HasKey(e => e.IdClaseVuelo).HasName("ClasesDeVuelos_pkey");

            entity.ToTable("ClasesDeVuelos", "dbo", tb => tb.HasComment("Clasificacion propuesta 1:N; cada registro de negocio pertenece a un tipo y un tipo puede clasificar varios registros."));

            entity.HasIndex(e => e.Nombre, "ClasesDeVuelos_Nombre_key").IsUnique();

            entity.Property(e => e.Descripcion).HasMaxLength(250);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Nombre).HasMaxLength(80);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.ClasesDeVuelosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_205");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.ClasesDeVuelosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_207");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.ClasesDeVuelosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_206");
        });

        modelBuilder.Entity<Clientes>(entity =>
        {
            entity.HasKey(e => e.IdCliente).HasName("Clientes_pkey");

            entity.ToTable("Clientes", "dbo", tb => tb.HasComment("Puede comprar o usar internet sin ser pasajero. No tiene FK a Pasajeros."));

            entity.Property(e => e.Correo).HasMaxLength(150);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.NombreCompleto).HasMaxLength(180);
            entity.Property(e => e.Telefono).HasMaxLength(25);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.ClientesCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_412");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.ClientesEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_414");

            entity.HasOne(d => d.IdDatosFiscalesNavigation).WithMany(p => p.Clientes)
                .HasForeignKey(d => d.IdDatosFiscales)
                .HasConstraintName("fk_122");

            entity.HasOne(d => d.IdTipoClienteNavigation).WithMany(p => p.Clientes)
                .HasForeignKey(d => d.IdTipoCliente)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_121");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.ClientesModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_413");
        });

        modelBuilder.Entity<CodigosPostales>(entity =>
        {
            entity.HasKey(e => e.IdCodigoPostal).HasName("CodigosPostales_pkey");

            entity.ToTable("CodigosPostales", "dbo", tb => tb.HasComment("Una ciudad admite varios codigos postales. No se supone que un codigo determine globalmente una ciudad o un pais."));

            entity.HasIndex(e => new { e.IdCiudad, e.Codigo }, "ix_110_0")
                .IsUnique()
                .AreNullsDistinct(false);

            entity.Property(e => e.Codigo).HasMaxLength(15);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.CodigosPostalesCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_490");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.CodigosPostalesEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_492");

            entity.HasOne(d => d.IdCiudadNavigation).WithMany(p => p.CodigosPostales)
                .HasForeignKey(d => d.IdCiudad)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_160");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.CodigosPostalesModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_491");
        });

        modelBuilder.Entity<ComisionesDeAgencias>(entity =>
        {
            entity.HasKey(e => e.IdComisionAgencia).HasName("ComisionesDeAgencias_pkey");

            entity.ToTable("ComisionesDeAgencias", "dbo", tb => tb.HasComment("BaseComision es el importe elegible para comision y no necesariamente el total facturado. PorcentajeAplicado es una condicion historica que puede negociarse por comision."));

            entity.Property(e => e.BaseComision).HasPrecision(19, 4);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaHoraComision).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.PorcentajeAplicado).HasPrecision(5, 2);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.ComisionesDeAgenciasCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_370");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.ComisionesDeAgenciasEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_372");

            entity.HasOne(d => d.IdConvenioAgenciaAerolineaNavigation).WithMany(p => p.ComisionesDeAgencias)
                .HasForeignKey(d => d.IdConvenioAgenciaAerolinea)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_095");

            entity.HasOne(d => d.IdVentaBoletoNavigation).WithMany(p => p.ComisionesDeAgencias)
                .HasForeignKey(d => d.IdVentaBoleto)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_096");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.ComisionesDeAgenciasModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_371");
        });

        modelBuilder.Entity<ComprasDeProductos>(entity =>
        {
            entity.HasKey(e => e.IdCompraProducto).HasName("ComprasDeProductos_pkey");

            entity.ToTable("ComprasDeProductos", "dbo");

            entity.HasIndex(e => e.Folio, "ComprasDeProductos_Folio_key").IsUnique();

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaHoraCompra).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Folio).HasMaxLength(40);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.ComprasDeProductosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_421");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.ComprasDeProductosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_423");

            entity.HasOne(d => d.IdMonedaNavigation).WithMany(p => p.ComprasDeProductos)
                .HasForeignKey(d => d.IdMoneda)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_127");

            entity.HasOne(d => d.IdProveedorNavigation).WithMany(p => p.ComprasDeProductos)
                .HasForeignKey(d => d.IdProveedor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_126");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.ComprasDeProductosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_422");
        });

        modelBuilder.Entity<Conductores>(entity =>
        {
            entity.HasKey(e => e.IdConductor).HasName("Conductores_pkey");

            entity.ToTable("Conductores", "dbo", tb => tb.HasComment("Regla adoptada: se conserva la propuesta de un transporte con varios conductores; no conserva historial de reasignaciones."));

            entity.HasIndex(e => new { e.IdPaisEmisor, e.AutoridadEmisora, e.NumeroLicencia }, "ix_57_0")
                .IsUnique()
                .AreNullsDistinct(false);

            entity.Property(e => e.AutoridadEmisora).HasMaxLength(100);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.NombreCompleto).HasMaxLength(180);
            entity.Property(e => e.NumeroLicencia).HasMaxLength(50);
            entity.Property(e => e.Telefono).HasMaxLength(25);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.ConductoresCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_331");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.ConductoresEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_333");

            entity.HasOne(d => d.IdPaisEmisorNavigation).WithMany(p => p.Conductores)
                .HasForeignKey(d => d.IdPaisEmisor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_072");

            entity.HasOne(d => d.IdTransporteNavigation).WithMany(p => p.Conductores)
                .HasForeignKey(d => d.IdTransporte)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_071");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.ConductoresModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_332");
        });

        modelBuilder.Entity<ContratosDeTelecomunicaciones>(entity =>
        {
            entity.HasKey(e => e.IdContratoTelecomunicaciones).HasName("ContratosDeTelecomunicaciones_pkey");

            entity.ToTable("ContratosDeTelecomunicaciones", "dbo");

            entity.HasIndex(e => new { e.IdProveedor, e.NumeroContrato }, "ix_97_0")
                .IsUnique()
                .AreNullsDistinct(false);

            entity.Property(e => e.Condiciones).HasMaxLength(500);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.ImporteMensual).HasPrecision(19, 4);
            entity.Property(e => e.NumeroContrato).HasMaxLength(60);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.ContratosDeTelecomunicacionesCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_451");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.ContratosDeTelecomunicacionesEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_453");

            entity.HasOne(d => d.IdAeropuertoNavigation).WithMany(p => p.ContratosDeTelecomunicaciones)
                .HasForeignKey(d => d.IdAeropuerto)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_141");

            entity.HasOne(d => d.IdMonedaNavigation).WithMany(p => p.ContratosDeTelecomunicaciones)
                .HasForeignKey(d => d.IdMoneda)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_143");

            entity.HasOne(d => d.IdProveedorNavigation).WithMany(p => p.ContratosDeTelecomunicaciones)
                .HasForeignKey(d => d.IdProveedor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_142");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.ContratosDeTelecomunicacionesModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_452");
        });

        modelBuilder.Entity<ConveniosDeAgenciasConAerolineas>(entity =>
        {
            entity.HasKey(e => e.IdConvenioAgenciaAerolinea).HasName("ConveniosDeAgenciasConAerolineas_pkey");

            entity.ToTable("ConveniosDeAgenciasConAerolineas", "dbo", tb => tb.HasComment("Regla adoptada: confirmar los dos extremos propuestos del convenio."));

            entity.Property(e => e.Condiciones).HasMaxLength(500);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.PorcentajeComision).HasPrecision(5, 2);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.ConveniosDeAgenciasConAerolineasCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_367");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.ConveniosDeAgenciasConAerolineasEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_369");

            entity.HasOne(d => d.IdAerolineaNavigation).WithMany(p => p.ConveniosDeAgenciasConAerolineas)
                .HasForeignKey(d => d.IdAerolinea)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_094");

            entity.HasOne(d => d.IdAgenciaViajeNavigation).WithMany(p => p.ConveniosDeAgenciasConAerolineas)
                .HasForeignKey(d => d.IdAgenciaViaje)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_093");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.ConveniosDeAgenciasConAerolineasModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_368");
        });

        modelBuilder.Entity<ConveniosDeEstacionamientos>(entity =>
        {
            entity.HasKey(e => e.IdConvenioEstacionamiento).HasName("ConveniosDeEstacionamientos_pkey");

            entity.ToTable("ConveniosDeEstacionamientos", "dbo", tb => tb.HasComment("Regla adoptada: cardinalidad propuesta desde Estacionamientos."));

            entity.Property(e => e.Condiciones).HasMaxLength(500);
            entity.Property(e => e.Contraparte).HasMaxLength(180);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Nombre).HasMaxLength(120);
            entity.Property(e => e.PorcentajeDescuento).HasPrecision(5, 2);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.ConveniosDeEstacionamientosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_325");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.ConveniosDeEstacionamientosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_327");

            entity.HasOne(d => d.IdEstacionamientoNavigation).WithMany(p => p.ConveniosDeEstacionamientos)
                .HasForeignKey(d => d.IdEstacionamiento)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_068");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.ConveniosDeEstacionamientosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_326");
        });

        modelBuilder.Entity<ConveniosDeTransportes>(entity =>
        {
            entity.HasKey(e => e.IdConvenioTransporte).HasName("ConveniosDeTransportes_pkey");

            entity.ToTable("ConveniosDeTransportes", "dbo");

            entity.Property(e => e.Condiciones).HasMaxLength(500);
            entity.Property(e => e.DescuentoPorcentaje).HasPrecision(5, 2);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.ConveniosDeTransportesCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_373");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.ConveniosDeTransportesEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_375");

            entity.HasOne(d => d.IdAgenciaViajeNavigation).WithMany(p => p.ConveniosDeTransportes)
                .HasForeignKey(d => d.IdAgenciaViaje)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_098");

            entity.HasOne(d => d.IdTransporteNavigation).WithMany(p => p.ConveniosDeTransportes)
                .HasForeignKey(d => d.IdTransporte)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_097");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.ConveniosDeTransportesModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_374");
        });

        modelBuilder.Entity<CredencialesDeEmpleados>(entity =>
        {
            entity.HasKey(e => e.IdCredencialEmpleado).HasName("CredencialesDeEmpleados_pkey");

            entity.ToTable("CredencialesDeEmpleados", "dbo", tb => tb.HasComment("La FK unica conserva Empleados-CredencialesDeEmpleados 1:1."));

            entity.HasIndex(e => e.IdEmpleado, "CredencialesDeEmpleados_IdEmpleado_key").IsUnique();

            entity.HasIndex(e => e.NumeroCredencial, "CredencialesDeEmpleados_NumeroCredencial_key").IsUnique();

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.NumeroCredencial).HasMaxLength(50);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.CredencialesDeEmpleadosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_400");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.CredencialesDeEmpleadosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_402");

            entity.HasOne(d => d.IdEmpleadoNavigation).WithOne(p => p.CredencialesDeEmpleados)
                .HasForeignKey<CredencialesDeEmpleados>(d => d.IdEmpleado)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_113");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.CredencialesDeEmpleadosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_401");
        });

        modelBuilder.Entity<DatosFiscales>(entity =>
        {
            entity.HasKey(e => e.IdDatosFiscales).HasName("DatosFiscales_pkey");

            entity.ToTable("DatosFiscales", "dbo");

            entity.HasIndex(e => e.RFC, "DatosFiscales_RFC_key").IsUnique();

            entity.Property(e => e.CodigoPostal).HasMaxLength(15);
            entity.Property(e => e.CorreoFacturacion).HasMaxLength(150);
            entity.Property(e => e.DireccionFiscal).HasMaxLength(300);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.RFC).HasMaxLength(20);
            entity.Property(e => e.RazonSocial).HasMaxLength(200);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.DatosFiscalesCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_265");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.DatosFiscalesEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_267");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.DatosFiscalesModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_266");
        });

        modelBuilder.Entity<DefinicionesDePermisos>(entity =>
        {
            entity.HasKey(e => e.IdDefinicionPermiso).HasName("DefinicionesDePermisos_pkey");

            entity.ToTable("DefinicionesDePermisos", "dbo", tb => tb.HasComment("Un codigo tiene un significado global: regla adoptada pendiente de confirmacion expresa."));

            entity.HasIndex(e => e.Codigo, "DefinicionesDePermisos_Codigo_key").IsUnique();

            entity.Property(e => e.Codigo).HasMaxLength(80);
            entity.Property(e => e.Descripcion).HasMaxLength(250);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Nombre).HasMaxLength(100);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.DefinicionesDePermisosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_475");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.DefinicionesDePermisosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_477");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.DefinicionesDePermisosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_476");
        });

        modelBuilder.Entity<Departamentos>(entity =>
        {
            entity.HasKey(e => e.IdDepartamento).HasName("Departamentos_pkey");

            entity.ToTable("Departamentos", "dbo");

            entity.Property(e => e.Descripcion).HasMaxLength(300);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Nombre).HasMaxLength(100);
            entity.Property(e => e.Ubicacion).HasMaxLength(160);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.DepartamentosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_388");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.DepartamentosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_390");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.DepartamentosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_389");
        });

        modelBuilder.Entity<DepartamentosPuestos>(entity =>
        {
            entity.HasKey(e => e.IdDepartamentoPuesto).HasName("DepartamentosPuestos_pkey");

            entity.ToTable("DepartamentosPuestos", "dbo");

            entity.HasIndex(e => new { e.IdDepartamento, e.IdPuesto }, "ix_78_0")
                .IsUnique()
                .AreNullsDistinct(false);

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.DepartamentosPuestosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_394");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.DepartamentosPuestosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_396");

            entity.HasOne(d => d.IdDepartamentoNavigation).WithMany(p => p.DepartamentosPuestos)
                .HasForeignKey(d => d.IdDepartamento)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_109");

            entity.HasOne(d => d.IdPuestoNavigation).WithMany(p => p.DepartamentosPuestos)
                .HasForeignKey(d => d.IdPuesto)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_110");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.DepartamentosPuestosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_395");
        });

        modelBuilder.Entity<DetallesDeCambios>(entity =>
        {
            entity.HasKey(e => e.IdDetalleCambio).HasName("DetallesDeCambios_pkey");

            entity.ToTable("DetallesDeCambios", "dbo", tb => tb.HasComment("Un valor escalar anterior y nuevo por atributo; no guardar listas ni objetos anidados como sustituto de relaciones."));

            entity.HasIndex(e => new { e.IdCambio, e.NombreColumna }, "ix_106_0")
                .IsUnique()
                .AreNullsDistinct(false);

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.NombreColumna).HasMaxLength(128);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.DetallesDeCambiosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_478");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.DetallesDeCambiosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_480");

            entity.HasOne(d => d.IdCambioNavigation).WithMany(p => p.DetallesDeCambios)
                .HasForeignKey(d => d.IdCambio)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_156");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.DetallesDeCambiosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_479");
        });

        modelBuilder.Entity<DetallesDeComprasDeProductos>(entity =>
        {
            entity.HasKey(e => e.IdDetalleCompraProducto).HasName("DetallesDeComprasDeProductos_pkey");

            entity.ToTable("DetallesDeComprasDeProductos", "dbo");

            entity.Property(e => e.Cantidad).HasPrecision(12, 3);
            entity.Property(e => e.CostoUnitario).HasPrecision(19, 4);
            entity.Property(e => e.Descuento).HasPrecision(19, 4);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.DetallesDeComprasDeProductosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_427");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.DetallesDeComprasDeProductosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_429");

            entity.HasOne(d => d.IdCompraProductoNavigation).WithMany(p => p.DetallesDeComprasDeProductos)
                .HasForeignKey(d => d.IdCompraProducto)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_130");

            entity.HasOne(d => d.IdProductoNavigation).WithMany(p => p.DetallesDeComprasDeProductos)
                .HasForeignKey(d => d.IdProducto)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_131");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.DetallesDeComprasDeProductosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_428");
        });

        modelBuilder.Entity<DetallesDeFacturas>(entity =>
        {
            entity.HasKey(e => e.IdDetalleFactura).HasName("DetallesDeFacturas_pkey");

            entity.ToTable("DetallesDeFacturas", "dbo");

            entity.HasIndex(e => new { e.IdFactura, e.NumeroLinea }, "ix_92_0")
                .IsUnique()
                .AreNullsDistinct(false);

            entity.Property(e => e.Cantidad).HasPrecision(12, 3);
            entity.Property(e => e.Descripcion).HasMaxLength(300);
            entity.Property(e => e.Descuento).HasPrecision(19, 4);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.PrecioUnitario).HasPrecision(19, 4);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.DetallesDeFacturasCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_436");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.DetallesDeFacturasEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_438");

            entity.HasOne(d => d.IdFacturaNavigation).WithMany(p => p.DetallesDeFacturas)
                .HasForeignKey(d => d.IdFactura)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_135");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.DetallesDeFacturasModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_437");
        });

        modelBuilder.Entity<DetallesDeNotasDeCreditos>(entity =>
        {
            entity.HasKey(e => e.IdDetalleNotaCredito).HasName("DetallesDeNotasDeCreditos_pkey");

            entity.ToTable("DetallesDeNotasDeCreditos", "dbo", tb => tb.HasComment("Se acredita una cantidad al precio neto proporcional del detalle original. Descripcion es una observacion libre del abono, no una copia obligatoria de la descripcion facturada. Los abonos no pueden exceder la cantidad original."));

            entity.HasIndex(e => new { e.IdNotaCredito, e.IdDetalleFactura }, "ix_94_0")
                .IsUnique()
                .AreNullsDistinct(false);

            entity.Property(e => e.Cantidad).HasPrecision(12, 3);
            entity.Property(e => e.Descripcion).HasMaxLength(300);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.DetallesDeNotasDeCreditosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_442");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.DetallesDeNotasDeCreditosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_444");

            entity.HasOne(d => d.IdDetalleFacturaNavigation).WithMany(p => p.DetallesDeNotasDeCreditos)
                .HasForeignKey(d => d.IdDetalleFactura)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_138");

            entity.HasOne(d => d.IdNotaCreditoNavigation).WithMany(p => p.DetallesDeNotasDeCreditos)
                .HasForeignKey(d => d.IdNotaCredito)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_137");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.DetallesDeNotasDeCreditosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_443");
        });

        modelBuilder.Entity<DetallesDePedidos>(entity =>
        {
            entity.HasKey(e => e.IdDetallePedido).HasName("DetallesDePedidos_pkey");

            entity.ToTable("DetallesDePedidos", "dbo", tb => tb.HasComment("Distribuye una compra entre tiendas. El reparto de unidades por producto necesita una decision posterior; esta tabla registra el destino global de cada compra."));

            entity.HasIndex(e => new { e.IdTienda, e.IdCompraProducto }, "ix_88_0")
                .IsUnique()
                .AreNullsDistinct(false);

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaHoraAsignacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.ImporteAsignado).HasPrecision(19, 4);
            entity.Property(e => e.Observaciones).HasMaxLength(300);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.DetallesDePedidosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_424");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.DetallesDePedidosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_426");

            entity.HasOne(d => d.IdCompraProductoNavigation).WithMany(p => p.DetallesDePedidos)
                .HasForeignKey(d => d.IdCompraProducto)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_129");

            entity.HasOne(d => d.IdTiendaNavigation).WithMany(p => p.DetallesDePedidos)
                .HasForeignKey(d => d.IdTienda)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_128");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.DetallesDePedidosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_425");
        });

        modelBuilder.Entity<DetallesDeReservas>(entity =>
        {
            entity.HasKey(e => e.IdDetalleReserva).HasName("DetallesDeReservas_pkey");

            entity.ToTable("DetallesDeReservas", "dbo", tb => tb.HasComment("Regla adoptada: el extremo de la linea entre DetallesDeReservas y Vuelos."));

            entity.Property(e => e.Descripcion).HasMaxLength(250);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.PrecioUnitario).HasPrecision(19, 4);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.DetallesDeReservasCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_364");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.DetallesDeReservasEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_366");

            entity.HasOne(d => d.IdReservaAgenciaNavigation).WithMany(p => p.DetallesDeReservas)
                .HasForeignKey(d => d.IdReservaAgencia)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_091");

            entity.HasOne(d => d.IdVueloNavigation).WithMany(p => p.DetallesDeReservas)
                .HasForeignKey(d => d.IdVuelo)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_092");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.DetallesDeReservasModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_365");
        });

        modelBuilder.Entity<DetallesDeVentasDeProductos>(entity =>
        {
            entity.HasKey(e => e.IdDetalleVentaProducto).HasName("DetallesDeVentasDeProductos_pkey");

            entity.ToTable("DetallesDeVentasDeProductos", "dbo");

            entity.Property(e => e.Cantidad).HasPrecision(12, 3);
            entity.Property(e => e.Descuento).HasPrecision(19, 4);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.PrecioUnitario).HasPrecision(19, 4);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.DetallesDeVentasDeProductosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_433");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.DetallesDeVentasDeProductosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_435");

            entity.HasOne(d => d.IdProductoNavigation).WithMany(p => p.DetallesDeVentasDeProductos)
                .HasForeignKey(d => d.IdProducto)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_134");

            entity.HasOne(d => d.IdVentaProductoNavigation).WithMany(p => p.DetallesDeVentasDeProductos)
                .HasForeignKey(d => d.IdVentaProducto)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_133");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.DetallesDeVentasDeProductosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_434");
        });

        modelBuilder.Entity<DiasDeSemanas>(entity =>
        {
            entity.HasKey(e => e.IdDiaSemana).HasName("DiasDeSemanas_pkey");

            entity.ToTable("DiasDeSemanas", "dbo", tb => tb.HasComment("Numero ISO: lunes=1 a domingo=7. Cada fila representa un dia; no guardar una lista en Horarios."));

            entity.HasIndex(e => e.Nombre, "DiasDeSemanas_Nombre_key").IsUnique();

            entity.HasIndex(e => e.Numero, "DiasDeSemanas_Numero_key").IsUnique();

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Nombre).HasMaxLength(12);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.DiasDeSemanasCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_484");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.DiasDeSemanasEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_486");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.DiasDeSemanasModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_485");
        });

        modelBuilder.Entity<Documentaciones>(entity =>
        {
            entity.HasKey(e => e.IdDocumentacion).HasName("Documentaciones_pkey");

            entity.ToTable("Documentaciones", "dbo", tb => tb.HasComment("Mascotas, instrumentos y paquetes especiales externos al equipaje personal. Se vinculan al boleto, incluso antes del check-in. No son documentos de identidad. PesoTotalKg corresponde a todas las unidades de la fila."));

            entity.HasIndex(e => e.CodigoDocumentacion, "Documentaciones_CodigoDocumentacion_key").IsUnique();

            entity.Property(e => e.AltoCm).HasPrecision(7, 2);
            entity.Property(e => e.AnchoCm).HasPrecision(7, 2);
            entity.Property(e => e.Cantidad).HasDefaultValue((short)1);
            entity.Property(e => e.CodigoDocumentacion).HasMaxLength(50);
            entity.Property(e => e.Descripcion).HasMaxLength(300);
            entity.Property(e => e.EstadoRevision)
                .HasMaxLength(12)
                .HasDefaultValueSql("'PENDIENTE'::character varying");
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.LargoCm).HasPrecision(7, 2);
            entity.Property(e => e.Observaciones).HasMaxLength(400);
            entity.Property(e => e.PesoTotalKg).HasPrecision(9, 2);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.DocumentacionesCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_277");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.DocumentacionesEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_279");

            entity.HasOne(d => d.IdBoletoNavigation).WithMany(p => p.Documentaciones)
                .HasForeignKey(d => d.IdBoleto)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_033");

            entity.HasOne(d => d.IdTipoDocumentacionNavigation).WithMany(p => p.Documentaciones)
                .HasForeignKey(d => d.IdTipoDocumentacion)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_034");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.DocumentacionesModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_278");
        });

        modelBuilder.Entity<Empleados>(entity =>
        {
            entity.HasKey(e => e.IdEmpleado).HasName("Empleados_pkey");

            entity.ToTable("Empleados", "dbo");

            entity.HasIndex(e => e.NumeroEmpleado, "Empleados_NumeroEmpleado_key").IsUnique();

            entity.Property(e => e.Apellidos).HasMaxLength(120);
            entity.Property(e => e.Correo).HasMaxLength(150);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Nombres).HasMaxLength(100);
            entity.Property(e => e.NumeroEmpleado).HasMaxLength(30);
            entity.Property(e => e.Telefono).HasMaxLength(25);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.EmpleadosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_385");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.EmpleadosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_387");

            entity.HasOne(d => d.IdAeropuertoNavigation).WithMany(p => p.Empleados)
                .HasForeignKey(d => d.IdAeropuerto)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_106");

            entity.HasOne(d => d.IdHorarioNavigation).WithMany(p => p.Empleados)
                .HasForeignKey(d => d.IdHorario)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_107");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.EmpleadosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_386");
        });

        modelBuilder.Entity<EmpleadosPuestos>(entity =>
        {
            entity.HasKey(e => e.IdEmpleadoPuesto).HasName("EmpleadosPuestos_pkey");

            entity.ToTable("EmpleadosPuestos", "dbo");

            entity.HasIndex(e => new { e.IdEmpleado, e.IdPuesto, e.FechaInicio }, "ix_79_0")
                .IsUnique()
                .AreNullsDistinct(false);

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.EmpleadosPuestosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_397");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.EmpleadosPuestosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_399");

            entity.HasOne(d => d.IdEmpleadoNavigation).WithMany(p => p.EmpleadosPuestos)
                .HasForeignKey(d => d.IdEmpleado)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_111");

            entity.HasOne(d => d.IdPuestoNavigation).WithMany(p => p.EmpleadosPuestos)
                .HasForeignKey(d => d.IdPuesto)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_112");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.EmpleadosPuestosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_398");
        });

        modelBuilder.Entity<Equipajes>(entity =>
        {
            entity.HasKey(e => e.IdEquipaje).HasName("Equipajes_pkey");

            entity.ToTable("Equipajes", "dbo", tb => tb.HasComment("Una fila por maleta, mochila o pieza de equipaje personal presentada en un check-in. Pasajero y vuelo se obtienen del check-in y su boleto; no duplicar IdPasajero."));

            entity.HasIndex(e => e.Etiqueta, "Equipajes_Etiqueta_key").IsUnique();

            entity.Property(e => e.AltoCm).HasPrecision(7, 2);
            entity.Property(e => e.AnchoCm).HasPrecision(7, 2);
            entity.Property(e => e.Descripcion).HasMaxLength(250);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.Etiqueta).HasMaxLength(40);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.LargoCm).HasPrecision(7, 2);
            entity.Property(e => e.ModalidadTransporte).HasMaxLength(10);
            entity.Property(e => e.PesoKg).HasPrecision(7, 2);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.EquipajesCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_274");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.EquipajesEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_276");

            entity.HasOne(d => d.IdCheckInNavigation).WithMany(p => p.Equipajes)
                .HasForeignKey(d => d.IdCheckIn)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_031");

            entity.HasOne(d => d.IdTipoEquipajeNavigation).WithMany(p => p.Equipajes)
                .HasForeignKey(d => d.IdTipoEquipaje)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_032");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.EquipajesModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_275");
        });

        modelBuilder.Entity<Escalas>(entity =>
        {
            entity.HasKey(e => e.IdEscala).HasName("Escalas_pkey");

            entity.ToTable("Escalas", "dbo", tb => tb.HasComment("Lugar conserva el nombre de la escala; una FK adicional a Aeropuertos queda como mejora pendiente de confirmar."));

            entity.HasIndex(e => new { e.IdVuelo, e.Orden }, "ix_32_0")
                .IsUnique()
                .AreNullsDistinct(false);

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.LlegadaProgramada).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Lugar).HasMaxLength(160);
            entity.Property(e => e.SalidaProgramada).HasColumnType("timestamp(6) without time zone");

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.EscalasCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_256");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.EscalasEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_258");

            entity.HasOne(d => d.IdVueloNavigation).WithMany(p => p.Escalas)
                .HasForeignKey(d => d.IdVuelo)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_024");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.EscalasModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_257");
        });

        modelBuilder.Entity<Estacionamientos>(entity =>
        {
            entity.HasKey(e => e.IdEstacionamiento).HasName("Estacionamientos_pkey");

            entity.ToTable("Estacionamientos", "dbo");

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Nombre).HasMaxLength(100);
            entity.Property(e => e.Ubicacion).HasMaxLength(200);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.EstacionamientosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_310");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.EstacionamientosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_312");

            entity.HasOne(d => d.IdAeropuertoNavigation).WithMany(p => p.Estacionamientos)
                .HasForeignKey(d => d.IdAeropuerto)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_057");

            entity.HasOne(d => d.IdTipoEstacionamientoNavigation).WithMany(p => p.Estacionamientos)
                .HasForeignKey(d => d.IdTipoEstacionamiento)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_058");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.EstacionamientosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_311");
        });

        modelBuilder.Entity<Estados>(entity =>
        {
            entity.HasKey(e => e.IdEstado).HasName("Estados_pkey");

            entity.ToTable("Estados", "dbo");

            entity.HasIndex(e => new { e.IdPais, e.Nombre }, "ix_6_0")
                .IsUnique()
                .AreNullsDistinct(false);

            entity.Property(e => e.Codigo).HasMaxLength(10);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Nombre).HasMaxLength(100);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.EstadosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_178");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.EstadosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_180");

            entity.HasOne(d => d.IdPaisNavigation).WithMany(p => p.Estados)
                .HasForeignKey(d => d.IdPais)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_006");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.EstadosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_179");
        });

        modelBuilder.Entity<Facturas>(entity =>
        {
            entity.HasKey(e => e.IdFactura).HasName("Facturas_pkey");

            entity.ToTable("Facturas", "dbo", tb => tb.HasComment("Cada factura pertenece a una venta; una venta confirmada debe tener exactamente una factura. El receptor fiscal es una eleccion de facturacion, no necesariamente los datos actuales del comprador. Consultar vTotalesDeFacturas."));

            entity.HasIndex(e => e.Folio, "Facturas_Folio_key").IsUnique();

            entity.HasIndex(e => e.IdVenta, "Facturas_IdVenta_key").IsUnique();

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaHoraEmision).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Folio).HasMaxLength(40);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.FacturasCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_301");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.FacturasEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_303");

            entity.HasOne(d => d.IdDatosFiscalesNavigation).WithMany(p => p.Facturas)
                .HasForeignKey(d => d.IdDatosFiscales)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_050");

            entity.HasOne(d => d.IdMonedaNavigation).WithMany(p => p.Facturas)
                .HasForeignKey(d => d.IdMoneda)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_051");

            entity.HasOne(d => d.IdVentaNavigation).WithOne(p => p.Facturas)
                .HasForeignKey<Facturas>(d => d.IdVenta)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_052");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.FacturasModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_302");
        });

        modelBuilder.Entity<FiltrosDeSeguridad>(entity =>
        {
            entity.HasKey(e => e.IdFiltroSeguridad).HasName("FiltrosDeSeguridad_pkey");

            entity.ToTable("FiltrosDeSeguridad", "dbo", tb => tb.HasComment("Regla adoptada: se propone como evento de revision por pasajero, no como instalacion fisica."));

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaHoraRevision).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Observaciones).HasMaxLength(400);
            entity.Property(e => e.Resultado).HasMaxLength(40);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.FiltrosDeSeguridadCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_286");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.FiltrosDeSeguridadEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_288");

            entity.HasOne(d => d.IdPasajeroNavigation).WithMany(p => p.FiltrosDeSeguridad)
                .HasForeignKey(d => d.IdPasajero)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_042");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.FiltrosDeSeguridadModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_287");
        });

        modelBuilder.Entity<Horarios>(entity =>
        {
            entity.HasKey(e => e.IdHorario).HasName("Horarios_pkey");

            entity.ToTable("Horarios", "dbo");

            entity.Property(e => e.Descripcion).HasMaxLength(160);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Nombre).HasMaxLength(80);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.HorariosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_382");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.HorariosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_384");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.HorariosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_383");
        });

        modelBuilder.Entity<HorariosDias>(entity =>
        {
            entity.HasKey(e => e.IdHorarioDia).HasName("HorariosDias_pkey");

            entity.ToTable("HorariosDias", "dbo", tb => tb.HasComment("Tabla asociativa que representa los dias aplicables a cada horario."));

            entity.HasIndex(e => new { e.IdHorario, e.IdDiaSemana }, "ix_109_0")
                .IsUnique()
                .AreNullsDistinct(false);

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.HorariosDiasCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_487");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.HorariosDiasEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_489");

            entity.HasOne(d => d.IdDiaSemanaNavigation).WithMany(p => p.HorariosDias)
                .HasForeignKey(d => d.IdDiaSemana)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_159");

            entity.HasOne(d => d.IdHorarioNavigation).WithMany(p => p.HorariosDias)
                .HasForeignKey(d => d.IdHorario)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_158");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.HorariosDiasModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_488");
        });

        modelBuilder.Entity<IdentificacionesDePasajeros>(entity =>
        {
            entity.HasKey(e => e.IdIdentificacionPasajero).HasName("IdentificacionesDePasajeros_pkey");

            entity.ToTable("IdentificacionesDePasajeros", "dbo", tb => tb.HasComment("Datos de identificacion personal independientes del equipaje y de mascotas o paquetes. Una identificacion puede presentarse en varios check-ins del mismo pasajero; no repetir sus atributos en cada check-in."));

            entity.HasIndex(e => new { e.IdTipoIdentificacion, e.IdPaisEmisor, e.AutoridadEmisora, e.NumeroIdentificacion }, "ix_113_0")
                .IsUnique()
                .AreNullsDistinct(false);

            entity.Property(e => e.AutoridadEmisora).HasMaxLength(100);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.NumeroIdentificacion).HasMaxLength(60);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.IdentificacionesDePasajerosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_499");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.IdentificacionesDePasajerosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_501");

            entity.HasOne(d => d.IdPaisEmisorNavigation).WithMany(p => p.IdentificacionesDePasajeros)
                .HasForeignKey(d => d.IdPaisEmisor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_163");

            entity.HasOne(d => d.IdPasajeroNavigation).WithMany(p => p.IdentificacionesDePasajeros)
                .HasForeignKey(d => d.IdPasajero)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_161");

            entity.HasOne(d => d.IdTipoIdentificacionNavigation).WithMany(p => p.IdentificacionesDePasajeros)
                .HasForeignKey(d => d.IdTipoIdentificacion)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_162");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.IdentificacionesDePasajerosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_500");
        });

        modelBuilder.Entity<Impuestos>(entity =>
        {
            entity.HasKey(e => e.IdImpuesto).HasName("Impuestos_pkey");

            entity.ToTable("Impuestos", "dbo");

            entity.Property(e => e.Descripcion).HasMaxLength(250);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Nombre).HasMaxLength(80);
            entity.Property(e => e.Tasa).HasPrecision(9, 6);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.ImpuestosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_445");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.ImpuestosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_447");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.ImpuestosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_446");
        });

        modelBuilder.Entity<ImpuestosDeDetallesDeFacturas>(entity =>
        {
            entity.HasKey(e => e.IdImpuestoDetalleFactura).HasName("ImpuestosDeDetallesDeFacturas_pkey");

            entity.ToTable("ImpuestosDeDetallesDeFacturas", "dbo", tb => tb.HasComment("BaseGravable se declara independiente por impuesto (pueden existir bases distintas en una linea). TasaAplicada es la tasa historica acordada, no depende de la tasa de referencia actual. Importe no se almacena."));

            entity.HasIndex(e => new { e.IdDetalleFactura, e.IdImpuesto }, "ix_96_0")
                .IsUnique()
                .AreNullsDistinct(false);

            entity.Property(e => e.BaseGravable).HasPrecision(19, 4);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.TasaAplicada).HasPrecision(9, 6);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.ImpuestosDeDetallesDeFacturasCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_448");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.ImpuestosDeDetallesDeFacturasEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_450");

            entity.HasOne(d => d.IdDetalleFacturaNavigation).WithMany(p => p.ImpuestosDeDetallesDeFacturas)
                .HasForeignKey(d => d.IdDetalleFactura)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_139");

            entity.HasOne(d => d.IdImpuestoNavigation).WithMany(p => p.ImpuestosDeDetallesDeFacturas)
                .HasForeignKey(d => d.IdImpuesto)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_140");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.ImpuestosDeDetallesDeFacturasModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_449");
        });

        modelBuilder.Entity<LineasTelefonicas>(entity =>
        {
            entity.HasKey(e => e.IdLineaTelefonica).HasName("LineasTelefonicas_pkey");

            entity.ToTable("LineasTelefonicas", "dbo");

            entity.HasIndex(e => e.NumeroLinea, "LineasTelefonicas_NumeroLinea_key").IsUnique();

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.NumeroLinea).HasMaxLength(30);
            entity.Property(e => e.TipoLinea).HasMaxLength(40);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.LineasTelefonicasCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_454");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.LineasTelefonicasEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_456");

            entity.HasOne(d => d.IdContratoTelecomunicacionesNavigation).WithMany(p => p.LineasTelefonicas)
                .HasForeignKey(d => d.IdContratoTelecomunicaciones)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_144");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.LineasTelefonicasModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_455");
        });

        modelBuilder.Entity<Llamadas>(entity =>
        {
            entity.HasKey(e => e.IdLlamada).HasName("Llamadas_pkey");

            entity.ToTable("Llamadas", "dbo");

            entity.Property(e => e.Costo).HasPrecision(19, 4);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaHoraFin).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaHoraInicio).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.NumeroDestino).HasMaxLength(30);
            entity.Property(e => e.TipoLlamada).HasMaxLength(30);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.LlamadasCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_460");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.LlamadasEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_462");

            entity.HasOne(d => d.IdTelefonoNavigation).WithMany(p => p.Llamadas)
                .HasForeignKey(d => d.IdTelefono)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_148");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.LlamadasModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_461");
        });

        modelBuilder.Entity<Migraciones>(entity =>
        {
            entity.HasKey(e => e.IdMigracion).HasName("Migraciones_pkey");

            entity.ToTable("Migraciones", "dbo", tb => tb.HasComment("Regla adoptada: cardinalidad propuesta Pasajeros 1:N Migraciones."));

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaHoraControl).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Observaciones).HasMaxLength(400);
            entity.Property(e => e.Resultado).HasMaxLength(40);
            entity.Property(e => e.TipoMovimiento).HasMaxLength(20);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.MigracionesCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_289");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.MigracionesEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_291");

            entity.HasOne(d => d.IdPasajeroNavigation).WithMany(p => p.Migraciones)
                .HasForeignKey(d => d.IdPasajero)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_043");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.MigracionesModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_290");
        });

        modelBuilder.Entity<Monedas>(entity =>
        {
            entity.HasKey(e => e.IdMoneda).HasName("Monedas_pkey");

            entity.ToTable("Monedas", "dbo", tb => tb.HasComment("Monedas admitidas. Codigos y precision se consideran inmutables una vez usados. La carga futura podra incluir MXN, USD, EUR, CAD y otras monedas."));

            entity.HasIndex(e => e.CodigoISO3, "Monedas_CodigoISO3_key").IsUnique();

            entity.Property(e => e.CodigoISO3)
                .HasMaxLength(3)
                .IsFixedLength();
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Nombre).HasMaxLength(80);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.MonedasCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_493");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.MonedasEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_495");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.MonedasModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_494");
        });

        modelBuilder.Entity<MotivosDeViajes>(entity =>
        {
            entity.HasKey(e => e.IdMotivoViaje).HasName("MotivosDeViajes_pkey");

            entity.ToTable("MotivosDeViajes", "dbo", tb => tb.HasComment("Registro historico por pasajero, no un catalogo compartido."));

            entity.Property(e => e.Descripcion).HasMaxLength(300);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Motivo).HasMaxLength(100);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.MotivosDeViajesCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_271");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.MotivosDeViajesEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_273");

            entity.HasOne(d => d.IdPasajeroNavigation).WithMany(p => p.MotivosDeViajes)
                .HasForeignKey(d => d.IdPasajero)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_030");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.MotivosDeViajesModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_272");
        });

        modelBuilder.Entity<NotasDeCreditos>(entity =>
        {
            entity.HasKey(e => e.IdNotaCredito).HasName("NotasDeCreditos_pkey");

            entity.ToTable("NotasDeCreditos", "dbo");

            entity.HasIndex(e => e.Folio, "NotasDeCreditos_Folio_key").IsUnique();

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaHoraEmision).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Folio).HasMaxLength(40);
            entity.Property(e => e.Motivo).HasMaxLength(300);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.NotasDeCreditosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_439");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.NotasDeCreditosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_441");

            entity.HasOne(d => d.IdFacturaNavigation).WithMany(p => p.NotasDeCreditos)
                .HasForeignKey(d => d.IdFactura)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_136");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.NotasDeCreditosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_440");
        });

        modelBuilder.Entity<OperacionesDeAerolineasEnTerminales>(entity =>
        {
            entity.HasKey(e => e.IdOperacion).HasName("OperacionesDeAerolineasEnTerminales_pkey");

            entity.ToTable("OperacionesDeAerolineasEnTerminales", "dbo", tb => tb.HasComment("Tabla intermedia entre Terminales y Aerolineas."));

            entity.HasIndex(e => new { e.IdTerminal, e.IdAerolinea, e.FechaInicio }, "ix_28_0")
                .IsUnique()
                .AreNullsDistinct(false);

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.OperacionesDeAerolineasEnTerminalesCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_244");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.OperacionesDeAerolineasEnTerminalesEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_246");

            entity.HasOne(d => d.IdAerolineaNavigation).WithMany(p => p.OperacionesDeAerolineasEnTerminales)
                .HasForeignKey(d => d.IdAerolinea)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_015");

            entity.HasOne(d => d.IdTerminalNavigation).WithMany(p => p.OperacionesDeAerolineasEnTerminales)
                .HasForeignKey(d => d.IdTerminal)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_014");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.OperacionesDeAerolineasEnTerminalesModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_245");
        });

        modelBuilder.Entity<Pagos>(entity =>
        {
            entity.HasKey(e => e.IdPago).HasName("Pagos_pkey");

            entity.ToTable("Pagos", "dbo", tb => tb.HasComment("Un pago puede cubrir varias VentasDeBoletos. Validar que los importes asignados no excedan el pago."));

            entity.Property(e => e.EstadoPago)
                .HasMaxLength(30)
                .HasDefaultValueSql("'REGISTRADO'::character varying");
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaHoraPago).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Monto).HasPrecision(19, 4);
            entity.Property(e => e.Referencia).HasMaxLength(100);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.PagosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_298");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.PagosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_300");

            entity.HasOne(d => d.IdMonedaNavigation).WithMany(p => p.Pagos)
                .HasForeignKey(d => d.IdMoneda)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_049");

            entity.HasOne(d => d.IdTipoPagoNavigation).WithMany(p => p.Pagos)
                .HasForeignKey(d => d.IdTipoPago)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_048");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.PagosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_299");
        });

        modelBuilder.Entity<Paises>(entity =>
        {
            entity.HasKey(e => e.IdPais).HasName("Paises_pkey");

            entity.ToTable("Paises", "dbo");

            entity.HasIndex(e => e.CodigoISO2, "Paises_CodigoISO2_key").IsUnique();

            entity.HasIndex(e => e.CodigoISO3, "Paises_CodigoISO3_key").IsUnique();

            entity.Property(e => e.CodigoISO2)
                .HasMaxLength(2)
                .IsFixedLength();
            entity.Property(e => e.CodigoISO3)
                .HasMaxLength(3)
                .IsFixedLength();
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Nombre).HasMaxLength(100);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.PaisesCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_175");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.PaisesEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_177");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.PaisesModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_176");
        });

        modelBuilder.Entity<PaquetesDeViajes>(entity =>
        {
            entity.HasKey(e => e.IdPaqueteViaje).HasName("PaquetesDeViajes_pkey");

            entity.ToTable("PaquetesDeViajes", "dbo");

            entity.Property(e => e.Descripcion).HasMaxLength(600);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Nombre).HasMaxLength(140);
            entity.Property(e => e.Precio).HasPrecision(19, 4);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.PaquetesDeViajesCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_358");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.PaquetesDeViajesEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_360");

            entity.HasOne(d => d.IdAgenciaViajeNavigation).WithMany(p => p.PaquetesDeViajes)
                .HasForeignKey(d => d.IdAgenciaViaje)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_085");

            entity.HasOne(d => d.IdMonedaNavigation).WithMany(p => p.PaquetesDeViajes)
                .HasForeignKey(d => d.IdMoneda)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_086");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.PaquetesDeViajesModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_359");
        });

        modelBuilder.Entity<ParadasDeTransportes>(entity =>
        {
            entity.HasKey(e => e.IdParadaTransporte).HasName("ParadasDeTransportes_pkey");

            entity.ToTable("ParadasDeTransportes", "dbo", tb => tb.HasComment("Se conserva una ruta por parada; compartir una parada entre rutas requeriria revisar el modelo."));

            entity.HasIndex(e => new { e.IdRutaTransporte, e.Orden }, "ix_59_0")
                .IsUnique()
                .AreNullsDistinct(false);

            entity.Property(e => e.Direccion).HasMaxLength(250);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Nombre).HasMaxLength(120);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.ParadasDeTransportesCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_337");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.ParadasDeTransportesEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_339");

            entity.HasOne(d => d.IdCiudadNavigation).WithMany(p => p.ParadasDeTransportes)
                .HasForeignKey(d => d.IdCiudad)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_075");

            entity.HasOne(d => d.IdRutaTransporteNavigation).WithMany(p => p.ParadasDeTransportes)
                .HasForeignKey(d => d.IdRutaTransporte)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_074");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.ParadasDeTransportesModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_338");
        });

        modelBuilder.Entity<Pasajeros>(entity =>
        {
            entity.HasKey(e => e.IdPasajero).HasName("Pasajeros_pkey");

            entity.ToTable("Pasajeros", "dbo", tb => tb.HasComment("Se conserva DatosFiscales 1:N Pasajeros. Clientes y Pasajeros son independientes."));

            entity.Property(e => e.Apellidos).HasMaxLength(120);
            entity.Property(e => e.Correo).HasMaxLength(150);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Nombres).HasMaxLength(100);
            entity.Property(e => e.Telefono).HasMaxLength(25);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.PasajerosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_268");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.PasajerosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_270");

            entity.HasOne(d => d.IdDatosFiscalesNavigation).WithMany(p => p.Pasajeros)
                .HasForeignKey(d => d.IdDatosFiscales)
                .HasConstraintName("fk_029");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.PasajerosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_269");
        });

        modelBuilder.Entity<Permisos>(entity =>
        {
            entity.HasKey(e => e.IdPermiso).HasName("Permisos_pkey");

            entity.ToTable("Permisos", "dbo", tb => tb.HasComment("Cada fila es un permiso asignado a un solo rol. Su definicion compartida se referencia sin duplicar su significado."));

            entity.HasIndex(e => new { e.IdRol, e.IdDefinicionPermiso }, "ix_3_0")
                .IsUnique()
                .AreNullsDistinct(false);

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.PermisosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_169");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.PermisosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_171");

            entity.HasOne(d => d.IdDefinicionPermisoNavigation).WithMany(p => p.Permisos)
                .HasForeignKey(d => d.IdDefinicionPermiso)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_004");

            entity.HasOne(d => d.IdRolNavigation).WithMany(p => p.Permisos)
                .HasForeignKey(d => d.IdRol)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_003");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.PermisosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_170");
        });

        modelBuilder.Entity<Pistas>(entity =>
        {
            entity.HasKey(e => e.IdPista).HasName("Pistas_pkey");

            entity.ToTable("Pistas", "dbo");

            entity.HasIndex(e => new { e.IdAeropuerto, e.Codigo }, "ix_12_0")
                .IsUnique()
                .AreNullsDistinct(false);

            entity.Property(e => e.AnchoMetros).HasPrecision(7, 2);
            entity.Property(e => e.Codigo).HasMaxLength(15);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.LongitudMetros).HasPrecision(9, 2);
            entity.Property(e => e.Superficie).HasMaxLength(60);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.PistasCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_196");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.PistasEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_198");

            entity.HasOne(d => d.IdAeropuertoNavigation).WithMany(p => p.Pistas)
                .HasForeignKey(d => d.IdAeropuerto)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_012");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.PistasModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_197");
        });

        modelBuilder.Entity<PoliticasDeAccesos>(entity =>
        {
            entity.HasKey(e => e.IdPoliticaAcceso).HasName("PoliticasDeAccesos_pkey");

            entity.ToTable("PoliticasDeAccesos", "dbo", tb => tb.HasComment("Regla adoptada: cardinalidad propuesta RedesDeInternet 1:N PoliticasDeAccesos."));

            entity.Property(e => e.Descripcion).HasMaxLength(400);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Nombre).HasMaxLength(100);
            entity.Property(e => e.RequiereAutenticacion).HasDefaultValue(true);
            entity.Property(e => e.VelocidadMaximaMbps).HasPrecision(10, 2);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.PoliticasDeAccesosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_469");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.PoliticasDeAccesosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_471");

            entity.HasOne(d => d.IdRedInternetNavigation).WithMany(p => p.PoliticasDeAccesos)
                .HasForeignKey(d => d.IdRedInternet)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_152");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.PoliticasDeAccesosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_470");
        });

        modelBuilder.Entity<PolizasDeSeguros>(entity =>
        {
            entity.HasKey(e => e.IdPolizaSeguro).HasName("PolizasDeSeguros_pkey");

            entity.ToTable("PolizasDeSeguros", "dbo", tb => tb.HasComment("Regla adoptada: se propone Boletos 1:N PolizasDeSeguros; conexion confirmada, cardinalidad pendiente."));

            entity.HasIndex(e => new { e.IdAseguradora, e.NumeroPoliza }, "ix_45_0")
                .IsUnique()
                .AreNullsDistinct(false);

            entity.Property(e => e.Cobertura).HasMaxLength(500);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.NumeroPoliza).HasMaxLength(60);
            entity.Property(e => e.Prima).HasPrecision(19, 4);
            entity.Property(e => e.VigenciaFin).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.VigenciaInicio).HasColumnType("timestamp(6) without time zone");

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.PolizasDeSegurosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_295");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.PolizasDeSegurosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_297");

            entity.HasOne(d => d.IdAseguradoraNavigation).WithMany(p => p.PolizasDeSeguros)
                .HasForeignKey(d => d.IdAseguradora)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_046");

            entity.HasOne(d => d.IdBoletoNavigation).WithMany(p => p.PolizasDeSeguros)
                .HasForeignKey(d => d.IdBoleto)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_045");

            entity.HasOne(d => d.IdMonedaNavigation).WithMany(p => p.PolizasDeSeguros)
                .HasForeignKey(d => d.IdMoneda)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_047");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.PolizasDeSegurosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_296");
        });

        modelBuilder.Entity<Productos>(entity =>
        {
            entity.HasKey(e => e.IdProducto).HasName("Productos_pkey");

            entity.ToTable("Productos", "dbo");

            entity.HasIndex(e => e.Codigo, "Productos_Codigo_key").IsUnique();

            entity.Property(e => e.Codigo).HasMaxLength(40);
            entity.Property(e => e.Descripcion).HasMaxLength(300);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Nombre).HasMaxLength(140);
            entity.Property(e => e.PrecioVenta).HasPrecision(19, 4);
            entity.Property(e => e.UnidadMedida).HasMaxLength(30);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.ProductosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_415");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.ProductosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_417");

            entity.HasOne(d => d.IdMonedaNavigation).WithMany(p => p.Productos)
                .HasForeignKey(d => d.IdMoneda)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_124");

            entity.HasOne(d => d.IdTipoProductoNavigation).WithMany(p => p.Productos)
                .HasForeignKey(d => d.IdTipoProducto)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_123");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.ProductosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_416");
        });

        modelBuilder.Entity<Proveedores>(entity =>
        {
            entity.HasKey(e => e.IdProveedor).HasName("Proveedores_pkey");

            entity.ToTable("Proveedores", "dbo");

            entity.Property(e => e.Correo).HasMaxLength(150);
            entity.Property(e => e.Direccion).HasMaxLength(250);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.RFC).HasMaxLength(20);
            entity.Property(e => e.RazonSocial).HasMaxLength(180);
            entity.Property(e => e.Telefono).HasMaxLength(25);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.ProveedoresCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_418");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.ProveedoresEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_420");

            entity.HasOne(d => d.IdTipoProveedorNavigation).WithMany(p => p.Proveedores)
                .HasForeignKey(d => d.IdTipoProveedor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_125");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.ProveedoresModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_419");
        });

        modelBuilder.Entity<Puertas>(entity =>
        {
            entity.HasKey(e => e.IdPuerta).HasName("Puertas_pkey");

            entity.ToTable("Puertas", "dbo");

            entity.HasIndex(e => new { e.IdSala, e.Codigo }, "ix_11_0")
                .IsUnique()
                .AreNullsDistinct(false);

            entity.Property(e => e.Codigo).HasMaxLength(20);
            entity.Property(e => e.Descripcion).HasMaxLength(200);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.PuertasCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_193");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.PuertasEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_195");

            entity.HasOne(d => d.IdSalaNavigation).WithMany(p => p.Puertas)
                .HasForeignKey(d => d.IdSala)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_011");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.PuertasModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_194");
        });

        modelBuilder.Entity<Puestos>(entity =>
        {
            entity.HasKey(e => e.IdPuesto).HasName("Puestos_pkey");

            entity.ToTable("Puestos", "dbo");

            entity.Property(e => e.Descripcion).HasMaxLength(300);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Nombre).HasMaxLength(100);
            entity.Property(e => e.SalarioBase).HasPrecision(19, 4);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.PuestosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_391");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.PuestosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_393");

            entity.HasOne(d => d.IdMonedaNavigation).WithMany(p => p.Puestos)
                .HasForeignKey(d => d.IdMoneda)
                .HasConstraintName("fk_108");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.PuestosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_392");
        });

        modelBuilder.Entity<PuntosDeAcceso>(entity =>
        {
            entity.HasKey(e => e.IdPuntoAcceso).HasName("PuntosDeAcceso_pkey");

            entity.ToTable("PuntosDeAcceso", "dbo");

            entity.HasIndex(e => e.DireccionMAC, "PuntosDeAcceso_DireccionMAC_key").IsUnique();

            entity.Property(e => e.DireccionMAC).HasMaxLength(17);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Nombre).HasMaxLength(80);
            entity.Property(e => e.Ubicacion).HasMaxLength(200);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.PuntosDeAccesoCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_466");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.PuntosDeAccesoEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_468");

            entity.HasOne(d => d.IdRedInternetNavigation).WithMany(p => p.PuntosDeAcceso)
                .HasForeignKey(d => d.IdRedInternet)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_150");

            entity.HasOne(d => d.IdTerminalNavigation).WithMany(p => p.PuntosDeAcceso)
                .HasForeignKey(d => d.IdTerminal)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_151");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.PuntosDeAccesoModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_467");
        });

        modelBuilder.Entity<RedesDeInternet>(entity =>
        {
            entity.HasKey(e => e.IdRedInternet).HasName("RedesDeInternet_pkey");

            entity.ToTable("RedesDeInternet", "dbo");

            entity.Property(e => e.AnchoBandaMbps).HasPrecision(10, 2);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Nombre).HasMaxLength(100);
            entity.Property(e => e.RangoIP).HasMaxLength(50);
            entity.Property(e => e.TipoRed).HasMaxLength(20);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.RedesDeInternetCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_463");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.RedesDeInternetEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_465");

            entity.HasOne(d => d.IdContratoTelecomunicacionesNavigation).WithMany(p => p.RedesDeInternet)
                .HasForeignKey(d => d.IdContratoTelecomunicaciones)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_149");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.RedesDeInternetModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_464");
        });

        modelBuilder.Entity<RegistrosDeAccesos>(entity =>
        {
            entity.HasKey(e => e.IdRegistroAcceso).HasName("RegistrosDeAccesos_pkey");

            entity.ToTable("RegistrosDeAccesos", "dbo");

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaHoraAcceso).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Resultado).HasMaxLength(30);
            entity.Property(e => e.TipoMovimiento).HasMaxLength(15);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.RegistrosDeAccesosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_403");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.RegistrosDeAccesosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_405");

            entity.HasOne(d => d.IdCredencialEmpleadoNavigation).WithMany(p => p.RegistrosDeAccesos)
                .HasForeignKey(d => d.IdCredencialEmpleado)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_114");

            entity.HasOne(d => d.IdZonaRestringidaNavigation).WithMany(p => p.RegistrosDeAccesos)
                .HasForeignKey(d => d.IdZonaRestringida)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_115");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.RegistrosDeAccesosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_404");
        });

        modelBuilder.Entity<ReservasDeAgencias>(entity =>
        {
            entity.HasKey(e => e.IdReservaAgencia).HasName("ReservasDeAgencias_pkey");

            entity.ToTable("ReservasDeAgencias", "dbo", tb => tb.HasComment("Regla adoptada: conexion Pasajeros-ReservasDeAgencias. El paquete es opcional como propuesta."));

            entity.HasIndex(e => e.Folio, "ReservasDeAgencias_Folio_key").IsUnique();

            entity.Property(e => e.EstadoReserva)
                .HasMaxLength(30)
                .HasDefaultValueSql("'PENDIENTE'::character varying");
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaHoraReserva).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Folio).HasMaxLength(40);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.ReservasDeAgenciasCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_361");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.ReservasDeAgenciasEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_363");

            entity.HasOne(d => d.IdAgenteViajeNavigation).WithMany(p => p.ReservasDeAgencias)
                .HasForeignKey(d => d.IdAgenteViaje)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_088");

            entity.HasOne(d => d.IdMonedaNavigation).WithMany(p => p.ReservasDeAgencias)
                .HasForeignKey(d => d.IdMoneda)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_090");

            entity.HasOne(d => d.IdPaqueteViajeNavigation).WithMany(p => p.ReservasDeAgencias)
                .HasForeignKey(d => d.IdPaqueteViaje)
                .HasConstraintName("fk_089");

            entity.HasOne(d => d.IdPasajeroNavigation).WithMany(p => p.ReservasDeAgencias)
                .HasForeignKey(d => d.IdPasajero)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_087");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.ReservasDeAgenciasModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_362");
        });

        modelBuilder.Entity<ReservasDeEstacionamientos>(entity =>
        {
            entity.HasKey(e => e.IdReservaEstacionamiento).HasName("ReservasDeEstacionamientos_pkey");

            entity.ToTable("ReservasDeEstacionamientos", "dbo", tb => tb.HasComment("Estacionamiento derivado de la tarifa. IdPasajero es el beneficiario y puede diferir del titular de la reserva de agencia; esta regla evita inferir una DF inexistente. El total se calcula en una vista."));

            entity.Property(e => e.EntradaPrevista).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.EstadoReserva)
                .HasMaxLength(30)
                .HasDefaultValueSql("'PENDIENTE'::character varying");
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaHoraReserva).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.PrecioUnitarioPactado).HasPrecision(19, 4);
            entity.Property(e => e.SalidaPrevista).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.UnidadesCobradas).HasPrecision(12, 3);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.ReservasDeEstacionamientosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_379");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.ReservasDeEstacionamientosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_381");

            entity.HasOne(d => d.IdPasajeroNavigation).WithMany(p => p.ReservasDeEstacionamientos)
                .HasForeignKey(d => d.IdPasajero)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_103");

            entity.HasOne(d => d.IdReservaAgenciaNavigation).WithMany(p => p.ReservasDeEstacionamientos)
                .HasForeignKey(d => d.IdReservaAgencia)
                .HasConstraintName("fk_105");

            entity.HasOne(d => d.IdTarifaEstacionamientoNavigation).WithMany(p => p.ReservasDeEstacionamientos)
                .HasForeignKey(d => d.IdTarifaEstacionamiento)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_104");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.ReservasDeEstacionamientosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_380");
        });

        modelBuilder.Entity<ReservasDeTransportes>(entity =>
        {
            entity.HasKey(e => e.IdReservaTransporte).HasName("ReservasDeTransportes_pkey");

            entity.ToTable("ReservasDeTransportes", "dbo", tb => tb.HasComment("Servicio de fecha y horario determinados. La tarifa y el servicio deben referirse a la misma ruta. IdPasajero es el beneficiario y puede diferir del titular de la reserva de agencia."));

            entity.Property(e => e.EstadoReserva)
                .HasMaxLength(30)
                .HasDefaultValueSql("'PENDIENTE'::character varying");
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaHoraReserva).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.PrecioUnitarioPactado).HasPrecision(19, 4);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.ReservasDeTransportesCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_376");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.ReservasDeTransportesEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_378");

            entity.HasOne(d => d.IdPasajeroNavigation).WithMany(p => p.ReservasDeTransportes)
                .HasForeignKey(d => d.IdPasajero)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_099");

            entity.HasOne(d => d.IdReservaAgenciaNavigation).WithMany(p => p.ReservasDeTransportes)
                .HasForeignKey(d => d.IdReservaAgencia)
                .HasConstraintName("fk_102");

            entity.HasOne(d => d.IdServicioTransporteNavigation).WithMany(p => p.ReservasDeTransportes)
                .HasForeignKey(d => d.IdServicioTransporte)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_100");

            entity.HasOne(d => d.IdTarifaTransporteNavigation).WithMany(p => p.ReservasDeTransportes)
                .HasForeignKey(d => d.IdTarifaTransporte)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_101");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.ReservasDeTransportesModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_377");
        });

        modelBuilder.Entity<Roles>(entity =>
        {
            entity.HasKey(e => e.IdRol).HasName("Roles_pkey");

            entity.ToTable("Roles", "dbo", tb => tb.HasComment("Catálogo de roles que pueden compartir varios usuarios."));

            entity.Property(e => e.Descripcion).HasMaxLength(250);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Nombre).HasMaxLength(80);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.RolesCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_166");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.RolesEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_168");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.RolesModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_167");
        });

        modelBuilder.Entity<RutasDeTransportes>(entity =>
        {
            entity.HasKey(e => e.IdRutaTransporte).HasName("RutasDeTransportes_pkey");

            entity.ToTable("RutasDeTransportes", "dbo", tb => tb.HasComment("Regla adoptada: conexion y cardinalidad con Aeropuertos."));

            entity.Property(e => e.Destino).HasMaxLength(160);
            entity.Property(e => e.DistanciaKm).HasPrecision(9, 2);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Nombre).HasMaxLength(120);
            entity.Property(e => e.Origen).HasMaxLength(160);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.RutasDeTransportesCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_334");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.RutasDeTransportesEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_336");

            entity.HasOne(d => d.IdAeropuertoNavigation).WithMany(p => p.RutasDeTransportes)
                .HasForeignKey(d => d.IdAeropuerto)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_073");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.RutasDeTransportesModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_335");
        });

        modelBuilder.Entity<Salas>(entity =>
        {
            entity.HasKey(e => e.IdSala).HasName("Salas_pkey");

            entity.ToTable("Salas", "dbo");

            entity.HasIndex(e => new { e.IdTerminal, e.Nombre }, "ix_10_0")
                .IsUnique()
                .AreNullsDistinct(false);

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Nombre).HasMaxLength(60);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.SalasCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_190");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.SalasEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_192");

            entity.HasOne(d => d.IdTerminalNavigation).WithMany(p => p.Salas)
                .HasForeignKey(d => d.IdTerminal)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_010");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.SalasModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_191");
        });

        modelBuilder.Entity<ServiciosDeTransportes>(entity =>
        {
            entity.HasKey(e => e.IdServicioTransporte).HasName("ServiciosDeTransportes_pkey");

            entity.ToTable("ServiciosDeTransportes", "dbo", tb => tb.HasComment("Viaje en fecha y horario determinados. Regla adoptada para las cardinalidades con Transportes y RutasDeTransportes."));

            entity.Property(e => e.EstadoServicio)
                .HasMaxLength(30)
                .HasDefaultValueSql("'PROGRAMADO'::character varying");
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.LlegadaProgramada).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Observaciones).HasMaxLength(300);
            entity.Property(e => e.SalidaProgramada).HasColumnType("timestamp(6) without time zone");

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.ServiciosDeTransportesCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_343");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.ServiciosDeTransportesEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_345");

            entity.HasOne(d => d.IdRutaTransporteNavigation).WithMany(p => p.ServiciosDeTransportes)
                .HasForeignKey(d => d.IdRutaTransporte)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_079");

            entity.HasOne(d => d.IdTransporteNavigation).WithMany(p => p.ServiciosDeTransportes)
                .HasForeignKey(d => d.IdTransporte)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_078");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.ServiciosDeTransportesModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_344");
        });

        modelBuilder.Entity<SesionesDeInternet>(entity =>
        {
            entity.HasKey(e => e.IdSesionInternet).HasName("SesionesDeInternet_pkey");

            entity.ToTable("SesionesDeInternet", "dbo", tb => tb.HasComment("Regla adoptada: cardinalidad Clientes 1:N SesionesDeInternet. Validar que politica y punto de acceso pertenezcan a la misma red."));

            entity.Property(e => e.ConsumoMB).HasPrecision(14, 3);
            entity.Property(e => e.DireccionIP).HasMaxLength(45);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaHoraFin).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaHoraInicio).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.MACDispositivo).HasMaxLength(17);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.SesionesDeInternetCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_472");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.SesionesDeInternetEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_474");

            entity.HasOne(d => d.IdClienteNavigation).WithMany(p => p.SesionesDeInternet)
                .HasForeignKey(d => d.IdCliente)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_153");

            entity.HasOne(d => d.IdPoliticaAccesoNavigation).WithMany(p => p.SesionesDeInternet)
                .HasForeignKey(d => d.IdPoliticaAcceso)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_155");

            entity.HasOne(d => d.IdPuntoAccesoNavigation).WithMany(p => p.SesionesDeInternet)
                .HasForeignKey(d => d.IdPuntoAcceso)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_154");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.SesionesDeInternetModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_473");
        });

        modelBuilder.Entity<Sucursales>(entity =>
        {
            entity.HasKey(e => e.IdSucursal).HasName("Sucursales_pkey");

            entity.ToTable("Sucursales", "dbo");

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Nombre).HasMaxLength(100);
            entity.Property(e => e.Telefono).HasMaxLength(25);
            entity.Property(e => e.Ubicacion).HasMaxLength(200);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.SucursalesCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_352");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.SucursalesEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_354");

            entity.HasOne(d => d.IdAeropuertoNavigation).WithMany(p => p.Sucursales)
                .HasForeignKey(d => d.IdAeropuerto)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_083");

            entity.HasOne(d => d.IdAgenciaViajeNavigation).WithMany(p => p.Sucursales)
                .HasForeignKey(d => d.IdAgenciaViaje)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_082");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.SucursalesModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_353");
        });

        modelBuilder.Entity<TarifasDeEstacionamientos>(entity =>
        {
            entity.HasKey(e => e.IdTarifaEstacionamiento).HasName("TarifasDeEstacionamientos_pkey");

            entity.ToTable("TarifasDeEstacionamientos", "dbo", tb => tb.HasComment("Regla adoptada: Estacionamientos 1:N TarifasDeEstacionamientos."));

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Importe).HasPrecision(19, 4);
            entity.Property(e => e.Nombre).HasMaxLength(80);
            entity.Property(e => e.UnidadCobro).HasMaxLength(20);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.TarifasDeEstacionamientosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_319");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.TarifasDeEstacionamientosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_321");

            entity.HasOne(d => d.IdEstacionamientoNavigation).WithMany(p => p.TarifasDeEstacionamientos)
                .HasForeignKey(d => d.IdEstacionamiento)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_065");

            entity.HasOne(d => d.IdMonedaNavigation).WithMany(p => p.TarifasDeEstacionamientos)
                .HasForeignKey(d => d.IdMoneda)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_066");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.TarifasDeEstacionamientosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_320");
        });

        modelBuilder.Entity<TarifasDeTransportes>(entity =>
        {
            entity.HasKey(e => e.IdTarifaTransporte).HasName("TarifasDeTransportes_pkey");

            entity.ToTable("TarifasDeTransportes", "dbo");

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Nombre).HasMaxLength(80);
            entity.Property(e => e.Precio).HasPrecision(19, 4);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.TarifasDeTransportesCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_340");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.TarifasDeTransportesEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_342");

            entity.HasOne(d => d.IdMonedaNavigation).WithMany(p => p.TarifasDeTransportes)
                .HasForeignKey(d => d.IdMoneda)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_077");

            entity.HasOne(d => d.IdRutaTransporteNavigation).WithMany(p => p.TarifasDeTransportes)
                .HasForeignKey(d => d.IdRutaTransporte)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_076");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.TarifasDeTransportesModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_341");
        });

        modelBuilder.Entity<TarifasDeVuelos>(entity =>
        {
            entity.HasKey(e => e.IdTarifaVuelo).HasName("TarifasDeVuelos_pkey");

            entity.ToTable("TarifasDeVuelos", "dbo", tb => tb.HasComment("Cada tarifa pertenece a un vuelo. PrecioReferencia puede variar: no determina el precio historico pactado de cada boleto. Moneda debe coincidir con la de la factura de la venta."));

            entity.Property(e => e.Condiciones).HasMaxLength(500);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Nombre).HasMaxLength(80);
            entity.Property(e => e.PrecioReferencia).HasPrecision(19, 4);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.TarifasDeVuelosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_259");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.TarifasDeVuelosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_261");

            entity.HasOne(d => d.IdMonedaNavigation).WithMany(p => p.TarifasDeVuelos)
                .HasForeignKey(d => d.IdMoneda)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_026");

            entity.HasOne(d => d.IdVueloNavigation).WithMany(p => p.TarifasDeVuelos)
                .HasForeignKey(d => d.IdVuelo)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_025");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.TarifasDeVuelosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_260");
        });

        modelBuilder.Entity<Telefonos>(entity =>
        {
            entity.HasKey(e => e.IdTelefono).HasName("Telefonos_pkey");

            entity.ToTable("Telefonos", "dbo", tb => tb.HasComment("Regla adoptada: cardinalidades con LineasTelefonicas y Departamentos."));

            entity.HasIndex(e => e.NumeroInventario, "Telefonos_NumeroInventario_key").IsUnique();

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.Extension).HasMaxLength(15);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.MarcaModelo).HasMaxLength(100);
            entity.Property(e => e.NumeroInventario).HasMaxLength(40);
            entity.Property(e => e.Ubicacion).HasMaxLength(180);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.TelefonosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_457");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.TelefonosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_459");

            entity.HasOne(d => d.IdDepartamentoNavigation).WithMany(p => p.Telefonos)
                .HasForeignKey(d => d.IdDepartamento)
                .HasConstraintName("fk_147");

            entity.HasOne(d => d.IdLineaTelefonicaNavigation).WithMany(p => p.Telefonos)
                .HasForeignKey(d => d.IdLineaTelefonica)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_145");

            entity.HasOne(d => d.IdTerminalNavigation).WithMany(p => p.Telefonos)
                .HasForeignKey(d => d.IdTerminal)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_146");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.TelefonosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_458");
        });

        modelBuilder.Entity<Terminales>(entity =>
        {
            entity.HasKey(e => e.IdTerminal).HasName("Terminales_pkey");

            entity.ToTable("Terminales", "dbo");

            entity.HasIndex(e => new { e.IdAeropuerto, e.Nombre }, "ix_9_0")
                .IsUnique()
                .AreNullsDistinct(false);

            entity.Property(e => e.Descripcion).HasMaxLength(250);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Nombre).HasMaxLength(80);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.TerminalesCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_187");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.TerminalesEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_189");

            entity.HasOne(d => d.IdAeropuertoNavigation).WithMany(p => p.Terminales)
                .HasForeignKey(d => d.IdAeropuerto)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_009");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.TerminalesModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_188");
        });

        modelBuilder.Entity<Tiendas>(entity =>
        {
            entity.HasKey(e => e.IdTienda).HasName("Tiendas_pkey");

            entity.ToTable("Tiendas", "dbo", tb => tb.HasComment("Regla adoptada: la conexion Empleados-Tiendas se propone como responsable de tienda."));

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Nombre).HasMaxLength(140);
            entity.Property(e => e.NumeroLocal).HasMaxLength(30);
            entity.Property(e => e.Telefono).HasMaxLength(25);
            entity.Property(e => e.Ubicacion).HasMaxLength(200);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.TiendasCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_409");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.TiendasEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_411");

            entity.HasOne(d => d.IdAeropuertoNavigation).WithMany(p => p.Tiendas)
                .HasForeignKey(d => d.IdAeropuerto)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_118");

            entity.HasOne(d => d.IdEmpleadoResponsableNavigation).WithMany(p => p.Tiendas)
                .HasForeignKey(d => d.IdEmpleadoResponsable)
                .HasConstraintName("fk_120");

            entity.HasOne(d => d.IdTipoTiendaNavigation).WithMany(p => p.Tiendas)
                .HasForeignKey(d => d.IdTipoTienda)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_119");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.TiendasModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_410");
        });

        modelBuilder.Entity<TiposDeAseguradoras>(entity =>
        {
            entity.HasKey(e => e.IdTipoAseguradora).HasName("TiposDeAseguradoras_pkey");

            entity.ToTable("TiposDeAseguradoras", "dbo", tb => tb.HasComment("Clasificacion propuesta 1:N; cada registro de negocio pertenece a un tipo y un tipo puede clasificar varios registros."));

            entity.HasIndex(e => e.Nombre, "TiposDeAseguradoras_Nombre_key").IsUnique();

            entity.Property(e => e.Descripcion).HasMaxLength(250);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Nombre).HasMaxLength(80);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.TiposDeAseguradorasCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_220");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.TiposDeAseguradorasEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_222");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.TiposDeAseguradorasModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_221");
        });

        modelBuilder.Entity<TiposDeAsientos>(entity =>
        {
            entity.HasKey(e => e.IdTipoAsiento).HasName("TiposDeAsientos_pkey");

            entity.ToTable("TiposDeAsientos", "dbo", tb => tb.HasComment("Clasificacion propuesta 1:N; cada registro de negocio pertenece a un tipo y un tipo puede clasificar varios registros."));

            entity.HasIndex(e => e.Nombre, "TiposDeAsientos_Nombre_key").IsUnique();

            entity.Property(e => e.Descripcion).HasMaxLength(250);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Nombre).HasMaxLength(80);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.TiposDeAsientosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_202");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.TiposDeAsientosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_204");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.TiposDeAsientosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_203");
        });

        modelBuilder.Entity<TiposDeCheckIns>(entity =>
        {
            entity.HasKey(e => e.IdTipoCheckIn).HasName("TiposDeCheckIns_pkey");

            entity.ToTable("TiposDeCheckIns", "dbo", tb => tb.HasComment("Clasificacion propuesta 1:N; cada registro de negocio pertenece a un tipo y un tipo puede clasificar varios registros."));

            entity.HasIndex(e => e.Nombre, "TiposDeCheckIns_Nombre_key").IsUnique();

            entity.Property(e => e.Descripcion).HasMaxLength(250);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Nombre).HasMaxLength(80);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.TiposDeCheckInsCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_214");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.TiposDeCheckInsEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_216");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.TiposDeCheckInsModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_215");
        });

        modelBuilder.Entity<TiposDeClientes>(entity =>
        {
            entity.HasKey(e => e.IdTipoCliente).HasName("TiposDeClientes_pkey");

            entity.ToTable("TiposDeClientes", "dbo", tb => tb.HasComment("Clasificacion propuesta 1:N; cada registro de negocio pertenece a un tipo y un tipo puede clasificar varios registros."));

            entity.HasIndex(e => e.Nombre, "TiposDeClientes_Nombre_key").IsUnique();

            entity.Property(e => e.Descripcion).HasMaxLength(250);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Nombre).HasMaxLength(80);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.TiposDeClientesCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_232");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.TiposDeClientesEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_234");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.TiposDeClientesModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_233");
        });

        modelBuilder.Entity<TiposDeDocumentaciones>(entity =>
        {
            entity.HasKey(e => e.IdTipoDocumentacion).HasName("TiposDeDocumentaciones_pkey");

            entity.ToTable("TiposDeDocumentaciones", "dbo", tb => tb.HasComment("Catalogo de documentaciones especiales: mascotas, instrumentos y paquetes grandes. No clasifica pasaportes ni identificaciones personales."));

            entity.HasIndex(e => e.Nombre, "TiposDeDocumentaciones_Nombre_key").IsUnique();

            entity.Property(e => e.Descripcion).HasMaxLength(250);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Nombre).HasMaxLength(80);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.TiposDeDocumentacionesCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_211");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.TiposDeDocumentacionesEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_213");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.TiposDeDocumentacionesModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_212");
        });

        modelBuilder.Entity<TiposDeEquipajes>(entity =>
        {
            entity.HasKey(e => e.IdTipoEquipaje).HasName("TiposDeEquipajes_pkey");

            entity.ToTable("TiposDeEquipajes", "dbo", tb => tb.HasComment("Clasificacion propuesta 1:N; cada registro de negocio pertenece a un tipo y un tipo puede clasificar varios registros."));

            entity.HasIndex(e => e.Nombre, "TiposDeEquipajes_Nombre_key").IsUnique();

            entity.Property(e => e.Descripcion).HasMaxLength(250);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Nombre).HasMaxLength(80);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.TiposDeEquipajesCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_208");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.TiposDeEquipajesEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_210");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.TiposDeEquipajesModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_209");
        });

        modelBuilder.Entity<TiposDeEstacionamientos>(entity =>
        {
            entity.HasKey(e => e.IdTipoEstacionamiento).HasName("TiposDeEstacionamientos_pkey");

            entity.ToTable("TiposDeEstacionamientos", "dbo", tb => tb.HasComment("Clasificacion propuesta 1:N; cada registro de negocio pertenece a un tipo y un tipo puede clasificar varios registros."));

            entity.HasIndex(e => e.Nombre, "TiposDeEstacionamientos_Nombre_key").IsUnique();

            entity.Property(e => e.Descripcion).HasMaxLength(250);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Nombre).HasMaxLength(80);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.TiposDeEstacionamientosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_223");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.TiposDeEstacionamientosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_225");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.TiposDeEstacionamientosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_224");
        });

        modelBuilder.Entity<TiposDeIdentificaciones>(entity =>
        {
            entity.HasKey(e => e.IdTipoIdentificacion).HasName("TiposDeIdentificaciones_pkey");

            entity.ToTable("TiposDeIdentificaciones", "dbo", tb => tb.HasComment("Tipos de identificacion personal presentada: pasaporte, identificacion oficial, permiso de residencia."));

            entity.HasIndex(e => e.Nombre, "TiposDeIdentificaciones_Nombre_key").IsUnique();

            entity.Property(e => e.Descripcion).HasMaxLength(250);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Nombre).HasMaxLength(80);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.TiposDeIdentificacionesCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_496");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.TiposDeIdentificacionesEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_498");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.TiposDeIdentificacionesModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_497");
        });

        modelBuilder.Entity<TiposDePagos>(entity =>
        {
            entity.HasKey(e => e.IdTipoPago).HasName("TiposDePagos_pkey");

            entity.ToTable("TiposDePagos", "dbo", tb => tb.HasComment("Clasificacion propuesta 1:N; cada registro de negocio pertenece a un tipo y un tipo puede clasificar varios registros."));

            entity.HasIndex(e => e.Nombre, "TiposDePagos_Nombre_key").IsUnique();

            entity.Property(e => e.Descripcion).HasMaxLength(250);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Nombre).HasMaxLength(80);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.TiposDePagosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_217");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.TiposDePagosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_219");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.TiposDePagosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_218");
        });

        modelBuilder.Entity<TiposDeProductos>(entity =>
        {
            entity.HasKey(e => e.IdTipoProducto).HasName("TiposDeProductos_pkey");

            entity.ToTable("TiposDeProductos", "dbo", tb => tb.HasComment("Clasificacion propuesta 1:N; cada registro de negocio pertenece a un tipo y un tipo puede clasificar varios registros."));

            entity.HasIndex(e => e.Nombre, "TiposDeProductos_Nombre_key").IsUnique();

            entity.Property(e => e.Descripcion).HasMaxLength(250);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Nombre).HasMaxLength(80);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.TiposDeProductosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_235");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.TiposDeProductosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_237");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.TiposDeProductosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_236");
        });

        modelBuilder.Entity<TiposDeProveedores>(entity =>
        {
            entity.HasKey(e => e.IdTipoProveedor).HasName("TiposDeProveedores_pkey");

            entity.ToTable("TiposDeProveedores", "dbo", tb => tb.HasComment("Clasificacion propuesta 1:N; cada registro de negocio pertenece a un tipo y un tipo puede clasificar varios registros."));

            entity.HasIndex(e => e.Nombre, "TiposDeProveedores_Nombre_key").IsUnique();

            entity.Property(e => e.Descripcion).HasMaxLength(250);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Nombre).HasMaxLength(80);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.TiposDeProveedoresCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_238");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.TiposDeProveedoresEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_240");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.TiposDeProveedoresModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_239");
        });

        modelBuilder.Entity<TiposDeTiendas>(entity =>
        {
            entity.HasKey(e => e.IdTipoTienda).HasName("TiposDeTiendas_pkey");

            entity.ToTable("TiposDeTiendas", "dbo", tb => tb.HasComment("Clasificacion propuesta 1:N; cada registro de negocio pertenece a un tipo y un tipo puede clasificar varios registros."));

            entity.HasIndex(e => e.Nombre, "TiposDeTiendas_Nombre_key").IsUnique();

            entity.Property(e => e.Descripcion).HasMaxLength(250);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Nombre).HasMaxLength(80);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.TiposDeTiendasCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_229");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.TiposDeTiendasEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_231");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.TiposDeTiendasModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_230");
        });

        modelBuilder.Entity<TiposDeTransportes>(entity =>
        {
            entity.HasKey(e => e.IdTipoTransporte).HasName("TiposDeTransportes_pkey");

            entity.ToTable("TiposDeTransportes", "dbo", tb => tb.HasComment("Clasificacion propuesta 1:N; cada registro de negocio pertenece a un tipo y un tipo puede clasificar varios registros."));

            entity.HasIndex(e => e.Nombre, "TiposDeTransportes_Nombre_key").IsUnique();

            entity.Property(e => e.Descripcion).HasMaxLength(250);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Nombre).HasMaxLength(80);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.TiposDeTransportesCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_226");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.TiposDeTransportesEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_228");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.TiposDeTransportesModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_227");
        });

        modelBuilder.Entity<Transportes>(entity =>
        {
            entity.HasKey(e => e.IdTransporte).HasName("Transportes_pkey");

            entity.ToTable("Transportes", "dbo", tb => tb.HasComment("Cada fila representa un vehiculo."));

            entity.HasIndex(e => new { e.IdPaisRegistro, e.Placa }, "ix_56_0")
                .IsUnique()
                .AreNullsDistinct(false);

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Marca).HasMaxLength(60);
            entity.Property(e => e.Modelo).HasMaxLength(80);
            entity.Property(e => e.NumeroEconomico).HasMaxLength(30);
            entity.Property(e => e.Placa).HasMaxLength(20);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.TransportesCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_328");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.TransportesEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_330");

            entity.HasOne(d => d.IdPaisRegistroNavigation).WithMany(p => p.Transportes)
                .HasForeignKey(d => d.IdPaisRegistro)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_070");

            entity.HasOne(d => d.IdTipoTransporteNavigation).WithMany(p => p.Transportes)
                .HasForeignKey(d => d.IdTipoTransporte)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_069");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.TransportesModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_329");
        });

        modelBuilder.Entity<Tripulaciones>(entity =>
        {
            entity.HasKey(e => e.IdTripulacion).HasName("Tripulaciones_pkey");

            entity.ToTable("Tripulaciones", "dbo", tb => tb.HasComment("Cada fila asigna un empleado a un vuelo; respeta Tripulaciones N:1 Empleados y N:1 Vuelos."));

            entity.HasIndex(e => new { e.IdEmpleado, e.IdVuelo }, "ix_82_0")
                .IsUnique()
                .AreNullsDistinct(false);

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaHoraAsignacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Funcion).HasMaxLength(80);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.TripulacionesCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_406");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.TripulacionesEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_408");

            entity.HasOne(d => d.IdEmpleadoNavigation).WithMany(p => p.Tripulaciones)
                .HasForeignKey(d => d.IdEmpleado)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_116");

            entity.HasOne(d => d.IdVueloNavigation).WithMany(p => p.Tripulaciones)
                .HasForeignKey(d => d.IdVuelo)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_117");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.TripulacionesModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_407");
        });

        modelBuilder.Entity<UsosDeEstacionamientos>(entity =>
        {
            entity.HasKey(e => e.IdUsoEstacionamiento).HasName("UsosDeEstacionamientos_pkey");

            entity.ToTable("UsosDeEstacionamientos", "dbo", tb => tb.HasComment("Regla adoptada: tabla asociativa propuesta entre Pasajeros y Estacionamientos."));

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaHoraEntrada).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaHoraSalida).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.ImporteCobrado).HasPrecision(19, 4);
            entity.Property(e => e.PlacaVehiculo).HasMaxLength(20);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.UsosDeEstacionamientosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_313");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.UsosDeEstacionamientosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_315");

            entity.HasOne(d => d.IdEstacionamientoNavigation).WithMany(p => p.UsosDeEstacionamientos)
                .HasForeignKey(d => d.IdEstacionamiento)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_060");

            entity.HasOne(d => d.IdMonedaNavigation).WithMany(p => p.UsosDeEstacionamientos)
                .HasForeignKey(d => d.IdMoneda)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_061");

            entity.HasOne(d => d.IdPasajeroNavigation).WithMany(p => p.UsosDeEstacionamientos)
                .HasForeignKey(d => d.IdPasajero)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_059");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.UsosDeEstacionamientosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_314");
        });

        modelBuilder.Entity<Usuarios>(entity =>
        {
            entity.HasIndex(e => e.IdRol, "IX_Usuarios_IdRol");
            entity.HasOne(d => d.RolAsignado).WithMany(p => p.Usuarios)
                .HasForeignKey(d => d.IdRol)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK_Usuarios_Roles");

            entity.HasKey(e => e.IdUsuario).HasName("Usuarios_pkey");

            entity.ToTable("Usuarios", "dbo");

            entity.HasIndex(e => e.Correo, "Usuarios_Correo_key").IsUnique();

            entity.HasIndex(e => e.NombreUsuario, "Usuarios_NombreUsuario_key").IsUnique();

            entity.Property(e => e.ContrasenaHash).HasMaxLength(255);
            entity.Property(e => e.Correo).HasMaxLength(150);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.NombreCompleto).HasMaxLength(180);
            entity.Property(e => e.NombreUsuario).HasMaxLength(50);
            entity.Property(e => e.UltimoAcceso).HasColumnType("timestamp(6) without time zone");

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.InverseCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .HasConstraintName("fk_001");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.InverseEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_165");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.InverseModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_164");
        });

        modelBuilder.Entity<Ventas>(entity =>
        {
            entity.HasKey(e => e.IdVenta).HasName("Ventas_pkey");

            entity.ToTable("Ventas", "dbo", tb => tb.HasComment("Supertipo de VentasDeBoletos y VentasDeProductos. Especializacion disjunta y total al confirmar; BORRADOR es un estado transitorio. No unifica Clientes con Pasajeros."));

            entity.Property(e => e.EstadoVenta)
                .HasMaxLength(15)
                .HasDefaultValueSql("'BORRADOR'::character varying");
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaHoraVenta).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.VentasCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_481");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.VentasEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_483");

            entity.HasOne(d => d.IdClienteNavigation).WithMany(p => p.Ventas)
                .HasForeignKey(d => d.IdCliente)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_157");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.VentasModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_482");
        });

        modelBuilder.Entity<VentasDeBoletos>(entity =>
        {
            entity.HasKey(e => e.IdVentaBoleto).HasName("VentasDeBoletos_pkey");

            entity.ToTable("VentasDeBoletos", "dbo", tb => tb.HasComment("Subtipo disjunto de Ventas. Una venta agrupa boletos de un vuelo. IdPago referencia el pago que puede cubrir varias ventas. El comprador se obtiene mediante Ventas.IdCliente."));

            entity.HasIndex(e => e.IdVenta, "VentasDeBoletos_IdVenta_key").IsUnique();

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.VentasDeBoletosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_304");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.VentasDeBoletosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_306");

            entity.HasOne(d => d.IdPagoNavigation).WithMany(p => p.VentasDeBoletos)
                .HasForeignKey(d => d.IdPago)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_054");

            entity.HasOne(d => d.IdVentaNavigation).WithOne(p => p.VentasDeBoletos)
                .HasForeignKey<VentasDeBoletos>(d => d.IdVenta)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_055");

            entity.HasOne(d => d.IdVueloNavigation).WithMany(p => p.VentasDeBoletos)
                .HasForeignKey(d => d.IdVuelo)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_053");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.VentasDeBoletosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_305");
        });

        modelBuilder.Entity<VentasDeProductos>(entity =>
        {
            entity.HasKey(e => e.IdVentaProducto).HasName("VentasDeProductos_pkey");

            entity.ToTable("VentasDeProductos", "dbo", tb => tb.HasComment("Subtipo disjunto de Ventas. Tiendas no se agrega aqui porque esa conexion no fue confirmada; la normalizacion no resuelve por si sola ese alcance operativo."));

            entity.HasIndex(e => e.IdVenta, "VentasDeProductos_IdVenta_key").IsUnique();

            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.VentasDeProductosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_430");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.VentasDeProductosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_432");

            entity.HasOne(d => d.IdVentaNavigation).WithOne(p => p.VentasDeProductos)
                .HasForeignKey<VentasDeProductos>(d => d.IdVenta)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_132");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.VentasDeProductosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_431");
        });

        modelBuilder.Entity<Vuelos>(entity =>
        {
            entity.HasKey(e => e.IdVuelo).HasName("Vuelos_pkey");

            entity.ToTable("Vuelos", "dbo", tb => tb.HasComment("Regla adoptada: Aviones 1:N Vuelos y la conexion directa IdSala. Cada fila representa una salida concreta, no solo un numero recurrente de vuelo."));

            entity.HasIndex(e => new { e.IdAerolinea, e.NumeroVuelo, e.SalidaProgramada }, "ix_31_0")
                .IsUnique()
                .AreNullsDistinct(false);

            entity.Property(e => e.EstadoVuelo)
                .HasMaxLength(30)
                .HasDefaultValueSql("'PROGRAMADO'::character varying");
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.LlegadaProgramada).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.LlegadaReal).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.NumeroVuelo).HasMaxLength(15);
            entity.Property(e => e.SalidaProgramada).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.SalidaReal).HasColumnType("timestamp(6) without time zone");

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.VuelosCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_253");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.VuelosEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_255");

            entity.HasOne(d => d.IdAerolineaNavigation).WithMany(p => p.Vuelos)
                .HasForeignKey(d => d.IdAerolinea)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_019");

            entity.HasOne(d => d.IdAeropuertoDestinoNavigation).WithMany(p => p.VuelosIdAeropuertoDestinoNavigation)
                .HasForeignKey(d => d.IdAeropuertoDestino)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_021");

            entity.HasOne(d => d.IdAeropuertoOrigenNavigation).WithMany(p => p.VuelosIdAeropuertoOrigenNavigation)
                .HasForeignKey(d => d.IdAeropuertoOrigen)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_020");

            entity.HasOne(d => d.IdAvionNavigation).WithMany(p => p.Vuelos)
                .HasForeignKey(d => d.IdAvion)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_022");

            entity.HasOne(d => d.IdSalaNavigation).WithMany(p => p.Vuelos)
                .HasForeignKey(d => d.IdSala)
                .HasConstraintName("fk_023");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.VuelosModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_254");
        });

        modelBuilder.Entity<ZonasRestringidas>(entity =>
        {
            entity.HasKey(e => e.IdZonaRestringida).HasName("ZonasRestringidas_pkey");

            entity.ToTable("ZonasRestringidas", "dbo");

            entity.Property(e => e.Descripcion).HasMaxLength(250);
            entity.Property(e => e.Estatus).HasDefaultValue(true);
            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(clock_timestamp() AT TIME ZONE 'UTC'::text)")
                .HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.NivelAcceso).HasDefaultValue(1);
            entity.Property(e => e.Nombre).HasMaxLength(100);

            entity.HasOne(d => d.CreadoPorNavigation).WithMany(p => p.ZonasRestringidasCreadoPorNavigation)
                .HasForeignKey(d => d.CreadoPor)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_199");

            entity.HasOne(d => d.EliminadoPorNavigation).WithMany(p => p.ZonasRestringidasEliminadoPorNavigation)
                .HasForeignKey(d => d.EliminadoPor)
                .HasConstraintName("fk_201");

            entity.HasOne(d => d.IdAeropuertoNavigation).WithMany(p => p.ZonasRestringidas)
                .HasForeignKey(d => d.IdAeropuerto)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("fk_013");

            entity.HasOne(d => d.ModificadoPorNavigation).WithMany(p => p.ZonasRestringidasModificadoPorNavigation)
                .HasForeignKey(d => d.ModificadoPor)
                .HasConstraintName("fk_200");
        });

        modelBuilder.Entity<vAsientosConComponentes>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("vAsientosConComponentes", "dbo");

            entity.Property(e => e.Estatus).HasMaxLength(10);
            entity.Property(e => e.FechaCreacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Numero).HasMaxLength(10);
        });

        modelBuilder.Entity<vBoletosConContexto>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("vBoletosConContexto", "dbo");

            entity.Property(e => e.CodigoBoleto).HasMaxLength(40);
            entity.Property(e => e.Estatus).HasMaxLength(10);
            entity.Property(e => e.FechaCreacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEmision).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Moneda)
                .HasMaxLength(3)
                .IsFixedLength();
            entity.Property(e => e.PrecioPactado).HasPrecision(19, 4);
        });

        modelBuilder.Entity<vCheckInsConContexto>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("vCheckInsConContexto", "dbo");

            entity.Property(e => e.CodigoEmbarque).HasMaxLength(50);
            entity.Property(e => e.Estatus).HasMaxLength(10);
            entity.Property(e => e.FechaCreacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaHoraCheckIn).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.NumeroIdentificacion).HasMaxLength(60);
            entity.Property(e => e.Observaciones).HasMaxLength(250);
            entity.Property(e => e.TipoIdentificacion).HasMaxLength(80);
        });

        modelBuilder.Entity<vComisionesConImportes>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("vComisionesConImportes", "dbo");

            entity.Property(e => e.BaseComision).HasPrecision(19, 4);
            entity.Property(e => e.Estatus).HasMaxLength(10);
            entity.Property(e => e.FechaCreacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaHoraComision).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Importe).HasPrecision(19, 4);
            entity.Property(e => e.PorcentajeAplicado).HasPrecision(5, 2);
        });

        modelBuilder.Entity<vComprasConTotales>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("vComprasConTotales", "dbo");

            entity.Property(e => e.Estatus).HasMaxLength(10);
            entity.Property(e => e.FechaCreacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaHoraCompra).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Folio).HasMaxLength(40);
            entity.Property(e => e.Total).HasPrecision(19, 4);
        });

        modelBuilder.Entity<vDocumentacionesConContexto>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("vDocumentacionesConContexto", "dbo");

            entity.Property(e => e.AltoCm).HasPrecision(7, 2);
            entity.Property(e => e.AnchoCm).HasPrecision(7, 2);
            entity.Property(e => e.CodigoDocumentacion).HasMaxLength(50);
            entity.Property(e => e.Descripcion).HasMaxLength(300);
            entity.Property(e => e.EstadoRevision).HasMaxLength(12);
            entity.Property(e => e.Estatus).HasMaxLength(10);
            entity.Property(e => e.FechaCreacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.LargoCm).HasPrecision(7, 2);
            entity.Property(e => e.Observaciones).HasMaxLength(400);
            entity.Property(e => e.PesoTotalKg).HasPrecision(9, 2);
        });

        modelBuilder.Entity<vEquipajesConContexto>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("vEquipajesConContexto", "dbo");

            entity.Property(e => e.AltoCm).HasPrecision(7, 2);
            entity.Property(e => e.AnchoCm).HasPrecision(7, 2);
            entity.Property(e => e.Descripcion).HasMaxLength(250);
            entity.Property(e => e.Estatus).HasMaxLength(10);
            entity.Property(e => e.Etiqueta).HasMaxLength(40);
            entity.Property(e => e.FechaCreacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.LargoCm).HasPrecision(7, 2);
            entity.Property(e => e.ModalidadTransporte).HasMaxLength(10);
            entity.Property(e => e.PesoKg).HasPrecision(7, 2);
        });

        modelBuilder.Entity<vHorariosConCruce>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("vHorariosConCruce", "dbo");

            entity.Property(e => e.CruzaMedianoche).HasColumnType("bit(1)");
            entity.Property(e => e.Descripcion).HasMaxLength(160);
            entity.Property(e => e.Estatus).HasMaxLength(10);
            entity.Property(e => e.FechaCreacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Nombre).HasMaxLength(80);
        });

        modelBuilder.Entity<vImportesDeDetallesDeFacturas>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("vImportesDeDetallesDeFacturas", "dbo");

            entity.Property(e => e.Cantidad).HasPrecision(12, 3);
            entity.Property(e => e.Descripcion).HasMaxLength(300);
            entity.Property(e => e.Descuento).HasPrecision(19, 4);
            entity.Property(e => e.Estatus).HasMaxLength(10);
            entity.Property(e => e.FechaCreacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.PrecioUnitario).HasPrecision(19, 4);
            entity.Property(e => e.SubtotalLinea).HasPrecision(19, 4);
        });

        modelBuilder.Entity<vImportesDeImpuestos>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("vImportesDeImpuestos", "dbo");

            entity.Property(e => e.BaseGravable).HasPrecision(19, 4);
            entity.Property(e => e.Estatus).HasMaxLength(10);
            entity.Property(e => e.FechaCreacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Importe).HasPrecision(19, 4);
            entity.Property(e => e.TasaAplicada).HasPrecision(9, 6);
        });

        modelBuilder.Entity<vNotasDeCreditosConTotales>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("vNotasDeCreditosConTotales", "dbo");

            entity.Property(e => e.Estatus).HasMaxLength(10);
            entity.Property(e => e.FechaCreacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaHoraEmision).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Folio).HasMaxLength(40);
            entity.Property(e => e.Motivo).HasMaxLength(300);
            entity.Property(e => e.Total).HasPrecision(19, 4);
        });

        modelBuilder.Entity<vReservasDeAgenciasConTotales>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("vReservasDeAgenciasConTotales", "dbo");

            entity.Property(e => e.EstadoReserva).HasMaxLength(30);
            entity.Property(e => e.Estatus).HasMaxLength(10);
            entity.Property(e => e.FechaCreacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaHoraReserva).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Folio).HasMaxLength(40);
            entity.Property(e => e.Total).HasPrecision(19, 4);
        });

        modelBuilder.Entity<vReservasDeEstacionamientosConTotales>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("vReservasDeEstacionamientosConTotales", "dbo");

            entity.Property(e => e.EntradaPrevista).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.EstadoReserva).HasMaxLength(30);
            entity.Property(e => e.Estatus).HasMaxLength(10);
            entity.Property(e => e.FechaCreacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaHoraReserva).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.PrecioUnitarioPactado).HasPrecision(19, 4);
            entity.Property(e => e.SalidaPrevista).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Total).HasPrecision(19, 4);
            entity.Property(e => e.UnidadesCobradas).HasPrecision(12, 3);
        });

        modelBuilder.Entity<vReservasDeTransportesConTotales>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("vReservasDeTransportesConTotales", "dbo");

            entity.Property(e => e.EstadoReserva).HasMaxLength(30);
            entity.Property(e => e.Estatus).HasMaxLength(10);
            entity.Property(e => e.FechaCreacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaHoraReserva).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.PrecioUnitarioPactado).HasPrecision(19, 4);
            entity.Property(e => e.Total).HasPrecision(19, 4);
        });

        modelBuilder.Entity<vTotalesDeFacturas>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("vTotalesDeFacturas", "dbo");

            entity.Property(e => e.Estatus).HasMaxLength(10);
            entity.Property(e => e.FechaCreacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaHoraEmision).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Folio).HasMaxLength(40);
            entity.Property(e => e.Subtotal).HasPrecision(19, 4);
            entity.Property(e => e.Total).HasPrecision(19, 4);
            entity.Property(e => e.TotalImpuestos).HasPrecision(19, 4);
        });

        modelBuilder.Entity<vVentasFacturadas>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("vVentasFacturadas", "dbo");

            entity.Property(e => e.EstadoVenta).HasMaxLength(15);
            entity.Property(e => e.Estatus).HasMaxLength(10);
            entity.Property(e => e.FechaCreacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaEliminacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaHoraVenta).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.FechaModificacion).HasColumnType("timestamp(6) without time zone");
            entity.Property(e => e.Moneda)
                .HasMaxLength(3)
                .IsFixedLength();
            entity.Property(e => e.Subtotal).HasPrecision(19, 4);
            entity.Property(e => e.Total).HasPrecision(19, 4);
            entity.Property(e => e.TotalImpuestos).HasPrecision(19, 4);
        });

        OnModelCreatingPartial(modelBuilder);
    }

    partial void OnModelCreatingPartial(ModelBuilder modelBuilder);
}
