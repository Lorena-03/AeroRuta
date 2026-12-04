# Actualizaciones SQL de la aplicación

Estos scripts documentan cambios aplicados a bases existentes. Cada nombre indica si su destino es SQL Server o PostgreSQL.

- `CatalogoRoles` y `RolUnico` corresponden a etapas del cambio de roles.
- `UsuariosYPagos` y `CheckInNacionalInternacional` ajustan el registro de cuentas, pagos y check-in.
- `Equipaje`, `CabinaPremium`, `TarifasPorVuelo`, `TarifasTraslado` y `VehiculoRentado` atienden catálogos y tarifas del portal.

Comprueba qué estructuras ya tiene tu instancia antes de aplicar una actualización. Las variantes de un mismo cambio representan etapas del esquema. Usa una base de desarrollo y el script de su motor.
