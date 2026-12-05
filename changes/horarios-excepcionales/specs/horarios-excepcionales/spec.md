## ADDED Requirements

### Requirement: Horario de atención por fecha
Nazaret SHALL poder guardar uno o varios tramos de apertura para una fecha, bloquear parte de un tramo y cerrar el día completo. Las reservas manuales y online SHALL usar el horario efectivo de esa fecha en el cálculo de huecos y en la confirmación.

#### Scenario: Apertura especial o bloqueo parcial
- **WHEN** Nazaret guarda un horario distinto para una fecha
- **THEN** las reservas solo pueden hacerse en los tramos de esa fecha y los demás días conservan su horario.

#### Scenario: Cierre y recuperación del horario semanal
- **WHEN** Nazaret deja la fecha sin tramos de atención y después elimina la excepción
- **THEN** la fecha queda cerrada mientras la excepción existe y después recupera el horario semanal.

### Requirement: Protección de citas confirmadas
La API SHALL impedir guardar o eliminar una excepción si el horario resultante deja alguna cita futura confirmada fuera de atención.

#### Scenario: Cambio incompatible con una cita
- **WHEN** Nazaret intenta bloquear horas que afectan a una cita futura confirmada
- **THEN** el panel muestra la cita afectada y el horario efectivo conserva su valor anterior.
