## ADDED Requirements

### Requirement: Campana privada
El panel SHALL mostrar a Nazaret una campana accesible junto a Salir o en una posición visible equivalente en iPad y ordenador, con contador de pendientes y secciones Pendientes y Actividad.

#### Scenario: Consultar novedades
- **WHEN** el cliente crea, cambia o cancela una reserva web
- **THEN** aparece una entrada por evento con fecha, resumen y acceso a la cita sin duplicarse al recargar
- **AND** si no hay tareas se muestra «Sin pendientes» y se oculta el contador

#### Scenario: Acceso restringido
- **WHEN** una sesión sin rol OWNER intenta consultar avisos
- **THEN** se deniega el acceso sin revelar datos ni contadores

### Requirement: Pendientes hasta su resolución
La campana SHALL mantener cada tarea hasta que cambie su estado real, incluso después de leerla o volver a entrar.

#### Scenario: Servicio por aprobar
- **WHEN** entra una solicitud que requiere aprobación
- **THEN** aparece una sola tarea con acceso a aceptar o rechazar desde la cita
- **AND** al aprobar, rechazar o cancelar desde cualquier vista desaparece de pendientes y se actualiza el contador

#### Scenario: Primera visita de cliente web
- **WHEN** consta la primera asistencia de una cuenta registrada en la web y sigue pendiente de validación presencial
- **THEN** se muestra «Validar cliente» con acceso a su ficha una sola vez por cuenta aunque tenga varias mascotas
- **AND** al validar desde ficha o agenda se retira la tarea

#### Scenario: Sin validación pendiente
- **WHEN** solo se ha registrado, ha cancelado, no ha acudido o ya se validó al registrar la asistencia
- **THEN** no se genera recordatorio de validación presencial y la verificación del correo se trata por separado
