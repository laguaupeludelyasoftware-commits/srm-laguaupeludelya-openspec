## Context

La agenda distingue citas confirmadas, realizadas y no presentadas. La ficha de la mascota muestra el historial de citas.

## Goals / Non-Goals

- Registrar el trabajo realizado, cambios respecto a lo reservado y recomendaciones para la próxima visita.
- Editar las notas de visitas realizadas, incluidas las anteriores a este cambio.

## Decisions

- Conservar un registro editable por cita realizada. Se puede registrar la asistencia sin completar el tratamiento y añadirlo más tarde.
- Guardar la asistencia y el tratamiento en la misma transacción cuando se registran juntos.
- Exponer el tratamiento únicamente en gestión. La reserva conserva los datos comerciales originales.

## Risks / Trade-offs

- El registro refleja la última versión guardada.
