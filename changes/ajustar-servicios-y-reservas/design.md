## Context

El catálogo ya publica servicios configurados por Nazaret y aplica una variante según los datos de la mascota. La API comparte presupuesto y disponibilidad entre reserva online y manual, y guarda el precio y los minutos aplicados.

## Goals / Non-Goals

**Goals**

- Ampliar el catálogo y la agenda existentes con las decisiones del cuestionario.
- Mantener un cálculo de presupuesto común y controlar los solapamientos al guardar una solicitud.

**Non-Goals**

- Reserva online para gatos, modalidades de corte elegibles y cobro automático de suplementos.

## Decisions

- Modelar publicación y modalidad de reserva como controles distintos. La modalidad puede ser directa, con aprobación o por contacto. Aplicar autorización individual de stripping con duración propia cuando esté vigente.
- Resolver primero la tarifa específica de raza aplicable al servicio y después las reglas de peso y manto. Conservar las horquillas de precio en el presupuesto. Usar el primer tiempo de las horquillas del PDF al cargar los minutos iniciales. Preparar una matriz revisable de tarifas antes de cargarla y resolver las filas ambiguas con los ejemplos confirmados o con Nazaret.
- Gestionar los nudos como una declaración propia del servicio, con minutos configurables y suplemento valorado en el local. Guardar la declaración en la cita.
- Reutilizar el control de disponibilidad para solicitudes pendientes y citas confirmadas. Guardar la solicitud y su ocupación de agenda en la misma transacción. Aprobar conserva la hora y rechazar o cancelar libera el hueco. Mostrar la solicitud como pendiente al cliente y avisar a Nazaret mediante su panel. El canal inicial de notificación es una decisión de diseño.
- Evaluar el mantenimiento a partir de la última visita realizada de la mascota. Para autorizar una excepción, Nazaret revisa la disponibilidad y confirma que el hueco elegido es el más cercano al cumplimiento del mes. La aplicación calcula el plazo y exige la confirmación expresa. La aprobación conserva las condiciones aplicadas a la cita.
- Mantener tarifa y duración guardadas en las citas existentes. Las migraciones preservarán el catálogo actual y las nuevas reglas se podrán publicar tras revisarlas.

## Risks / Trade-offs

- Las solicitudes pendientes ocupan capacidad hasta que se resuelven. La agenda y el panel deben hacer visible ese estado.
- La raza se valida contra el catálogo de la especie. Mestizo, Otra raza y Desconocida son opciones explícitas. Las tarifas admiten varias razas y mantos bajo una misma prioridad.
- Las cifras ambiguas del PDF requieren revisión antes de publicar la tarifa afectada.

## Configuración desde el panel

- Crear Baño, Baño y Arreglo y Baño y Corte por separado. Configurar precios, tiempos y ajustes por mascota y publicar cada servicio cuando esté listo. Para Baño y Arreglo y Baño y Corte, configurar inicialmente 30 minutos por nudos. Cero desactiva la casilla.
- Configurar stripping como servicio con aprobación. Para autorizar a perros habituales, habilitar las autorizaciones por perro en el catálogo y guardar sus minutos en la ficha de cada mascota.
- Vincular cada iguala a su servicio habitual y revisar su plazo, inicialmente de 35 días. Las solicitudes fuera de plazo permiten a Nazaret aprobar expresamente la excepción por falta de hueco.
- Configurar la peluquería felina con contacto previo. La agenda muestra un acceso a la siguiente solicitud pendiente mientras tenga una fecha futura.

## Horarios de reserva online

- Los inicios se ofrecen a las horas en punto y a y media del reloj, a partir de la apertura efectiva de cada tramo.
- Cada cita usa la duración real del presupuesto. Puede dejar tiempo libre antes o después, y puede terminar justo al cierre. Si la tarde abre a las 17:00 y está libre, se puede ofrecer un baño y corte a las 18:00. Si el tramo cierra a las 14:00, un baño y corte de 90 minutos puede empezar a las 12:30.
- La API comprueba el tramo y la ocupación tanto al listar como al guardar. El intervalo configurable y los límites de última cita se aplican a las operaciones desde el panel de gestión.

## Borrado de tarifas y citas guardadas

Las tarifas se eliminan del catálogo con confirmación en el panel. Las citas guardan sus condiciones al reservar, de modo que pueden conservarlas incluso tras un borrado o una nueva importación del catálogo. La migración 42 añade referencias históricas opcionales a la tarifa principal y a la tarifa habitual que determina la duración de una iguala. Estas referencias se conservan sin una clave foránea al catálogo. El borrado comparte el bloqueo que usan la edición de tarifas y la confirmación de reservas.

La revisión y edición de citas afectadas corresponde a una segunda fase. Las reservas nuevas se podrán localizar por identificador. Para las anteriores, el servicio y el nombre guardado solo permiten sugerir coincidencias para revisión manual. La importación recrea las tarifas con identificadores nuevos, por lo que un mismo nombre no implica continuidad de la referencia.

## Presupuesto en la reserva online

La tarifa y los extras tienen su propio paso para darles espacio y mantener la paginación junto al catálogo de servicios. El paso distingue el precio y la duración de la tarifa aplicada del total con extras. Cada extra se puede marcar o quitar desde toda su fila y muestra su coste y el tiempo que añade. El total y la duración se actualizan con el presupuesto devuelto por la API para reflejar los importes únicos y las horquillas. Tras elegir una hora disponible, «Continuar» abre el quinto paso con el resumen, desde el que se puede confirmar o volver al calendario.

Si el servicio admite su precio base y no hay una tarifa por mascota aplicable, la falta de raza y manto no impide reservar. El cliente puede elegir los extras habilitados. Cuando tampoco hay extras ni aviso de nudos, el formulario muestra el precio base y la duración directamente en el calendario.
