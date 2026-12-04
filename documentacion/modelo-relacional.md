# Modelo relacional

- [Modelo en dbdiagram.io](https://dbdiagram.io/d/6aa98434af7c3b0bd1e5f7e2) y [su fuente DBML](Modelo_Relacional_Aeropuerto.dbml). Corresponden al modelo académico compartido.
- [Modelo vigente en DBML](Modelo_Relacional_Vigente.dbml). Representa las 113 tablas, sus columnas, PK, FK y restricciones de unicidad declaradas en el catálogo de PostgreSQL. Los scripts SQL describen también las reglas CHECK, las vistas, los índices adicionales y los disparadores.
- [Diagrama entidad–relación](entidad-relacion.md) y [diccionario de datos](Diccionario_Datos_Aeropuerto_Clasificado.xlsx).

## Relaciones del portal

`Usuarios.IdRol` referencia `Roles.IdRol`. En la compra, `Boletos` vincula al pasajero con la tarifa y con el detalle de venta. `TarifasDeVuelos` relaciona cada tarifa con su vuelo. `CheckIns.IdBoleto` es único y vincula el pase de abordar con el boleto.

```mermaid
erDiagram
    ROLES ||--o{ USUARIOS : asigna
    AEROLINEAS ||--o{ VUELOS : opera
    VUELOS ||--o{ TARIFASDEVUELOS : ofrece
    TARIFASDEVUELOS ||--o{ BOLETOS : aplica
    PASAJEROS ||--o{ BOLETOS : recibe
    VENTASDEBOLETOS ||--o{ BOLETOS : emite
    BOLETOS ||--o| CHECKINS : registra
```
