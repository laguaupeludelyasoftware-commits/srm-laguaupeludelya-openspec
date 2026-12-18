## ADDED Requirements

### Requirement: Agenda interactiva sobre el horario efectivo

La agenda SHALL representar por día y semana el horario efectivo de Madrid, incluidos horarios excepcionales, descansos, bloqueos y ocupaciones.

#### Scenario: Selección de una franja

- **WHEN** Nazaret consulta la agenda diaria o semanal en móvil, tableta o escritorio
- **THEN** los huecos libres conservan las divisiones del intervalo configurado y quedan en blanco, sin repetir el signo «+» ni la hora en cada hueco
- **AND** al pasar el cursor o enfocar con el teclado se resalta la franja. Su nombre accesible indica la acción de añadir cita, el día y la hora
- **AND** al hacer clic, tocar o activar el hueco con el teclado se abre el panel con ese día y hora. La franja sigue admitiendo el arrastre de citas
- **AND** los descansos entre turnos aparecen en un tono más oscuro, distinguiendo también cierres, bloqueos, pendientes y confirmadas mediante etiquetas o indicadores. No se puede iniciar una reserva sobre tiempo indisponible.

#### Scenario: Alta manual

- **WHEN** Nazaret busca por nombre o teléfono, selecciona o crea la cuenta y la mascota y elige servicio, extras y nudos
- **THEN** el panel usa los datos obligatorios comunes, calcula precio, duración y final y previsualiza la ocupación completa en la agenda.
- **AND** si deja de caber, conserva el formulario, explica el tiempo necesario y disponible y ofrece alternativas válidas. Al guardar se actualizan agenda y disponibilidad.

#### Scenario: Bloqueo puntual

- **WHEN** Nazaret bloquea una franja para una ausencia, limpieza o descanso
- **THEN** el bloqueo afecta a ambos canales solo en ese periodo sin alterar el horario semanal. Se impide que invada citas activas. Al retirarlo se recalculan los huecos.

### Requirement: Modificación exclusiva de gestión

El sistema SHALL permitir únicamente a Nazaret modificar fecha, hora, servicio, extras, duración, precio, nudos y observaciones de una reserva. El cliente puede cancelar conforme a su política y no debe aceptar el cambio.

#### Scenario: Mover por arrastre o formulario

- **WHEN** Nazaret propone otro día u hora mediante arrastre o edición accesible
- **THEN** se presentan los valores anteriores y nuevos y se requiere confirmación y motivo. Cancelar, encontrar un conflicto o detectar una edición concurrente conserva la última versión guardada y evita avisos falsos.

#### Scenario: Cambio del servicio

- **WHEN** cambian servicio, extras o nudos
- **THEN** se recalculan precio y duración y se permiten ajustes manuales visibles antes de confirmar. Se vuelve a validar toda la franja, sin permitir saltarse las reglas.
- **AND** el cliente puede consultar el resultado y cancelar. La API rechaza sus intentos de editar o reprogramar.

### Requirement: Avisos automáticos de citas

El sistema SHALL emitir los avisos siguientes sin opción de omitirlos desde gestión. WhatsApp requiere canal habilitado y autorización aplicable. El correo de modificaciones es obligatorio incluso si el cliente aún no ha establecido contraseña.

#### Scenario: Creación y resolución

- **WHEN** se registra una reserva confirmada o manual o se aprueba o rechaza una solicitud
- **THEN** se emiten correo y WhatsApp. Para una solicitud pendiente se envía correo. Los recordatorios previos se envían por WhatsApp y opcionalmente por correo.

#### Scenario: Modificación o cancelación

- **WHEN** Nazaret cambia fecha, hora, servicio, duración, extras, nudos, precio u otra información visible o cancela o rechaza la cita
- **THEN** se exige motivo y se envían automáticamente correo y WhatsApp con mascota, datos anteriores, resultado, motivo y acceso a Mis citas. El cambio entra en vigor al guardar. Las notas internas quedan privadas.
- **AND** la cancelación por el cliente también genera confirmación por correo y WhatsApp sin exigirle el motivo de gestión.

#### Scenario: Reintentos y recordatorios

- **WHEN** un proveedor falla o hay cambios consecutivos
- **THEN** se registra el resultado por operación y canal, se reintenta el aviso fallido sin repetir los ya enviados y se evita recordar citas canceladas u horarios sustituidos.
