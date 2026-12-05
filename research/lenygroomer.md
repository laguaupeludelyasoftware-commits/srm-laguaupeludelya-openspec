# Referencia funcional: LenyGroomer

Fecha de revisión: 15/11/2026.
Referencia principal: https://lenygroomer.es/
Estado: investigación para OpenSpec. No es una especificación aprobada ni una propuesta lista para implementar.

## 1. Alcance y calidad de la evidencia

Se revisaron las páginas públicas de inicio, reserva y entrada administrativa; el HTML, los módulos JavaScript y estilos que esas páginas enlazan; los módulos adicionales referenciados por esos archivos; y las imágenes de portada de escritorio y móvil.

La navegación interactiva falló porque el servicio de control de navegador no estaba disponible. Por ello, el recorrido se reconstruyó mediante lectura del código público: no se ejecutó el asistente completo, no se comprobó la disponibilidad real ni se creó una reserva. No se inició sesión, no se consultaron funciones privadas del servidor, no se enviaron mensajes ni se alteraron datos. El HTML administrativo muestra una pantalla de carga, no datos privados.

Clasificación utilizada:

- **H: HTML público**: contenido entregado por la página sin ejecutar su aplicación.
- **C: código público**: interfaz o lógica presente en los archivos descargados. Acredita que esa interfaz está prevista en esa versión, pero no demuestra su disponibilidad ni la correcta ejecución del servidor.
- **V: recurso visual**: imagen revisada directamente, sin equivaler a una captura de pantalla de la web renderizada.
- **P: propuesta para Lya**: interpretación o idea nuestra, pendiente de acordar.

No se ha auditado seguridad, rendimiento, accesibilidad completa, cumplimiento legal ni comportamiento concurrente. La ausencia de una función en los archivos revisados no prueba su ausencia en todo el producto.

## 2. Cómo presenta el negocio y dirige a reservar

### Entrada pública (H, C, V)

La portada concentra la atención en una imagen del negocio, identidad, una breve explicación, un botón principal de reserva, teléfono y horario. La conversión está centrada en pasar al formulario, sin un catálogo extenso visible en el HTML de inicio revisado.

El HTML selecciona imágenes distintas para escritorio y móvil. Las dos imágenes revisadas muestran una profesional con un perro en un entorno de peluquería de tonos rosados, plantas, huellas y útiles del oficio. La composición aporta una referencia de trato cercano y especialización; no se ha comprobado cómo se recorta en todos los dispositivos.

El diseño declarado usa titulares con Clash Display, textos con General Sans, botones redondeados, tarjetas y transiciones. El encabezado dispone de selector español/inglés. El código conserva la preferencia de idioma en el dispositivo.

El teléfono usa un enlace de llamada. El botón flotante de WhatsApp abre una conversación con texto predefinido localizado; su número se obtiene de configuración pública con un valor de respaldo. Su aparición se retrasa mediante temporizador o desplazamiento. Abrir la conversación no equivale a enviar un mensaje ni a automatizar recordatorios.

El documento incluye metadatos para buscadores y para compartir enlaces, además de datos estructurados de negocio local: dirección, contacto y horario. Esto no demuestra posicionamiento conseguido.

### Aprendizajes para Lya (P)

- Presentar una acción principal clara para reservar, acompañada de contacto y horarios.
- Usar identidad propia, imágenes autorizadas y tonos del logotipo de Lya. No reutilizar las fotografías, textos ni archivos de la referencia como activos de nuestro producto.
- Incorporar huellas y pequeños detalles del oficio donde aporten personalidad, sin dificultar la lectura.
- Evaluar si idiomas adicionales responden a clientes reales; no están solicitados para nuestro MVP.
- Si horarios y contacto se editan internamente, mantener coherencia con portada, reserva y metadatos. La referencia no permite asegurar que todos sus textos estáticos se actualicen desde el mismo origen.

## 3. Recorrido de reserva reconstruido (C)

Secuencia declarada: **categoría → perro y servicio concreto → extras → fecha y hora → contacto y resumen → confirmación**.

Hay cinco pasos numerados, indicador de progreso y botón de retroceso. En pantallas pequeñas se sustituye parte del etiquetado por un contador de paso. No exige crear una cuenta en el recorrido de reserva revisado.

### Paso 1: categoría

Presenta tarjetas con icono, nombre y explicación breve para peluquería completa, baño y baño con igualación. Una cuarta tarjeta de cuidados adicionales aparece deshabilitada como servicio principal e indica que los extras se eligen después.

Lección: ayudar al cliente a distinguir familias de servicios antes de mostrar variantes. No todos los suplementos tienen por qué poder reservarse solos.

### Paso 2: perro y servicio

Solicita nombre del perro, tramo de peso, raza opcional y observaciones sobre cuestiones como alergias o comportamiento. En categorías de baño pide además pelo corto o largo. El servicio concreto se filtra por categoría, tramo de peso y, cuando aplica, manto. El filtro revisado no utiliza la raza como criterio de cálculo.

Las tarjetas de servicio incluyen descripción cuando existe, duración y precio o intervalo. El avance depende del nombre, peso, manto cuando corresponde y selección de un servicio. Si no hay coincidencias, muestra un estado informativo.

Limitación relevante: el asistente público contiene tres tramos de peso seleccionables, mientras etiquetas y catálogo administrativo contemplan también cachorro y perro grande. Además, los textos de los tramos no explican claramente todos los pesos frontera ni los decimales. No debemos trasladar estas listas como reglas de Lya.

### Paso 3: extras

Permite seleccionar varios extras o continuar sin ninguno. Cada extra tiene importe y puede añadir minutos. Se calcula un total provisional desde el precio base y los suplementos seleccionados.

Matiz: el total intermedio revisado usa el precio mínimo, mientras el resumen final contempla también máximo. Para Lya conviene decidir un único modo de comunicar la estimación durante todo el recorrido.

### Paso 4: disponibilidad

Se elige un día en calendario y después una hora entre las ofrecidas. Las fechas anteriores al día actual están deshabilitadas. La solicitud de huecos incluye fecha, identificador de servicio y extras seleccionados.

La duración mostrada suma servicio y extras. Hay estados de carga, error con reintento y día sin horas disponibles. El calendario no demuestra por sí mismo que los días cerrados estén deshabilitados antes de seleccionarlos.

No se ha verificado cómo el servidor descuenta ocupación, márgenes, pausas o puestos, ni cómo evita dos reservas simultáneas. Tampoco hay evidencia suficiente para afirmar actualización en tiempo real por eventos; solicitar huecos al elegir fecha no basta para demostrarlo.

### Paso 5: contacto y resumen

Solicita nombre, apellidos, correo y teléfono con prefijo internacional; admite comentarios adicionales. Presenta un resumen de servicio, extras, fecha y hora, duración e importe estimado. En escritorio el resumen se declara como columna lateral fija durante el desplazamiento.

La acción final revisada crea una reserva con pago en el salón y navega a una confirmación con identificador y token. Aunque hay referencias residuales a operaciones relacionadas con pago, no acreditan que se ofrezca pago online en el recorrido actual. No se ejecutó ninguna de esas operaciones.

El botón se deshabilita durante el envío y contempla errores. Eso mejora la interacción, pero no demuestra protección de servidor frente a duplicados ni recuperación de un envío cuya respuesta se pierda.

### Confirmación

El módulo contiene un resumen de la cita, importe a pagar en el salón, retorno a inicio y descarga de un archivo de calendario `.ics`, con zona horaria Europe/Madrid. El texto contempla una comunicación al correo; no se verificó envío ni recepción.

No se encontró gestión pública de cancelación o reprogramación ni un área de acceso a fichas de clientes en este recorrido. La lectura del código no permite evaluar caducidad, alcance o protección del token de confirmación.

## 4. Gestión interna declarada en código público (C)

Lo siguiente describe pantallas y acciones encontradas en módulos públicos, no una sesión real de administración.

| Módulo | Interfaz y acciones declaradas | Límite de lo comprobado |
| --- | --- | --- |
| Acceso | Comprobación de administrador, pantalla de acceso denegado, cierre de sesión y cambio de contraseña. | No se probó autenticación ni autorización del servidor. |
| Panel | Citas del día, semana y mes; ingresos del mes, comparación mensual, no presentados y ticket medio; selector de mes; gráfico de reservas y reparto de ingresos por categoría; próximas citas y citas pasadas pendientes de cerrar. | No se conocen fórmulas ni fuente real de ingresos. No equivale a emitir facturas. |
| Agenda | Vistas semanal, diaria y lista; navegación por fechas y vuelta a hoy; nueva cita; bloques ocupados con colores y acceso al detalle; períodos bloqueados y línea de hora actual en vista diaria. | No se encontró selector de vista mensual, arrastre de citas ni asignación de profesional en los módulos de agenda revisados. |
| Alta manual de cita | Cliente existente o nuevo; búsqueda por contacto o perro; categoría, peso y manto para filtrar servicios; extras, fecha, hora, precio, estado y notas. | El formulario admite datos de contacto opcionales al dar de alta manualmente, a diferencia de la reserva pública. No se comprobó validación de solapamientos en servidor. |
| Detalle de cita | Editar cliente, servicio, extras, fecha, hora, precio y notas; cambiar estado; cancelar con diálogo; registrar importe cobrado y confirmar una excepción fuera del rango habitual. | No se comprobó qué cambios notifican al cliente, ni auditoría o reversión. |
| Clientes | Búsqueda por nombre, correo, teléfono, perro o raza; filtro de peso; paginación; tabla en escritorio y tarjetas en móvil; edición de contacto, perro y notas; contador de citas. | La ficha revisada agrupa datos del cliente y de un perro. No acredita varias mascotas independientes por propietario ni el historial completo solicitado para Lya. |
| Catálogo | Servicios agrupados por categorías, precio mínimo y máximo opcional, duración, alta, edición, activación y eliminación; extras con precio y duración. Ante un elemento que no se puede borrar, la interfaz propone desactivarlo. | Categorías y tramos tienen opciones predefinidas en código. No acredita reglas arbitrarias por raza, prioridad de tarifas ni mantenimiento automático. |
| Disponibilidad | Apertura/cierre por día semanal, día cerrado, pausa al mediodía, margen entre citas y bloqueos desde/hasta con motivo; validación de orden de horas y pausa dentro de apertura. | No se acreditaron aperturas extraordinarias por fecha ni horarios individuales por profesional. Bloquear horas no es lo mismo que ampliar excepcionalmente un horario. |
| Configuración | Nombre, dirección, teléfono, correo y WhatsApp del negocio; puestos con nombre y estado activo. El texto relaciona los puestos activos con reservas simultáneas. | Un cupo de puestos no equivale a asignar citas a profesionales con sus propios horarios y permisos. |

Las etiquetas de estado incluyen confirmación, asistencia, no presentación, cancelación y conceptos de pago. Para Lya debemos decidir si asistencia, estado de cita y cobro son dimensiones separadas, para evitar perder información al pasar de una a otra.

## 5. Comparación con las necesidades de Lya

| Tema | Aporte de la referencia | Necesidad o decisión propia |
| --- | --- | --- |
| Reserva guiada | Progresión corta, explicación de categorías y resumen. | Elegir el recorrido concreto y cómo recuperar una mascota ya registrada. |
| Precio | Intervalo y suplementos. | Tarifas configurables por los criterios de la clienta; PDF como referencia, no reglas definitivas. |
| Tiempo | Duración por servicio y extra, más margen configurable. | Definir duración por animal/servicio y capacidad real. |
| Cliente recurrente | Reserva pública sin cuenta en el recorrido revisado. | Identificación acreditada y selección de mascota existente, expresamente solicitadas. |
| Mascotas | Datos de perro junto a cliente. | Ficha independiente por mascota; salud, manejo, nacimiento y otros datos del encargo. |
| Profesionales | Cupo de puestos en configuración. | Asignación de citas a peluqueros; horarios, permisos y recursos aún por definir. |
| Agenda | Día, semana y lista. | La clienta pide también mes; el movimiento por arrastre no está expresamente decidido. |
| Horarios | Semana, pausa y bloqueos. | Excepciones de apertura/cierre por fecha, además de cierres. |
| WhatsApp | Acceso a conversación con texto preparado. | Recordatorios automáticos son una función distinta; canal y alcance pendientes. |
| Calendario personal | Descarga de cita. | Idea adicional candidata, no requisito previo confirmado. |
| Indicadores | Ticket medio, no presentados y distribución por categoría. | Son ampliaciones candidatas; aclarar métricas incluidas en el MVP. |
| Facturación | No se encontró un módulo acreditado de emisión de facturas. | El usuario ha excluido facturación del MVP. Mantenerla en visión posterior. |

## 6. Candidatos para futuras especificaciones de comportamiento

Estos escenarios sirven para discutir comportamiento concreto. Son propuestas P, no requisitos aprobados, y no se colocan en `specs/` principal porque todavía no describen un sistema implementado. Cuando acordemos alcance se trasladarán a las especificaciones delta del cambio correspondiente, con el formato exigido por OpenSpec.

### C01. Reserva guiada con contexto visible

- Dado un cliente que selecciona características de su mascota, cuando elige servicio y extras, entonces puede revisar duración e importe estimado antes de confirmar.
- Pendiente: número de pasos, identificación inicial o posterior y tratamiento de mascotas existentes.

### C02. Catálogo compartido y configurable

- Dado un servicio habilitado para reserva online, cuando se consulta el catálogo público, entonces se usan sus reglas configuradas para precio, elegibilidad y duración.
- Pendiente: prioridad de reglas, precio sin coincidencia, cambios sobre reservas anteriores y publicación de modificaciones.
- Dado un servicio con citas históricas, cuando deja de ofrecerse, entonces se puede retirar de nuevas reservas conservando su referencia histórica. Propuesta de comportamiento; el mecanismo se decidirá en diseño.

### C03. Extras con efecto explícito

- Dado un extra compatible con precio y duración adicionales, cuando el cliente lo añade o retira, entonces se recalculan estimación y tiempo antes de ofrecer huecos.
- Pendiente: extras reservables solos, incompatibilidades, suplementos que solo se valoran presencialmente y casos sin coste o sin tiempo adicional.

### C04. Invalidar un hueco si cambian sus condiciones

- Dado un horario seleccionado, cuando cambia un servicio, mascota o extra que afecta a duración o elegibilidad, entonces el hueco anterior se vuelve a comprobar antes de confirmar.
- Pendiente: conservarlo si sigue siendo válido o exigir nueva selección. No se ha probado esta transición en la referencia.

### C05. Disponibilidad y concurrencia

- Dados horarios, excepciones, bloqueos, duración y capacidad, cuando se muestran horas, entonces solo se ofrecen inicios compatibles con esas condiciones.
- Dado que otro cliente ocupa la última capacidad antes de confirmar, cuando se intenta reservar ese hueco, entonces se informa del conflicto y se permite seleccionar otro sin crear una duplicidad.
- Pendiente: confirmación manual o automática, ocupación por reservas pendientes, margen, recursos y asignación de profesional.

### C06. Errores recuperables

- Dado un fallo al consultar catálogo o huecos, cuando aparece el error, entonces el cliente puede reintentar y no confunde fallo de conexión con ausencia de servicios o disponibilidad.
- Pendiente: conservar formulario tras fallo y tratamiento de envíos de resultado incierto, sin volver a crear la cita.

### C07. Estimación coherente y precio final

- Dada una tarifa por intervalo, cuando se presenta en distintos pasos, entonces se conserva el significado de mínimo, máximo y suplementos.
- Pendiente: quién puede ajustar el importe final, si hace falta motivo y cómo se comunica al cliente. Registrar un importe no equivale a emitir una factura.

### C08. Confirmación y calendario

- Dada una reserva creada, cuando se consulta su confirmación autorizada, entonces se ve el resumen y, si se acuerda incluirlo, se puede descargar para el calendario con fecha, duración y zona horaria correctas.
- Pendiente: prioridad MVP, protección del enlace, cambios/cancelaciones y avisos. Descargar un archivo no asegura sincronización posterior con la cita.

### C09. Privacidad de notas

- Dada una nota interna sobre cliente o mascota, cuando el cliente consulta la reserva, entonces la nota interna no se expone en la confirmación, calendario ni comunicaciones públicas.
- Pendiente: separar observaciones aportadas por el cliente de notas internas y definir permisos del personal.

### C10. Contacto y presentación

- Dado un número de WhatsApp configurado, cuando se pulsa contactar, entonces se abre una conversación con el negocio y un mensaje editable, sin enviarlo automáticamente.
- Dado un formulario o estado vacío, cuando se incorporan detalles caninos, entonces se mantiene legibilidad, uso por teclado y una alternativa al movimiento decorativo.
- Pendiente: contenido, idiomas y diseños concretos. No se ha realizado auditoría de accesibilidad de la referencia.

## 7. Preguntas nuevas o afinadas

1. ¿Qué extras elige el cliente y cuáles solo puede valorar la peluquera al ver al animal?
2. ¿Podrán reservarse uñas u otros servicios pequeños sin un servicio principal?
3. ¿Cada variante tarifaria necesita su propia duración? ¿Los extras añaden tiempo y requieren un margen adicional?
4. ¿Cuál es la alternativa cuando el cliente desconoce peso, raza o manto, o cuando no hay una regla aplicable?
5. ¿Hasta qué punto puede alterarse manualmente una cita y quién autoriza excepciones de precio u horario?
6. ¿Una cita ocupa un peluquero concreto, un puesto o varios recursos? ¿Quién hace la asignación?
7. ¿Queremos calendario personal, vista de lista, idiomas adicionales o las métricas añadidas de esta referencia? Son candidatos, no compromisos.
8. Excluida la facturación del MVP, ¿se registrarán importes finales y cobros, o solo estimaciones de servicios? ¿Qué indicadores económicos, si alguno, se mostrarán?
9. ¿Qué información pública sobre el negocio necesita la primera entrega además de reservar: dirección, servicios, fotos, contacto y horarios?

## 8. Fuentes y trazabilidad

Páginas consultadas:

- Inicio: https://lenygroomer.es/
- Reserva: https://lenygroomer.es/reservar
- Entrada administrativa pública: https://lenygroomer.es/admin

Recursos públicos que sustentan los hallazgos (nombres versionados observados el día de revisión):

| Evidencia | Recurso |
| --- | --- |
| Pasos y filtros del asistente | https://lenygroomer.es/assets/reservar-BaJIOBoQ.js |
| Confirmación y calendario | https://lenygroomer.es/assets/confirmacion-Be0gWdWy.js |
| Etiquetas de tarifas y estados | https://lenygroomer.es/assets/labels-ZXtNRduH.js |
| Navegación administrativa y control de acceso declarado | https://lenygroomer.es/assets/_admin-D6FCPEp5.js |
| Panel | https://lenygroomer.es/assets/_admin.admin.index-VklWECNv.js |
| Agenda | https://lenygroomer.es/assets/_admin.admin.agenda-D6syObmu.js |
| Alta manual y edición | https://lenygroomer.es/assets/NewBookingModal-DIcfl3zs.js y https://lenygroomer.es/assets/BookingDetailModal-B27qKLgu.js |
| Clientes | https://lenygroomer.es/assets/_admin.admin.clientes-BtWsEwqx.js |
| Catálogo | https://lenygroomer.es/assets/_admin.admin.catalogo-DFDEPwmH.js |
| Horarios | https://lenygroomer.es/assets/_admin.admin.disponibilidad-BgnWfr3_.js |
| Ajustes y puestos | https://lenygroomer.es/assets/_admin.admin.configuracion-CKeiHbeN.js |
| Portada y WhatsApp | https://lenygroomer.es/assets/index-8nsu9cjl.js |
| Textos por idioma y rutas declaradas | https://lenygroomer.es/assets/index-BfJ1V1wC.js |

Las copias de trabajo y recursos visuales descargados se encuentran en `tmp/referencia-leny/`; son material de investigación, no dependencias ni activos reutilizables del producto. Los recursos remotos pueden cambiar de nombre con cada despliegue. Este informe describe la versión revisada, no una garantía sobre versiones futuras.
