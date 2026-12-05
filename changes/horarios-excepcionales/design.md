## Context

La disponibilidad y el alta de citas comparten el horario semanal. Las citas guardan inicio y fin en hora local de Madrid.

## Goals / Non-Goals

- Guardar el horario efectivo de una fecha, incluidos días cerrados y tramos partidos.
- Proteger las citas existentes y aplicar la configuración a las dos vías de reserva.
- La reprogramación se tratará en su propio cambio.

## Decisions

- Cada excepción reemplaza el horario semanal solo para la fecha seleccionada. Una lista sin tramos cierra el día. Quitar un bloque del horario divide el tramo cuando corresponde.
- El alta de citas y los cambios de excepción comparten el bloqueo transaccional de reservas. Al guardar o eliminar una excepción, si alguna cita confirmada futura queda fuera de los nuevos tramos, la API devuelve las citas afectadas y conserva el horario efectivo anterior.
- Un cambio del horario semanal conserva las excepciones publicadas.

## Risks / Trade-offs

- La excepción representa el horario completo del día. Cambiar el horario semanal no modifica los tramos de una excepción existente.
