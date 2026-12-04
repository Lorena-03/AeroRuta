using System;
using System.Collections.Generic;

namespace Aeropuerto.Datos.PostgreSql;

public partial class Usuarios
{
    public int IdUsuario { get; set; }

    public int IdRol { get; set; }

    public string NombreUsuario { get; set; } = null!;

    public string Correo { get; set; } = null!;

    public string ContrasenaHash { get; set; } = null!;

    public string NombreCompleto { get; set; } = null!;

    public DateTime? UltimoAcceso { get; set; }

    public int? CreadoPor { get; set; }

    public DateTime FechaCreacion { get; set; }

    public int? ModificadoPor { get; set; }

    public DateTime? FechaModificacion { get; set; }

    public int? EliminadoPor { get; set; }

    public DateTime? FechaEliminacion { get; set; }

    public bool Estatus { get; set; } = true;

    public bool BajaLogica { get; set; }

    public virtual ICollection<AbonosDeEstacionamientos> AbonosDeEstacionamientosCreadoPorNavigation { get; set; } = new List<AbonosDeEstacionamientos>();

    public virtual ICollection<AbonosDeEstacionamientos> AbonosDeEstacionamientosEliminadoPorNavigation { get; set; } = new List<AbonosDeEstacionamientos>();

    public virtual ICollection<AbonosDeEstacionamientos> AbonosDeEstacionamientosModificadoPorNavigation { get; set; } = new List<AbonosDeEstacionamientos>();

    public virtual ICollection<AccesosDeEstacionamientos> AccesosDeEstacionamientosCreadoPorNavigation { get; set; } = new List<AccesosDeEstacionamientos>();

    public virtual ICollection<AccesosDeEstacionamientos> AccesosDeEstacionamientosEliminadoPorNavigation { get; set; } = new List<AccesosDeEstacionamientos>();

    public virtual ICollection<AccesosDeEstacionamientos> AccesosDeEstacionamientosModificadoPorNavigation { get; set; } = new List<AccesosDeEstacionamientos>();

    public virtual ICollection<Aduanas> AduanasCreadoPorNavigation { get; set; } = new List<Aduanas>();

    public virtual ICollection<Aduanas> AduanasEliminadoPorNavigation { get; set; } = new List<Aduanas>();

    public virtual ICollection<Aduanas> AduanasModificadoPorNavigation { get; set; } = new List<Aduanas>();

    public virtual ICollection<Aerolineas> AerolineasCreadoPorNavigation { get; set; } = new List<Aerolineas>();

    public virtual ICollection<Aerolineas> AerolineasEliminadoPorNavigation { get; set; } = new List<Aerolineas>();

    public virtual ICollection<Aerolineas> AerolineasModificadoPorNavigation { get; set; } = new List<Aerolineas>();

    public virtual ICollection<Aeropuertos> AeropuertosCreadoPorNavigation { get; set; } = new List<Aeropuertos>();

    public virtual ICollection<Aeropuertos> AeropuertosEliminadoPorNavigation { get; set; } = new List<Aeropuertos>();

    public virtual ICollection<Aeropuertos> AeropuertosModificadoPorNavigation { get; set; } = new List<Aeropuertos>();

    public virtual ICollection<AgenciasDeViajes> AgenciasDeViajesCreadoPorNavigation { get; set; } = new List<AgenciasDeViajes>();

    public virtual ICollection<AgenciasDeViajes> AgenciasDeViajesEliminadoPorNavigation { get; set; } = new List<AgenciasDeViajes>();

    public virtual ICollection<AgenciasDeViajes> AgenciasDeViajesModificadoPorNavigation { get; set; } = new List<AgenciasDeViajes>();

    public virtual ICollection<AgentesDeViajes> AgentesDeViajesCreadoPorNavigation { get; set; } = new List<AgentesDeViajes>();

    public virtual ICollection<AgentesDeViajes> AgentesDeViajesEliminadoPorNavigation { get; set; } = new List<AgentesDeViajes>();

    public virtual ICollection<AgentesDeViajes> AgentesDeViajesModificadoPorNavigation { get; set; } = new List<AgentesDeViajes>();

    public virtual ICollection<Aseguradoras> AseguradorasCreadoPorNavigation { get; set; } = new List<Aseguradoras>();

    public virtual ICollection<Aseguradoras> AseguradorasEliminadoPorNavigation { get; set; } = new List<Aseguradoras>();

    public virtual ICollection<Aseguradoras> AseguradorasModificadoPorNavigation { get; set; } = new List<Aseguradoras>();

    public virtual ICollection<Asientos> AsientosCreadoPorNavigation { get; set; } = new List<Asientos>();

    public virtual ICollection<Asientos> AsientosEliminadoPorNavigation { get; set; } = new List<Asientos>();

    public virtual ICollection<Asientos> AsientosModificadoPorNavigation { get; set; } = new List<Asientos>();

    public virtual ICollection<AsignacionesDePuertas> AsignacionesDePuertasCreadoPorNavigation { get; set; } = new List<AsignacionesDePuertas>();

    public virtual ICollection<AsignacionesDePuertas> AsignacionesDePuertasEliminadoPorNavigation { get; set; } = new List<AsignacionesDePuertas>();

    public virtual ICollection<AsignacionesDePuertas> AsignacionesDePuertasModificadoPorNavigation { get; set; } = new List<AsignacionesDePuertas>();

    public virtual ICollection<AutorizacionesDeTransportes> AutorizacionesDeTransportesCreadoPorNavigation { get; set; } = new List<AutorizacionesDeTransportes>();

    public virtual ICollection<AutorizacionesDeTransportes> AutorizacionesDeTransportesEliminadoPorNavigation { get; set; } = new List<AutorizacionesDeTransportes>();

    public virtual ICollection<AutorizacionesDeTransportes> AutorizacionesDeTransportesModificadoPorNavigation { get; set; } = new List<AutorizacionesDeTransportes>();

    public virtual ICollection<Aviones> AvionesCreadoPorNavigation { get; set; } = new List<Aviones>();

    public virtual ICollection<Aviones> AvionesEliminadoPorNavigation { get; set; } = new List<Aviones>();

    public virtual ICollection<Aviones> AvionesModificadoPorNavigation { get; set; } = new List<Aviones>();

    public virtual ICollection<BitacorasDeCambios> BitacorasDeCambiosCreadoPorNavigation { get; set; } = new List<BitacorasDeCambios>();

    public virtual ICollection<BitacorasDeCambios> BitacorasDeCambiosEliminadoPorNavigation { get; set; } = new List<BitacorasDeCambios>();

    public virtual ICollection<BitacorasDeCambios> BitacorasDeCambiosModificadoPorNavigation { get; set; } = new List<BitacorasDeCambios>();

    public virtual ICollection<BitacorasDeCambios> BitacorasDeCambiosUsuarioAccionNavigation { get; set; } = new List<BitacorasDeCambios>();

    public virtual ICollection<Boletos> BoletosCreadoPorNavigation { get; set; } = new List<Boletos>();

    public virtual ICollection<Boletos> BoletosEliminadoPorNavigation { get; set; } = new List<Boletos>();

    public virtual ICollection<Boletos> BoletosModificadoPorNavigation { get; set; } = new List<Boletos>();

    public virtual ICollection<CheckIns> CheckInsCreadoPorNavigation { get; set; } = new List<CheckIns>();

    public virtual ICollection<CheckIns> CheckInsEliminadoPorNavigation { get; set; } = new List<CheckIns>();

    public virtual ICollection<CheckIns> CheckInsModificadoPorNavigation { get; set; } = new List<CheckIns>();

    public virtual ICollection<Ciudades> CiudadesCreadoPorNavigation { get; set; } = new List<Ciudades>();

    public virtual ICollection<Ciudades> CiudadesEliminadoPorNavigation { get; set; } = new List<Ciudades>();

    public virtual ICollection<Ciudades> CiudadesModificadoPorNavigation { get; set; } = new List<Ciudades>();

    public virtual ICollection<ClasesDeVuelos> ClasesDeVuelosCreadoPorNavigation { get; set; } = new List<ClasesDeVuelos>();

    public virtual ICollection<ClasesDeVuelos> ClasesDeVuelosEliminadoPorNavigation { get; set; } = new List<ClasesDeVuelos>();

    public virtual ICollection<ClasesDeVuelos> ClasesDeVuelosModificadoPorNavigation { get; set; } = new List<ClasesDeVuelos>();

    public virtual ICollection<Clientes> ClientesCreadoPorNavigation { get; set; } = new List<Clientes>();

    public virtual ICollection<Clientes> ClientesEliminadoPorNavigation { get; set; } = new List<Clientes>();

    public virtual ICollection<Clientes> ClientesModificadoPorNavigation { get; set; } = new List<Clientes>();

    public virtual ICollection<CodigosPostales> CodigosPostalesCreadoPorNavigation { get; set; } = new List<CodigosPostales>();

    public virtual ICollection<CodigosPostales> CodigosPostalesEliminadoPorNavigation { get; set; } = new List<CodigosPostales>();

    public virtual ICollection<CodigosPostales> CodigosPostalesModificadoPorNavigation { get; set; } = new List<CodigosPostales>();

    public virtual ICollection<ComisionesDeAgencias> ComisionesDeAgenciasCreadoPorNavigation { get; set; } = new List<ComisionesDeAgencias>();

    public virtual ICollection<ComisionesDeAgencias> ComisionesDeAgenciasEliminadoPorNavigation { get; set; } = new List<ComisionesDeAgencias>();

    public virtual ICollection<ComisionesDeAgencias> ComisionesDeAgenciasModificadoPorNavigation { get; set; } = new List<ComisionesDeAgencias>();

    public virtual ICollection<ComprasDeProductos> ComprasDeProductosCreadoPorNavigation { get; set; } = new List<ComprasDeProductos>();

    public virtual ICollection<ComprasDeProductos> ComprasDeProductosEliminadoPorNavigation { get; set; } = new List<ComprasDeProductos>();

    public virtual ICollection<ComprasDeProductos> ComprasDeProductosModificadoPorNavigation { get; set; } = new List<ComprasDeProductos>();

    public virtual ICollection<Conductores> ConductoresCreadoPorNavigation { get; set; } = new List<Conductores>();

    public virtual ICollection<Conductores> ConductoresEliminadoPorNavigation { get; set; } = new List<Conductores>();

    public virtual ICollection<Conductores> ConductoresModificadoPorNavigation { get; set; } = new List<Conductores>();

    public virtual ICollection<ContratosDeTelecomunicaciones> ContratosDeTelecomunicacionesCreadoPorNavigation { get; set; } = new List<ContratosDeTelecomunicaciones>();

    public virtual ICollection<ContratosDeTelecomunicaciones> ContratosDeTelecomunicacionesEliminadoPorNavigation { get; set; } = new List<ContratosDeTelecomunicaciones>();

    public virtual ICollection<ContratosDeTelecomunicaciones> ContratosDeTelecomunicacionesModificadoPorNavigation { get; set; } = new List<ContratosDeTelecomunicaciones>();

    public virtual ICollection<ConveniosDeAgenciasConAerolineas> ConveniosDeAgenciasConAerolineasCreadoPorNavigation { get; set; } = new List<ConveniosDeAgenciasConAerolineas>();

    public virtual ICollection<ConveniosDeAgenciasConAerolineas> ConveniosDeAgenciasConAerolineasEliminadoPorNavigation { get; set; } = new List<ConveniosDeAgenciasConAerolineas>();

    public virtual ICollection<ConveniosDeAgenciasConAerolineas> ConveniosDeAgenciasConAerolineasModificadoPorNavigation { get; set; } = new List<ConveniosDeAgenciasConAerolineas>();

    public virtual ICollection<ConveniosDeEstacionamientos> ConveniosDeEstacionamientosCreadoPorNavigation { get; set; } = new List<ConveniosDeEstacionamientos>();

    public virtual ICollection<ConveniosDeEstacionamientos> ConveniosDeEstacionamientosEliminadoPorNavigation { get; set; } = new List<ConveniosDeEstacionamientos>();

    public virtual ICollection<ConveniosDeEstacionamientos> ConveniosDeEstacionamientosModificadoPorNavigation { get; set; } = new List<ConveniosDeEstacionamientos>();

    public virtual ICollection<ConveniosDeTransportes> ConveniosDeTransportesCreadoPorNavigation { get; set; } = new List<ConveniosDeTransportes>();

    public virtual ICollection<ConveniosDeTransportes> ConveniosDeTransportesEliminadoPorNavigation { get; set; } = new List<ConveniosDeTransportes>();

    public virtual ICollection<ConveniosDeTransportes> ConveniosDeTransportesModificadoPorNavigation { get; set; } = new List<ConveniosDeTransportes>();

    public virtual Usuarios? CreadoPorNavigation { get; set; }

    public virtual ICollection<CredencialesDeEmpleados> CredencialesDeEmpleadosCreadoPorNavigation { get; set; } = new List<CredencialesDeEmpleados>();

    public virtual ICollection<CredencialesDeEmpleados> CredencialesDeEmpleadosEliminadoPorNavigation { get; set; } = new List<CredencialesDeEmpleados>();

    public virtual ICollection<CredencialesDeEmpleados> CredencialesDeEmpleadosModificadoPorNavigation { get; set; } = new List<CredencialesDeEmpleados>();

    public virtual ICollection<DatosFiscales> DatosFiscalesCreadoPorNavigation { get; set; } = new List<DatosFiscales>();

    public virtual ICollection<DatosFiscales> DatosFiscalesEliminadoPorNavigation { get; set; } = new List<DatosFiscales>();

    public virtual ICollection<DatosFiscales> DatosFiscalesModificadoPorNavigation { get; set; } = new List<DatosFiscales>();

    public virtual ICollection<DefinicionesDePermisos> DefinicionesDePermisosCreadoPorNavigation { get; set; } = new List<DefinicionesDePermisos>();

    public virtual ICollection<DefinicionesDePermisos> DefinicionesDePermisosEliminadoPorNavigation { get; set; } = new List<DefinicionesDePermisos>();

    public virtual ICollection<DefinicionesDePermisos> DefinicionesDePermisosModificadoPorNavigation { get; set; } = new List<DefinicionesDePermisos>();

    public virtual ICollection<Departamentos> DepartamentosCreadoPorNavigation { get; set; } = new List<Departamentos>();

    public virtual ICollection<Departamentos> DepartamentosEliminadoPorNavigation { get; set; } = new List<Departamentos>();

    public virtual ICollection<Departamentos> DepartamentosModificadoPorNavigation { get; set; } = new List<Departamentos>();

    public virtual ICollection<DepartamentosPuestos> DepartamentosPuestosCreadoPorNavigation { get; set; } = new List<DepartamentosPuestos>();

    public virtual ICollection<DepartamentosPuestos> DepartamentosPuestosEliminadoPorNavigation { get; set; } = new List<DepartamentosPuestos>();

    public virtual ICollection<DepartamentosPuestos> DepartamentosPuestosModificadoPorNavigation { get; set; } = new List<DepartamentosPuestos>();

    public virtual ICollection<DetallesDeCambios> DetallesDeCambiosCreadoPorNavigation { get; set; } = new List<DetallesDeCambios>();

    public virtual ICollection<DetallesDeCambios> DetallesDeCambiosEliminadoPorNavigation { get; set; } = new List<DetallesDeCambios>();

    public virtual ICollection<DetallesDeCambios> DetallesDeCambiosModificadoPorNavigation { get; set; } = new List<DetallesDeCambios>();

    public virtual ICollection<DetallesDeComprasDeProductos> DetallesDeComprasDeProductosCreadoPorNavigation { get; set; } = new List<DetallesDeComprasDeProductos>();

    public virtual ICollection<DetallesDeComprasDeProductos> DetallesDeComprasDeProductosEliminadoPorNavigation { get; set; } = new List<DetallesDeComprasDeProductos>();

    public virtual ICollection<DetallesDeComprasDeProductos> DetallesDeComprasDeProductosModificadoPorNavigation { get; set; } = new List<DetallesDeComprasDeProductos>();

    public virtual ICollection<DetallesDeFacturas> DetallesDeFacturasCreadoPorNavigation { get; set; } = new List<DetallesDeFacturas>();

    public virtual ICollection<DetallesDeFacturas> DetallesDeFacturasEliminadoPorNavigation { get; set; } = new List<DetallesDeFacturas>();

    public virtual ICollection<DetallesDeFacturas> DetallesDeFacturasModificadoPorNavigation { get; set; } = new List<DetallesDeFacturas>();

    public virtual ICollection<DetallesDeNotasDeCreditos> DetallesDeNotasDeCreditosCreadoPorNavigation { get; set; } = new List<DetallesDeNotasDeCreditos>();

    public virtual ICollection<DetallesDeNotasDeCreditos> DetallesDeNotasDeCreditosEliminadoPorNavigation { get; set; } = new List<DetallesDeNotasDeCreditos>();

    public virtual ICollection<DetallesDeNotasDeCreditos> DetallesDeNotasDeCreditosModificadoPorNavigation { get; set; } = new List<DetallesDeNotasDeCreditos>();

    public virtual ICollection<DetallesDePedidos> DetallesDePedidosCreadoPorNavigation { get; set; } = new List<DetallesDePedidos>();

    public virtual ICollection<DetallesDePedidos> DetallesDePedidosEliminadoPorNavigation { get; set; } = new List<DetallesDePedidos>();

    public virtual ICollection<DetallesDePedidos> DetallesDePedidosModificadoPorNavigation { get; set; } = new List<DetallesDePedidos>();

    public virtual ICollection<DetallesDeReservas> DetallesDeReservasCreadoPorNavigation { get; set; } = new List<DetallesDeReservas>();

    public virtual ICollection<DetallesDeReservas> DetallesDeReservasEliminadoPorNavigation { get; set; } = new List<DetallesDeReservas>();

    public virtual ICollection<DetallesDeReservas> DetallesDeReservasModificadoPorNavigation { get; set; } = new List<DetallesDeReservas>();

    public virtual ICollection<DetallesDeVentasDeProductos> DetallesDeVentasDeProductosCreadoPorNavigation { get; set; } = new List<DetallesDeVentasDeProductos>();

    public virtual ICollection<DetallesDeVentasDeProductos> DetallesDeVentasDeProductosEliminadoPorNavigation { get; set; } = new List<DetallesDeVentasDeProductos>();

    public virtual ICollection<DetallesDeVentasDeProductos> DetallesDeVentasDeProductosModificadoPorNavigation { get; set; } = new List<DetallesDeVentasDeProductos>();

    public virtual ICollection<DiasDeSemanas> DiasDeSemanasCreadoPorNavigation { get; set; } = new List<DiasDeSemanas>();

    public virtual ICollection<DiasDeSemanas> DiasDeSemanasEliminadoPorNavigation { get; set; } = new List<DiasDeSemanas>();

    public virtual ICollection<DiasDeSemanas> DiasDeSemanasModificadoPorNavigation { get; set; } = new List<DiasDeSemanas>();

    public virtual ICollection<Documentaciones> DocumentacionesCreadoPorNavigation { get; set; } = new List<Documentaciones>();

    public virtual ICollection<Documentaciones> DocumentacionesEliminadoPorNavigation { get; set; } = new List<Documentaciones>();

    public virtual ICollection<Documentaciones> DocumentacionesModificadoPorNavigation { get; set; } = new List<Documentaciones>();

    public virtual Usuarios? EliminadoPorNavigation { get; set; }

    public virtual ICollection<Empleados> EmpleadosCreadoPorNavigation { get; set; } = new List<Empleados>();

    public virtual ICollection<Empleados> EmpleadosEliminadoPorNavigation { get; set; } = new List<Empleados>();

    public virtual ICollection<Empleados> EmpleadosModificadoPorNavigation { get; set; } = new List<Empleados>();

    public virtual ICollection<EmpleadosPuestos> EmpleadosPuestosCreadoPorNavigation { get; set; } = new List<EmpleadosPuestos>();

    public virtual ICollection<EmpleadosPuestos> EmpleadosPuestosEliminadoPorNavigation { get; set; } = new List<EmpleadosPuestos>();

    public virtual ICollection<EmpleadosPuestos> EmpleadosPuestosModificadoPorNavigation { get; set; } = new List<EmpleadosPuestos>();

    public virtual ICollection<Equipajes> EquipajesCreadoPorNavigation { get; set; } = new List<Equipajes>();

    public virtual ICollection<Equipajes> EquipajesEliminadoPorNavigation { get; set; } = new List<Equipajes>();

    public virtual ICollection<Equipajes> EquipajesModificadoPorNavigation { get; set; } = new List<Equipajes>();

    public virtual ICollection<Escalas> EscalasCreadoPorNavigation { get; set; } = new List<Escalas>();

    public virtual ICollection<Escalas> EscalasEliminadoPorNavigation { get; set; } = new List<Escalas>();

    public virtual ICollection<Escalas> EscalasModificadoPorNavigation { get; set; } = new List<Escalas>();

    public virtual ICollection<Estacionamientos> EstacionamientosCreadoPorNavigation { get; set; } = new List<Estacionamientos>();

    public virtual ICollection<Estacionamientos> EstacionamientosEliminadoPorNavigation { get; set; } = new List<Estacionamientos>();

    public virtual ICollection<Estacionamientos> EstacionamientosModificadoPorNavigation { get; set; } = new List<Estacionamientos>();

    public virtual ICollection<Estados> EstadosCreadoPorNavigation { get; set; } = new List<Estados>();

    public virtual ICollection<Estados> EstadosEliminadoPorNavigation { get; set; } = new List<Estados>();

    public virtual ICollection<Estados> EstadosModificadoPorNavigation { get; set; } = new List<Estados>();

    public virtual ICollection<Facturas> FacturasCreadoPorNavigation { get; set; } = new List<Facturas>();

    public virtual ICollection<Facturas> FacturasEliminadoPorNavigation { get; set; } = new List<Facturas>();

    public virtual ICollection<Facturas> FacturasModificadoPorNavigation { get; set; } = new List<Facturas>();

    public virtual ICollection<FiltrosDeSeguridad> FiltrosDeSeguridadCreadoPorNavigation { get; set; } = new List<FiltrosDeSeguridad>();

    public virtual ICollection<FiltrosDeSeguridad> FiltrosDeSeguridadEliminadoPorNavigation { get; set; } = new List<FiltrosDeSeguridad>();

    public virtual ICollection<FiltrosDeSeguridad> FiltrosDeSeguridadModificadoPorNavigation { get; set; } = new List<FiltrosDeSeguridad>();

    public virtual ICollection<Horarios> HorariosCreadoPorNavigation { get; set; } = new List<Horarios>();

    public virtual ICollection<HorariosDias> HorariosDiasCreadoPorNavigation { get; set; } = new List<HorariosDias>();

    public virtual ICollection<HorariosDias> HorariosDiasEliminadoPorNavigation { get; set; } = new List<HorariosDias>();

    public virtual ICollection<HorariosDias> HorariosDiasModificadoPorNavigation { get; set; } = new List<HorariosDias>();

    public virtual ICollection<Horarios> HorariosEliminadoPorNavigation { get; set; } = new List<Horarios>();

    public virtual ICollection<Horarios> HorariosModificadoPorNavigation { get; set; } = new List<Horarios>();

    public virtual ICollection<IdentificacionesDePasajeros> IdentificacionesDePasajerosCreadoPorNavigation { get; set; } = new List<IdentificacionesDePasajeros>();

    public virtual ICollection<IdentificacionesDePasajeros> IdentificacionesDePasajerosEliminadoPorNavigation { get; set; } = new List<IdentificacionesDePasajeros>();

    public virtual ICollection<IdentificacionesDePasajeros> IdentificacionesDePasajerosModificadoPorNavigation { get; set; } = new List<IdentificacionesDePasajeros>();

    public virtual ICollection<Impuestos> ImpuestosCreadoPorNavigation { get; set; } = new List<Impuestos>();

    public virtual ICollection<ImpuestosDeDetallesDeFacturas> ImpuestosDeDetallesDeFacturasCreadoPorNavigation { get; set; } = new List<ImpuestosDeDetallesDeFacturas>();

    public virtual ICollection<ImpuestosDeDetallesDeFacturas> ImpuestosDeDetallesDeFacturasEliminadoPorNavigation { get; set; } = new List<ImpuestosDeDetallesDeFacturas>();

    public virtual ICollection<ImpuestosDeDetallesDeFacturas> ImpuestosDeDetallesDeFacturasModificadoPorNavigation { get; set; } = new List<ImpuestosDeDetallesDeFacturas>();

    public virtual ICollection<Impuestos> ImpuestosEliminadoPorNavigation { get; set; } = new List<Impuestos>();

    public virtual ICollection<Impuestos> ImpuestosModificadoPorNavigation { get; set; } = new List<Impuestos>();

    public virtual ICollection<Usuarios> InverseCreadoPorNavigation { get; set; } = new List<Usuarios>();

    public virtual ICollection<Usuarios> InverseEliminadoPorNavigation { get; set; } = new List<Usuarios>();

    public virtual ICollection<Usuarios> InverseModificadoPorNavigation { get; set; } = new List<Usuarios>();

    public virtual ICollection<LineasTelefonicas> LineasTelefonicasCreadoPorNavigation { get; set; } = new List<LineasTelefonicas>();

    public virtual ICollection<LineasTelefonicas> LineasTelefonicasEliminadoPorNavigation { get; set; } = new List<LineasTelefonicas>();

    public virtual ICollection<LineasTelefonicas> LineasTelefonicasModificadoPorNavigation { get; set; } = new List<LineasTelefonicas>();

    public virtual ICollection<Llamadas> LlamadasCreadoPorNavigation { get; set; } = new List<Llamadas>();

    public virtual ICollection<Llamadas> LlamadasEliminadoPorNavigation { get; set; } = new List<Llamadas>();

    public virtual ICollection<Llamadas> LlamadasModificadoPorNavigation { get; set; } = new List<Llamadas>();

    public virtual ICollection<Migraciones> MigracionesCreadoPorNavigation { get; set; } = new List<Migraciones>();

    public virtual ICollection<Migraciones> MigracionesEliminadoPorNavigation { get; set; } = new List<Migraciones>();

    public virtual ICollection<Migraciones> MigracionesModificadoPorNavigation { get; set; } = new List<Migraciones>();

    public virtual Usuarios? ModificadoPorNavigation { get; set; }

    public virtual ICollection<Monedas> MonedasCreadoPorNavigation { get; set; } = new List<Monedas>();

    public virtual ICollection<Monedas> MonedasEliminadoPorNavigation { get; set; } = new List<Monedas>();

    public virtual ICollection<Monedas> MonedasModificadoPorNavigation { get; set; } = new List<Monedas>();

    public virtual ICollection<MotivosDeViajes> MotivosDeViajesCreadoPorNavigation { get; set; } = new List<MotivosDeViajes>();

    public virtual ICollection<MotivosDeViajes> MotivosDeViajesEliminadoPorNavigation { get; set; } = new List<MotivosDeViajes>();

    public virtual ICollection<MotivosDeViajes> MotivosDeViajesModificadoPorNavigation { get; set; } = new List<MotivosDeViajes>();

    public virtual ICollection<NotasDeCreditos> NotasDeCreditosCreadoPorNavigation { get; set; } = new List<NotasDeCreditos>();

    public virtual ICollection<NotasDeCreditos> NotasDeCreditosEliminadoPorNavigation { get; set; } = new List<NotasDeCreditos>();

    public virtual ICollection<NotasDeCreditos> NotasDeCreditosModificadoPorNavigation { get; set; } = new List<NotasDeCreditos>();

    public virtual ICollection<OperacionesDeAerolineasEnTerminales> OperacionesDeAerolineasEnTerminalesCreadoPorNavigation { get; set; } = new List<OperacionesDeAerolineasEnTerminales>();

    public virtual ICollection<OperacionesDeAerolineasEnTerminales> OperacionesDeAerolineasEnTerminalesEliminadoPorNavigation { get; set; } = new List<OperacionesDeAerolineasEnTerminales>();

    public virtual ICollection<OperacionesDeAerolineasEnTerminales> OperacionesDeAerolineasEnTerminalesModificadoPorNavigation { get; set; } = new List<OperacionesDeAerolineasEnTerminales>();

    public virtual ICollection<Pagos> PagosCreadoPorNavigation { get; set; } = new List<Pagos>();

    public virtual ICollection<Pagos> PagosEliminadoPorNavigation { get; set; } = new List<Pagos>();

    public virtual ICollection<Pagos> PagosModificadoPorNavigation { get; set; } = new List<Pagos>();

    public virtual ICollection<Paises> PaisesCreadoPorNavigation { get; set; } = new List<Paises>();

    public virtual ICollection<Paises> PaisesEliminadoPorNavigation { get; set; } = new List<Paises>();

    public virtual ICollection<Paises> PaisesModificadoPorNavigation { get; set; } = new List<Paises>();

    public virtual ICollection<PaquetesDeViajes> PaquetesDeViajesCreadoPorNavigation { get; set; } = new List<PaquetesDeViajes>();

    public virtual ICollection<PaquetesDeViajes> PaquetesDeViajesEliminadoPorNavigation { get; set; } = new List<PaquetesDeViajes>();

    public virtual ICollection<PaquetesDeViajes> PaquetesDeViajesModificadoPorNavigation { get; set; } = new List<PaquetesDeViajes>();

    public virtual ICollection<ParadasDeTransportes> ParadasDeTransportesCreadoPorNavigation { get; set; } = new List<ParadasDeTransportes>();

    public virtual ICollection<ParadasDeTransportes> ParadasDeTransportesEliminadoPorNavigation { get; set; } = new List<ParadasDeTransportes>();

    public virtual ICollection<ParadasDeTransportes> ParadasDeTransportesModificadoPorNavigation { get; set; } = new List<ParadasDeTransportes>();

    public virtual ICollection<Pasajeros> PasajerosCreadoPorNavigation { get; set; } = new List<Pasajeros>();

    public virtual ICollection<Pasajeros> PasajerosEliminadoPorNavigation { get; set; } = new List<Pasajeros>();

    public virtual ICollection<Pasajeros> PasajerosModificadoPorNavigation { get; set; } = new List<Pasajeros>();

    public virtual ICollection<Permisos> PermisosCreadoPorNavigation { get; set; } = new List<Permisos>();

    public virtual ICollection<Permisos> PermisosEliminadoPorNavigation { get; set; } = new List<Permisos>();

    public virtual ICollection<Permisos> PermisosModificadoPorNavigation { get; set; } = new List<Permisos>();

    public virtual ICollection<Pistas> PistasCreadoPorNavigation { get; set; } = new List<Pistas>();

    public virtual ICollection<Pistas> PistasEliminadoPorNavigation { get; set; } = new List<Pistas>();

    public virtual ICollection<Pistas> PistasModificadoPorNavigation { get; set; } = new List<Pistas>();

    public virtual ICollection<PoliticasDeAccesos> PoliticasDeAccesosCreadoPorNavigation { get; set; } = new List<PoliticasDeAccesos>();

    public virtual ICollection<PoliticasDeAccesos> PoliticasDeAccesosEliminadoPorNavigation { get; set; } = new List<PoliticasDeAccesos>();

    public virtual ICollection<PoliticasDeAccesos> PoliticasDeAccesosModificadoPorNavigation { get; set; } = new List<PoliticasDeAccesos>();

    public virtual ICollection<PolizasDeSeguros> PolizasDeSegurosCreadoPorNavigation { get; set; } = new List<PolizasDeSeguros>();

    public virtual ICollection<PolizasDeSeguros> PolizasDeSegurosEliminadoPorNavigation { get; set; } = new List<PolizasDeSeguros>();

    public virtual ICollection<PolizasDeSeguros> PolizasDeSegurosModificadoPorNavigation { get; set; } = new List<PolizasDeSeguros>();

    public virtual ICollection<Productos> ProductosCreadoPorNavigation { get; set; } = new List<Productos>();

    public virtual ICollection<Productos> ProductosEliminadoPorNavigation { get; set; } = new List<Productos>();

    public virtual ICollection<Productos> ProductosModificadoPorNavigation { get; set; } = new List<Productos>();

    public virtual ICollection<Proveedores> ProveedoresCreadoPorNavigation { get; set; } = new List<Proveedores>();

    public virtual ICollection<Proveedores> ProveedoresEliminadoPorNavigation { get; set; } = new List<Proveedores>();

    public virtual ICollection<Proveedores> ProveedoresModificadoPorNavigation { get; set; } = new List<Proveedores>();

    public virtual ICollection<Puertas> PuertasCreadoPorNavigation { get; set; } = new List<Puertas>();

    public virtual ICollection<Puertas> PuertasEliminadoPorNavigation { get; set; } = new List<Puertas>();

    public virtual ICollection<Puertas> PuertasModificadoPorNavigation { get; set; } = new List<Puertas>();

    public virtual ICollection<Puestos> PuestosCreadoPorNavigation { get; set; } = new List<Puestos>();

    public virtual ICollection<Puestos> PuestosEliminadoPorNavigation { get; set; } = new List<Puestos>();

    public virtual ICollection<Puestos> PuestosModificadoPorNavigation { get; set; } = new List<Puestos>();

    public virtual ICollection<PuntosDeAcceso> PuntosDeAccesoCreadoPorNavigation { get; set; } = new List<PuntosDeAcceso>();

    public virtual ICollection<PuntosDeAcceso> PuntosDeAccesoEliminadoPorNavigation { get; set; } = new List<PuntosDeAcceso>();

    public virtual ICollection<PuntosDeAcceso> PuntosDeAccesoModificadoPorNavigation { get; set; } = new List<PuntosDeAcceso>();

    public virtual ICollection<RedesDeInternet> RedesDeInternetCreadoPorNavigation { get; set; } = new List<RedesDeInternet>();

    public virtual ICollection<RedesDeInternet> RedesDeInternetEliminadoPorNavigation { get; set; } = new List<RedesDeInternet>();

    public virtual ICollection<RedesDeInternet> RedesDeInternetModificadoPorNavigation { get; set; } = new List<RedesDeInternet>();

    public virtual ICollection<RegistrosDeAccesos> RegistrosDeAccesosCreadoPorNavigation { get; set; } = new List<RegistrosDeAccesos>();

    public virtual ICollection<RegistrosDeAccesos> RegistrosDeAccesosEliminadoPorNavigation { get; set; } = new List<RegistrosDeAccesos>();

    public virtual ICollection<RegistrosDeAccesos> RegistrosDeAccesosModificadoPorNavigation { get; set; } = new List<RegistrosDeAccesos>();

    public virtual ICollection<ReservasDeAgencias> ReservasDeAgenciasCreadoPorNavigation { get; set; } = new List<ReservasDeAgencias>();

    public virtual ICollection<ReservasDeAgencias> ReservasDeAgenciasEliminadoPorNavigation { get; set; } = new List<ReservasDeAgencias>();

    public virtual ICollection<ReservasDeAgencias> ReservasDeAgenciasModificadoPorNavigation { get; set; } = new List<ReservasDeAgencias>();

    public virtual ICollection<ReservasDeEstacionamientos> ReservasDeEstacionamientosCreadoPorNavigation { get; set; } = new List<ReservasDeEstacionamientos>();

    public virtual ICollection<ReservasDeEstacionamientos> ReservasDeEstacionamientosEliminadoPorNavigation { get; set; } = new List<ReservasDeEstacionamientos>();

    public virtual ICollection<ReservasDeEstacionamientos> ReservasDeEstacionamientosModificadoPorNavigation { get; set; } = new List<ReservasDeEstacionamientos>();

    public virtual ICollection<ReservasDeTransportes> ReservasDeTransportesCreadoPorNavigation { get; set; } = new List<ReservasDeTransportes>();

    public virtual ICollection<ReservasDeTransportes> ReservasDeTransportesEliminadoPorNavigation { get; set; } = new List<ReservasDeTransportes>();

    public virtual ICollection<ReservasDeTransportes> ReservasDeTransportesModificadoPorNavigation { get; set; } = new List<ReservasDeTransportes>();

    public virtual ICollection<Roles> RolesCreadoPorNavigation { get; set; } = new List<Roles>();

    public virtual ICollection<Roles> RolesEliminadoPorNavigation { get; set; } = new List<Roles>();

    public virtual Roles RolAsignado { get; set; } = null!;

    public virtual ICollection<Roles> RolesModificadoPorNavigation { get; set; } = new List<Roles>();

    public virtual ICollection<RutasDeTransportes> RutasDeTransportesCreadoPorNavigation { get; set; } = new List<RutasDeTransportes>();

    public virtual ICollection<RutasDeTransportes> RutasDeTransportesEliminadoPorNavigation { get; set; } = new List<RutasDeTransportes>();

    public virtual ICollection<RutasDeTransportes> RutasDeTransportesModificadoPorNavigation { get; set; } = new List<RutasDeTransportes>();

    public virtual ICollection<Salas> SalasCreadoPorNavigation { get; set; } = new List<Salas>();

    public virtual ICollection<Salas> SalasEliminadoPorNavigation { get; set; } = new List<Salas>();

    public virtual ICollection<Salas> SalasModificadoPorNavigation { get; set; } = new List<Salas>();

    public virtual ICollection<ServiciosDeTransportes> ServiciosDeTransportesCreadoPorNavigation { get; set; } = new List<ServiciosDeTransportes>();

    public virtual ICollection<ServiciosDeTransportes> ServiciosDeTransportesEliminadoPorNavigation { get; set; } = new List<ServiciosDeTransportes>();

    public virtual ICollection<ServiciosDeTransportes> ServiciosDeTransportesModificadoPorNavigation { get; set; } = new List<ServiciosDeTransportes>();

    public virtual ICollection<SesionesDeInternet> SesionesDeInternetCreadoPorNavigation { get; set; } = new List<SesionesDeInternet>();

    public virtual ICollection<SesionesDeInternet> SesionesDeInternetEliminadoPorNavigation { get; set; } = new List<SesionesDeInternet>();

    public virtual ICollection<SesionesDeInternet> SesionesDeInternetModificadoPorNavigation { get; set; } = new List<SesionesDeInternet>();

    public virtual ICollection<Sucursales> SucursalesCreadoPorNavigation { get; set; } = new List<Sucursales>();

    public virtual ICollection<Sucursales> SucursalesEliminadoPorNavigation { get; set; } = new List<Sucursales>();

    public virtual ICollection<Sucursales> SucursalesModificadoPorNavigation { get; set; } = new List<Sucursales>();

    public virtual ICollection<TarifasDeEstacionamientos> TarifasDeEstacionamientosCreadoPorNavigation { get; set; } = new List<TarifasDeEstacionamientos>();

    public virtual ICollection<TarifasDeEstacionamientos> TarifasDeEstacionamientosEliminadoPorNavigation { get; set; } = new List<TarifasDeEstacionamientos>();

    public virtual ICollection<TarifasDeEstacionamientos> TarifasDeEstacionamientosModificadoPorNavigation { get; set; } = new List<TarifasDeEstacionamientos>();

    public virtual ICollection<TarifasDeTransportes> TarifasDeTransportesCreadoPorNavigation { get; set; } = new List<TarifasDeTransportes>();

    public virtual ICollection<TarifasDeTransportes> TarifasDeTransportesEliminadoPorNavigation { get; set; } = new List<TarifasDeTransportes>();

    public virtual ICollection<TarifasDeTransportes> TarifasDeTransportesModificadoPorNavigation { get; set; } = new List<TarifasDeTransportes>();

    public virtual ICollection<TarifasDeVuelos> TarifasDeVuelosCreadoPorNavigation { get; set; } = new List<TarifasDeVuelos>();

    public virtual ICollection<TarifasDeVuelos> TarifasDeVuelosEliminadoPorNavigation { get; set; } = new List<TarifasDeVuelos>();

    public virtual ICollection<TarifasDeVuelos> TarifasDeVuelosModificadoPorNavigation { get; set; } = new List<TarifasDeVuelos>();

    public virtual ICollection<Telefonos> TelefonosCreadoPorNavigation { get; set; } = new List<Telefonos>();

    public virtual ICollection<Telefonos> TelefonosEliminadoPorNavigation { get; set; } = new List<Telefonos>();

    public virtual ICollection<Telefonos> TelefonosModificadoPorNavigation { get; set; } = new List<Telefonos>();

    public virtual ICollection<Terminales> TerminalesCreadoPorNavigation { get; set; } = new List<Terminales>();

    public virtual ICollection<Terminales> TerminalesEliminadoPorNavigation { get; set; } = new List<Terminales>();

    public virtual ICollection<Terminales> TerminalesModificadoPorNavigation { get; set; } = new List<Terminales>();

    public virtual ICollection<Tiendas> TiendasCreadoPorNavigation { get; set; } = new List<Tiendas>();

    public virtual ICollection<Tiendas> TiendasEliminadoPorNavigation { get; set; } = new List<Tiendas>();

    public virtual ICollection<Tiendas> TiendasModificadoPorNavigation { get; set; } = new List<Tiendas>();

    public virtual ICollection<TiposDeAseguradoras> TiposDeAseguradorasCreadoPorNavigation { get; set; } = new List<TiposDeAseguradoras>();

    public virtual ICollection<TiposDeAseguradoras> TiposDeAseguradorasEliminadoPorNavigation { get; set; } = new List<TiposDeAseguradoras>();

    public virtual ICollection<TiposDeAseguradoras> TiposDeAseguradorasModificadoPorNavigation { get; set; } = new List<TiposDeAseguradoras>();

    public virtual ICollection<TiposDeAsientos> TiposDeAsientosCreadoPorNavigation { get; set; } = new List<TiposDeAsientos>();

    public virtual ICollection<TiposDeAsientos> TiposDeAsientosEliminadoPorNavigation { get; set; } = new List<TiposDeAsientos>();

    public virtual ICollection<TiposDeAsientos> TiposDeAsientosModificadoPorNavigation { get; set; } = new List<TiposDeAsientos>();

    public virtual ICollection<TiposDeCheckIns> TiposDeCheckInsCreadoPorNavigation { get; set; } = new List<TiposDeCheckIns>();

    public virtual ICollection<TiposDeCheckIns> TiposDeCheckInsEliminadoPorNavigation { get; set; } = new List<TiposDeCheckIns>();

    public virtual ICollection<TiposDeCheckIns> TiposDeCheckInsModificadoPorNavigation { get; set; } = new List<TiposDeCheckIns>();

    public virtual ICollection<TiposDeClientes> TiposDeClientesCreadoPorNavigation { get; set; } = new List<TiposDeClientes>();

    public virtual ICollection<TiposDeClientes> TiposDeClientesEliminadoPorNavigation { get; set; } = new List<TiposDeClientes>();

    public virtual ICollection<TiposDeClientes> TiposDeClientesModificadoPorNavigation { get; set; } = new List<TiposDeClientes>();

    public virtual ICollection<TiposDeDocumentaciones> TiposDeDocumentacionesCreadoPorNavigation { get; set; } = new List<TiposDeDocumentaciones>();

    public virtual ICollection<TiposDeDocumentaciones> TiposDeDocumentacionesEliminadoPorNavigation { get; set; } = new List<TiposDeDocumentaciones>();

    public virtual ICollection<TiposDeDocumentaciones> TiposDeDocumentacionesModificadoPorNavigation { get; set; } = new List<TiposDeDocumentaciones>();

    public virtual ICollection<TiposDeEquipajes> TiposDeEquipajesCreadoPorNavigation { get; set; } = new List<TiposDeEquipajes>();

    public virtual ICollection<TiposDeEquipajes> TiposDeEquipajesEliminadoPorNavigation { get; set; } = new List<TiposDeEquipajes>();

    public virtual ICollection<TiposDeEquipajes> TiposDeEquipajesModificadoPorNavigation { get; set; } = new List<TiposDeEquipajes>();

    public virtual ICollection<TiposDeEstacionamientos> TiposDeEstacionamientosCreadoPorNavigation { get; set; } = new List<TiposDeEstacionamientos>();

    public virtual ICollection<TiposDeEstacionamientos> TiposDeEstacionamientosEliminadoPorNavigation { get; set; } = new List<TiposDeEstacionamientos>();

    public virtual ICollection<TiposDeEstacionamientos> TiposDeEstacionamientosModificadoPorNavigation { get; set; } = new List<TiposDeEstacionamientos>();

    public virtual ICollection<TiposDeIdentificaciones> TiposDeIdentificacionesCreadoPorNavigation { get; set; } = new List<TiposDeIdentificaciones>();

    public virtual ICollection<TiposDeIdentificaciones> TiposDeIdentificacionesEliminadoPorNavigation { get; set; } = new List<TiposDeIdentificaciones>();

    public virtual ICollection<TiposDeIdentificaciones> TiposDeIdentificacionesModificadoPorNavigation { get; set; } = new List<TiposDeIdentificaciones>();

    public virtual ICollection<TiposDePagos> TiposDePagosCreadoPorNavigation { get; set; } = new List<TiposDePagos>();

    public virtual ICollection<TiposDePagos> TiposDePagosEliminadoPorNavigation { get; set; } = new List<TiposDePagos>();

    public virtual ICollection<TiposDePagos> TiposDePagosModificadoPorNavigation { get; set; } = new List<TiposDePagos>();

    public virtual ICollection<TiposDeProductos> TiposDeProductosCreadoPorNavigation { get; set; } = new List<TiposDeProductos>();

    public virtual ICollection<TiposDeProductos> TiposDeProductosEliminadoPorNavigation { get; set; } = new List<TiposDeProductos>();

    public virtual ICollection<TiposDeProductos> TiposDeProductosModificadoPorNavigation { get; set; } = new List<TiposDeProductos>();

    public virtual ICollection<TiposDeProveedores> TiposDeProveedoresCreadoPorNavigation { get; set; } = new List<TiposDeProveedores>();

    public virtual ICollection<TiposDeProveedores> TiposDeProveedoresEliminadoPorNavigation { get; set; } = new List<TiposDeProveedores>();

    public virtual ICollection<TiposDeProveedores> TiposDeProveedoresModificadoPorNavigation { get; set; } = new List<TiposDeProveedores>();

    public virtual ICollection<TiposDeTiendas> TiposDeTiendasCreadoPorNavigation { get; set; } = new List<TiposDeTiendas>();

    public virtual ICollection<TiposDeTiendas> TiposDeTiendasEliminadoPorNavigation { get; set; } = new List<TiposDeTiendas>();

    public virtual ICollection<TiposDeTiendas> TiposDeTiendasModificadoPorNavigation { get; set; } = new List<TiposDeTiendas>();

    public virtual ICollection<TiposDeTransportes> TiposDeTransportesCreadoPorNavigation { get; set; } = new List<TiposDeTransportes>();

    public virtual ICollection<TiposDeTransportes> TiposDeTransportesEliminadoPorNavigation { get; set; } = new List<TiposDeTransportes>();

    public virtual ICollection<TiposDeTransportes> TiposDeTransportesModificadoPorNavigation { get; set; } = new List<TiposDeTransportes>();

    public virtual ICollection<Transportes> TransportesCreadoPorNavigation { get; set; } = new List<Transportes>();

    public virtual ICollection<Transportes> TransportesEliminadoPorNavigation { get; set; } = new List<Transportes>();

    public virtual ICollection<Transportes> TransportesModificadoPorNavigation { get; set; } = new List<Transportes>();

    public virtual ICollection<Tripulaciones> TripulacionesCreadoPorNavigation { get; set; } = new List<Tripulaciones>();

    public virtual ICollection<Tripulaciones> TripulacionesEliminadoPorNavigation { get; set; } = new List<Tripulaciones>();

    public virtual ICollection<Tripulaciones> TripulacionesModificadoPorNavigation { get; set; } = new List<Tripulaciones>();

    public virtual ICollection<UsosDeEstacionamientos> UsosDeEstacionamientosCreadoPorNavigation { get; set; } = new List<UsosDeEstacionamientos>();

    public virtual ICollection<UsosDeEstacionamientos> UsosDeEstacionamientosEliminadoPorNavigation { get; set; } = new List<UsosDeEstacionamientos>();

    public virtual ICollection<UsosDeEstacionamientos> UsosDeEstacionamientosModificadoPorNavigation { get; set; } = new List<UsosDeEstacionamientos>();

    public virtual ICollection<Ventas> VentasCreadoPorNavigation { get; set; } = new List<Ventas>();

    public virtual ICollection<VentasDeBoletos> VentasDeBoletosCreadoPorNavigation { get; set; } = new List<VentasDeBoletos>();

    public virtual ICollection<VentasDeBoletos> VentasDeBoletosEliminadoPorNavigation { get; set; } = new List<VentasDeBoletos>();

    public virtual ICollection<VentasDeBoletos> VentasDeBoletosModificadoPorNavigation { get; set; } = new List<VentasDeBoletos>();

    public virtual ICollection<VentasDeProductos> VentasDeProductosCreadoPorNavigation { get; set; } = new List<VentasDeProductos>();

    public virtual ICollection<VentasDeProductos> VentasDeProductosEliminadoPorNavigation { get; set; } = new List<VentasDeProductos>();

    public virtual ICollection<VentasDeProductos> VentasDeProductosModificadoPorNavigation { get; set; } = new List<VentasDeProductos>();

    public virtual ICollection<Ventas> VentasEliminadoPorNavigation { get; set; } = new List<Ventas>();

    public virtual ICollection<Ventas> VentasModificadoPorNavigation { get; set; } = new List<Ventas>();

    public virtual ICollection<Vuelos> VuelosCreadoPorNavigation { get; set; } = new List<Vuelos>();

    public virtual ICollection<Vuelos> VuelosEliminadoPorNavigation { get; set; } = new List<Vuelos>();

    public virtual ICollection<Vuelos> VuelosModificadoPorNavigation { get; set; } = new List<Vuelos>();

    public virtual ICollection<ZonasRestringidas> ZonasRestringidasCreadoPorNavigation { get; set; } = new List<ZonasRestringidas>();

    public virtual ICollection<ZonasRestringidas> ZonasRestringidasEliminadoPorNavigation { get; set; } = new List<ZonasRestringidas>();

    public virtual ICollection<ZonasRestringidas> ZonasRestringidasModificadoPorNavigation { get; set; } = new List<ZonasRestringidas>();
}
