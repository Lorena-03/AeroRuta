# AeroRuta

**AeroRuta** es un proyecto integrador del Instituto Tecnológico Superior de Monclova. Reúne en un portal web la búsqueda de vuelos de distintas aerolíneas, la compra de boletos, el check-in y la administración de datos aeroportuarios. La aplicación usa Microsoft SQL Server y PostgreSQL y permite cambiar entre ellos desde la interfaz.

- [Memoria técnica de las cuatro materias](documentacion/memoria-tecnica/README.md) · [Descargar PDF](https://raw.githubusercontent.com/Lorena-03/AeroRuta/refs/heads/main/documentacion/memoria-tecnica/Memoria_Tecnica_AeroRuta.pdf)
- [Presentación de la exposición](documentacion/presentacion/README.md) · [Descargar PDF](https://raw.githubusercontent.com/Lorena-03/AeroRuta/refs/heads/main/documentacion/presentacion/Presentacion_AeroRuta_Equipo_6.pdf)
- [Instalación y configuración de la aplicación](Aeropuerto/README.md)
- [Diagramas y diccionario de datos](documentacion/README.md)

## Qué resuelve el proyecto

AeroRuta **integra diferentes aerolíneas en un solo sitio**, permitiendo a los clientes consultar las opciones de vuelos disponibles, seleccionar la aerolínea de su preferencia, comparar alternativas y realizar la compra de sus boletos sin necesidad de acceder a múltiples páginas web.

Después de la compra, el pasajero puede completar el check-in y consultar su pase de abordar. El administrador usa la misma aplicación para gestionar los registros y catálogos de la base activa.

El proyecto también permite demostrar que un mismo flujo funciona con dos motores de base de datos y documenta cómo los equipos de cliente, administración y servidor se conectan en una práctica de red física.

## Funciones del portal

### Pasajeros

1. **Buscar vuelos.** Seleccionar origen, destino y fechas de ida o de ida y vuelta. La búsqueda permite filtrar por aerolínea.
2. **Comparar itinerarios.** Revisar horarios locales, duración, escalas, tarifas y ubicación de abordaje cuando está asignada.
3. **Personalizar la reserva.** Elegir equipaje adicional y mantener la asignación automática de asiento o seleccionar otro según su clase. El transporte terrestre es opcional.
4. **Confirmar la compra.** Capturar los datos de los pasajeros, aceptar los términos y completar un pago simulado. La compra y sus boletos se registran en el motor activo.
5. **Consultar el viaje.** Entrar a **Mis vuelos** para revisar los boletos, hacer check-in y acceder al pase de abordar con aerolínea, asiento y datos de salida.

### Administración

El mismo formulario de inicio de sesión dirige a cada cuenta según el rol que registra `Usuarios.IdRol`. El panel administrativo permite listar registros, dar de alta, consultar detalles, editar y confirmar una baja lógica. Cuando el registro lo permite, también se puede reactivar. El administrador puede cambiar el rol de una cuenta desde la gestión de usuarios.

## Arquitectura y tecnologías

| Componente | Función |
| --- | --- |
| ASP.NET Core MVC y .NET 10 | Controladores, reglas de negocio y vistas Razor para cliente y administración. |
| Entity Framework Core y Npgsql | Acceso al modelo de datos con contextos independientes para SQL Server y PostgreSQL. |
| SQL Server y PostgreSQL | Implementaciones del esquema con sus propios scripts de creación, carga y validación. |
| HTML, CSS y JavaScript | Buscador, resumen de compra, selección de equipaje y mapa de asientos. |
| Router y switch Cisco | Práctica de red física con IPv4, segmentación por VLAN y seguridad de puertos. |

```mermaid
flowchart LR
    Cliente[Pasajero] --> Web[AeroRuta · ASP.NET Core MVC]
    Admin[Administrador] --> Web
    Web --> Motor[Selector del motor activo]
    Motor --> SQL[(SQL Server)]
    Motor --> PG[(PostgreSQL)]
```

## Cómo funciona el Hot Swap

1. En el selector del portal eliges **SQL Server** o **PostgreSQL** y presionas **Cambiar**.
2. AeroRuta comprueba la conexión al motor seleccionado. Al cambiar el motor, el portal cierra la sesión y pide que vuelvas a identificarte con una cuenta de esa base.
3. Las siguientes consultas, compras y modificaciones administrativas se hacen en la base seleccionada. Cada motor conserva sus propios usuarios, boletos y demás registros.

Puedes comprobarlo comprando un boleto con pago simulado y buscando su `CodigoBoleto` en `Boletos` dentro del motor que estaba activo. El selector cambia la conexión de trabajo y las bases se consultan de manera independiente.

## Esquema de datos y auditoría

El esquema de referencia documenta **113 tablas y 16 vistas de consulta**. El [modelo vigente](documentacion/Modelo_Relacional_Vigente.dbml) identifica 503 claves foráneas en el catálogo de referencia de PostgreSQL. Las fichas del [modelo relacional](documentacion/modelo-relacional.md) muestran los campos, la nulabilidad y las claves de cada tabla.

| Área | Tablas representativas | Qué registran |
| --- | --- | --- |
| Identidad y acceso | `Usuarios`, `Roles`, `Permisos` | Cuentas y atribuciones de acceso. |
| Operación aérea | `Aerolineas`, `Aeropuertos`, `Vuelos`, `Escalas`, `TarifasDeVuelos` | Rutas, horarios, escalas y tarifas. |
| Pasajeros y abordaje | `Pasajeros`, `Boletos`, `Asientos`, `Equipajes`, `CheckIns` | Viajeros, boletos, equipaje y proceso de abordaje. |
| Ventas y pagos | `Ventas`, `VentasDeBoletos`, `Pagos`, `Monedas` | Datos de la operación de compra. |
| Transporte terrestre | `RutasDeTransportes`, `TarifasDeTransportes`, `ReservasDeTransportes` | Rutas y servicios opcionales asociados al viaje. |

ASP.NET Core Identity genera el hash de las contraseñas con PBKDF2-HMAC-SHA512 y una sal aleatoria. Ambos motores guardan el hash en `Usuarios.ContrasenaHash`. Los registros auditados conservan campos de creación, modificación y baja. La baja lógica permite conservar el historial del registro al retirarlo de la operación activa.

## Cómo se integran las cuatro materias

| Materia | Aporte al proyecto |
| --- | --- |
| Análisis y Modelado de Sistemas de Información | Identificación del problema, requisitos, casos de uso, diagramas de clases y componentes, y diseño del flujo de cliente y administración. |
| Fundamentos de Base de Datos | Modelo entidad–relación, normalización, diccionario, álgebra relacional, consultas y comparación de SQL Server con PostgreSQL. |
| Redes de Computadoras | Diseño de la LAN, asignación IPv4 y práctica física con VLAN de Cliente (20), Administración (30) y Servidor (40), enlace troncal Gi0/1 y Port Security con una MAC por puerto. |
| Taller de Legislación Informática | Análisis de protección de datos personales y elaboración de documentos de privacidad, términos de uso, confidencialidad y contratación para el proyecto académico. |

La [memoria técnica](documentacion/memoria-tecnica/README.md) reúne los modelos y la evidencia de implementación. La [presentación](documentacion/presentacion/README.md) muestra los puntos principales de la exposición, con pantallas del portal y evidencia de la práctica de red.

## Contenido del repositorio

| Ruta | Contenido |
| --- | --- |
| [Aeropuerto](Aeropuerto/README.md) | Código fuente, dependencias, configuración y ejecución local. |
| [Creación para SQL Server](Creacion_Aeropuerto_SQLserver/README.md) | Scripts de creación, carga, verificación y consultas de SQL Server. |
| [Creación para PostgreSQL](Creacion_Aeropuerto_PostgreSQL/README.md) | Scripts equivalentes y guías de conexión para PostgreSQL. |
| [Documentación](documentacion/README.md) | Memoria, presentación, diccionario de datos y modelos. |

## Ejecutar el portal y recorrer una compra

1. Instala el SDK de .NET 10. Para probar el Hot Swap, prepara una base `Aeropuerto` en cada motor siguiendo sus respectivos README.
2. Configura `ConnectionStrings:AeropuertoSqlServer` y `ConnectionStrings:AeropuertoPostgreSql` con Secret Manager o variables de entorno locales. Los ejemplos y el procedimiento para crear una cuenta administradora están en la [guía de la aplicación](Aeropuerto/README.md).
3. Abre `Aeropuerto.web.slnx` en Visual Studio o ejecuta el proyecto desde la raíz del repositorio.

   ```powershell
   dotnet run --project Aeropuerto/Aeropuerto.csproj --launch-profile https
   ```

4. Abre la dirección local indicada por la aplicación. Registra un cliente, busca un vuelo y completa una compra con pago simulado. Revisa el boleto en **Mis vuelos** o consulta su código en la base activa. Después, cambia de motor y vuelve a iniciar sesión para comprobar el uso de la segunda base.

## Equipo y colaboración

Proyecto de Lorena Cervantes Ibarra y Sergio Alberto Flores Rendón, del Instituto Tecnológico Superior de Monclova. Codex apoyó la preparación de código y documentación. [Lorena-03](https://github.com/Lorena-03) · [sergi000flores](https://github.com/sergi000flores)

Para colaborar, crea una rama, describe el cambio y abre un pull request. Si el cambio afecta a la persistencia, indica en qué motor lo verificaste.
