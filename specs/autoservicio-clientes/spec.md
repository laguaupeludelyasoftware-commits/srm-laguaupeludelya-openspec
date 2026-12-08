# Autoservicio de clientes

## Purpose

Definir el acceso público, la navegación de la cuenta y la reserva de citas desde la web de La Guaupelu de Lya. Las razones de diseño y negocio se recogen en [Decisiones de acceso de clientes](../../decisiones-acceso-clientes.md).

## Requirements

### Requirement: Registro público y acceso a la cuenta

El sistema SHALL permitir que una persona cree su cuenta de cliente y su primera mascota en un registro de dos pasos. El primer paso recoge el nombre, el correo y la contraseña. El segundo recoge los datos de la mascota y permite volver al primero sin perder la información. El cliente puede iniciar sesión con el correo pendiente y SHALL verificarlo para solicitar nuevas citas por la web.

#### Scenario: Presentación del acceso y del registro

- **WHEN** una persona abre el inicio de sesión o el registro desde la web o desde «Reservar cita»
- **THEN** la página muestra el texto publicado para ese recorrido, una tarjeta de formulario y, en pantallas amplias, la imagen compartida de acceso y registro
- **AND** ambos pasos del registro indican cuál está activo. En pantallas estrechas el formulario ocupa el ancho disponible y el pie permanece al fondo cuando hay poco contenido.

#### Scenario: Alta desde el formulario público

- **WHEN** una persona completa ambos pasos con datos válidos y un correo disponible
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

### Requirement: Edición y retirada de mascotas por el cliente

La cuenta de cliente SHALL conservar al menos una mascota activa. Las cuentas de gestión quedan fuera de esta regla.

#### Scenario: Mascota con cita activa

- **WHEN** el cliente intenta editar o eliminar una mascota con una solicitud pendiente o una cita confirmada que aún no ha terminado
- **THEN** la interfaz explica el bloqueo y la API rechaza la operación.

#### Scenario: Retirada de una mascota sin cita activa

- **WHEN** el cliente elimina una mascota sin cita activa y conserva al menos otra mascota
- **THEN** la mascota deja de aparecer en su cuenta y no puede usarse en nuevas reservas. Las visitas anteriores conservan la referencia a su ficha.

### Requirement: Navegación según la sesión de cliente

La web SHALL mostrar una entrada a la cuenta acorde con la sesión y mantener accesible el menú del avatar tanto en escritorio como en móvil.

#### Scenario: Visita sin sesión

- **WHEN** un visitante abre la navegación pública sin una sesión de cliente válida
- **THEN** ve el enlace «Iniciar sesión».

#### Scenario: Avatar de cliente

- **WHEN** un cliente con sesión abre el menú del avatar con sus iniciales
- **THEN** ve su nombre, correo y las opciones «Mi perfil», «Mis citas» y «Cerrar sesión».
- **AND** «Mi perfil» abre Mi espacio, donde se gestionan las mascotas y los recordatorios.
- **AND** «Cerrar sesión» termina la sesión en el navegador y abre la pantalla de acceso.

#### Scenario: Acciones principales desde Mi perfil

- **WHEN** un cliente abre Mi perfil
- **THEN** puede solicitar una cita o consultar sus citas desde la cabecera y gestionar cada mascota desde su propia ficha
- **AND** puede consultar el estado de los avisos por WhatsApp y guardar el teléfono y su consentimiento desde la misma página. En móvil dispone de un acceso directo a los avisos desde la cabecera.
- **AND** en pantallas amplias el perfil muestra su propia imagen publicada, editable desde Contenido web.

### Requirement: Listado y solicitud de citas separados

La web SHALL ofrecer vistas independientes para consultar las citas y solicitar una nueva, con acceso entre ambas desde la parte superior de la pantalla.

#### Scenario: Próximas citas e historial

- **WHEN** el cliente abre Mis citas
- **THEN** ve las solicitudes pendientes y las citas futuras confirmadas primero, ordenadas por fecha, y el historial en orden de más reciente a más antiguo
- **AND** cada ficha muestra su estado, fecha, hora y condiciones. Las citas que lo permiten conservan la confirmación antes de cancelar.

#### Scenario: Consulta directa o después de reservar

- **WHEN** el cliente elige «Mis citas» en el avatar o confirma una nueva cita
- **THEN** se abre el listado de sus citas sin pasar por el formulario de reserva.

### Requirement: Reserva guiada y resumen de la cita

El cliente SHALL poder solicitar una cita en hasta cinco pasos. Primero elige una mascota existente, luego el servicio, después revisa la tarifa y los extras si corresponde, elige fecha y hora y finalmente revisa el resumen. La reserva SHALL permitir volver a editar selecciones.

#### Scenario: Selección de una mascota existente

- **WHEN** el cliente abre «Solicitar cita»
- **THEN** el primer paso muestra las mascotas de su cuenta. Si una cuenta antigua no tiene mascotas, la web dirige al perfil para completar los datos.

#### Scenario: Servicio elegido desde la portada

- **WHEN** el cliente llega con un servicio seleccionado y elige una mascota compatible
- **THEN** ese servicio aparece preseleccionado en el segundo paso.

#### Scenario: Resumen antes de confirmar y cambios

- **WHEN** el cliente elige una hora disponible y pulsa «Continuar»
- **THEN** el resumen muestra la mascota, el servicio, la tarifa aplicada si existe, los extras, el precio o rango, la duración y la fecha y hora antes de confirmar.
- **AND** desde el resumen puede confirmar la cita o pulsar «Atrás» para volver a la fecha y hora con la selección conservada.
- **AND** al volver a un paso se mantienen las elecciones. Cambiar mascota, servicio o extras invalida la hora seleccionada y recalcula la disponibilidad con los datos actuales.

#### Scenario: Servicio con precio base y sin opciones

- **WHEN** el servicio usa el precio base y carece de extras disponibles o aviso de nudos
- **THEN** «Continuar» lleva directamente a fecha y hora y muestra el precio base y la duración.
- **AND** si hay extras o se admite el aviso de nudos, el cliente puede seleccionarlos en el paso de tarifa y extras.

#### Scenario: Catálogo de servicios paginado

- **WHEN** la mascota tiene más de cuatro servicios compatibles que se pueden reservar online
- **THEN** la web los presenta en páginas de cuatro, con navegación y número de página. Si hay un servicio preseleccionado, la primera vista muestra su página.

#### Scenario: Aviso por cancelación desde el negocio

- **WHEN** la dueña cancela una cita o rechaza una solicitud pendiente
- **THEN** el cliente puede consultar el estado en «Mis citas». Si tiene una dirección de correo registrada, el sistema le envía los datos de la cita cancelada. El motivo se muestra y se incluye en el correo cuando se ha indicado.

### Requirement: Disponibilidad según la agenda

El sistema SHALL calcular la disponibilidad con el horario semanal de la dueña, las excepciones de fecha, las ocupaciones de la agenda y la duración del servicio con sus extras.

#### Scenario: Selección de fecha y hora

- **WHEN** el cliente selecciona mascota y servicio
- **THEN** el calendario semanal permite elegir los días con huecos y muestra las horas libres del día seleccionado en horario de Madrid.
- **AND** los días sin huecos quedan deshabilitados en el calendario.
- **AND** las horas de inicio online son en punto o a y media. La duración completa debe caber en un tramo libre y el final puede coincidir con el cierre.

#### Scenario: El hueco se ocupa antes de confirmar

- **WHEN** otra reserva ocupa total o parcialmente el horario antes de que el cliente confirme
- **THEN** la API rechaza la nueva reserva y la web actualiza la disponibilidad.

### Requirement: Última hora de inicio por tramo

La dueña SHALL poder configurar en Horarios y reservas una última hora de inicio opcional para la mañana y otra para la tarde en las citas creadas o reprogramadas desde gestión, en horario de Madrid. La mañana comprende los inicios anteriores a las 15:00 y la tarde, los inicios a partir de las 15:00. El límite es inclusivo y se aplica junto al horario efectivo, al intervalo de gestión, a la capacidad y a la duración de la cita.

#### Scenario: Último inicio configurado en gestión

- **GIVEN** la peluquería cierra a las 14:00 y la última hora de inicio de la mañana es a las 12:00
- **WHEN** Nazaret consulta la disponibilidad, crea o reprograma una cita en ese tramo desde el panel
- **THEN** el sistema permite las 12:00 si la cita cabe y el hueco está disponible, y rechaza los inicios posteriores.
- **AND** aplica la misma regla con el límite de la tarde.

#### Scenario: Reserva online que termina al cierre

- **GIVEN** la peluquería cierra a las 14:00 y la última hora de inicio de gestión es a las 12:00
- **WHEN** un cliente consulta un tramo libre para un servicio de 90 minutos
- **THEN** la reserva online ofrece las 12:30 y permite terminar a las 14:00.

#### Scenario: Cambio del límite

- **WHEN** la dueña modifica un límite o deja su campo vacío
- **THEN** la disponibilidad y la validación desde gestión utilizan el nuevo valor, o el horario efectivo si el tramo queda sin límite adicional.
- **AND** las citas y solicitudes ya registradas conservan su hora.

### Requirement: Límite inicial por seguridad

El sistema SHALL limitar la reserva online a una cita futura activa por cuenta pendiente de validación presencial y a cinco por cuenta validada, entre todas sus mascotas. Las citas confirmadas y las solicitudes pendientes de aprobación cuentan para el límite. La validación presencial es independiente de la verificación del correo.

#### Scenario: Cuenta pendiente que quiere reservar

- **WHEN** el cliente pendiente abre «Solicitar cita»
- **THEN** la web explica el límite y su motivo de seguridad antes de elegir fecha.
- **AND** si ya tiene una cita futura, la web muestra dónde consultarla y omite el formulario.

#### Scenario: Bloqueo aplicado por la API

- **WHEN** una cuenta pendiente con una cita futura confirmada consulta disponibilidad o intenta crear otra cita
- **THEN** la API aplica la restricción y devuelve un conflicto para el caso de cita futura.

#### Scenario: Cuenta validada que llega al límite

- **WHEN** una cuenta validada tiene cinco citas futuras activas e intenta reservar otra
- **THEN** la API rechaza la solicitud y la web muestra dónde consultar sus citas. Si una cita deja de estar activa, vuelve a quedar disponible una reserva dentro del límite.
- **AND** la restricción por sí sola permite consultar las citas y cancelarlas conforme a la política vigente.

#### Scenario: Cuenta validada presencialmente

- **WHEN** Nazaret ya ha validado al cliente en persona
- **THEN** la web omite el aviso del límite inicial y la API aplica el máximo de cinco citas futuras activas junto con las reglas generales de agenda y disponibilidad.
