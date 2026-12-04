# Diagrama entidad–relación de AeroRuta

[**Abrir el diagrama completo y ampliable (SVG)**](Entidad_Relacion_Completo.svg). Usa la opción Raw en GitHub para abrirlo a tamaño completo. Contiene las **113 entidades y 499 relaciones** del modelo académico, con los atributos de clave, las cardinalidades y la especialización de ventas.

- [Vista general Mermaid en GitHub](Entidad_Relacion_Original.mmd). Presenta las 113 entidades y agrupa con líneas punteadas las relaciones de creación, modificación y baja entre el mismo par de entidades.
- [Fuente íntegra en formato Mermaid](Entidad_Relacion_Fuente.mmd.txt). Disponible como texto para copiarla o descargarla.
- [Modelo relacional con las fichas de las 113 tablas](modelo-relacional.md).

## Núcleo del portal

```mermaid
erDiagram
    ROLES ||--o{ USUARIOS : asigna
    USUARIOS o|--o{ PASAJEROS : vincula
    AEROPUERTOS ||--o{ TERMINALES : contiene
    TERMINALES ||--o{ SALAS : contiene
    SALAS o|--o{ VUELOS : asigna
    AEROLINEAS ||--o{ VUELOS : opera
    AEROPUERTOS ||--o{ VUELOS : origen
    AEROPUERTOS ||--o{ VUELOS : destino
    VUELOS ||--o{ TARIFASDEVUELOS : ofrece
    TARIFASDEVUELOS ||--o{ BOLETOS : aplica
    PASAJEROS ||--o{ BOLETOS : recibe
    VENTAS ||--o| VENTASDEBOLETOS : detalla
    VENTASDEBOLETOS ||--o{ BOLETOS : emite
    ASIENTOS o|--o{ BOLETOS : asigna
    BOLETOS ||--o| CHECKINS : registra
```

## Diagrama ampliado

La [fuente Mermaid original](Entidad_Relacion_Fuente.mmd.txt) conserva el modelo académico entregado. Sus 499 relaciones se muestran por bloques para facilitar la lectura en GitHub. Los bloques históricos incluyen las relaciones de auditoría y reflejan la versión en que se elaboró el modelo. La relación actual de acceso es `Roles` 1:N `Usuarios` mediante `Usuarios.IdRol`.

Los rectángulos son entidades, los rombos son relaciones y los óvalos muestran atributos. En los bloques del modelo entregado, las etiquetas `(mínimo,máximo)` aparecen junto a cada enlace.

<details>
<summary>Relaciones 1 a 36</summary>

```mermaid
flowchart TB
classDef fuerte fill:#e9f2fc,stroke:#245783,color:#17314b,stroke-width:2px;
classDef asociativa fill:#e5f4ed,stroke:#36715c,color:#183e2f,stroke-width:2px;
classDef subtipo fill:#fcebd7,stroke:#a06c30,color:#654118,stroke-width:2px;
classDef debil fill:#f3edfc,stroke:#795698,color:#40285a,stroke-width:2px;
classDef relacion fill:#ffffff,stroke:#6d7c89,color:#273e50;
classDef auditoria fill:#faf2fd,stroke:#b4a4c0,color:#54465e;
classDef atributo fill:#ffffff,stroke:#7b8b99,color:#24405a;
E001["Usuarios"]:::fuerte
A001(["IdUsuario"]):::atributo
E001 --- A001
E002["Roles"]:::fuerte
A002(["IdRol"]):::atributo
E002 --- A002
E003["Permisos"]:::asociativa
A003(["IdPermiso"]):::atributo
E003 --- A003
E004["BitacorasDeCambios"]:::fuerte
A004(["IdCambio"]):::atributo
E004 --- A004
E005["Paises"]:::fuerte
A005(["IdPais"]):::atributo
E005 --- A005
E006["Estados"]:::fuerte
A006(["IdEstado"]):::atributo
E006 --- A006
E007["Ciudades"]:::fuerte
A007(["IdCiudad"]):::atributo
E007 --- A007
E008["Aeropuertos"]:::fuerte
A008(["IdAeropuerto"]):::atributo
E008 --- A008
E009["Terminales"]:::fuerte
A009(["IdTerminal"]):::atributo
E009 --- A009
E010["Salas"]:::fuerte
A010(["IdSala"]):::atributo
E010 --- A010
E011["Puertas"]:::fuerte
A011(["IdPuerta"]):::atributo
E011 --- A011
E012["Pistas"]:::fuerte
A012(["IdPista"]):::atributo
E012 --- A012
E013["ZonasRestringidas"]:::fuerte
A013(["IdZonaRestringida"]):::atributo
E013 --- A013
E014["TiposDeAsientos"]:::fuerte
A014(["IdTipoAsiento"]):::atributo
E014 --- A014
E015["ClasesDeVuelos"]:::fuerte
A015(["IdClaseVuelo"]):::atributo
E015 --- A015
E016["TiposDeEquipajes"]:::fuerte
A016(["IdTipoEquipaje"]):::atributo
E016 --- A016
E017["TiposDeDocumentaciones"]:::fuerte
A017(["IdTipoDocumentacion"]):::atributo
E017 --- A017
E027["Aerolineas"]:::fuerte
A027(["IdAerolinea"]):::atributo
E027 --- A027
E028["OperacionesDeAerolineasEnTerminales"]:::asociativa
A028(["IdOperacion"]):::atributo
E028 --- A028
E029["Aviones"]:::fuerte
A029(["IdAvion"]):::atributo
E029 --- A029
E030["Asientos"]:::fuerte
A030(["IdAsiento"]):::atributo
E030 --- A030
E031["Vuelos"]:::fuerte
A031(["IdVuelo"]):::atributo
E031 --- A031
E032["Escalas"]:::fuerte
A032(["IdEscala"]):::atributo
E032 --- A032
E033["TarifasDeVuelos"]:::fuerte
A033(["IdTarifaVuelo"]):::atributo
E033 --- A033
E034["AsignacionesDePuertas"]:::fuerte
A034(["IdAsignacionPuerta"]):::atributo
E034 --- A034
E035["DatosFiscales"]:::fuerte
A035(["IdDatosFiscales"]):::atributo
E035 --- A035
E036["Pasajeros"]:::fuerte
A036(["IdPasajero"]):::atributo
E036 --- A036
E037["MotivosDeViajes"]:::fuerte
A037(["IdMotivoViaje"]):::atributo
E037 --- A037
E038["Equipajes"]:::fuerte
A038(["IdEquipaje"]):::atributo
E038 --- A038
E039["Documentaciones"]:::fuerte
A039(["IdDocumentacion"]):::atributo
E039 --- A039
E040["Boletos"]:::fuerte
A040(["IdBoleto"]):::atributo
E040 --- A040
E041["CheckIns"]:::fuerte
A041(["IdCheckIn"]):::atributo
E041 --- A041
E048["VentasDeBoletos"]:::subtipo
A048(["IdVentaBoleto"]):::atributo
E048 --- A048
E105["DefinicionesDePermisos"]:::fuerte
A105(["IdDefinicionPermiso"]):::atributo
E105 --- A105
E111["Monedas"]:::fuerte
A111(["IdMoneda"]):::atributo
E111 --- A111
E001 ---|"(0,N)"| R001{"crea"} ---|"(0,1)"| E001
E001 ---|"(0,N)"| R002{"relaciona"} ---|"(1,1)"| E002
E002 ---|"(0,N)"| R003{"recibe"} ---|"(1,1)"| E003
E105 ---|"(0,N)"| R004{"define"} ---|"(1,1)"| E003
E001 ---|"(0,N)"| R005{"ejecuta evento"} ---|"(1,1)"| E004
E005 ---|"(0,N)"| R006{"comprende"} ---|"(1,1)"| E006
E006 ---|"(0,N)"| R007{"agrupa"} ---|"(1,1)"| E007
E007 ---|"(0,N)"| R008{"ubica"} ---|"(1,1)"| E008
E008 ---|"(0,N)"| R009{"contiene"} ---|"(1,1)"| E009
E009 ---|"(0,N)"| R010{"dispone de"} ---|"(1,1)"| E010
E010 ---|"(0,N)"| R011{"agrupa"} ---|"(1,1)"| E011
E008 ---|"(0,N)"| R012{"contiene"} ---|"(1,1)"| E012
E008 ---|"(0,N)"| R013{"contiene"} ---|"(1,1)"| E013
E009 ---|"(0,N)"| R014{"dispone de"} ---|"(1,1)"| E028
E027 ---|"(0,N)"| R015{"opera"} ---|"(1,1)"| E028
E029 ---|"(0,N)"| R016{"dispone de"} ---|"(1,1)"| E030
E014 ---|"(0,N)"| R017{"clasifica"} ---|"(1,1)"| E030
E015 ---|"(0,N)"| R018{"clasifica"} ---|"(1,1)"| E030
E027 ---|"(0,N)"| R019{"opera"} ---|"(1,1)"| E031
E008 ---|"(0,N)"| R020{"origina"} ---|"(1,1)"| E031
E008 ---|"(0,N)"| R021{"recibe"} ---|"(1,1)"| E031
E029 ---|"(0,N)"| R022{"dispone de"} ---|"(1,1)"| E031
E010 ---|"(0,N)"| R023{"agrupa"} ---|"(0,1)"| E031
E031 ---|"(0,N)"| R024{"corresponde a"} ---|"(1,1)"| E032
E031 ---|"(0,N)"| R025{"corresponde a"} ---|"(1,1)"| E033
E111 ---|"(0,N)"| R026{"expresa importes de"} ---|"(1,1)"| E033
E031 ---|"(0,N)"| R027{"corresponde a"} ---|"(1,1)"| E034
E011 ---|"(0,N)"| R028{"relaciona"} ---|"(1,1)"| E034
E035 ---|"(0,N)"| R029{"identifica receptor de"} ---|"(0,1)"| E036
E036 ---|"(0,N)"| R030{"registra"} ---|"(1,1)"| E037
E041 ---|"(0,N)"| R031{"relaciona"} ---|"(1,1)"| E038
E016 ---|"(0,N)"| R032{"clasifica"} ---|"(1,1)"| E038
E040 ---|"(0,N)"| R033{"documenta"} ---|"(1,1)"| E039
E017 ---|"(0,N)"| R034{"clasifica"} ---|"(1,1)"| E039
E036 ---|"(0,N)"| R035{"registra"} ---|"(1,1)"| E040
E048 ---|"(0,N)"| R036{"incluye"} ---|"(1,1)"| E040
class R001 auditoria;
class R002 relacion;
class R003 relacion;
class R004 relacion;
class R005 relacion;
class R006 relacion;
class R007 relacion;
class R008 relacion;
class R009 relacion;
class R010 relacion;
class R011 relacion;
class R012 relacion;
class R013 relacion;
class R014 relacion;
class R015 relacion;
class R016 relacion;
class R017 relacion;
class R018 relacion;
class R019 relacion;
class R020 relacion;
class R021 relacion;
class R022 relacion;
class R023 relacion;
class R024 relacion;
class R025 relacion;
class R026 relacion;
class R027 relacion;
class R028 relacion;
class R029 relacion;
class R030 relacion;
class R031 relacion;
class R032 relacion;
class R033 relacion;
class R034 relacion;
class R035 relacion;
class R036 relacion;
```

</details>

<details>
<summary>Relaciones 37 a 72</summary>

```mermaid
flowchart TB
classDef fuerte fill:#e9f2fc,stroke:#245783,color:#17314b,stroke-width:2px;
classDef asociativa fill:#e5f4ed,stroke:#36715c,color:#183e2f,stroke-width:2px;
classDef subtipo fill:#fcebd7,stroke:#a06c30,color:#654118,stroke-width:2px;
classDef debil fill:#f3edfc,stroke:#795698,color:#40285a,stroke-width:2px;
classDef relacion fill:#ffffff,stroke:#6d7c89,color:#273e50;
classDef auditoria fill:#faf2fd,stroke:#b4a4c0,color:#54465e;
classDef atributo fill:#ffffff,stroke:#7b8b99,color:#24405a;
E005["Paises"]:::fuerte
A005(["IdPais"]):::atributo
E005 --- A005
E008["Aeropuertos"]:::fuerte
A008(["IdAeropuerto"]):::atributo
E008 --- A008
E009["Terminales"]:::fuerte
A009(["IdTerminal"]):::atributo
E009 --- A009
E018["TiposDeCheckIns"]:::fuerte
A018(["IdTipoCheckIn"]):::atributo
E018 --- A018
E019["TiposDePagos"]:::fuerte
A019(["IdTipoPago"]):::atributo
E019 --- A019
E020["TiposDeAseguradoras"]:::fuerte
A020(["IdTipoAseguradora"]):::atributo
E020 --- A020
E021["TiposDeEstacionamientos"]:::fuerte
A021(["IdTipoEstacionamiento"]):::atributo
E021 --- A021
E022["TiposDeTransportes"]:::fuerte
A022(["IdTipoTransporte"]):::atributo
E022 --- A022
E030["Asientos"]:::fuerte
A030(["IdAsiento"]):::atributo
E030 --- A030
E031["Vuelos"]:::fuerte
A031(["IdVuelo"]):::atributo
E031 --- A031
E033["TarifasDeVuelos"]:::fuerte
A033(["IdTarifaVuelo"]):::atributo
E033 --- A033
E035["DatosFiscales"]:::fuerte
A035(["IdDatosFiscales"]):::atributo
E035 --- A035
E036["Pasajeros"]:::fuerte
A036(["IdPasajero"]):::atributo
E036 --- A036
E040["Boletos"]:::fuerte
A040(["IdBoleto"]):::atributo
E040 --- A040
E041["CheckIns"]:::fuerte
A041(["IdCheckIn"]):::atributo
E041 --- A041
E042["FiltrosDeSeguridad"]:::fuerte
A042(["IdFiltroSeguridad"]):::atributo
E042 --- A042
E043["Migraciones"]:::fuerte
A043(["IdMigracion"]):::atributo
E043 --- A043
E044["Aseguradoras"]:::fuerte
A044(["IdAseguradora"]):::atributo
E044 --- A044
E045["PolizasDeSeguros"]:::fuerte
A045(["IdPolizaSeguro"]):::atributo
E045 --- A045
E046["Pagos"]:::fuerte
A046(["IdPago"]):::atributo
E046 --- A046
E047["Facturas"]:::fuerte
A047(["IdFactura"]):::atributo
E047 --- A047
E048["VentasDeBoletos"]:::subtipo
A048(["IdVentaBoleto"]):::atributo
E048 --- A048
E049["Aduanas"]:::fuerte
A049(["IdAduana"]):::atributo
E049 --- A049
E050["Estacionamientos"]:::fuerte
A050(["IdEstacionamiento"]):::atributo
E050 --- A050
E051["UsosDeEstacionamientos"]:::fuerte
A051(["IdUsoEstacionamiento"]):::atributo
E051 --- A051
E052["AbonosDeEstacionamientos"]:::fuerte
A052(["IdAbonoEstacionamiento"]):::atributo
E052 --- A052
E053["TarifasDeEstacionamientos"]:::fuerte
A053(["IdTarifaEstacionamiento"]):::atributo
E053 --- A053
E054["AccesosDeEstacionamientos"]:::fuerte
A054(["IdAccesoEstacionamiento"]):::atributo
E054 --- A054
E055["ConveniosDeEstacionamientos"]:::fuerte
A055(["IdConvenioEstacionamiento"]):::atributo
E055 --- A055
E056["Transportes"]:::fuerte
A056(["IdTransporte"]):::atributo
E056 --- A056
E057["Conductores"]:::fuerte
A057(["IdConductor"]):::atributo
E057 --- A057
E058["RutasDeTransportes"]:::fuerte
A058(["IdRutaTransporte"]):::atributo
E058 --- A058
E107["Ventas"]:::fuerte
A107(["IdVenta"]):::atributo
E107 --- A107
E111["Monedas"]:::fuerte
A111(["IdMoneda"]):::atributo
E111 --- A111
E113["IdentificacionesDePasajeros"]:::fuerte
A113(["IdIdentificacionPasajero"]):::atributo
E113 --- A113
E033 ---|"(0,N)"| R037{"se aplica a"} ---|"(1,1)"| E040
E030 ---|"(0,N)"| R038{"asigna"} ---|"(0,1)"| E040
E040 ---|"(0,1)"| R039{"documenta"} ---|"(1,1)"| E041
E018 ---|"(0,N)"| R040{"clasifica"} ---|"(1,1)"| E041
E113 ---|"(0,N)"| R041{"se presenta en"} ---|"(1,1)"| E041
E036 ---|"(0,N)"| R042{"registra"} ---|"(1,1)"| E042
E036 ---|"(0,N)"| R043{"registra"} ---|"(1,1)"| E043
E020 ---|"(0,N)"| R044{"clasifica"} ---|"(1,1)"| E044
E040 ---|"(0,N)"| R045{"documenta"} ---|"(1,1)"| E045
E044 ---|"(0,N)"| R046{"emite"} ---|"(1,1)"| E045
E111 ---|"(0,N)"| R047{"expresa importes de"} ---|"(1,1)"| E045
E019 ---|"(0,N)"| R048{"clasifica"} ---|"(1,1)"| E046
E111 ---|"(0,N)"| R049{"expresa importes de"} ---|"(1,1)"| E046
E035 ---|"(0,N)"| R050{"identifica receptor de"} ---|"(1,1)"| E047
E111 ---|"(0,N)"| R051{"expresa importes de"} ---|"(1,1)"| E047
E107 ---|"(0,1)"| R052{"factura"} ---|"(1,1)"| E047
E031 ---|"(0,N)"| R053{"corresponde a"} ---|"(1,1)"| E048
E046 ---|"(0,N)"| R054{"cubre"} ---|"(1,1)"| E048
E009 ---|"(0,N)"| R055{"dispone de"} ---|"(1,1)"| E049
E008 ---|"(0,N)"| R056{"contiene"} ---|"(1,1)"| E050
E021 ---|"(0,N)"| R057{"clasifica"} ---|"(1,1)"| E050
E036 ---|"(0,N)"| R058{"registra"} ---|"(1,1)"| E051
E050 ---|"(0,N)"| R059{"dispone de"} ---|"(1,1)"| E051
E111 ---|"(0,N)"| R060{"expresa importes de"} ---|"(1,1)"| E051
E036 ---|"(0,N)"| R061{"registra"} ---|"(1,1)"| E052
E050 ---|"(0,N)"| R062{"dispone de"} ---|"(1,1)"| E052
E111 ---|"(0,N)"| R063{"expresa importes de"} ---|"(1,1)"| E052
E050 ---|"(0,N)"| R064{"dispone de"} ---|"(1,1)"| E053
E111 ---|"(0,N)"| R065{"expresa importes de"} ---|"(1,1)"| E053
E050 ---|"(0,N)"| R066{"dispone de"} ---|"(1,1)"| E054
E050 ---|"(0,N)"| R067{"dispone de"} ---|"(1,1)"| E055
E022 ---|"(0,N)"| R068{"clasifica"} ---|"(1,1)"| E056
E005 ---|"(0,N)"| R069{"relaciona"} ---|"(1,1)"| E056
E056 ---|"(0,N)"| R070{"realiza"} ---|"(1,1)"| E057
E005 ---|"(0,N)"| R071{"emite identificacion"} ---|"(1,1)"| E057
E008 ---|"(0,N)"| R072{"contiene"} ---|"(1,1)"| E058
class R037 relacion;
class R038 relacion;
class R039 relacion;
class R040 relacion;
class R041 relacion;
class R042 relacion;
class R043 relacion;
class R044 relacion;
class R045 relacion;
class R046 relacion;
class R047 relacion;
class R048 relacion;
class R049 relacion;
class R050 relacion;
class R051 relacion;
class R052 relacion;
class R053 relacion;
class R054 relacion;
class R055 relacion;
class R056 relacion;
class R057 relacion;
class R058 relacion;
class R059 relacion;
class R060 relacion;
class R061 relacion;
class R062 relacion;
class R063 relacion;
class R064 relacion;
class R065 relacion;
class R066 relacion;
class R067 relacion;
class R068 relacion;
class R069 relacion;
class R070 relacion;
class R071 relacion;
class R072 relacion;
```

</details>

<details>
<summary>Relaciones 73 a 108</summary>

```mermaid
flowchart TB
classDef fuerte fill:#e9f2fc,stroke:#245783,color:#17314b,stroke-width:2px;
classDef asociativa fill:#e5f4ed,stroke:#36715c,color:#183e2f,stroke-width:2px;
classDef subtipo fill:#fcebd7,stroke:#a06c30,color:#654118,stroke-width:2px;
classDef debil fill:#f3edfc,stroke:#795698,color:#40285a,stroke-width:2px;
classDef relacion fill:#ffffff,stroke:#6d7c89,color:#273e50;
classDef auditoria fill:#faf2fd,stroke:#b4a4c0,color:#54465e;
classDef atributo fill:#ffffff,stroke:#7b8b99,color:#24405a;
E007["Ciudades"]:::fuerte
A007(["IdCiudad"]):::atributo
E007 --- A007
E008["Aeropuertos"]:::fuerte
A008(["IdAeropuerto"]):::atributo
E008 --- A008
E027["Aerolineas"]:::fuerte
A027(["IdAerolinea"]):::atributo
E027 --- A027
E031["Vuelos"]:::fuerte
A031(["IdVuelo"]):::atributo
E031 --- A031
E036["Pasajeros"]:::fuerte
A036(["IdPasajero"]):::atributo
E036 --- A036
E048["VentasDeBoletos"]:::subtipo
A048(["IdVentaBoleto"]):::atributo
E048 --- A048
E053["TarifasDeEstacionamientos"]:::fuerte
A053(["IdTarifaEstacionamiento"]):::atributo
E053 --- A053
E056["Transportes"]:::fuerte
A056(["IdTransporte"]):::atributo
E056 --- A056
E058["RutasDeTransportes"]:::fuerte
A058(["IdRutaTransporte"]):::atributo
E058 --- A058
E059["ParadasDeTransportes"]:::fuerte
A059(["IdParadaTransporte"]):::atributo
E059 --- A059
E060["TarifasDeTransportes"]:::fuerte
A060(["IdTarifaTransporte"]):::atributo
E060 --- A060
E061["ServiciosDeTransportes"]:::fuerte
A061(["IdServicioTransporte"]):::atributo
E061 --- A061
E062["AutorizacionesDeTransportes"]:::fuerte
A062(["IdAutorizacionTransporte"]):::atributo
E062 --- A062
E063["AgenciasDeViajes"]:::fuerte
A063(["IdAgenciaViaje"]):::atributo
E063 --- A063
E064["Sucursales"]:::fuerte
A064(["IdSucursal"]):::atributo
E064 --- A064
E065["AgentesDeViajes"]:::fuerte
A065(["IdAgenteViaje"]):::atributo
E065 --- A065
E066["PaquetesDeViajes"]:::fuerte
A066(["IdPaqueteViaje"]):::atributo
E066 --- A066
E067["ReservasDeAgencias"]:::fuerte
A067(["IdReservaAgencia"]):::atributo
E067 --- A067
E068["DetallesDeReservas"]:::fuerte
A068(["IdDetalleReserva"]):::atributo
E068 --- A068
E069["ConveniosDeAgenciasConAerolineas"]:::fuerte
A069(["IdConvenioAgenciaAerolinea"]):::atributo
E069 --- A069
E070["ComisionesDeAgencias"]:::fuerte
A070(["IdComisionAgencia"]):::atributo
E070 --- A070
E071["ConveniosDeTransportes"]:::fuerte
A071(["IdConvenioTransporte"]):::atributo
E071 --- A071
E072["ReservasDeTransportes"]:::fuerte
A072(["IdReservaTransporte"]):::atributo
E072 --- A072
E073["ReservasDeEstacionamientos"]:::fuerte
A073(["IdReservaEstacionamiento"]):::atributo
E073 --- A073
E074["Horarios"]:::fuerte
A074(["IdHorario"]):::atributo
E074 --- A074
E075["Empleados"]:::fuerte
A075(["IdEmpleado"]):::atributo
E075 --- A075
E076["Departamentos"]:::fuerte
A076(["IdDepartamento"]):::atributo
E076 --- A076
E077["Puestos"]:::fuerte
A077(["IdPuesto"]):::atributo
E077 --- A077
E078["DepartamentosPuestos"]:::asociativa
A078(["IdDepartamentoPuesto"]):::atributo
E078 --- A078
E111["Monedas"]:::fuerte
A111(["IdMoneda"]):::atributo
E111 --- A111
E058 ---|"(0,N)"| R073{"organiza"} ---|"(1,1)"| E059
E007 ---|"(0,N)"| R074{"ubica"} ---|"(1,1)"| E059
E058 ---|"(0,N)"| R075{"organiza"} ---|"(1,1)"| E060
E111 ---|"(0,N)"| R076{"expresa importes de"} ---|"(1,1)"| E060
E056 ---|"(0,N)"| R077{"realiza"} ---|"(1,1)"| E061
E058 ---|"(0,N)"| R078{"organiza"} ---|"(1,1)"| E061
E056 ---|"(0,N)"| R079{"realiza"} ---|"(1,1)"| E062
E008 ---|"(0,N)"| R080{"contiene"} ---|"(1,1)"| E062
E063 ---|"(0,N)"| R081{"gestiona"} ---|"(1,1)"| E064
E008 ---|"(0,N)"| R082{"contiene"} ---|"(1,1)"| E064
E064 ---|"(0,N)"| R083{"asigna"} ---|"(1,1)"| E065
E063 ---|"(0,N)"| R084{"gestiona"} ---|"(1,1)"| E066
E111 ---|"(0,N)"| R085{"expresa importes de"} ---|"(1,1)"| E066
E036 ---|"(0,N)"| R086{"registra"} ---|"(1,1)"| E067
E065 ---|"(0,N)"| R087{"gestiona"} ---|"(1,1)"| E067
E066 ---|"(0,N)"| R088{"se ofrece en"} ---|"(0,1)"| E067
E111 ---|"(0,N)"| R089{"expresa importes de"} ---|"(1,1)"| E067
E067 ---|"(0,N)"| R090{"incluye"} ---|"(1,1)"| E068
E031 ---|"(0,N)"| R091{"corresponde a"} ---|"(1,1)"| E068
E063 ---|"(0,N)"| R092{"gestiona"} ---|"(1,1)"| E069
E027 ---|"(0,N)"| R093{"opera"} ---|"(1,1)"| E069
E069 ---|"(0,N)"| R094{"origina"} ---|"(1,1)"| E070
E048 ---|"(0,N)"| R095{"incluye"} ---|"(1,1)"| E070
E056 ---|"(0,N)"| R096{"realiza"} ---|"(1,1)"| E071
E063 ---|"(0,N)"| R097{"gestiona"} ---|"(1,1)"| E071
E036 ---|"(0,N)"| R098{"registra"} ---|"(1,1)"| E072
E061 ---|"(0,N)"| R099{"recibe reserva"} ---|"(1,1)"| E072
E060 ---|"(0,N)"| R100{"cotiza"} ---|"(1,1)"| E072
E067 ---|"(0,N)"| R101{"incluye"} ---|"(0,1)"| E072
E036 ---|"(0,N)"| R102{"registra"} ---|"(1,1)"| E073
E053 ---|"(0,N)"| R103{"cotiza"} ---|"(1,1)"| E073
E067 ---|"(0,N)"| R104{"incluye"} ---|"(0,1)"| E073
E008 ---|"(0,N)"| R105{"contiene"} ---|"(1,1)"| E075
E074 ---|"(0,N)"| R106{"aplica"} ---|"(1,1)"| E075
E111 ---|"(0,N)"| R107{"expresa importes de"} ---|"(0,1)"| E077
E076 ---|"(0,N)"| R108{"organiza"} ---|"(1,1)"| E078
class R073 relacion;
class R074 relacion;
class R075 relacion;
class R076 relacion;
class R077 relacion;
class R078 relacion;
class R079 relacion;
class R080 relacion;
class R081 relacion;
class R082 relacion;
class R083 relacion;
class R084 relacion;
class R085 relacion;
class R086 relacion;
class R087 relacion;
class R088 relacion;
class R089 relacion;
class R090 relacion;
class R091 relacion;
class R092 relacion;
class R093 relacion;
class R094 relacion;
class R095 relacion;
class R096 relacion;
class R097 relacion;
class R098 relacion;
class R099 relacion;
class R100 relacion;
class R101 relacion;
class R102 relacion;
class R103 relacion;
class R104 relacion;
class R105 relacion;
class R106 relacion;
class R107 relacion;
class R108 relacion;
```

</details>

<details>
<summary>Relaciones 109 a 144</summary>

```mermaid
flowchart TB
classDef fuerte fill:#e9f2fc,stroke:#245783,color:#17314b,stroke-width:2px;
classDef asociativa fill:#e5f4ed,stroke:#36715c,color:#183e2f,stroke-width:2px;
classDef subtipo fill:#fcebd7,stroke:#a06c30,color:#654118,stroke-width:2px;
classDef debil fill:#f3edfc,stroke:#795698,color:#40285a,stroke-width:2px;
classDef relacion fill:#ffffff,stroke:#6d7c89,color:#273e50;
classDef auditoria fill:#faf2fd,stroke:#b4a4c0,color:#54465e;
classDef atributo fill:#ffffff,stroke:#7b8b99,color:#24405a;
E008["Aeropuertos"]:::fuerte
A008(["IdAeropuerto"]):::atributo
E008 --- A008
E009["Terminales"]:::fuerte
A009(["IdTerminal"]):::atributo
E009 --- A009
E013["ZonasRestringidas"]:::fuerte
A013(["IdZonaRestringida"]):::atributo
E013 --- A013
E023["TiposDeTiendas"]:::fuerte
A023(["IdTipoTienda"]):::atributo
E023 --- A023
E024["TiposDeClientes"]:::fuerte
A024(["IdTipoCliente"]):::atributo
E024 --- A024
E025["TiposDeProductos"]:::fuerte
A025(["IdTipoProducto"]):::atributo
E025 --- A025
E026["TiposDeProveedores"]:::fuerte
A026(["IdTipoProveedor"]):::atributo
E026 --- A026
E031["Vuelos"]:::fuerte
A031(["IdVuelo"]):::atributo
E031 --- A031
E035["DatosFiscales"]:::fuerte
A035(["IdDatosFiscales"]):::atributo
E035 --- A035
E047["Facturas"]:::fuerte
A047(["IdFactura"]):::atributo
E047 --- A047
E075["Empleados"]:::fuerte
A075(["IdEmpleado"]):::atributo
E075 --- A075
E077["Puestos"]:::fuerte
A077(["IdPuesto"]):::atributo
E077 --- A077
E078["DepartamentosPuestos"]:::asociativa
A078(["IdDepartamentoPuesto"]):::atributo
E078 --- A078
E079["EmpleadosPuestos"]:::asociativa
A079(["IdEmpleadoPuesto"]):::atributo
E079 --- A079
E080["CredencialesDeEmpleados"]:::fuerte
A080(["IdCredencialEmpleado"]):::atributo
E080 --- A080
E081["RegistrosDeAccesos"]:::fuerte
A081(["IdRegistroAcceso"]):::atributo
E081 --- A081
E082["Tripulaciones"]:::asociativa
A082(["IdTripulacion"]):::atributo
E082 --- A082
E083["Tiendas"]:::fuerte
A083(["IdTienda"]):::atributo
E083 --- A083
E084["Clientes"]:::fuerte
A084(["IdCliente"]):::atributo
E084 --- A084
E085["Productos"]:::fuerte
A085(["IdProducto"]):::atributo
E085 --- A085
E086["Proveedores"]:::fuerte
A086(["IdProveedor"]):::atributo
E086 --- A086
E087["ComprasDeProductos"]:::fuerte
A087(["IdCompraProducto"]):::atributo
E087 --- A087
E088["DetallesDePedidos"]:::asociativa
A088(["IdDetallePedido"]):::atributo
E088 --- A088
E089["DetallesDeComprasDeProductos"]:::asociativa
A089(["IdDetalleCompraProducto"]):::atributo
E089 --- A089
E090["VentasDeProductos"]:::subtipo
A090(["IdVentaProducto"]):::atributo
E090 --- A090
E091["DetallesDeVentasDeProductos"]:::asociativa
A091(["IdDetalleVentaProducto"]):::atributo
E091 --- A091
E092["DetallesDeFacturas"]:::debil
A092(["NumeroLinea (clave parcial)"]):::atributo
E092 --- A092
E093["NotasDeCreditos"]:::fuerte
A093(["IdNotaCredito"]):::atributo
E093 --- A093
E094["DetallesDeNotasDeCreditos"]:::asociativa
A094(["IdDetalleNotaCredito"]):::atributo
E094 --- A094
E095["Impuestos"]:::fuerte
A095(["IdImpuesto"]):::atributo
E095 --- A095
E096["ImpuestosDeDetallesDeFacturas"]:::asociativa
A096(["IdImpuestoDetalleFactura"]):::atributo
E096 --- A096
E097["ContratosDeTelecomunicaciones"]:::fuerte
A097(["IdContratoTelecomunicaciones"]):::atributo
E097 --- A097
E098["LineasTelefonicas"]:::fuerte
A098(["IdLineaTelefonica"]):::atributo
E098 --- A098
E099["Telefonos"]:::fuerte
A099(["IdTelefono"]):::atributo
E099 --- A099
E111["Monedas"]:::fuerte
A111(["IdMoneda"]):::atributo
E111 --- A111
E077 ---|"(0,N)"| R109{"se asigna a"} ---|"(1,1)"| E078
E075 ---|"(0,N)"| R110{"asigna"} ---|"(1,1)"| E079
E077 ---|"(0,N)"| R111{"se asigna a"} ---|"(1,1)"| E079
E075 ---|"(1,1)"| R112{"asigna"} ---|"(1,1)"| E080
E080 ---|"(0,N)"| R113{"identifica acceso"} ---|"(1,1)"| E081
E013 ---|"(0,N)"| R114{"registra"} ---|"(1,1)"| E081
E075 ---|"(0,N)"| R115{"asigna"} ---|"(1,1)"| E082
E031 ---|"(0,N)"| R116{"corresponde a"} ---|"(1,1)"| E082
E008 ---|"(0,N)"| R117{"contiene"} ---|"(1,1)"| E083
E023 ---|"(0,N)"| R118{"clasifica"} ---|"(1,1)"| E083
E075 ---|"(0,N)"| R119{"supervisa"} ---|"(0,1)"| E083
E024 ---|"(0,N)"| R120{"clasifica"} ---|"(1,1)"| E084
E035 ---|"(0,N)"| R121{"identifica receptor de"} ---|"(0,1)"| E084
E025 ---|"(0,N)"| R122{"clasifica"} ---|"(1,1)"| E085
E111 ---|"(0,N)"| R123{"expresa importes de"} ---|"(1,1)"| E085
E026 ---|"(0,N)"| R124{"clasifica"} ---|"(1,1)"| E086
E086 ---|"(0,N)"| R125{"suministra"} ---|"(1,1)"| E087
E111 ---|"(0,N)"| R126{"expresa importes de"} ---|"(1,1)"| E087
E083 ---|"(0,N)"| R127{"recibe"} ---|"(1,1)"| E088
E087 ---|"(0,N)"| R128{"distribuye"} ---|"(1,1)"| E088
E087 ---|"(0,N)"| R129{"distribuye"} ---|"(1,1)"| E089
E085 ---|"(0,N)"| R130{"se incluye en"} ---|"(1,1)"| E089
E090 ---|"(0,N)"| R131{"incluye"} ---|"(1,1)"| E091
E085 ---|"(0,N)"| R132{"se incluye en"} ---|"(1,1)"| E091
E047 ---|"(0,N)"| R133{"contiene"} ---|"(1,1)"| E092
E047 ---|"(0,N)"| R134{"contiene"} ---|"(1,1)"| E093
E093 ---|"(0,N)"| R135{"contiene"} ---|"(1,1)"| E094
E092 ---|"(0,N)"| R136{"origina"} ---|"(1,1)"| E094
E092 ---|"(0,N)"| R137{"origina"} ---|"(1,1)"| E096
E095 ---|"(0,N)"| R138{"se aplica en"} ---|"(1,1)"| E096
E008 ---|"(0,N)"| R139{"contiene"} ---|"(1,1)"| E097
E086 ---|"(0,N)"| R140{"suministra"} ---|"(1,1)"| E097
E111 ---|"(0,N)"| R141{"expresa importes de"} ---|"(1,1)"| E097
E097 ---|"(0,N)"| R142{"incluye"} ---|"(1,1)"| E098
E098 ---|"(0,N)"| R143{"conecta"} ---|"(1,1)"| E099
E009 ---|"(0,N)"| R144{"dispone de"} ---|"(1,1)"| E099
class R109 relacion;
class R110 relacion;
class R111 relacion;
class R112 relacion;
class R113 relacion;
class R114 relacion;
class R115 relacion;
class R116 relacion;
class R117 relacion;
class R118 relacion;
class R119 relacion;
class R120 relacion;
class R121 relacion;
class R122 relacion;
class R123 relacion;
class R124 relacion;
class R125 relacion;
class R126 relacion;
class R127 relacion;
class R128 relacion;
class R129 relacion;
class R130 relacion;
class R131 relacion;
class R132 relacion;
class R133 relacion;
class R134 relacion;
class R135 relacion;
class R136 relacion;
class R137 relacion;
class R138 relacion;
class R139 relacion;
class R140 relacion;
class R141 relacion;
class R142 relacion;
class R143 relacion;
class R144 relacion;
```

</details>

<details>
<summary>Relaciones 145 a 180</summary>

```mermaid
flowchart TB
classDef fuerte fill:#e9f2fc,stroke:#245783,color:#17314b,stroke-width:2px;
classDef asociativa fill:#e5f4ed,stroke:#36715c,color:#183e2f,stroke-width:2px;
classDef subtipo fill:#fcebd7,stroke:#a06c30,color:#654118,stroke-width:2px;
classDef debil fill:#f3edfc,stroke:#795698,color:#40285a,stroke-width:2px;
classDef relacion fill:#ffffff,stroke:#6d7c89,color:#273e50;
classDef auditoria fill:#faf2fd,stroke:#b4a4c0,color:#54465e;
classDef atributo fill:#ffffff,stroke:#7b8b99,color:#24405a;
E001["Usuarios"]:::fuerte
A001(["IdUsuario"]):::atributo
E001 --- A001
E002["Roles"]:::fuerte
A002(["IdRol"]):::atributo
E002 --- A002
E003["Permisos"]:::asociativa
A003(["IdPermiso"]):::atributo
E003 --- A003
E004["BitacorasDeCambios"]:::fuerte
A004(["IdCambio"]):::atributo
E004 --- A004
E005["Paises"]:::fuerte
A005(["IdPais"]):::atributo
E005 --- A005
E006["Estados"]:::fuerte
A006(["IdEstado"]):::atributo
E006 --- A006
E007["Ciudades"]:::fuerte
A007(["IdCiudad"]):::atributo
E007 --- A007
E009["Terminales"]:::fuerte
A009(["IdTerminal"]):::atributo
E009 --- A009
E036["Pasajeros"]:::fuerte
A036(["IdPasajero"]):::atributo
E036 --- A036
E074["Horarios"]:::fuerte
A074(["IdHorario"]):::atributo
E074 --- A074
E076["Departamentos"]:::fuerte
A076(["IdDepartamento"]):::atributo
E076 --- A076
E084["Clientes"]:::fuerte
A084(["IdCliente"]):::atributo
E084 --- A084
E097["ContratosDeTelecomunicaciones"]:::fuerte
A097(["IdContratoTelecomunicaciones"]):::atributo
E097 --- A097
E099["Telefonos"]:::fuerte
A099(["IdTelefono"]):::atributo
E099 --- A099
E100["Llamadas"]:::fuerte
A100(["IdLlamada"]):::atributo
E100 --- A100
E101["RedesDeInternet"]:::fuerte
A101(["IdRedInternet"]):::atributo
E101 --- A101
E102["PuntosDeAcceso"]:::fuerte
A102(["IdPuntoAcceso"]):::atributo
E102 --- A102
E103["PoliticasDeAccesos"]:::fuerte
A103(["IdPoliticaAcceso"]):::atributo
E103 --- A103
E104["SesionesDeInternet"]:::fuerte
A104(["IdSesionInternet"]):::atributo
E104 --- A104
E106["DetallesDeCambios"]:::fuerte
A106(["IdDetalleCambio"]):::atributo
E106 --- A106
E107["Ventas"]:::fuerte
A107(["IdVenta"]):::atributo
E107 --- A107
E108["DiasDeSemanas"]:::fuerte
A108(["IdDiaSemana"]):::atributo
E108 --- A108
E109["HorariosDias"]:::asociativa
A109(["IdHorarioDia"]):::atributo
E109 --- A109
E110["CodigosPostales"]:::fuerte
A110(["IdCodigoPostal"]):::atributo
E110 --- A110
E112["TiposDeIdentificaciones"]:::fuerte
A112(["IdTipoIdentificacion"]):::atributo
E112 --- A112
E113["IdentificacionesDePasajeros"]:::fuerte
A113(["IdIdentificacionPasajero"]):::atributo
E113 --- A113
E076 ---|"(0,N)"| R145{"organiza"} ---|"(0,1)"| E099
E099 ---|"(0,N)"| R146{"origina"} ---|"(1,1)"| E100
E097 ---|"(0,N)"| R147{"incluye"} ---|"(1,1)"| E101
E101 ---|"(0,N)"| R148{"provee"} ---|"(1,1)"| E102
E009 ---|"(0,N)"| R149{"dispone de"} ---|"(1,1)"| E102
E101 ---|"(0,N)"| R150{"provee"} ---|"(1,1)"| E103
E084 ---|"(0,N)"| R151{"realiza"} ---|"(1,1)"| E104
E102 ---|"(0,N)"| R152{"atiende"} ---|"(1,1)"| E104
E103 ---|"(0,N)"| R153{"rige"} ---|"(1,1)"| E104
E004 ---|"(0,N)"| R154{"detalla"} ---|"(1,1)"| E106
E084 ---|"(0,N)"| R155{"realiza"} ---|"(1,1)"| E107
E074 ---|"(0,N)"| R156{"aplica"} ---|"(1,1)"| E109
E108 ---|"(0,N)"| R157{"incluye"} ---|"(1,1)"| E109
E007 ---|"(0,N)"| R158{"ubica"} ---|"(1,1)"| E110
E036 ---|"(0,N)"| R159{"registra"} ---|"(1,1)"| E113
E112 ---|"(0,N)"| R160{"clasifica"} ---|"(1,1)"| E113
E005 ---|"(0,N)"| R161{"emite identificacion"} ---|"(1,1)"| E113
E001 ---|"(0,N)"| R162{"ultima modificacion"} ---|"(0,1)"| E001
E001 ---|"(0,N)"| R163{"baja por estatus"} ---|"(0,1)"| E001
E001 ---|"(0,N)"| R164{"crea"} ---|"(1,1)"| E002
E001 ---|"(0,N)"| R165{"ultima modificacion"} ---|"(0,1)"| E002
E001 ---|"(0,N)"| R166{"baja por estatus"} ---|"(0,1)"| E002
E001 ---|"(0,N)"| R167{"crea"} ---|"(1,1)"| E003
E001 ---|"(0,N)"| R168{"ultima modificacion"} ---|"(0,1)"| E003
E001 ---|"(0,N)"| R169{"baja por estatus"} ---|"(0,1)"| E003
E001 ---|"(0,N)"| R170{"crea"} ---|"(1,1)"| E004
E001 ---|"(0,N)"| R171{"ultima modificacion"} ---|"(0,1)"| E004
E001 ---|"(0,N)"| R172{"baja por estatus"} ---|"(0,1)"| E004
E001 ---|"(0,N)"| R173{"crea"} ---|"(1,1)"| E005
E001 ---|"(0,N)"| R174{"ultima modificacion"} ---|"(0,1)"| E005
E001 ---|"(0,N)"| R175{"baja por estatus"} ---|"(0,1)"| E005
E001 ---|"(0,N)"| R176{"crea"} ---|"(1,1)"| E006
E001 ---|"(0,N)"| R177{"ultima modificacion"} ---|"(0,1)"| E006
E001 ---|"(0,N)"| R178{"baja por estatus"} ---|"(0,1)"| E006
E001 ---|"(0,N)"| R179{"crea"} ---|"(1,1)"| E007
E001 ---|"(0,N)"| R180{"ultima modificacion"} ---|"(0,1)"| E007
class R145 relacion;
class R146 relacion;
class R147 relacion;
class R148 relacion;
class R149 relacion;
class R150 relacion;
class R151 relacion;
class R152 relacion;
class R153 relacion;
class R154 relacion;
class R155 relacion;
class R156 relacion;
class R157 relacion;
class R158 relacion;
class R159 relacion;
class R160 relacion;
class R161 relacion;
class R162 auditoria;
class R163 auditoria;
class R164 auditoria;
class R165 auditoria;
class R166 auditoria;
class R167 auditoria;
class R168 auditoria;
class R169 auditoria;
class R170 auditoria;
class R171 auditoria;
class R172 auditoria;
class R173 auditoria;
class R174 auditoria;
class R175 auditoria;
class R176 auditoria;
class R177 auditoria;
class R178 auditoria;
class R179 auditoria;
class R180 auditoria;
```

</details>

<details>
<summary>Relaciones 181 a 216</summary>

```mermaid
flowchart TB
classDef fuerte fill:#e9f2fc,stroke:#245783,color:#17314b,stroke-width:2px;
classDef asociativa fill:#e5f4ed,stroke:#36715c,color:#183e2f,stroke-width:2px;
classDef subtipo fill:#fcebd7,stroke:#a06c30,color:#654118,stroke-width:2px;
classDef debil fill:#f3edfc,stroke:#795698,color:#40285a,stroke-width:2px;
classDef relacion fill:#ffffff,stroke:#6d7c89,color:#273e50;
classDef auditoria fill:#faf2fd,stroke:#b4a4c0,color:#54465e;
classDef atributo fill:#ffffff,stroke:#7b8b99,color:#24405a;
E001["Usuarios"]:::fuerte
A001(["IdUsuario"]):::atributo
E001 --- A001
E007["Ciudades"]:::fuerte
A007(["IdCiudad"]):::atributo
E007 --- A007
E008["Aeropuertos"]:::fuerte
A008(["IdAeropuerto"]):::atributo
E008 --- A008
E009["Terminales"]:::fuerte
A009(["IdTerminal"]):::atributo
E009 --- A009
E010["Salas"]:::fuerte
A010(["IdSala"]):::atributo
E010 --- A010
E011["Puertas"]:::fuerte
A011(["IdPuerta"]):::atributo
E011 --- A011
E012["Pistas"]:::fuerte
A012(["IdPista"]):::atributo
E012 --- A012
E013["ZonasRestringidas"]:::fuerte
A013(["IdZonaRestringida"]):::atributo
E013 --- A013
E014["TiposDeAsientos"]:::fuerte
A014(["IdTipoAsiento"]):::atributo
E014 --- A014
E015["ClasesDeVuelos"]:::fuerte
A015(["IdClaseVuelo"]):::atributo
E015 --- A015
E016["TiposDeEquipajes"]:::fuerte
A016(["IdTipoEquipaje"]):::atributo
E016 --- A016
E017["TiposDeDocumentaciones"]:::fuerte
A017(["IdTipoDocumentacion"]):::atributo
E017 --- A017
E018["TiposDeCheckIns"]:::fuerte
A018(["IdTipoCheckIn"]):::atributo
E018 --- A018
E019["TiposDePagos"]:::fuerte
A019(["IdTipoPago"]):::atributo
E019 --- A019
E001 ---|"(0,N)"| R181{"baja por estatus"} ---|"(0,1)"| E007
E001 ---|"(0,N)"| R182{"crea"} ---|"(1,1)"| E008
E001 ---|"(0,N)"| R183{"ultima modificacion"} ---|"(0,1)"| E008
E001 ---|"(0,N)"| R184{"baja por estatus"} ---|"(0,1)"| E008
E001 ---|"(0,N)"| R185{"crea"} ---|"(1,1)"| E009
E001 ---|"(0,N)"| R186{"ultima modificacion"} ---|"(0,1)"| E009
E001 ---|"(0,N)"| R187{"baja por estatus"} ---|"(0,1)"| E009
E001 ---|"(0,N)"| R188{"crea"} ---|"(1,1)"| E010
E001 ---|"(0,N)"| R189{"ultima modificacion"} ---|"(0,1)"| E010
E001 ---|"(0,N)"| R190{"baja por estatus"} ---|"(0,1)"| E010
E001 ---|"(0,N)"| R191{"crea"} ---|"(1,1)"| E011
E001 ---|"(0,N)"| R192{"ultima modificacion"} ---|"(0,1)"| E011
E001 ---|"(0,N)"| R193{"baja por estatus"} ---|"(0,1)"| E011
E001 ---|"(0,N)"| R194{"crea"} ---|"(1,1)"| E012
E001 ---|"(0,N)"| R195{"ultima modificacion"} ---|"(0,1)"| E012
E001 ---|"(0,N)"| R196{"baja por estatus"} ---|"(0,1)"| E012
E001 ---|"(0,N)"| R197{"crea"} ---|"(1,1)"| E013
E001 ---|"(0,N)"| R198{"ultima modificacion"} ---|"(0,1)"| E013
E001 ---|"(0,N)"| R199{"baja por estatus"} ---|"(0,1)"| E013
E001 ---|"(0,N)"| R200{"crea"} ---|"(1,1)"| E014
E001 ---|"(0,N)"| R201{"ultima modificacion"} ---|"(0,1)"| E014
E001 ---|"(0,N)"| R202{"baja por estatus"} ---|"(0,1)"| E014
E001 ---|"(0,N)"| R203{"crea"} ---|"(1,1)"| E015
E001 ---|"(0,N)"| R204{"ultima modificacion"} ---|"(0,1)"| E015
E001 ---|"(0,N)"| R205{"baja por estatus"} ---|"(0,1)"| E015
E001 ---|"(0,N)"| R206{"crea"} ---|"(1,1)"| E016
E001 ---|"(0,N)"| R207{"ultima modificacion"} ---|"(0,1)"| E016
E001 ---|"(0,N)"| R208{"baja por estatus"} ---|"(0,1)"| E016
E001 ---|"(0,N)"| R209{"crea"} ---|"(1,1)"| E017
E001 ---|"(0,N)"| R210{"ultima modificacion"} ---|"(0,1)"| E017
E001 ---|"(0,N)"| R211{"baja por estatus"} ---|"(0,1)"| E017
E001 ---|"(0,N)"| R212{"crea"} ---|"(1,1)"| E018
E001 ---|"(0,N)"| R213{"ultima modificacion"} ---|"(0,1)"| E018
E001 ---|"(0,N)"| R214{"baja por estatus"} ---|"(0,1)"| E018
E001 ---|"(0,N)"| R215{"crea"} ---|"(1,1)"| E019
E001 ---|"(0,N)"| R216{"ultima modificacion"} ---|"(0,1)"| E019
class R181 auditoria;
class R182 auditoria;
class R183 auditoria;
class R184 auditoria;
class R185 auditoria;
class R186 auditoria;
class R187 auditoria;
class R188 auditoria;
class R189 auditoria;
class R190 auditoria;
class R191 auditoria;
class R192 auditoria;
class R193 auditoria;
class R194 auditoria;
class R195 auditoria;
class R196 auditoria;
class R197 auditoria;
class R198 auditoria;
class R199 auditoria;
class R200 auditoria;
class R201 auditoria;
class R202 auditoria;
class R203 auditoria;
class R204 auditoria;
class R205 auditoria;
class R206 auditoria;
class R207 auditoria;
class R208 auditoria;
class R209 auditoria;
class R210 auditoria;
class R211 auditoria;
class R212 auditoria;
class R213 auditoria;
class R214 auditoria;
class R215 auditoria;
class R216 auditoria;
```

</details>

<details>
<summary>Relaciones 217 a 252</summary>

```mermaid
flowchart TB
classDef fuerte fill:#e9f2fc,stroke:#245783,color:#17314b,stroke-width:2px;
classDef asociativa fill:#e5f4ed,stroke:#36715c,color:#183e2f,stroke-width:2px;
classDef subtipo fill:#fcebd7,stroke:#a06c30,color:#654118,stroke-width:2px;
classDef debil fill:#f3edfc,stroke:#795698,color:#40285a,stroke-width:2px;
classDef relacion fill:#ffffff,stroke:#6d7c89,color:#273e50;
classDef auditoria fill:#faf2fd,stroke:#b4a4c0,color:#54465e;
classDef atributo fill:#ffffff,stroke:#7b8b99,color:#24405a;
E001["Usuarios"]:::fuerte
A001(["IdUsuario"]):::atributo
E001 --- A001
E019["TiposDePagos"]:::fuerte
A019(["IdTipoPago"]):::atributo
E019 --- A019
E020["TiposDeAseguradoras"]:::fuerte
A020(["IdTipoAseguradora"]):::atributo
E020 --- A020
E021["TiposDeEstacionamientos"]:::fuerte
A021(["IdTipoEstacionamiento"]):::atributo
E021 --- A021
E022["TiposDeTransportes"]:::fuerte
A022(["IdTipoTransporte"]):::atributo
E022 --- A022
E023["TiposDeTiendas"]:::fuerte
A023(["IdTipoTienda"]):::atributo
E023 --- A023
E024["TiposDeClientes"]:::fuerte
A024(["IdTipoCliente"]):::atributo
E024 --- A024
E025["TiposDeProductos"]:::fuerte
A025(["IdTipoProducto"]):::atributo
E025 --- A025
E026["TiposDeProveedores"]:::fuerte
A026(["IdTipoProveedor"]):::atributo
E026 --- A026
E027["Aerolineas"]:::fuerte
A027(["IdAerolinea"]):::atributo
E027 --- A027
E028["OperacionesDeAerolineasEnTerminales"]:::asociativa
A028(["IdOperacion"]):::atributo
E028 --- A028
E029["Aviones"]:::fuerte
A029(["IdAvion"]):::atributo
E029 --- A029
E030["Asientos"]:::fuerte
A030(["IdAsiento"]):::atributo
E030 --- A030
E031["Vuelos"]:::fuerte
A031(["IdVuelo"]):::atributo
E031 --- A031
E001 ---|"(0,N)"| R217{"baja por estatus"} ---|"(0,1)"| E019
E001 ---|"(0,N)"| R218{"crea"} ---|"(1,1)"| E020
E001 ---|"(0,N)"| R219{"ultima modificacion"} ---|"(0,1)"| E020
E001 ---|"(0,N)"| R220{"baja por estatus"} ---|"(0,1)"| E020
E001 ---|"(0,N)"| R221{"crea"} ---|"(1,1)"| E021
E001 ---|"(0,N)"| R222{"ultima modificacion"} ---|"(0,1)"| E021
E001 ---|"(0,N)"| R223{"baja por estatus"} ---|"(0,1)"| E021
E001 ---|"(0,N)"| R224{"crea"} ---|"(1,1)"| E022
E001 ---|"(0,N)"| R225{"ultima modificacion"} ---|"(0,1)"| E022
E001 ---|"(0,N)"| R226{"baja por estatus"} ---|"(0,1)"| E022
E001 ---|"(0,N)"| R227{"crea"} ---|"(1,1)"| E023
E001 ---|"(0,N)"| R228{"ultima modificacion"} ---|"(0,1)"| E023
E001 ---|"(0,N)"| R229{"baja por estatus"} ---|"(0,1)"| E023
E001 ---|"(0,N)"| R230{"crea"} ---|"(1,1)"| E024
E001 ---|"(0,N)"| R231{"ultima modificacion"} ---|"(0,1)"| E024
E001 ---|"(0,N)"| R232{"baja por estatus"} ---|"(0,1)"| E024
E001 ---|"(0,N)"| R233{"crea"} ---|"(1,1)"| E025
E001 ---|"(0,N)"| R234{"ultima modificacion"} ---|"(0,1)"| E025
E001 ---|"(0,N)"| R235{"baja por estatus"} ---|"(0,1)"| E025
E001 ---|"(0,N)"| R236{"crea"} ---|"(1,1)"| E026
E001 ---|"(0,N)"| R237{"ultima modificacion"} ---|"(0,1)"| E026
E001 ---|"(0,N)"| R238{"baja por estatus"} ---|"(0,1)"| E026
E001 ---|"(0,N)"| R239{"crea"} ---|"(1,1)"| E027
E001 ---|"(0,N)"| R240{"ultima modificacion"} ---|"(0,1)"| E027
E001 ---|"(0,N)"| R241{"baja por estatus"} ---|"(0,1)"| E027
E001 ---|"(0,N)"| R242{"crea"} ---|"(1,1)"| E028
E001 ---|"(0,N)"| R243{"ultima modificacion"} ---|"(0,1)"| E028
E001 ---|"(0,N)"| R244{"baja por estatus"} ---|"(0,1)"| E028
E001 ---|"(0,N)"| R245{"crea"} ---|"(1,1)"| E029
E001 ---|"(0,N)"| R246{"ultima modificacion"} ---|"(0,1)"| E029
E001 ---|"(0,N)"| R247{"baja por estatus"} ---|"(0,1)"| E029
E001 ---|"(0,N)"| R248{"crea"} ---|"(1,1)"| E030
E001 ---|"(0,N)"| R249{"ultima modificacion"} ---|"(0,1)"| E030
E001 ---|"(0,N)"| R250{"baja por estatus"} ---|"(0,1)"| E030
E001 ---|"(0,N)"| R251{"crea"} ---|"(1,1)"| E031
E001 ---|"(0,N)"| R252{"ultima modificacion"} ---|"(0,1)"| E031
class R217 auditoria;
class R218 auditoria;
class R219 auditoria;
class R220 auditoria;
class R221 auditoria;
class R222 auditoria;
class R223 auditoria;
class R224 auditoria;
class R225 auditoria;
class R226 auditoria;
class R227 auditoria;
class R228 auditoria;
class R229 auditoria;
class R230 auditoria;
class R231 auditoria;
class R232 auditoria;
class R233 auditoria;
class R234 auditoria;
class R235 auditoria;
class R236 auditoria;
class R237 auditoria;
class R238 auditoria;
class R239 auditoria;
class R240 auditoria;
class R241 auditoria;
class R242 auditoria;
class R243 auditoria;
class R244 auditoria;
class R245 auditoria;
class R246 auditoria;
class R247 auditoria;
class R248 auditoria;
class R249 auditoria;
class R250 auditoria;
class R251 auditoria;
class R252 auditoria;
```

</details>

<details>
<summary>Relaciones 253 a 288</summary>

```mermaid
flowchart TB
classDef fuerte fill:#e9f2fc,stroke:#245783,color:#17314b,stroke-width:2px;
classDef asociativa fill:#e5f4ed,stroke:#36715c,color:#183e2f,stroke-width:2px;
classDef subtipo fill:#fcebd7,stroke:#a06c30,color:#654118,stroke-width:2px;
classDef debil fill:#f3edfc,stroke:#795698,color:#40285a,stroke-width:2px;
classDef relacion fill:#ffffff,stroke:#6d7c89,color:#273e50;
classDef auditoria fill:#faf2fd,stroke:#b4a4c0,color:#54465e;
classDef atributo fill:#ffffff,stroke:#7b8b99,color:#24405a;
E001["Usuarios"]:::fuerte
A001(["IdUsuario"]):::atributo
E001 --- A001
E031["Vuelos"]:::fuerte
A031(["IdVuelo"]):::atributo
E031 --- A031
E032["Escalas"]:::fuerte
A032(["IdEscala"]):::atributo
E032 --- A032
E033["TarifasDeVuelos"]:::fuerte
A033(["IdTarifaVuelo"]):::atributo
E033 --- A033
E034["AsignacionesDePuertas"]:::fuerte
A034(["IdAsignacionPuerta"]):::atributo
E034 --- A034
E035["DatosFiscales"]:::fuerte
A035(["IdDatosFiscales"]):::atributo
E035 --- A035
E036["Pasajeros"]:::fuerte
A036(["IdPasajero"]):::atributo
E036 --- A036
E037["MotivosDeViajes"]:::fuerte
A037(["IdMotivoViaje"]):::atributo
E037 --- A037
E038["Equipajes"]:::fuerte
A038(["IdEquipaje"]):::atributo
E038 --- A038
E039["Documentaciones"]:::fuerte
A039(["IdDocumentacion"]):::atributo
E039 --- A039
E040["Boletos"]:::fuerte
A040(["IdBoleto"]):::atributo
E040 --- A040
E041["CheckIns"]:::fuerte
A041(["IdCheckIn"]):::atributo
E041 --- A041
E042["FiltrosDeSeguridad"]:::fuerte
A042(["IdFiltroSeguridad"]):::atributo
E042 --- A042
E043["Migraciones"]:::fuerte
A043(["IdMigracion"]):::atributo
E043 --- A043
E001 ---|"(0,N)"| R253{"baja por estatus"} ---|"(0,1)"| E031
E001 ---|"(0,N)"| R254{"crea"} ---|"(1,1)"| E032
E001 ---|"(0,N)"| R255{"ultima modificacion"} ---|"(0,1)"| E032
E001 ---|"(0,N)"| R256{"baja por estatus"} ---|"(0,1)"| E032
E001 ---|"(0,N)"| R257{"crea"} ---|"(1,1)"| E033
E001 ---|"(0,N)"| R258{"ultima modificacion"} ---|"(0,1)"| E033
E001 ---|"(0,N)"| R259{"baja por estatus"} ---|"(0,1)"| E033
E001 ---|"(0,N)"| R260{"crea"} ---|"(1,1)"| E034
E001 ---|"(0,N)"| R261{"ultima modificacion"} ---|"(0,1)"| E034
E001 ---|"(0,N)"| R262{"baja por estatus"} ---|"(0,1)"| E034
E001 ---|"(0,N)"| R263{"crea"} ---|"(1,1)"| E035
E001 ---|"(0,N)"| R264{"ultima modificacion"} ---|"(0,1)"| E035
E001 ---|"(0,N)"| R265{"baja por estatus"} ---|"(0,1)"| E035
E001 ---|"(0,N)"| R266{"crea"} ---|"(1,1)"| E036
E001 ---|"(0,N)"| R267{"ultima modificacion"} ---|"(0,1)"| E036
E001 ---|"(0,N)"| R268{"baja por estatus"} ---|"(0,1)"| E036
E001 ---|"(0,N)"| R269{"crea"} ---|"(1,1)"| E037
E001 ---|"(0,N)"| R270{"ultima modificacion"} ---|"(0,1)"| E037
E001 ---|"(0,N)"| R271{"baja por estatus"} ---|"(0,1)"| E037
E001 ---|"(0,N)"| R272{"crea"} ---|"(1,1)"| E038
E001 ---|"(0,N)"| R273{"ultima modificacion"} ---|"(0,1)"| E038
E001 ---|"(0,N)"| R274{"baja por estatus"} ---|"(0,1)"| E038
E001 ---|"(0,N)"| R275{"crea"} ---|"(1,1)"| E039
E001 ---|"(0,N)"| R276{"ultima modificacion"} ---|"(0,1)"| E039
E001 ---|"(0,N)"| R277{"baja por estatus"} ---|"(0,1)"| E039
E001 ---|"(0,N)"| R278{"crea"} ---|"(1,1)"| E040
E001 ---|"(0,N)"| R279{"ultima modificacion"} ---|"(0,1)"| E040
E001 ---|"(0,N)"| R280{"baja por estatus"} ---|"(0,1)"| E040
E001 ---|"(0,N)"| R281{"crea"} ---|"(1,1)"| E041
E001 ---|"(0,N)"| R282{"ultima modificacion"} ---|"(0,1)"| E041
E001 ---|"(0,N)"| R283{"baja por estatus"} ---|"(0,1)"| E041
E001 ---|"(0,N)"| R284{"crea"} ---|"(1,1)"| E042
E001 ---|"(0,N)"| R285{"ultima modificacion"} ---|"(0,1)"| E042
E001 ---|"(0,N)"| R286{"baja por estatus"} ---|"(0,1)"| E042
E001 ---|"(0,N)"| R287{"crea"} ---|"(1,1)"| E043
E001 ---|"(0,N)"| R288{"ultima modificacion"} ---|"(0,1)"| E043
class R253 auditoria;
class R254 auditoria;
class R255 auditoria;
class R256 auditoria;
class R257 auditoria;
class R258 auditoria;
class R259 auditoria;
class R260 auditoria;
class R261 auditoria;
class R262 auditoria;
class R263 auditoria;
class R264 auditoria;
class R265 auditoria;
class R266 auditoria;
class R267 auditoria;
class R268 auditoria;
class R269 auditoria;
class R270 auditoria;
class R271 auditoria;
class R272 auditoria;
class R273 auditoria;
class R274 auditoria;
class R275 auditoria;
class R276 auditoria;
class R277 auditoria;
class R278 auditoria;
class R279 auditoria;
class R280 auditoria;
class R281 auditoria;
class R282 auditoria;
class R283 auditoria;
class R284 auditoria;
class R285 auditoria;
class R286 auditoria;
class R287 auditoria;
class R288 auditoria;
```

</details>

<details>
<summary>Relaciones 289 a 324</summary>

```mermaid
flowchart TB
classDef fuerte fill:#e9f2fc,stroke:#245783,color:#17314b,stroke-width:2px;
classDef asociativa fill:#e5f4ed,stroke:#36715c,color:#183e2f,stroke-width:2px;
classDef subtipo fill:#fcebd7,stroke:#a06c30,color:#654118,stroke-width:2px;
classDef debil fill:#f3edfc,stroke:#795698,color:#40285a,stroke-width:2px;
classDef relacion fill:#ffffff,stroke:#6d7c89,color:#273e50;
classDef auditoria fill:#faf2fd,stroke:#b4a4c0,color:#54465e;
classDef atributo fill:#ffffff,stroke:#7b8b99,color:#24405a;
E001["Usuarios"]:::fuerte
A001(["IdUsuario"]):::atributo
E001 --- A001
E043["Migraciones"]:::fuerte
A043(["IdMigracion"]):::atributo
E043 --- A043
E044["Aseguradoras"]:::fuerte
A044(["IdAseguradora"]):::atributo
E044 --- A044
E045["PolizasDeSeguros"]:::fuerte
A045(["IdPolizaSeguro"]):::atributo
E045 --- A045
E046["Pagos"]:::fuerte
A046(["IdPago"]):::atributo
E046 --- A046
E047["Facturas"]:::fuerte
A047(["IdFactura"]):::atributo
E047 --- A047
E048["VentasDeBoletos"]:::subtipo
A048(["IdVentaBoleto"]):::atributo
E048 --- A048
E049["Aduanas"]:::fuerte
A049(["IdAduana"]):::atributo
E049 --- A049
E050["Estacionamientos"]:::fuerte
A050(["IdEstacionamiento"]):::atributo
E050 --- A050
E051["UsosDeEstacionamientos"]:::fuerte
A051(["IdUsoEstacionamiento"]):::atributo
E051 --- A051
E052["AbonosDeEstacionamientos"]:::fuerte
A052(["IdAbonoEstacionamiento"]):::atributo
E052 --- A052
E053["TarifasDeEstacionamientos"]:::fuerte
A053(["IdTarifaEstacionamiento"]):::atributo
E053 --- A053
E054["AccesosDeEstacionamientos"]:::fuerte
A054(["IdAccesoEstacionamiento"]):::atributo
E054 --- A054
E055["ConveniosDeEstacionamientos"]:::fuerte
A055(["IdConvenioEstacionamiento"]):::atributo
E055 --- A055
E001 ---|"(0,N)"| R289{"baja por estatus"} ---|"(0,1)"| E043
E001 ---|"(0,N)"| R290{"crea"} ---|"(1,1)"| E044
E001 ---|"(0,N)"| R291{"ultima modificacion"} ---|"(0,1)"| E044
E001 ---|"(0,N)"| R292{"baja por estatus"} ---|"(0,1)"| E044
E001 ---|"(0,N)"| R293{"crea"} ---|"(1,1)"| E045
E001 ---|"(0,N)"| R294{"ultima modificacion"} ---|"(0,1)"| E045
E001 ---|"(0,N)"| R295{"baja por estatus"} ---|"(0,1)"| E045
E001 ---|"(0,N)"| R296{"crea"} ---|"(1,1)"| E046
E001 ---|"(0,N)"| R297{"ultima modificacion"} ---|"(0,1)"| E046
E001 ---|"(0,N)"| R298{"baja por estatus"} ---|"(0,1)"| E046
E001 ---|"(0,N)"| R299{"crea"} ---|"(1,1)"| E047
E001 ---|"(0,N)"| R300{"ultima modificacion"} ---|"(0,1)"| E047
E001 ---|"(0,N)"| R301{"baja por estatus"} ---|"(0,1)"| E047
E001 ---|"(0,N)"| R302{"crea"} ---|"(1,1)"| E048
E001 ---|"(0,N)"| R303{"ultima modificacion"} ---|"(0,1)"| E048
E001 ---|"(0,N)"| R304{"baja por estatus"} ---|"(0,1)"| E048
E001 ---|"(0,N)"| R305{"crea"} ---|"(1,1)"| E049
E001 ---|"(0,N)"| R306{"ultima modificacion"} ---|"(0,1)"| E049
E001 ---|"(0,N)"| R307{"baja por estatus"} ---|"(0,1)"| E049
E001 ---|"(0,N)"| R308{"crea"} ---|"(1,1)"| E050
E001 ---|"(0,N)"| R309{"ultima modificacion"} ---|"(0,1)"| E050
E001 ---|"(0,N)"| R310{"baja por estatus"} ---|"(0,1)"| E050
E001 ---|"(0,N)"| R311{"crea"} ---|"(1,1)"| E051
E001 ---|"(0,N)"| R312{"ultima modificacion"} ---|"(0,1)"| E051
E001 ---|"(0,N)"| R313{"baja por estatus"} ---|"(0,1)"| E051
E001 ---|"(0,N)"| R314{"crea"} ---|"(1,1)"| E052
E001 ---|"(0,N)"| R315{"ultima modificacion"} ---|"(0,1)"| E052
E001 ---|"(0,N)"| R316{"baja por estatus"} ---|"(0,1)"| E052
E001 ---|"(0,N)"| R317{"crea"} ---|"(1,1)"| E053
E001 ---|"(0,N)"| R318{"ultima modificacion"} ---|"(0,1)"| E053
E001 ---|"(0,N)"| R319{"baja por estatus"} ---|"(0,1)"| E053
E001 ---|"(0,N)"| R320{"crea"} ---|"(1,1)"| E054
E001 ---|"(0,N)"| R321{"ultima modificacion"} ---|"(0,1)"| E054
E001 ---|"(0,N)"| R322{"baja por estatus"} ---|"(0,1)"| E054
E001 ---|"(0,N)"| R323{"crea"} ---|"(1,1)"| E055
E001 ---|"(0,N)"| R324{"ultima modificacion"} ---|"(0,1)"| E055
class R289 auditoria;
class R290 auditoria;
class R291 auditoria;
class R292 auditoria;
class R293 auditoria;
class R294 auditoria;
class R295 auditoria;
class R296 auditoria;
class R297 auditoria;
class R298 auditoria;
class R299 auditoria;
class R300 auditoria;
class R301 auditoria;
class R302 auditoria;
class R303 auditoria;
class R304 auditoria;
class R305 auditoria;
class R306 auditoria;
class R307 auditoria;
class R308 auditoria;
class R309 auditoria;
class R310 auditoria;
class R311 auditoria;
class R312 auditoria;
class R313 auditoria;
class R314 auditoria;
class R315 auditoria;
class R316 auditoria;
class R317 auditoria;
class R318 auditoria;
class R319 auditoria;
class R320 auditoria;
class R321 auditoria;
class R322 auditoria;
class R323 auditoria;
class R324 auditoria;
```

</details>

<details>
<summary>Relaciones 325 a 360</summary>

```mermaid
flowchart TB
classDef fuerte fill:#e9f2fc,stroke:#245783,color:#17314b,stroke-width:2px;
classDef asociativa fill:#e5f4ed,stroke:#36715c,color:#183e2f,stroke-width:2px;
classDef subtipo fill:#fcebd7,stroke:#a06c30,color:#654118,stroke-width:2px;
classDef debil fill:#f3edfc,stroke:#795698,color:#40285a,stroke-width:2px;
classDef relacion fill:#ffffff,stroke:#6d7c89,color:#273e50;
classDef auditoria fill:#faf2fd,stroke:#b4a4c0,color:#54465e;
classDef atributo fill:#ffffff,stroke:#7b8b99,color:#24405a;
E001["Usuarios"]:::fuerte
A001(["IdUsuario"]):::atributo
E001 --- A001
E055["ConveniosDeEstacionamientos"]:::fuerte
A055(["IdConvenioEstacionamiento"]):::atributo
E055 --- A055
E056["Transportes"]:::fuerte
A056(["IdTransporte"]):::atributo
E056 --- A056
E057["Conductores"]:::fuerte
A057(["IdConductor"]):::atributo
E057 --- A057
E058["RutasDeTransportes"]:::fuerte
A058(["IdRutaTransporte"]):::atributo
E058 --- A058
E059["ParadasDeTransportes"]:::fuerte
A059(["IdParadaTransporte"]):::atributo
E059 --- A059
E060["TarifasDeTransportes"]:::fuerte
A060(["IdTarifaTransporte"]):::atributo
E060 --- A060
E061["ServiciosDeTransportes"]:::fuerte
A061(["IdServicioTransporte"]):::atributo
E061 --- A061
E062["AutorizacionesDeTransportes"]:::fuerte
A062(["IdAutorizacionTransporte"]):::atributo
E062 --- A062
E063["AgenciasDeViajes"]:::fuerte
A063(["IdAgenciaViaje"]):::atributo
E063 --- A063
E064["Sucursales"]:::fuerte
A064(["IdSucursal"]):::atributo
E064 --- A064
E065["AgentesDeViajes"]:::fuerte
A065(["IdAgenteViaje"]):::atributo
E065 --- A065
E066["PaquetesDeViajes"]:::fuerte
A066(["IdPaqueteViaje"]):::atributo
E066 --- A066
E067["ReservasDeAgencias"]:::fuerte
A067(["IdReservaAgencia"]):::atributo
E067 --- A067
E001 ---|"(0,N)"| R325{"baja por estatus"} ---|"(0,1)"| E055
E001 ---|"(0,N)"| R326{"crea"} ---|"(1,1)"| E056
E001 ---|"(0,N)"| R327{"ultima modificacion"} ---|"(0,1)"| E056
E001 ---|"(0,N)"| R328{"baja por estatus"} ---|"(0,1)"| E056
E001 ---|"(0,N)"| R329{"crea"} ---|"(1,1)"| E057
E001 ---|"(0,N)"| R330{"ultima modificacion"} ---|"(0,1)"| E057
E001 ---|"(0,N)"| R331{"baja por estatus"} ---|"(0,1)"| E057
E001 ---|"(0,N)"| R332{"crea"} ---|"(1,1)"| E058
E001 ---|"(0,N)"| R333{"ultima modificacion"} ---|"(0,1)"| E058
E001 ---|"(0,N)"| R334{"baja por estatus"} ---|"(0,1)"| E058
E001 ---|"(0,N)"| R335{"crea"} ---|"(1,1)"| E059
E001 ---|"(0,N)"| R336{"ultima modificacion"} ---|"(0,1)"| E059
E001 ---|"(0,N)"| R337{"baja por estatus"} ---|"(0,1)"| E059
E001 ---|"(0,N)"| R338{"crea"} ---|"(1,1)"| E060
E001 ---|"(0,N)"| R339{"ultima modificacion"} ---|"(0,1)"| E060
E001 ---|"(0,N)"| R340{"baja por estatus"} ---|"(0,1)"| E060
E001 ---|"(0,N)"| R341{"crea"} ---|"(1,1)"| E061
E001 ---|"(0,N)"| R342{"ultima modificacion"} ---|"(0,1)"| E061
E001 ---|"(0,N)"| R343{"baja por estatus"} ---|"(0,1)"| E061
E001 ---|"(0,N)"| R344{"crea"} ---|"(1,1)"| E062
E001 ---|"(0,N)"| R345{"ultima modificacion"} ---|"(0,1)"| E062
E001 ---|"(0,N)"| R346{"baja por estatus"} ---|"(0,1)"| E062
E001 ---|"(0,N)"| R347{"crea"} ---|"(1,1)"| E063
E001 ---|"(0,N)"| R348{"ultima modificacion"} ---|"(0,1)"| E063
E001 ---|"(0,N)"| R349{"baja por estatus"} ---|"(0,1)"| E063
E001 ---|"(0,N)"| R350{"crea"} ---|"(1,1)"| E064
E001 ---|"(0,N)"| R351{"ultima modificacion"} ---|"(0,1)"| E064
E001 ---|"(0,N)"| R352{"baja por estatus"} ---|"(0,1)"| E064
E001 ---|"(0,N)"| R353{"crea"} ---|"(1,1)"| E065
E001 ---|"(0,N)"| R354{"ultima modificacion"} ---|"(0,1)"| E065
E001 ---|"(0,N)"| R355{"baja por estatus"} ---|"(0,1)"| E065
E001 ---|"(0,N)"| R356{"crea"} ---|"(1,1)"| E066
E001 ---|"(0,N)"| R357{"ultima modificacion"} ---|"(0,1)"| E066
E001 ---|"(0,N)"| R358{"baja por estatus"} ---|"(0,1)"| E066
E001 ---|"(0,N)"| R359{"crea"} ---|"(1,1)"| E067
E001 ---|"(0,N)"| R360{"ultima modificacion"} ---|"(0,1)"| E067
class R325 auditoria;
class R326 auditoria;
class R327 auditoria;
class R328 auditoria;
class R329 auditoria;
class R330 auditoria;
class R331 auditoria;
class R332 auditoria;
class R333 auditoria;
class R334 auditoria;
class R335 auditoria;
class R336 auditoria;
class R337 auditoria;
class R338 auditoria;
class R339 auditoria;
class R340 auditoria;
class R341 auditoria;
class R342 auditoria;
class R343 auditoria;
class R344 auditoria;
class R345 auditoria;
class R346 auditoria;
class R347 auditoria;
class R348 auditoria;
class R349 auditoria;
class R350 auditoria;
class R351 auditoria;
class R352 auditoria;
class R353 auditoria;
class R354 auditoria;
class R355 auditoria;
class R356 auditoria;
class R357 auditoria;
class R358 auditoria;
class R359 auditoria;
class R360 auditoria;
```

</details>

<details>
<summary>Relaciones 361 a 396</summary>

```mermaid
flowchart TB
classDef fuerte fill:#e9f2fc,stroke:#245783,color:#17314b,stroke-width:2px;
classDef asociativa fill:#e5f4ed,stroke:#36715c,color:#183e2f,stroke-width:2px;
classDef subtipo fill:#fcebd7,stroke:#a06c30,color:#654118,stroke-width:2px;
classDef debil fill:#f3edfc,stroke:#795698,color:#40285a,stroke-width:2px;
classDef relacion fill:#ffffff,stroke:#6d7c89,color:#273e50;
classDef auditoria fill:#faf2fd,stroke:#b4a4c0,color:#54465e;
classDef atributo fill:#ffffff,stroke:#7b8b99,color:#24405a;
E001["Usuarios"]:::fuerte
A001(["IdUsuario"]):::atributo
E001 --- A001
E067["ReservasDeAgencias"]:::fuerte
A067(["IdReservaAgencia"]):::atributo
E067 --- A067
E068["DetallesDeReservas"]:::fuerte
A068(["IdDetalleReserva"]):::atributo
E068 --- A068
E069["ConveniosDeAgenciasConAerolineas"]:::fuerte
A069(["IdConvenioAgenciaAerolinea"]):::atributo
E069 --- A069
E070["ComisionesDeAgencias"]:::fuerte
A070(["IdComisionAgencia"]):::atributo
E070 --- A070
E071["ConveniosDeTransportes"]:::fuerte
A071(["IdConvenioTransporte"]):::atributo
E071 --- A071
E072["ReservasDeTransportes"]:::fuerte
A072(["IdReservaTransporte"]):::atributo
E072 --- A072
E073["ReservasDeEstacionamientos"]:::fuerte
A073(["IdReservaEstacionamiento"]):::atributo
E073 --- A073
E074["Horarios"]:::fuerte
A074(["IdHorario"]):::atributo
E074 --- A074
E075["Empleados"]:::fuerte
A075(["IdEmpleado"]):::atributo
E075 --- A075
E076["Departamentos"]:::fuerte
A076(["IdDepartamento"]):::atributo
E076 --- A076
E077["Puestos"]:::fuerte
A077(["IdPuesto"]):::atributo
E077 --- A077
E078["DepartamentosPuestos"]:::asociativa
A078(["IdDepartamentoPuesto"]):::atributo
E078 --- A078
E079["EmpleadosPuestos"]:::asociativa
A079(["IdEmpleadoPuesto"]):::atributo
E079 --- A079
E001 ---|"(0,N)"| R361{"baja por estatus"} ---|"(0,1)"| E067
E001 ---|"(0,N)"| R362{"crea"} ---|"(1,1)"| E068
E001 ---|"(0,N)"| R363{"ultima modificacion"} ---|"(0,1)"| E068
E001 ---|"(0,N)"| R364{"baja por estatus"} ---|"(0,1)"| E068
E001 ---|"(0,N)"| R365{"crea"} ---|"(1,1)"| E069
E001 ---|"(0,N)"| R366{"ultima modificacion"} ---|"(0,1)"| E069
E001 ---|"(0,N)"| R367{"baja por estatus"} ---|"(0,1)"| E069
E001 ---|"(0,N)"| R368{"crea"} ---|"(1,1)"| E070
E001 ---|"(0,N)"| R369{"ultima modificacion"} ---|"(0,1)"| E070
E001 ---|"(0,N)"| R370{"baja por estatus"} ---|"(0,1)"| E070
E001 ---|"(0,N)"| R371{"crea"} ---|"(1,1)"| E071
E001 ---|"(0,N)"| R372{"ultima modificacion"} ---|"(0,1)"| E071
E001 ---|"(0,N)"| R373{"baja por estatus"} ---|"(0,1)"| E071
E001 ---|"(0,N)"| R374{"crea"} ---|"(1,1)"| E072
E001 ---|"(0,N)"| R375{"ultima modificacion"} ---|"(0,1)"| E072
E001 ---|"(0,N)"| R376{"baja por estatus"} ---|"(0,1)"| E072
E001 ---|"(0,N)"| R377{"crea"} ---|"(1,1)"| E073
E001 ---|"(0,N)"| R378{"ultima modificacion"} ---|"(0,1)"| E073
E001 ---|"(0,N)"| R379{"baja por estatus"} ---|"(0,1)"| E073
E001 ---|"(0,N)"| R380{"crea"} ---|"(1,1)"| E074
E001 ---|"(0,N)"| R381{"ultima modificacion"} ---|"(0,1)"| E074
E001 ---|"(0,N)"| R382{"baja por estatus"} ---|"(0,1)"| E074
E001 ---|"(0,N)"| R383{"crea"} ---|"(1,1)"| E075
E001 ---|"(0,N)"| R384{"ultima modificacion"} ---|"(0,1)"| E075
E001 ---|"(0,N)"| R385{"baja por estatus"} ---|"(0,1)"| E075
E001 ---|"(0,N)"| R386{"crea"} ---|"(1,1)"| E076
E001 ---|"(0,N)"| R387{"ultima modificacion"} ---|"(0,1)"| E076
E001 ---|"(0,N)"| R388{"baja por estatus"} ---|"(0,1)"| E076
E001 ---|"(0,N)"| R389{"crea"} ---|"(1,1)"| E077
E001 ---|"(0,N)"| R390{"ultima modificacion"} ---|"(0,1)"| E077
E001 ---|"(0,N)"| R391{"baja por estatus"} ---|"(0,1)"| E077
E001 ---|"(0,N)"| R392{"crea"} ---|"(1,1)"| E078
E001 ---|"(0,N)"| R393{"ultima modificacion"} ---|"(0,1)"| E078
E001 ---|"(0,N)"| R394{"baja por estatus"} ---|"(0,1)"| E078
E001 ---|"(0,N)"| R395{"crea"} ---|"(1,1)"| E079
E001 ---|"(0,N)"| R396{"ultima modificacion"} ---|"(0,1)"| E079
class R361 auditoria;
class R362 auditoria;
class R363 auditoria;
class R364 auditoria;
class R365 auditoria;
class R366 auditoria;
class R367 auditoria;
class R368 auditoria;
class R369 auditoria;
class R370 auditoria;
class R371 auditoria;
class R372 auditoria;
class R373 auditoria;
class R374 auditoria;
class R375 auditoria;
class R376 auditoria;
class R377 auditoria;
class R378 auditoria;
class R379 auditoria;
class R380 auditoria;
class R381 auditoria;
class R382 auditoria;
class R383 auditoria;
class R384 auditoria;
class R385 auditoria;
class R386 auditoria;
class R387 auditoria;
class R388 auditoria;
class R389 auditoria;
class R390 auditoria;
class R391 auditoria;
class R392 auditoria;
class R393 auditoria;
class R394 auditoria;
class R395 auditoria;
class R396 auditoria;
```

</details>

<details>
<summary>Relaciones 397 a 432</summary>

```mermaid
flowchart TB
classDef fuerte fill:#e9f2fc,stroke:#245783,color:#17314b,stroke-width:2px;
classDef asociativa fill:#e5f4ed,stroke:#36715c,color:#183e2f,stroke-width:2px;
classDef subtipo fill:#fcebd7,stroke:#a06c30,color:#654118,stroke-width:2px;
classDef debil fill:#f3edfc,stroke:#795698,color:#40285a,stroke-width:2px;
classDef relacion fill:#ffffff,stroke:#6d7c89,color:#273e50;
classDef auditoria fill:#faf2fd,stroke:#b4a4c0,color:#54465e;
classDef atributo fill:#ffffff,stroke:#7b8b99,color:#24405a;
E001["Usuarios"]:::fuerte
A001(["IdUsuario"]):::atributo
E001 --- A001
E079["EmpleadosPuestos"]:::asociativa
A079(["IdEmpleadoPuesto"]):::atributo
E079 --- A079
E080["CredencialesDeEmpleados"]:::fuerte
A080(["IdCredencialEmpleado"]):::atributo
E080 --- A080
E081["RegistrosDeAccesos"]:::fuerte
A081(["IdRegistroAcceso"]):::atributo
E081 --- A081
E082["Tripulaciones"]:::asociativa
A082(["IdTripulacion"]):::atributo
E082 --- A082
E083["Tiendas"]:::fuerte
A083(["IdTienda"]):::atributo
E083 --- A083
E084["Clientes"]:::fuerte
A084(["IdCliente"]):::atributo
E084 --- A084
E085["Productos"]:::fuerte
A085(["IdProducto"]):::atributo
E085 --- A085
E086["Proveedores"]:::fuerte
A086(["IdProveedor"]):::atributo
E086 --- A086
E087["ComprasDeProductos"]:::fuerte
A087(["IdCompraProducto"]):::atributo
E087 --- A087
E088["DetallesDePedidos"]:::asociativa
A088(["IdDetallePedido"]):::atributo
E088 --- A088
E089["DetallesDeComprasDeProductos"]:::asociativa
A089(["IdDetalleCompraProducto"]):::atributo
E089 --- A089
E090["VentasDeProductos"]:::subtipo
A090(["IdVentaProducto"]):::atributo
E090 --- A090
E091["DetallesDeVentasDeProductos"]:::asociativa
A091(["IdDetalleVentaProducto"]):::atributo
E091 --- A091
E001 ---|"(0,N)"| R397{"baja por estatus"} ---|"(0,1)"| E079
E001 ---|"(0,N)"| R398{"crea"} ---|"(1,1)"| E080
E001 ---|"(0,N)"| R399{"ultima modificacion"} ---|"(0,1)"| E080
E001 ---|"(0,N)"| R400{"baja por estatus"} ---|"(0,1)"| E080
E001 ---|"(0,N)"| R401{"crea"} ---|"(1,1)"| E081
E001 ---|"(0,N)"| R402{"ultima modificacion"} ---|"(0,1)"| E081
E001 ---|"(0,N)"| R403{"baja por estatus"} ---|"(0,1)"| E081
E001 ---|"(0,N)"| R404{"crea"} ---|"(1,1)"| E082
E001 ---|"(0,N)"| R405{"ultima modificacion"} ---|"(0,1)"| E082
E001 ---|"(0,N)"| R406{"baja por estatus"} ---|"(0,1)"| E082
E001 ---|"(0,N)"| R407{"crea"} ---|"(1,1)"| E083
E001 ---|"(0,N)"| R408{"ultima modificacion"} ---|"(0,1)"| E083
E001 ---|"(0,N)"| R409{"baja por estatus"} ---|"(0,1)"| E083
E001 ---|"(0,N)"| R410{"crea"} ---|"(1,1)"| E084
E001 ---|"(0,N)"| R411{"ultima modificacion"} ---|"(0,1)"| E084
E001 ---|"(0,N)"| R412{"baja por estatus"} ---|"(0,1)"| E084
E001 ---|"(0,N)"| R413{"crea"} ---|"(1,1)"| E085
E001 ---|"(0,N)"| R414{"ultima modificacion"} ---|"(0,1)"| E085
E001 ---|"(0,N)"| R415{"baja por estatus"} ---|"(0,1)"| E085
E001 ---|"(0,N)"| R416{"crea"} ---|"(1,1)"| E086
E001 ---|"(0,N)"| R417{"ultima modificacion"} ---|"(0,1)"| E086
E001 ---|"(0,N)"| R418{"baja por estatus"} ---|"(0,1)"| E086
E001 ---|"(0,N)"| R419{"crea"} ---|"(1,1)"| E087
E001 ---|"(0,N)"| R420{"ultima modificacion"} ---|"(0,1)"| E087
E001 ---|"(0,N)"| R421{"baja por estatus"} ---|"(0,1)"| E087
E001 ---|"(0,N)"| R422{"crea"} ---|"(1,1)"| E088
E001 ---|"(0,N)"| R423{"ultima modificacion"} ---|"(0,1)"| E088
E001 ---|"(0,N)"| R424{"baja por estatus"} ---|"(0,1)"| E088
E001 ---|"(0,N)"| R425{"crea"} ---|"(1,1)"| E089
E001 ---|"(0,N)"| R426{"ultima modificacion"} ---|"(0,1)"| E089
E001 ---|"(0,N)"| R427{"baja por estatus"} ---|"(0,1)"| E089
E001 ---|"(0,N)"| R428{"crea"} ---|"(1,1)"| E090
E001 ---|"(0,N)"| R429{"ultima modificacion"} ---|"(0,1)"| E090
E001 ---|"(0,N)"| R430{"baja por estatus"} ---|"(0,1)"| E090
E001 ---|"(0,N)"| R431{"crea"} ---|"(1,1)"| E091
E001 ---|"(0,N)"| R432{"ultima modificacion"} ---|"(0,1)"| E091
class R397 auditoria;
class R398 auditoria;
class R399 auditoria;
class R400 auditoria;
class R401 auditoria;
class R402 auditoria;
class R403 auditoria;
class R404 auditoria;
class R405 auditoria;
class R406 auditoria;
class R407 auditoria;
class R408 auditoria;
class R409 auditoria;
class R410 auditoria;
class R411 auditoria;
class R412 auditoria;
class R413 auditoria;
class R414 auditoria;
class R415 auditoria;
class R416 auditoria;
class R417 auditoria;
class R418 auditoria;
class R419 auditoria;
class R420 auditoria;
class R421 auditoria;
class R422 auditoria;
class R423 auditoria;
class R424 auditoria;
class R425 auditoria;
class R426 auditoria;
class R427 auditoria;
class R428 auditoria;
class R429 auditoria;
class R430 auditoria;
class R431 auditoria;
class R432 auditoria;
```

</details>

<details>
<summary>Relaciones 433 a 468</summary>

```mermaid
flowchart TB
classDef fuerte fill:#e9f2fc,stroke:#245783,color:#17314b,stroke-width:2px;
classDef asociativa fill:#e5f4ed,stroke:#36715c,color:#183e2f,stroke-width:2px;
classDef subtipo fill:#fcebd7,stroke:#a06c30,color:#654118,stroke-width:2px;
classDef debil fill:#f3edfc,stroke:#795698,color:#40285a,stroke-width:2px;
classDef relacion fill:#ffffff,stroke:#6d7c89,color:#273e50;
classDef auditoria fill:#faf2fd,stroke:#b4a4c0,color:#54465e;
classDef atributo fill:#ffffff,stroke:#7b8b99,color:#24405a;
E001["Usuarios"]:::fuerte
A001(["IdUsuario"]):::atributo
E001 --- A001
E091["DetallesDeVentasDeProductos"]:::asociativa
A091(["IdDetalleVentaProducto"]):::atributo
E091 --- A091
E092["DetallesDeFacturas"]:::debil
A092(["NumeroLinea (clave parcial)"]):::atributo
E092 --- A092
E093["NotasDeCreditos"]:::fuerte
A093(["IdNotaCredito"]):::atributo
E093 --- A093
E094["DetallesDeNotasDeCreditos"]:::asociativa
A094(["IdDetalleNotaCredito"]):::atributo
E094 --- A094
E095["Impuestos"]:::fuerte
A095(["IdImpuesto"]):::atributo
E095 --- A095
E096["ImpuestosDeDetallesDeFacturas"]:::asociativa
A096(["IdImpuestoDetalleFactura"]):::atributo
E096 --- A096
E097["ContratosDeTelecomunicaciones"]:::fuerte
A097(["IdContratoTelecomunicaciones"]):::atributo
E097 --- A097
E098["LineasTelefonicas"]:::fuerte
A098(["IdLineaTelefonica"]):::atributo
E098 --- A098
E099["Telefonos"]:::fuerte
A099(["IdTelefono"]):::atributo
E099 --- A099
E100["Llamadas"]:::fuerte
A100(["IdLlamada"]):::atributo
E100 --- A100
E101["RedesDeInternet"]:::fuerte
A101(["IdRedInternet"]):::atributo
E101 --- A101
E102["PuntosDeAcceso"]:::fuerte
A102(["IdPuntoAcceso"]):::atributo
E102 --- A102
E103["PoliticasDeAccesos"]:::fuerte
A103(["IdPoliticaAcceso"]):::atributo
E103 --- A103
E001 ---|"(0,N)"| R433{"baja por estatus"} ---|"(0,1)"| E091
E001 ---|"(0,N)"| R434{"crea"} ---|"(1,1)"| E092
E001 ---|"(0,N)"| R435{"ultima modificacion"} ---|"(0,1)"| E092
E001 ---|"(0,N)"| R436{"baja por estatus"} ---|"(0,1)"| E092
E001 ---|"(0,N)"| R437{"crea"} ---|"(1,1)"| E093
E001 ---|"(0,N)"| R438{"ultima modificacion"} ---|"(0,1)"| E093
E001 ---|"(0,N)"| R439{"baja por estatus"} ---|"(0,1)"| E093
E001 ---|"(0,N)"| R440{"crea"} ---|"(1,1)"| E094
E001 ---|"(0,N)"| R441{"ultima modificacion"} ---|"(0,1)"| E094
E001 ---|"(0,N)"| R442{"baja por estatus"} ---|"(0,1)"| E094
E001 ---|"(0,N)"| R443{"crea"} ---|"(1,1)"| E095
E001 ---|"(0,N)"| R444{"ultima modificacion"} ---|"(0,1)"| E095
E001 ---|"(0,N)"| R445{"baja por estatus"} ---|"(0,1)"| E095
E001 ---|"(0,N)"| R446{"crea"} ---|"(1,1)"| E096
E001 ---|"(0,N)"| R447{"ultima modificacion"} ---|"(0,1)"| E096
E001 ---|"(0,N)"| R448{"baja por estatus"} ---|"(0,1)"| E096
E001 ---|"(0,N)"| R449{"crea"} ---|"(1,1)"| E097
E001 ---|"(0,N)"| R450{"ultima modificacion"} ---|"(0,1)"| E097
E001 ---|"(0,N)"| R451{"baja por estatus"} ---|"(0,1)"| E097
E001 ---|"(0,N)"| R452{"crea"} ---|"(1,1)"| E098
E001 ---|"(0,N)"| R453{"ultima modificacion"} ---|"(0,1)"| E098
E001 ---|"(0,N)"| R454{"baja por estatus"} ---|"(0,1)"| E098
E001 ---|"(0,N)"| R455{"crea"} ---|"(1,1)"| E099
E001 ---|"(0,N)"| R456{"ultima modificacion"} ---|"(0,1)"| E099
E001 ---|"(0,N)"| R457{"baja por estatus"} ---|"(0,1)"| E099
E001 ---|"(0,N)"| R458{"crea"} ---|"(1,1)"| E100
E001 ---|"(0,N)"| R459{"ultima modificacion"} ---|"(0,1)"| E100
E001 ---|"(0,N)"| R460{"baja por estatus"} ---|"(0,1)"| E100
E001 ---|"(0,N)"| R461{"crea"} ---|"(1,1)"| E101
E001 ---|"(0,N)"| R462{"ultima modificacion"} ---|"(0,1)"| E101
E001 ---|"(0,N)"| R463{"baja por estatus"} ---|"(0,1)"| E101
E001 ---|"(0,N)"| R464{"crea"} ---|"(1,1)"| E102
E001 ---|"(0,N)"| R465{"ultima modificacion"} ---|"(0,1)"| E102
E001 ---|"(0,N)"| R466{"baja por estatus"} ---|"(0,1)"| E102
E001 ---|"(0,N)"| R467{"crea"} ---|"(1,1)"| E103
E001 ---|"(0,N)"| R468{"ultima modificacion"} ---|"(0,1)"| E103
class R433 auditoria;
class R434 auditoria;
class R435 auditoria;
class R436 auditoria;
class R437 auditoria;
class R438 auditoria;
class R439 auditoria;
class R440 auditoria;
class R441 auditoria;
class R442 auditoria;
class R443 auditoria;
class R444 auditoria;
class R445 auditoria;
class R446 auditoria;
class R447 auditoria;
class R448 auditoria;
class R449 auditoria;
class R450 auditoria;
class R451 auditoria;
class R452 auditoria;
class R453 auditoria;
class R454 auditoria;
class R455 auditoria;
class R456 auditoria;
class R457 auditoria;
class R458 auditoria;
class R459 auditoria;
class R460 auditoria;
class R461 auditoria;
class R462 auditoria;
class R463 auditoria;
class R464 auditoria;
class R465 auditoria;
class R466 auditoria;
class R467 auditoria;
class R468 auditoria;
```

</details>

<details>
<summary>Relaciones 469 a 499</summary>

```mermaid
flowchart TB
classDef fuerte fill:#e9f2fc,stroke:#245783,color:#17314b,stroke-width:2px;
classDef asociativa fill:#e5f4ed,stroke:#36715c,color:#183e2f,stroke-width:2px;
classDef subtipo fill:#fcebd7,stroke:#a06c30,color:#654118,stroke-width:2px;
classDef debil fill:#f3edfc,stroke:#795698,color:#40285a,stroke-width:2px;
classDef relacion fill:#ffffff,stroke:#6d7c89,color:#273e50;
classDef auditoria fill:#faf2fd,stroke:#b4a4c0,color:#54465e;
classDef atributo fill:#ffffff,stroke:#7b8b99,color:#24405a;
E001["Usuarios"]:::fuerte
A001(["IdUsuario"]):::atributo
E001 --- A001
E103["PoliticasDeAccesos"]:::fuerte
A103(["IdPoliticaAcceso"]):::atributo
E103 --- A103
E104["SesionesDeInternet"]:::fuerte
A104(["IdSesionInternet"]):::atributo
E104 --- A104
E105["DefinicionesDePermisos"]:::fuerte
A105(["IdDefinicionPermiso"]):::atributo
E105 --- A105
E106["DetallesDeCambios"]:::fuerte
A106(["IdDetalleCambio"]):::atributo
E106 --- A106
E107["Ventas"]:::fuerte
A107(["IdVenta"]):::atributo
E107 --- A107
E108["DiasDeSemanas"]:::fuerte
A108(["IdDiaSemana"]):::atributo
E108 --- A108
E109["HorariosDias"]:::asociativa
A109(["IdHorarioDia"]):::atributo
E109 --- A109
E110["CodigosPostales"]:::fuerte
A110(["IdCodigoPostal"]):::atributo
E110 --- A110
E111["Monedas"]:::fuerte
A111(["IdMoneda"]):::atributo
E111 --- A111
E112["TiposDeIdentificaciones"]:::fuerte
A112(["IdTipoIdentificacion"]):::atributo
E112 --- A112
E113["IdentificacionesDePasajeros"]:::fuerte
A113(["IdIdentificacionPasajero"]):::atributo
E113 --- A113
E001 ---|"(0,N)"| R469{"baja por estatus"} ---|"(0,1)"| E103
E001 ---|"(0,N)"| R470{"crea"} ---|"(1,1)"| E104
E001 ---|"(0,N)"| R471{"ultima modificacion"} ---|"(0,1)"| E104
E001 ---|"(0,N)"| R472{"baja por estatus"} ---|"(0,1)"| E104
E001 ---|"(0,N)"| R473{"crea"} ---|"(1,1)"| E105
E001 ---|"(0,N)"| R474{"ultima modificacion"} ---|"(0,1)"| E105
E001 ---|"(0,N)"| R475{"baja por estatus"} ---|"(0,1)"| E105
E001 ---|"(0,N)"| R476{"crea"} ---|"(1,1)"| E106
E001 ---|"(0,N)"| R477{"ultima modificacion"} ---|"(0,1)"| E106
E001 ---|"(0,N)"| R478{"baja por estatus"} ---|"(0,1)"| E106
E001 ---|"(0,N)"| R479{"crea"} ---|"(1,1)"| E107
E001 ---|"(0,N)"| R480{"ultima modificacion"} ---|"(0,1)"| E107
E001 ---|"(0,N)"| R481{"baja por estatus"} ---|"(0,1)"| E107
E001 ---|"(0,N)"| R482{"crea"} ---|"(1,1)"| E108
E001 ---|"(0,N)"| R483{"ultima modificacion"} ---|"(0,1)"| E108
E001 ---|"(0,N)"| R484{"baja por estatus"} ---|"(0,1)"| E108
E001 ---|"(0,N)"| R485{"crea"} ---|"(1,1)"| E109
E001 ---|"(0,N)"| R486{"ultima modificacion"} ---|"(0,1)"| E109
E001 ---|"(0,N)"| R487{"baja por estatus"} ---|"(0,1)"| E109
E001 ---|"(0,N)"| R488{"crea"} ---|"(1,1)"| E110
E001 ---|"(0,N)"| R489{"ultima modificacion"} ---|"(0,1)"| E110
E001 ---|"(0,N)"| R490{"baja por estatus"} ---|"(0,1)"| E110
E001 ---|"(0,N)"| R491{"crea"} ---|"(1,1)"| E111
E001 ---|"(0,N)"| R492{"ultima modificacion"} ---|"(0,1)"| E111
E001 ---|"(0,N)"| R493{"baja por estatus"} ---|"(0,1)"| E111
E001 ---|"(0,N)"| R494{"crea"} ---|"(1,1)"| E112
E001 ---|"(0,N)"| R495{"ultima modificacion"} ---|"(0,1)"| E112
E001 ---|"(0,N)"| R496{"baja por estatus"} ---|"(0,1)"| E112
E001 ---|"(0,N)"| R497{"crea"} ---|"(1,1)"| E113
E001 ---|"(0,N)"| R498{"ultima modificacion"} ---|"(0,1)"| E113
E001 ---|"(0,N)"| R499{"baja por estatus"} ---|"(0,1)"| E113
class R469 auditoria;
class R470 auditoria;
class R471 auditoria;
class R472 auditoria;
class R473 auditoria;
class R474 auditoria;
class R475 auditoria;
class R476 auditoria;
class R477 auditoria;
class R478 auditoria;
class R479 auditoria;
class R480 auditoria;
class R481 auditoria;
class R482 auditoria;
class R483 auditoria;
class R484 auditoria;
class R485 auditoria;
class R486 auditoria;
class R487 auditoria;
class R488 auditoria;
class R489 auditoria;
class R490 auditoria;
class R491 auditoria;
class R492 auditoria;
class R493 auditoria;
class R494 auditoria;
class R495 auditoria;
class R496 auditoria;
class R497 auditoria;
class R498 auditoria;
class R499 auditoria;
```

</details>

## Especialización y atributos derivados

```mermaid
flowchart LR
    Ventas["Ventas"] ---|"total al confirmar"| ISA{"ISA disjunta"}
    ISA --- VentasDeBoletos["VentasDeBoletos"]
    ISA --- VentasDeProductos["VentasDeProductos"]
    Facturas["Facturas"] -.- Subtotal(["Subtotal derivado"])
    Facturas -.- Impuestos(["Impuestos derivados"])
    Facturas -.- Total(["Total derivado"])
    Horarios["Horarios"] -.- Cruce(["CruzaMedianoche derivado"])
```
