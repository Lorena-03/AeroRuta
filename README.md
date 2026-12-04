# AeroRuta

AeroRuta es un portal de gestión aeroportuaria desarrollado en ASP.NET Core MVC. Desde la página, un cliente busca vuelos, elige tarifas, equipaje y asientos, registra una compra con pago simulado y consulta su pase de abordar. Un administrador gestiona los registros del motor activo.

## Contenido del repositorio

| Carpeta | Contenido |
| --- | --- |
| [Aeropuerto](Aeropuerto/README.md) | Aplicación web, instrucciones de ejecución y configuración de conexiones. |
| [Creacion_Aeropuerto_SQLserver](Creacion_Aeropuerto_SQLserver/README.md) | Scripts de SQL Server, consultas y material técnico complementario. |
| [Creacion_Aeropuerto_PostgreSQL](Creacion_Aeropuerto_PostgreSQL/README.md) | Creación, carga, validación y consultas para PostgreSQL. |
| [documentacion](documentacion/README.md) | Diccionario de datos y diagramas entidad–relación y relacional. |

## Motores y Hot Swap

El esquema de referencia contiene 113 tablas, 16 vistas y 503 claves foráneas por motor. El selector de AeroRuta permite alternar entre SQL Server y PostgreSQL. Cuando la conexión al destino funciona, el portal cierra la sesión y solicita un nuevo inicio de sesión. Las operaciones siguientes se realizan en la base activa. Cada motor conserva sus propios registros.

## Inicio y colaboración

Para ejecutar el portal, abre `Aeropuerto.web.slnx` en Visual Studio o sigue el [README de la aplicación](Aeropuerto/README.md). Cada motor tiene un README con el orden de sus scripts. Las credenciales de conexión se configuran localmente con Secret Manager o variables de entorno.

Para colaborar, crea una rama para tu cambio, describe qué se probó y abre un pull request. Coordinación del proyecto a cargo de [Lorena-03](https://github.com/Lorena-03) y [sergi000flores](https://github.com/sergi000flores). Codex apoyó la preparación del código y de la documentación.
