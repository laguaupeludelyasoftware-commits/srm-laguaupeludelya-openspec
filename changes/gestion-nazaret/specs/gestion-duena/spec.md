## ADDED Requirements

### Requirement: Acceso privado al panel de gestión
La aplicación SHALL retirar de la navegación pública los enlaces y botones al panel de la dueña, ofrecer una pantalla de autenticación en una ruta propia y proteger las rutas y operaciones de gestión mediante autenticación y autorización `OWNER`.

#### Scenario: Consulta de la web pública
- **WHEN** una persona navega por la landing o el flujo público de reserva
- **THEN** no encuentra enlaces ni botones que lleven al panel de gestión.

#### Scenario: Entrada directa al panel
- **WHEN** una persona sin sesión abre una ruta privada de gestión
- **THEN** la aplicación la dirige a la pantalla de autenticación y solo permite entrar al panel tras acreditar el acceso de dueña.

#### Scenario: Acceso con cuenta de cliente
- **WHEN** un cliente autenticado intenta abrir el panel o ejecutar una operación privada
- **THEN** la aplicación y el backend deniegan el acceso correspondiente.

#### Scenario: Navegación dentro del panel
- **WHEN** Nazaret cambia entre secciones con una sesión autorizada
- **THEN** el menú permanece visible mientras carga la sección y la API vuelve a comprobar la sesión.
- **AND** en móvil los destinos aparecen en una sola fila que se puede desplazar horizontalmente.
- **AND** las pantallas usan el nombre de la sección y muestran las acciones y los datos pertinentes para cada tarea.

#### Scenario: Panel operativo y demostración
- **WHEN** Nazaret abre una sección operativa del panel
- **THEN** la cabecera presenta el panel de gestión sin el aviso de prototipo.
- **AND** las secciones que usan datos de demostración identifican esos datos con el aviso correspondiente.

#### Scenario: Selección en formularios de gestión
- **WHEN** Nazaret abre un selector de opciones de citas, fichas de mascota o ajustes de servicio
- **THEN** se muestra un menú alineado con el campo, con la opción actual identificada.
- **AND** el menú permite seleccionar con el teclado y devuelve el foco al campo al cerrarlo con Escape.

### Requirement: Cambio de contraseña de la dueña
El panel SHALL permitir a la dueña autenticada cambiar su contraseña indicando la actual y escribiendo dos veces la nueva. La API SHALL comprobar la contraseña actual y la coincidencia de las dos entradas antes de guardar el hash.

#### Scenario: Actualización de credenciales
- **WHEN** Nazaret facilita su contraseña actual y confirma correctamente una contraseña nueva válida
- **THEN** el siguiente inicio de sesión admite la contraseña nueva y rechaza la anterior.
- **AND** el panel confirma el cambio y vacía los tres campos.

#### Scenario: Contraseña actual incorrecta o confirmación distinta
- **WHEN** la contraseña actual es incorrecta o las dos entradas de la nueva son distintas
- **THEN** se informa del error y se conserva la contraseña actual.

### Requirement: Identidad y contacto del negocio
La aplicación SHALL identificar como Nazaret a la dueña en los textos visibles que se refieran a ella. La marca seguirá siendo La Guaupelu de Lya y su historia podrá presentar a Lya como la perra de Nazaret que inspiró el nombre y el diseño. La landing SHALL mostrar inicialmente el teléfono `746044453` y la dirección `C/ Dionisio Acedo n.º 6`, editables desde el panel de configuración del negocio.

#### Scenario: Publicación de datos comerciales
- **WHEN** Nazaret guarda un teléfono o dirección nuevos desde el panel
- **THEN** la landing muestra los valores guardados en su sección de contacto.

### Requirement: Registro y perfil de clientes
Cuando el registro público esté habilitado, la aplicación SHALL permitir crear una cuenta de cliente con nombre, correo y contraseña y acceder a Mi espacio con ese correo. La cuenta nueva tendrá el rol `USER_APP` y el correo pendiente de verificar. Mi espacio SHALL mostrar el nombre, el correo, su estado de verificación y las mascotas de la cuenta.

#### Scenario: Registro durante la primera fase
- **WHEN** una persona se registra con un correo válido disponible e inicia sesión
- **THEN** accede a Mi espacio con el correo pendiente de verificar. El correo identifica una única cuenta, independientemente de las mayúsculas.

#### Scenario: Entrada a reservas desde un servicio
- **WHEN** una persona sin sesión entra en `/reservar` desde un servicio de la landing
- **THEN** la web le pide iniciar sesión u ofrece crear una cuenta. Después recupera el servicio seleccionado y, mientras la reserva real esté cerrada, muestra su estado sin ofrecer confirmación.

### Requirement: Mascotas vinculadas a cuentas de cliente
La aplicación SHALL guardar las mascotas asociadas a la cuenta de su cliente. En Mi espacio, cada cliente SHALL poder añadir, consultar y editar sus propias mascotas. Desde el directorio de clientes registrados, la dueña SHALL poder añadir y editar las mascotas de la cuenta seleccionada. La ficha incluye nombre, especie, peso aproximado, raza, pelaje y notas.

#### Scenario: Misma ficha en ambos recorridos
- **WHEN** el cliente añade una mascota y Nazaret modifica su peso desde el directorio
- **THEN** Mi espacio muestra el peso actualizado al volver a consultar la ficha.

#### Scenario: Aislamiento entre cuentas
- **WHEN** otro cliente intenta consultar o actualizar una mascota ajena
- **THEN** la API no la incluye en sus consultas y deniega la actualización.

### Requirement: Configuración de la oferta de servicios
El panel SHALL permitir a Nazaret gestionar todos los elementos que el cliente puede seleccionar al reservar, incluidos servicios, variantes y extras cuando correspondan, con sus precios, duraciones y disponibilidad para reserva.

#### Scenario: Actualización de la oferta
- **WHEN** Nazaret crea, edita o desactiva un elemento reservable y guarda el cambio
- **THEN** las nuevas reservas reflejan la oferta activa, sus precios y la duración utilizada para calcular los huecos disponibles.

#### Scenario: Edición en Servicios y tarifas
- **WHEN** Nazaret crea o edita un servicio, abre los ajustes por mascota o gestiona o crea un extra
- **THEN** la vista de trabajo ocupa el espacio del catálogo en la misma sección sin abrir un diálogo modal y permite volver al listado.

#### Scenario: Creación y estado de publicación de extras
- **WHEN** Nazaret abre «Gestionar extras» desde el catálogo de servicios
- **THEN** encuentra «Nuevo extra» encima del listado y una etiqueta «Publicado» o «Sin publicar» junto a «Editar» en cada extra.
- **AND** la creación de extras se inicia desde «Gestionar extras».

#### Scenario: Buscar extras en el catálogo
- **WHEN** Nazaret escribe en «Buscar extras»
- **THEN** el listado se filtra por nombre, sin distinguir mayúsculas ni tildes, e incluye los extras publicados y sin publicar que coincidan.

#### Scenario: Asignación de extras a un servicio
- **WHEN** Nazaret crea o edita un servicio
- **THEN** puede añadir extras uno a uno desde un desplegable que excluye los ya asignados e identifica los que están sin publicar.
- **AND** el formulario muestra los extras asignados con su precio y duración adicionales, permite retirarlos y conserva la selección al guardar y volver a editar.

#### Scenario: Tarjetas de servicios uniformes
- **WHEN** el catálogo de gestión contiene servicios con títulos o descripciones de distinta longitud
- **THEN** las tarjetas conservan una altura uniforme, con el título en una línea y la descripción en un máximo de dos. Los textos completos siguen disponibles al editar el servicio.

### Requirement: Validación presencial desde la ficha del cliente
El panel SHALL permitir a Nazaret consultar el estado de validación presencial de las cuentas web y validar desde la ficha una cuenta pendiente.

#### Scenario: Validación de una cuenta web
- **WHEN** Nazaret selecciona «Validar cliente» en una ficha pendiente
- **THEN** la API registra la validación, la ficha y el directorio muestran la cuenta como validada y se levanta el límite inicial de una cita futura.
- **AND** el estado de verificación del correo se conserva.

#### Scenario: Ficha presencial sin cuenta web
- **WHEN** Nazaret consulta una ficha sin cuenta web
- **THEN** el directorio indica que carece de cuenta web y la ficha omite la acción de validación.

#### Scenario: Consulta rápida del directorio y las fichas
- **WHEN** Nazaret consulta el directorio o el historial de una mascota
- **THEN** las tarjetas del directorio agrupan los datos de contacto y distinguen la validación presencial de la verificación del correo.
- **AND** el historial presenta cada visita en una tarjeta con su servicio, estado, fecha y datos registrados.

### Requirement: Horario semanal publicado con turno partido
El panel SHALL permitir a Nazaret publicar uno o más tramos de atención por día, con apertura anterior al cierre y sin solapamientos. La landing SHALL mostrar todos los tramos por día de lunes a domingo. Cuando haya un horario publicado, los días sin tramos se mostrarán como cerrados.

#### Scenario: Publicación de turno partido
- **WHEN** Nazaret guarda un tramo de mañana y otro de tarde para el mismo día
- **THEN** la landing muestra las dos franjas y el intervalo entre ellas queda fuera del horario publicado.

#### Scenario: Horario pendiente
- **WHEN** el negocio aún no ha guardado ningún tramo comercial
- **THEN** la landing indica que el horario está pendiente de publicar.

#### Scenario: Horario editable por día
- **WHEN** Nazaret abre Horarios y reservas
- **THEN** la vista semanal muestra los tramos o el estado de cierre de cada día de lunes a domingo.
- **AND** al seleccionar un día, Nazaret puede añadir, editar o quitar sus tramos antes de publicar.

### Requirement: Consulta y edición de Horarios y reservas
El panel SHALL mostrar el horario semanal, las próximas excepciones y un resumen de las reglas de reserva con acceso a editar cada ajuste.

#### Scenario: Edición de un ajuste
- **WHEN** Nazaret elige un día, una excepción o las reglas de reserva
- **THEN** se abre el formulario correspondiente en un panel lateral en pantallas amplias o en una hoja inferior en móvil.

### Requirement: Agenda con escala horaria en día y semana
La agenda de reservas SHALL abrirse en la semana actual por defecto, de lunes a domingo. Las vistas diaria y semanal SHALL mostrar las horas numeradas a la izquierda, líneas más marcadas cada hora y marcas más finas sin número en las medias horas. La posición y altura de cada tarjeta SHALL corresponder a la hora de inicio y la duración de su cita. La vista mensual SHALL mostrar un resumen por día y prescindir de la escala horaria.

#### Scenario: Lectura de una cita en el calendario
- **WHEN** Nazaret abre la agenda y consulta una cita de 10:30 a 11:30
- **THEN** ve la semana y la tarjeta ocupa ese intervalo en la columna del día correspondiente, alineada con las medias horas.

#### Scenario: Consulta en pantalla estrecha
- **WHEN** Nazaret desplaza horizontalmente la semana en una pantalla táctil
- **THEN** el desplazamiento queda dentro de la agenda y la escala horaria permanece a la izquierda.

#### Scenario: Cambio de vista
- **WHEN** Nazaret cambia de Semana a Día
- **THEN** la agenda muestra una columna con el día elegido, su escala y las citas colocadas por hora. Si cambia a Mes, consulta el resumen por día.

#### Scenario: Resumen del periodo visible
- **WHEN** Nazaret cambia entre Día, Semana o Mes, o navega a otro periodo de la misma vista
- **THEN** las tarjetas muestran cuántas citas confirmadas empiezan dentro del periodo visible y la suma de sus duraciones.
- **AND** las citas con otros estados quedan fuera de las dos cifras.

#### Scenario: Apertura del detalle de una cita
- **WHEN** Nazaret abre una cita desde cualquier vista
- **THEN** el detalle y sus acciones se muestran en un panel a la derecha en ordenador y tablet, y a pantalla completa en móvil. Al cerrar, el foco vuelve a la cita.

### Requirement: Fichas editables e historial de mascotas
El panel de Clientes y mascotas SHALL permitir consultar, modificar y completar las fichas de clientes y mascotas, con notas y datos de la mascota como peso, edad y enfermedades. Cada ficha de mascota SHALL mostrar sus citas anteriores. Desde cada reserva de la agenda SHALL ser posible abrir por separado la ficha del cliente pulsando su nombre y la ficha de la mascota asociada.

#### Scenario: Consulta y edición desde la agenda
- **WHEN** Nazaret abre la ficha de la mascota desde una reserva y actualiza su peso, edad, enfermedades o notas
- **THEN** los cambios aparecen también al abrir la ficha desde Clientes y mascotas y el historial muestra las citas anteriores de esa mascota.

#### Scenario: Edición del cliente
- **WHEN** Nazaret abre la ficha del cliente pulsando su nombre en la agenda y completa sus datos o notas
- **THEN** la misma información queda disponible en Clientes y mascotas.

### Requirement: WhatsApp y recordatorios
El panel SHALL permitir abrir una conversación de WhatsApp con el número registrado del cliente y ofrecer a Nazaret una acción para enviarle un recordatorio asociado a una cita.

#### Scenario: Contacto directo
- **WHEN** Nazaret pulsa WhatsApp en la ficha de un cliente con teléfono válido
- **THEN** se abre la conversación con ese número.

#### Scenario: Recordatorio de una cita
- **WHEN** Nazaret elige enviar un recordatorio para una cita
- **THEN** la acción utiliza el destinatario y los datos de esa cita y permite completar el envío.

#### Scenario: Consulta desde la web pública
- **WHEN** una persona pulsa «Preguntar por WhatsApp» en la sección de contacto
- **THEN** se abre una conversación con el teléfono publicado por el negocio, sin exigir una cuenta.

### Requirement: Recordatorios automáticos por WhatsApp
Nazaret SHALL poder configurar con cuánta antelación se envía el recordatorio de una cita. El sistema SHALL usar el número emisor del negocio y una plantilla habilitada para clientes que hayan aceptado recibir avisos por WhatsApp.

#### Scenario: Recordatorio de una cita confirmada
- **WHEN** llega la antelación configurada y la cita sigue confirmada y el cliente tiene teléfono y aceptación vigentes
- **THEN** el sistema envía un recordatorio con la fecha y hora de la cita y registra el resultado evitando duplicados.

#### Scenario: Cambio antes del recordatorio
- **WHEN** la cita se cancela o se cambia de hora antes del envío
- **THEN** queda anulado el recordatorio anterior y, si la cita sigue confirmada, se calcula el correspondiente al nuevo horario.

### Requirement: Creación manual de citas
El panel SHALL permitir a Nazaret crear una cita manual indicando cliente, mascota, servicio y horario.

#### Scenario: Alta de una reserva desde el panel
- **WHEN** Nazaret guarda una cita manual con datos y horario válidos
- **THEN** la cita aparece en la agenda y queda vinculada al cliente y a la mascota seleccionados.

### Requirement: Paginación y búsqueda en gestión
El panel SHALL cargar el directorio y el catálogo desde el servidor en páginas de 20 registros y ofrecer navegación entre páginas. Nazaret SHALL poder buscar clientes por nombre, alias, teléfono o correo.

#### Scenario: Controles a ambos lados del listado
- **WHEN** Nazaret abre el directorio de clientes o el catálogo de servicios
- **THEN** la paginación aparece encima y debajo de las tarjetas e indica la página actual, el total de páginas y el total de registros.
- **AND** ambos controles se muestran aunque solo haya una página. En móvil, Anterior y Siguiente quedan en la misma fila.

#### Scenario: Selección de cliente para una nueva cita
- **WHEN** Nazaret busca un cliente desde «Nueva cita»
- **THEN** el panel consulta al servidor y muestra una página de coincidencias
- **AND** mantiene el cliente seleccionado al cambiar la búsqueda

### Requirement: Alias interno de clientes
El panel SHALL permitir a Nazaret guardar y borrar un alias opcional en cada ficha. El alias estará disponible solo en las operaciones de gestión.

#### Scenario: Clientes con el mismo nombre
- **WHEN** Nazaret busca el nombre habitual compartido por varias fichas o el alias de una de ellas
- **THEN** el directorio y Nueva cita devuelven las coincidencias por nombre o alias.
- **AND** el directorio, la ficha, el selector y la agenda muestran el alias seguido del nombre habitual entre paréntesis cuando ambos difieren. Sin alias muestran el nombre habitual.
- **AND** el cliente sigue viendo su nombre habitual en Mi espacio.

### Requirement: Retirada de fichas y servicios en gestión
El panel SHALL pedir confirmación expresa antes de retirar una ficha de cliente o un servicio.

#### Scenario: Archivo de un cliente
- **WHEN** Nazaret confirma la eliminación de una ficha sin citas activas
- **THEN** la ficha desaparece del directorio y del selector de citas, se desactiva su acceso web y se conserva su historial

#### Scenario: Archivo de un servicio
- **WHEN** Nazaret confirma la eliminación de un servicio sin citas activas ni igualas que lo usen como referencia
- **THEN** el servicio desaparece del catálogo, de la portada y de nuevas reservas
- **AND** se conservan el historial y las condiciones de las citas anteriores

#### Scenario: Citas o referencias activas
- **WHEN** quedan citas activas, incluidas solicitudes pendientes, o una iguala sin archivar utiliza el servicio como referencia
- **THEN** el panel pide resolver las citas o cambiar las referencias antes de archivar

### Requirement: Retirada de extras y aviso de cancelación

El panel SHALL permitir retirar un extra del catálogo y conservarlo en el historial de las citas que lo incluyeron.

#### Scenario: Extra sin solicitudes pendientes

- **WHEN** la dueña confirma la retirada y no hay solicitudes futuras pendientes que tengan seleccionado el extra
- **THEN** el extra desaparece del catálogo y de las nuevas reservas. Las citas ya confirmadas conservan el extra y sus condiciones.

#### Scenario: Extra en solicitudes futuras pendientes

- **WHEN** existen solicitudes futuras pendientes que tienen seleccionado el extra
- **THEN** el panel muestra las solicitudes afectadas antes de confirmar la retirada.
- **AND** si la dueña confirma, el sistema retira el extra, cancela esas solicitudes, las quita de la agenda y conserva el historial con el motivo. Si la lista de solicitudes cambia antes de confirmar, la dueña debe revisar el nuevo impacto.

#### Scenario: Correo tras una cancelación del negocio

- **WHEN** la dueña cancela una cita, rechaza una solicitud o confirma la retirada de un extra que cancela solicitudes pendientes
- **THEN** se guarda un aviso por correo para cada cliente afectado con dirección registrada, con el servicio, la mascota, la fecha y la hora. Si la dueña indica un motivo, el correo lo incluye. Las cancelaciones por retirada de un extra incluyen el motivo automáticamente. El sistema reintenta los envíos fallidos.

### Requirement: Reserva online con correo pendiente durante la primera fase
La aplicación SHALL permitir reservar a clientes con sesión en todos los entornos, incluido producción, aunque tengan el correo pendiente. El backend SHALL verificar la titularidad de la mascota, el servicio publicado, el tramo comercial y la disponibilidad al confirmar.

#### Scenario: Reserva con datos del negocio
- **WHEN** el cliente selecciona una mascota propia, un servicio compatible y un hueco disponible
- **THEN** la API confirma y guarda la cita en la misma agenda que usa Nazaret.

#### Scenario: Límite antes de la validación presencial
- **WHEN** un cliente pendiente de validación presencial ya tiene una cita futura activa, manual u online
- **THEN** la API impide confirmar otra cita online para esa cuenta.

#### Scenario: Cambio del plazo de cancelación
- **WHEN** Nazaret guarda un nuevo plazo de cancelación
- **THEN** las citas nuevas usan el nuevo plazo y las citas anteriores conservan el que tenían al confirmarse.
