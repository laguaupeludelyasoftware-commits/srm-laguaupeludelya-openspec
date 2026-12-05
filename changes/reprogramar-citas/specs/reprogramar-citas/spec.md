## ADDED Requirements

### Requirement: Reprogramación desde la agenda
Nazaret SHALL poder mover una cita futura confirmada a un hueco disponible sin modificar su precio, duración, extras ni identidad.

#### Scenario: Cambio válido
- **WHEN** Nazaret confirma un nuevo hueco disponible para una cita futura
- **THEN** la misma cita aparece en el nuevo horario en la agenda y en Mis citas, el hueco anterior queda disponible y la operación no computa como cancelación.

#### Scenario: Pérdida del hueco al confirmar
- **WHEN** el nuevo hueco se ocupa, cambia el horario de atención o la cita se modifica antes de confirmar
- **THEN** la API rechaza la operación y conserva el horario vigente.

#### Scenario: Aviso pendiente tras reprogramar
- **WHEN** una cita cambia de horario antes del envío del recordatorio automático
- **THEN** el recordatorio se calcula a partir del nuevo horario.
