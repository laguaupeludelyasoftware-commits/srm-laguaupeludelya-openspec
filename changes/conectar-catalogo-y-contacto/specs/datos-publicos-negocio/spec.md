## ADDED Requirements

### Requirement: Carga inicial de datos del negocio
El backend SHALL ejecutar un servicio de carga inicial tras las migraciones. En el primer arranque con las tablas comerciales vacías SHALL guardar el teléfono `746044453`, la dirección `C/ Dionisio Acedo n.º 6` y los servicios iniciales aprobados que estén disponibles. La operación SHALL ser atómica e idempotente, también ante arranques simultáneos.

#### Scenario: Primer arranque con datos de autenticación
- **WHEN** existen usuarios pero las tablas de contacto y catálogo están vacías y la carga nunca se ha completado
- **THEN** el servicio inicializa los datos comerciales exactamente una vez.

#### Scenario: Reinicio con datos existentes
- **WHEN** alguna tabla comercial contiene datos o ya se completó la inicialización
- **THEN** el arranque conserva los datos y no repone valores iniciales.

### Requirement: Consulta pública de catálogo y contacto
La landing SHALL mostrar el contacto y los servicios públicos que se consulten en el backend, con su precio y duración cuando estén disponibles. Los accesos por servicio SHALL seguir abriendo el flujo de reserva con el servicio correspondiente.

#### Scenario: Lectura de datos persistidos
- **WHEN** la API devuelve el contacto y el catálogo visible
- **THEN** la landing muestra esos valores y los enlaces por servicio funcionan con el flujo de reserva existente.

#### Scenario: Catálogo vacío o API no disponible
- **WHEN** no hay servicios publicados o falla la consulta
- **THEN** la landing indica el estado correspondiente sin presentar ejemplos como oferta real.

#### Scenario: Vista inicial de un catálogo amplio
- **WHEN** hay más de tres servicios publicados
- **THEN** la landing muestra los tres primeros completos y una vista previa degradada de aproximadamente media fila en escritorio o media tarjeta del cuarto servicio en móvil.
- **AND** el botón centrado «Mostrar más servicios» despliega todos los servicios y habilita sus enlaces de reserva. «Mostrar menos» recupera la vista inicial.

#### Scenario: Catálogo de hasta tres servicios
- **WHEN** hay entre uno y tres servicios publicados
- **THEN** la landing muestra todas sus tarjetas completas sin control de expansión.

### Requirement: Presentación de la landing pública
La landing SHALL mantener el acceso a la reserva en la navegación, una franja de presentación adaptable y una sección de contacto y horario con fondo blanco.

#### Scenario: Cabecera y recorrido de reserva
- **WHEN** una persona visita la landing
- **THEN** puede acceder a la reserva desde la navegación. La cabecera omite las llamadas «Le toca un mimo» y «Descubre nuestros cuidados» y el texto «Para los que son mucho más que una mascota».
- **AND** la landing omite el bloque introductorio de tres pasos y su botón de registro.

#### Scenario: Franja verde adaptable
- **WHEN** cambia el espacio disponible
- **THEN** la franja muestra en una sola línea las frases completas que caben, conservando su orden y mostrando las cuatro cuando hay ancho suficiente.
