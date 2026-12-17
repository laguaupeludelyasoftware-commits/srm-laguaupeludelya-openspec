## Why

Decisiones del 15 de diciembre de 2026. Nazaret necesita aprovechar cada turno sin solapamientos y gestionar una única cuenta por cliente. Una misma mascota debe obtener la misma tarifa y duración desde cualquier formulario. Hoy el intervalo editable solo afecta a gestión y el catálogo de razas se activa de forma desigual.

## What Changes

- Unificar altas, documento único, primer acceso, datos de mascotas e historial.
- Sustituir los inicios online fijos y los topes de mañana y tarde por reglas comunes de disponibilidad.
- Permitir reservar y mover citas desde la agenda, diferenciando turnos, descansos y bloqueos.
- Reservar la edición a Nazaret y comunicar los cambios al cliente con su motivo.
- Facilitar el acceso de gestión y la selección de ubicación.
- Implementar primero estas decisiones con comprobaciones por bloque. Posponer la auditoría exhaustiva y la validación integral hasta el final.

## Capabilities

### New Capabilities

- [cuenta-y-mascotas](specs/cuenta-y-mascotas/spec.md) cubre identidad, primer acceso, nacimiento y razas.
- [agenda-y-comunicaciones](specs/agenda-y-comunicaciones/spec.md) cubre interacción, permisos, edición y avisos.
- [preferencias-de-gestion](specs/preferencias-de-gestion/spec.md) cubre sesión y ubicación.

### Modified Capabilities

- [autoservicio-clientes](specs/autoservicio-clientes/spec.md) modifica registro, disponibilidad e historial y retira el último inicio por tramo.

## Impact

Afecta a web de clientes y gestión, API, persistencia, recordatorios, correo y WhatsApp. [Diseño](design.md) y [tareas pendientes](tasks.md). El cambio documenta el comportamiento objetivo y queda pendiente de implementación. Las especificaciones vigentes conservan el comportamiento anterior hasta la integración.
