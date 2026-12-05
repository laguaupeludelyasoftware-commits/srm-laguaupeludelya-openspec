## Why

El primer commit debe poder compilar y desplegar el prototipo sin MySQL local, claves privadas empaquetadas ni servidores de desarrollo. La API generada aún carece de dependencias de persistencia y presenta un ciclo de inyección.

## What Changes

- Perfiles local H2 y prod PostgreSQL, puerto Railway y Flyway para el esquema inicial.
- Corregir arranque de seguridad, cargar RSA externo en producción y generar claves efímeras en local.
- CORS configurable, healthcheck y exclusión de secretos en Git, Docker y JAR.
- Dockerfiles de API y frontend con servidor Nginx y fallback SPA.
- Documentación en español y pruebas de arranque, persistencia, JWT y controles HTTP.

## Capabilities

### New Capabilities

- `deployment-foundation`: Arranque por entorno y empaquetado inicial para Railway sin conectar todavía el prototipo a la API.

### Modified Capabilities

Ninguna.

## Impact

API y frontend, configuración y documentación. No se realiza commit, push, despliegue ni conexión a la base real. El registro público de producción permanecerá deshabilitado hasta implementar su verificación y reglas acordadas; local permite probar el arquetipo. No se implementa el MVP de identidad ni permisos de negocio en este cambio.
