## Context

La API pública ya entrega contacto, catálogo activo y horario. La portada conserva contenido editorial en el front. El backend aplica una cuadrícula fija y limita algunas modalidades por especie y canal.

## Goals / Non-Goals

- Dar a Nazaret control de los contenidos y datos comerciales que recibe el cliente desde un panel usable en iPad.
- Usar los datos publicados como fuente común para portada, presupuestos y disponibilidad.
- Mantener las reglas técnicas de validación y los mensajes de interfaz en la aplicación.

## Decisions

- Reutilizar la portada pública completa como vista editable de arriba abajo. Marcar los textos e imágenes editables con un lápiz y abrir el campo elegido en un panel lateral o una hoja inferior en móvil. Mostrar los metadatos en un botón al final. Las acciones públicas de la vista previa quedan inactivas. Conservar el guardado de borrador y la publicación explícita.
- Convertir el logotipo y la foto a WebP en el editor a partir de píxeles rasterizados. Aplicar un máximo de 1280 píxeles por lado y 256 KiB por imagen. El backend valida el contenedor y guarda los bytes en Base64 dentro del borrador y la versión publicada. La API pública entrega URLs y sirve los bytes de cada WebP por separado.
- Modelar el orden de servicios y los destacados explícitamente. Los números más bajos aparecen primero y los empates se ordenan por nombre. La portada agrupa los destacados delante del resto y, si no hay ninguno publicado, muestra el catálogo completo. Ampliar contacto con números independientes y una ubicación elegida para el mapa. Derivar los enlaces desde estos datos.
- Resolver en el backend la modalidad por servicio y especie, el canal de extras y el intervalo de inicio. Cada extra puede ofrecerse en gestión, por internet o en ambos canales para los servicios a los que está asignado. Las citas de gestión cuentan el intervalo desde la apertura de cada tramo y respetan las últimas horas configuradas. En la web, los inicios son en punto y a y media y la duración puede acabar justo al cierre. La autorización individual de stripping y las condiciones de iguala siguen aplicando según la spec de reservas.
- Mostrar los datos publicados de contacto en un resumen con edición aparte. Separar el estado y los intentos de recordatorios del teléfono de WhatsApp publicado.
- Presentar los extras en tarjetas con precio, minutos, publicación y canales. Al crear o editar un servicio, mostrar la vista previa de sus datos básicos y agrupar las opciones de reservas, publicación, extras, nudos e igualas.
- Exponer solo valores publicados a clientes. Usar el permiso de gestión existente para editar. Nginx incluye en el HTML inicial el título y la descripción publicados y conserva los valores iniciales cuando todavía no se han publicado metadatos.

## Risks / Trade-offs

- Una imagen inválida o una política incompatible debe devolver un error antes de publicar. Conservar la configuración vigente si falla el guardado.
- Cambiar la cuadrícula de gestión altera los huecos ofrecidos en el panel. Las citas existentes conservan hora, precio y duración, y siguen ocupando capacidad.

## Campos del panel y dónde se publican

| Pantalla de gestión | Campos | Superficies públicas |
| --- | --- | --- |
| Portada | Nombre público, logotipo, titular, introducción, frases de cuidado, presentación de servicios, filosofía, firma, textos de contacto, imágenes y textos alternativos | Portada, cabecera y nombre del negocio en reserva y cuenta |
| Portada | Título y descripción de página | HTML inicial y presentación de la portada |
| Servicios y tarifas | Nombre, descripción, publicación, orden, destacados, especies, modalidad por especie, precio base y reglas por mascota, duración, tiempo por nudos, iguala y extras por canal | Tarjetas de portada, selector de reserva, presupuesto y condiciones guardadas en la cuenta |
| Datos de la mascota | Autorización directa y duración individual | Modalidad y duración del presupuesto cuando corresponda a esa mascota |
| Horarios y reservas | Horario semanal, excepciones, intervalo y última hora de inicio para gestión, y plazo de cancelación | Horario en portada, huecos ofrecidos y condiciones de la cita |
| Contacto de la web | Teléfono de llamadas, número de WhatsApp, dirección y ubicación del mapa | Acciones de contacto e indicaciones en portada |

Los precios confirmados, el estado de cada cita y los huecos disponibles se obtienen de las reservas y de la configuración vigente. Los mensajes de la interfaz describen esos resultados.

## Migration Plan

Cargar los textos e imágenes actuales, replicar el teléfono en ambos canales y conservar la ubicación efectiva que muestra hoy el mapa. Mantener el orden actual, los primeros tres servicios destacados, el intervalo inicial de 15 minutos para gestión, el contacto previo para gatos y los extras solo manuales como configuración inicial. El panel se actualiza mediante despliegues incrementales sobre la instalación actual. Cada ajuste que afecte a datos guardados incluye la comprobación de esos datos.
