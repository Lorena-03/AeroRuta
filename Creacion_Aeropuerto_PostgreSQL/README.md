# AeroRuta en PostgreSQL

## Instalación desde una base vacía

| Orden | Archivo | Función |
| --- | --- | --- |
| 00 | [Crear base](00_Crear_Base_PostgreSQL.sql) | Crea `Aeropuerto` desde una conexión a `postgres`. |
| 01 | [Crear estructura](01_Crear_Estructura_PostgreSQL.sql) | Crea las tablas, claves e índices del esquema `dbo`. |
| 02 | [Complemento normalizado](02_Complemento_Normalizado_PostgreSQL.sql) | Instala vistas, funciones y disparadores. |
| 03 | [Poblar](03_Poblar_Aeropuerto_PostgreSQL.sql) | Inserta datos de ejemplo en una base vacía. |
| 04 | [Verificar población](04_Verificar_Poblacion_PostgreSQL.sql) | Comprueba la estructura y los datos. |
| 05 | [Conexión de la aplicación](05_Conexion_Visual_Studio_PostgreSQL.sql) | Prepara el rol de conexión con sus permisos. |
| 06 | [Verificar conexión](06_Verificar_Autenticacion_PostgreSQL.sql) | Verifica la base y el usuario de la sesión. |

Después de 00 reconecta a la nueva base `Aeropuerto` para ejecutar 01 a 06. Ejecuta la carga con una cuenta con permisos sobre el esquema. Define la contraseña del usuario de conexión de forma local y sigue el [README de la aplicación](../Aeropuerto/README.md).

Como alternativa a 00–02, `Crear_Aeropuerto_PostgreSQL.sql` reúne la creación de la base y el esquema para ejecutarla con `psql`. Luego puedes aplicar 03–06 según necesites. [Script integral](Crear_Aeropuerto_PostgreSQL.sql)

[Diez consultas de AeroRuta](10_Consultas_AeroRuta_PostgreSQL.sql) incluye la formulación de álgebra relacional y los SELECT para PostgreSQL.
