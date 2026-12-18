## ADDED Requirements

### Requirement: Edición y publicación de contenido público
El panel SHALL permitir a Nazaret editar y publicar el nombre público, los textos comerciales de portada, las imágenes, sus textos alternativos, el logotipo y el título y la descripción de la página.

#### Scenario: Selección de la página que se quiere editar
- **WHEN** Nazaret abre Contenido web
- **THEN** el panel ofrece Portada, Inicio de sesión, Registro de clientes y Perfil del cliente y muestra una vista previa solo después de que elija una página
- **AND** puede volver a la selección sin perder las ediciones de la sesión.

#### Scenario: Edición del acceso y el registro
- **WHEN** Nazaret elige Inicio de sesión o Registro de clientes
- **THEN** puede editar el titular, el texto introductorio y la imagen compartida mediante los lápices de la vista previa
- **AND** puede ver la variante al venir de Reservar cita y, en el registro, elegir el paso que quiere previsualizar
- **AND** los cambios llegan a los clientes al publicar el borrador común de Contenido web.

#### Scenario: Imagen independiente del perfil
- **WHEN** Nazaret sustituye y publica la imagen desde Perfil del cliente
- **THEN** la nueva imagen se muestra en la cabecera de Mi perfil. Inicio de sesión y Registro de clientes siguen utilizando su imagen compartida.

#### Scenario: Edición sobre la portada completa
- **WHEN** Nazaret elige Portada en Contenido web y toca un texto o una imagen marcada con un lápiz
- **THEN** el editor abre solo los campos de ese elemento y aplica los cambios a la vista previa al confirmar la edición
- **AND** la vista se recorre de arriba abajo, mantiene inactivas las acciones públicas y permite editar los metadatos desde un botón al final

#### Scenario: Previsualización y publicación
- **WHEN** Nazaret guarda un borrador de portada
- **THEN** puede previsualizarlo en el panel y los clientes siguen viendo la versión publicada
- **AND** al publicar se muestran los nuevos textos e imágenes y el HTML inicial incluye el título y la descripción publicados

#### Scenario: Sustitución de una imagen
- **WHEN** Nazaret guarda un logotipo o una foto en el borrador
- **THEN** el editor convierte la imagen a WebP con un máximo de 1280 píxeles por lado y 256 KiB y el servidor valida el archivo antes de persistirlo
- **AND** al publicar, el cliente carga la imagen desde su URL pública con el texto alternativo elegido

#### Scenario: Cambios inválidos y metadatos iniciales
- **WHEN** se guarda un borrador inválido o se intenta publicar una revisión que ya ha cambiado
- **THEN** el sistema mantiene la versión publicada
- **AND** el HTML inicial conserva los metadatos iniciales si la API no entrega valores publicados

### Requirement: Presentación del catálogo y contacto
Nazaret SHALL poder elegir el orden y los destacados del catálogo público, el teléfono de llamadas, el número de WhatsApp y la ubicación que usa el mapa.

#### Scenario: Cambios públicos de catálogo y contacto
- **WHEN** Nazaret cambia esos ajustes
- **THEN** la portada muestra los servicios publicados en el orden configurado y los destacados seleccionados
- **AND** los enlaces de llamada, WhatsApp y mapa corresponden a sus valores respectivos

#### Scenario: Publicar o cambiar Instagram
- **WHEN** Nazaret guarda un usuario de Instagram válido con o sin @ en Contacto de la web
- **THEN** la landing muestra Ver Instagram junto a llamada y WhatsApp en la esquina flotante y junto al horario
- **AND** el botón abre el perfil en otra pestaña y muestra texto e icono blancos sobre fondo marrón (#825235), que se oscurece al pasar el cursor (#603A25)

#### Scenario: Ocultar Instagram
- **WHEN** el usuario de Instagram está vacío
- **THEN** la landing omite el botón y conserva los demás canales

#### Scenario: Elección de destacados
- **WHEN** Nazaret marca servicios publicados como destacados
- **THEN** la portada abre con los servicios elegidos en el orden configurado
- **AND** muestra todo el catálogo publicado si ninguno queda marcado

#### Scenario: Revisión del contacto publicado
- **WHEN** Nazaret abre Contacto y WhatsApp
- **THEN** puede consultar el teléfono, el número de WhatsApp, la dirección y el destino del mapa, y abrir el formulario para publicar cambios
- **AND** los recordatorios automáticos muestran su estado, la antelación cuando el emisor está configurado y los últimos intentos de envío

### Requirement: Edición de servicios y extras en el panel
El panel SHALL organizar la creación y edición del catálogo para que Nazaret pueda consultar los valores relevantes y editar los ajustes desde móvil, tablet y escritorio.

#### Scenario: Creación o edición de un servicio
- **WHEN** Nazaret completa los datos básicos de un servicio
- **THEN** una vista previa muestra el nombre, el precio, la duración, las especies y el estado previsto al guardar
- **AND** las opciones de reservas, publicación, extras, nudos e igualas quedan agrupadas en el mismo formulario

#### Scenario: Consulta y edición de extras
- **WHEN** Nazaret entra en Gestionar extras
- **THEN** cada tarjeta muestra nombre, precio, tiempo adicional, estado de publicación y canales configurados
- **AND** puede crear o editar un extra y volver al listado. El formulario agrupa los datos del extra y su disponibilidad

### Requirement: Configuración comercial de nuevas reservas
Nazaret SHALL poder configurar el intervalo de inicio y la última hora de las citas gestionadas desde el panel, la modalidad directa, con aprobación o por contacto por servicio y especie, y los extras permitidos por canal.

#### Scenario: Nueva configuración de reserva
- **WHEN** Nazaret habilita una modalidad para una especie o activa un extra online
- **THEN** el cliente ve la acción, los huecos y las opciones acordes con la configuración vigente
- **AND** el backend aplica las mismas reglas al validar el presupuesto y guardar la reserva

#### Scenario: Ajuste del intervalo en gestión
- **WHEN** Nazaret cambia el intervalo o la última hora de inicio
- **THEN** la disponibilidad y la validación del panel aplican los valores nuevos a las citas que se creen o reprogramen desde gestión
- **AND** los inicios online se ofrecen en punto o a y media y el servicio puede terminar justo al cierre

#### Scenario: Citas guardadas
- **WHEN** Nazaret cambia reglas comerciales con citas guardadas
- **THEN** esas citas conservan su hora, precio y duración y su ocupación sigue contando en la disponibilidad

### Requirement: Permisos y continuidad
El sistema SHALL limitar los cambios al permiso de gestión de Nazaret y conservar los valores efectivos al migrar.

#### Scenario: Migración y acceso del cliente
- **WHEN** se actualiza una instalación con catálogo, horarios y citas
- **THEN** la portada y las reservas conservan su comportamiento inicial hasta que Nazaret modifique los ajustes
- **AND** un cliente puede consultar los valores públicos mediante la web y su cuenta carece de permiso de edición
