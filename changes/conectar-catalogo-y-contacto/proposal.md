## Why

La landing lee el catálogo del estado de demostración y muestra un marcador de contacto. Una primera integración de lectura permitirá verificar el recorrido completo entre la base de datos, el backend y la web antes de incorporar operaciones de gestión.

## What Changes

- Crear el esquema de catálogo y contacto mediante Flyway y añadir un servicio de carga inicial del negocio.
- Exponer los datos públicos y conectar la landing, manteniendo operativo el enlace al flujo de reserva existente.

## Capabilities

### New Capabilities

- `datos-publicos-negocio` cubre el arranque de datos y su consulta desde la landing.

### Modified Capabilities

## Impact

API Spring Boot, bases local y PostgreSQL, y landing React. La edición privada, el alta de Nazaret y la persistencia de reservas corresponden a bloques posteriores de `gestion-nazaret`.
