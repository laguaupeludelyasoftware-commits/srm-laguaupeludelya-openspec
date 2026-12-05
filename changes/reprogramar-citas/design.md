## Context

La agenda y Mis citas consultan la misma cita persistida. La disponibilidad usa el horario semanal y las excepciones por fecha.

## Goals / Non-Goals

- Reprogramar citas futuras confirmadas desde el panel de Nazaret.
- Mantener fuera de este cambio la reprogramación iniciada por el cliente.

## Decisions

- Actualizar inicio y fin de la misma cita en una transacción. Mantener el precio, la duración, los extras y el plazo de cancelación guardados.
- Excluir la cita que se mueve al buscar huecos. Revalidar el hueco y la hora original bajo el bloqueo transaccional compartido con reservas y horarios.
- El cliente verá el nuevo horario en Mis citas. Los recordatorios automáticos usarán el nuevo inicio cuando estén activados.

## Risks / Trade-offs

- Un aviso ya aceptado por WhatsApp para el horario anterior puede haber llegado. Si se necesita avisar de inmediato, Nazaret puede abrir WhatsApp desde la cita.
