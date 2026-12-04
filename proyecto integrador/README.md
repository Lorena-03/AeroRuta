# Proyecto integrador de AeroRuta

## Scripts SQL Server de la entrega

| Orden | Archivo | Función |
| --- | --- | --- |
| 1 | [Aeropuertos.sql](Aeropuertos.sql) | Crea la base `Aeropuerto` y el esquema inicial. |
| 2 | [Complemento normalizado](02_Complemento_Normalizado_SQLServer.sql) | Añade vistas y auditoría en SQL Server. |
| 3 | [Poblar la base](03_Poblar_Aeropuerto_Completo.sql) | Carga datos de ejemplo sobre la estructura inicial. |
| 4 | [Verificar población](04_Verificar_Poblacion.sql) | Comprueba la carga y sus relaciones. |

Ejecuta la instalación en una instancia de práctica y usa SSMS o `sqlcmd` para interpretar los separadores `GO`. Estos scripts representan la versión académica de SQL Server. El portal actual utiliza cambios posteriores, entre ellos `Usuarios.IdRol` y `Estatus` de tipo `bit`. Verifica la compatibilidad de la instancia antes de conectar la aplicación. Revisa el [modelo vigente](../documentacion/modelo-relacional.md) y las [actualizaciones versionadas del portal](../Aeropuerto/Datos/Actualizaciones/README.md).

## Consultas y scripts auxiliares

- [Diez consultas de AeroRuta para SQL Server](10_Consultas_AeroRuta_SQLServer.sql).
- [Consultas adicionales para PostgreSQL](Consultas_Aeropuerto_PostgreSQL.sql). Ejecuta con PostgreSQL.
- [Autenticación de Windows](autenticacion%20de%20windows.sql) para consultar la configuración de la sesión SQL Server.
- [Conexión a Visual Studio](conexion%20a%20visual.sql) y [cuenta de Windows](identificador%20cuenta.sql). Son ejemplos de permisos de un entorno concreto. Revísalos antes de aplicarlos.
- [Verificación del puente](modificacion%20desde%20postgrsql.sql). Consultas de diagnóstico sobre el entorno original.
