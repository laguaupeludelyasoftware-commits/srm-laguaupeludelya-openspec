## Context

La API ya tiene Flyway y una migración de usuarios. `LandingPage.tsx` toma los servicios de `useDemo` y pasa el identificador en `?servicio=` al formulario existente.

## Goals / Non-Goals

- Completar una integración de lectura con datos persistidos y una carga inicial repetible.
- El formulario puede seguir siendo de demostración durante esta entrega. La gestión autenticada y las escrituras de catálogo por API quedan para el siguiente bloque.

## Decisions

- Ejecutar un servicio de arranque separado tras completar las migraciones. La comprobación de vacío corresponde a las tablas de catálogo y configuración comercial. Los usuarios y el historial de Flyway quedan fuera de esa comprobación.
- Coordinar la comprobación y la inserción entre instancias mediante un bloqueo en base de datos y hacer la carga en una transacción. Si cualquiera de las tablas comerciales contiene datos, omitir la carga completa. Usar una marca persistente de inicialización para que un borrado posterior de todos los datos tampoco reactive el arranque.
- Cargar el contacto confirmado. En producción, cargar solo el catálogo aprobado y admitir una lista vacía mientras no haya datos aprobados. Restringir las muestras al entorno de desarrollo.
- Usar rutas de consulta permitidas explícitamente por la configuración de seguridad. Consumirlas desde la landing con estados de carga, vacío y error. Mantener un identificador de reserva compatible durante la transición y verificar los enlaces por servicio con el formulario existente.

## Risks / Trade-offs

- Verificar el arranque y las lecturas con el perfil local de H2 según el alcance de esta entrega. Un catálogo vacío es un estado válido y un fallo de red requiere un estado de error visible.
