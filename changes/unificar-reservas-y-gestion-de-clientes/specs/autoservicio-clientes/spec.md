## MODIFIED Requirements

### Requirement: Registro público y acceso a la cuenta

El sistema SHALL permitir que una persona cree su cuenta de cliente y su primera mascota en un registro de dos pasos. El primer paso recoge el nombre, el correo, el teléfono, el DNI o NIE y la contraseña. El segundo recoge los datos de la mascota y permite volver al primero sin perder la información. El cliente puede iniciar sesión con el correo pendiente y SHALL verificarlo para solicitar nuevas citas por la web.

#### Scenario: Presentación del acceso y del registro

- **WHEN** una persona abre el inicio de sesión o el registro desde la web o desde «Reservar cita»
- **THEN** la página muestra el texto publicado para ese recorrido, una tarjeta de formulario y, en pantallas amplias, la imagen compartida de acceso y registro
- **AND** ambos pasos del registro indican cuál está activo. En pantallas estrechas el formulario ocupa el ancho disponible y el pie permanece al fondo cuando hay poco contenido.

#### Scenario: Alta desde el formulario público

- **WHEN** una persona completa ambos pasos con datos válidos y un correo y un documento disponibles
- **THEN** el sistema guarda la cuenta y la mascota como una sola operación, abre la sesión y envía el enlace de verificación después de guardar
- **AND** si falla el envío, la cuenta conserva la mascota y puede solicitar otro enlace.

#### Scenario: Correo pendiente de verificar

- **WHEN** una cuenta pendiente intenta solicitar una cita desde la web
- **THEN** el sistema impide la reserva y ofrece reenviar el enlace. El cliente conserva acceso a su perfil y a sus citas existentes.

#### Scenario: Reenvío del enlace de verificación

- **WHEN** la cuenta tiene el correo pendiente de verificar
- **THEN** la espera desde el envío inicial es de un minuto, tras el primer reenvío es de tres minutos, tras el segundo es de cinco y tras el tercero y los siguientes es de diez
- **AND** la pantalla muestra el tiempo restante y pedir otro enlace durante la espera no envía correo ni amplía la espera.

#### Scenario: Verificación desde el enlace

- **WHEN** el cliente abre un enlace válido que aún no ha caducado ni se ha usado
- **THEN** la página muestra el resultado con una huella y un indicador de confirmación, espera cinco segundos y abre el perfil. Si falta la sesión, solicita iniciarla primero.
- **AND** si el enlace es inválido, ha caducado o falla la verificación, la página muestra el motivo con un aviso y vuelve a la portada después de cinco segundos. Ambos resultados respetan la preferencia de movimiento reducido y se completan sin botones.

#### Scenario: Acceso desde un servicio público

- **WHEN** un visitante elige reservar un servicio y completa el acceso o el registro
- **THEN** el acceso habitual vuelve a la solicitud con el servicio elegido. Tras verificar el correo durante el registro, el perfil ofrece retomar esa reserva si se conserva el destino original.

### Requirement: Listado y solicitud de citas separados

La web SHALL ofrecer vistas independientes para consultar las citas y solicitar una nueva, con acceso entre ambas desde la parte superior de la pantalla.

#### Scenario: Próximas citas e historial

- **WHEN** el cliente abre Mis citas
- **THEN** ve las solicitudes pendientes y las citas futuras confirmadas primero, ordenadas por fecha, y el historial en orden de más reciente a más antiguo
- **AND** cada ficha muestra su estado, fecha, hora y condiciones. Las citas que lo permiten conservan la confirmación antes de cancelar.

#### Scenario: Consulta directa o después de reservar

- **WHEN** el cliente elige «Mis citas» en el avatar o confirma una nueva cita
- **THEN** se abre el listado de sus citas sin pasar por el formulario de reserva.

#### Scenario: Historial completo y visible

- **WHEN** el cliente abre Mis citas, incluso sin visitas anteriores
- **THEN** ve Historial con filtros por mascota y estado o un estado vacío. Cada registro muestra mascota, estado, fecha, hora, servicio, extras, duración, precio final cuando conste, recomendaciones compartidas y motivo de cancelación cuando proceda. No muestra notas internas.
- **AND** Volver a reservar recupera mascota y servicio, recalcula las condiciones vigentes y deja intacta la cita anterior. El cliente solo puede cancelar una cita ya creada, sin editarla ni moverla.

### Requirement: Disponibilidad según la agenda

El sistema SHALL calcular la disponibilidad con el horario semanal de la dueña, las excepciones de fecha, los bloqueos, las ocupaciones de la agenda, el margen de preparación y la duración según mascota, tarifa, mantenimiento, autorización personalizada, nudos y extras. El sistema SHALL aplicar el mismo cálculo al cliente y a gestión sin posibilidad de forzarlo.

#### Scenario: Selección de fecha y hora

- **WHEN** el cliente selecciona mascota y servicio
- **THEN** el calendario semanal permite elegir los días con huecos y muestra las horas libres del día seleccionado en horario de Madrid.
- **AND** los días sin huecos quedan deshabilitados en el calendario.
- **AND** los inicios siguen el intervalo común y permiten aprovechar el final de una cita. La duración completa debe caber en un tramo libre y el final puede coincidir con el cierre.

#### Scenario: El hueco se ocupa antes de confirmar

- **WHEN** otra reserva ocupa total o parcialmente el horario antes de que el cliente confirme
- **THEN** la API rechaza la nueva reserva y la web actualiza la disponibilidad.

#### Scenario: Cierre exacto y descanso

- **GIVEN** un martes con tramo libre de 12:30 a 14:00 y reapertura a las 16:00
- **WHEN** se consulta o se intenta guardar a las 12:30 desde cualquier canal
- **THEN** caben 90 minutos y se rechazan 91 o 120 minutos, incluso si hay tiempo libre tras el descanso
- **AND** al añadir nudos o extras se vuelven a calcular el final y los huecos antes de confirmar.

#### Scenario: Política compartida y comprensible

- **WHEN** Nazaret edita las reglas
- **THEN** puede configurar intervalo de inicio, preparación entre servicios, antelación mínima y máxima y plazo de cancelación, con unidades y ejemplos visibles
- **AND** los valores iniciales son 15 minutos de intervalo, 0 de preparación, 2 horas de antelación mínima y 60 días de máxima. Se admite reservar el mismo día dentro del plazo.
- **AND** cliente, gestión y reprogramación respetan los mismos límites temporales. Las citas guardadas conservan su plazo de cancelación original.

#### Scenario: Aprovechamiento del inicio real de un hueco

- **GIVEN** una cita que termina a las 10:20, intervalo de 15 minutos desde las 09:00 y preparación cero
- **WHEN** el servicio cabe a las 10:20
- **THEN** ambos canales ofrecen las 10:20 además de los inicios ordinarios válidos. Con preparación de 5 minutos el primer inicio tras esa cita será como pronto a las 10:25.

#### Scenario: Reducir fragmentación

- **GIVEN** un hueco de 10:00 a 12:00 y un servicio de 60 minutos sin preparación
- **WHEN** se muestran horas cada 15 minutos
- **THEN** se destacan 10:00 y 11:00 y se pueden elegir también 10:15, 10:30 y 10:45.

#### Scenario: Capacidad única y sin excepciones manuales

- **WHEN** dos operaciones intentan ocupar tiempo coincidente o una petición cruza un bloqueo, cierre o descanso
- **THEN** la API conserva como máximo una ocupación por instante, incluidas las solicitudes pendientes, y rechaza cualquier invasión del tiempo indisponible, también para Nazaret.

## REMOVED Requirements

### Requirement: Última hora de inicio por tramo

**Reason**: Los topes por mañana y tarde impiden aprovechar huecos válidos y divergen entre canales.
**Migration**: Retirar los campos del panel y su efecto en consulta, alta y reprogramación. El último inicio se deduce de los candidatos cuya duración completa cabe en el tramo libre. Mantener las horas de citas existentes.
