# Alcance del MVP y operación inicial

Fecha: 17/11/2026.
Estado: decisiones del usuario durante descubrimiento; no implementadas. Complementa [arquitectura](decisiones-arquitectura.md) y [acceso de clientes](decisiones-acceso-clientes.md).

## Operación y capacidad

- En el MVP trabajará una única profesional: la propia dueña.
- La gestión de personal queda fuera del MVP. La arquitectura deberá permitir incorporar profesionales en el futuro sin asumir que esa ampliación está implementada. El rol STAFF permanece como dirección futura, no como módulo de personal exigido para la primera entrega.
- Inicialmente se atenderán perros y gatos. Las especies admitidas serán configurables por la dueña, con coherencia entre catálogo, mascotas y reserva.
- Se podrán usar datos ficticios para desarrollar y demostrar la aplicación. Deben identificarse como ejemplos, ser reemplazables y no convertirse en tarifas, horarios o información comercial definitiva.
- Tener una profesional no determina por sí solo si puede atender animales simultáneamente. Duraciones, solapamientos, descansos y márgenes siguen pendientes.

## Panel de gestión

La primera entrega debe proporcionar una gestión cómoda y completa para las operaciones acordadas; no se limitará a un panel de demostración. La configuración debe expresarse mediante formularios comprensibles, validaciones y feedback claro, sin exigir editar código.

Incluye:

- Agenda en vista semanal por defecto, con escala a la izquierda, marcas diferenciadas para horas y medias horas y tarjetas alineadas con el inicio y la duración de la cita. Las vistas diaria y mensual constan en el encargo inicial.
- Gestión de reservas y creación manual de citas, clientes y mascotas.
- Consulta y edición de fichas de clientes y mascotas, con notas internas y datos como peso, edad y enfermedades. Desde la agenda se podrá abrir cada ficha y desde la de la mascota consultar sus citas anteriores.
- Acceso directo a WhatsApp y envío manual de recordatorios de citas.
- Visualización y registro del historial de tratamientos realizados a cada mascota. Diferenciar una cita reservada del tratamiento efectivamente realizado; los campos del registro siguen pendientes.
- Validación presencial de clientes y gestión de la restricción inicial de reservas.
- Configuración del catálogo, especies admitidas, precios, duraciones y demás elementos reservables.
- Configuración de horarios, descansos, excepciones, cierres y bloqueos conforme al alcance solicitado inicialmente.

El usuario solicita que gran parte de la aplicación sea configurable. Esta intención no implica un constructor genérico de pantallas ni hace configurables automáticamente todas las reglas: los controles concretos se definirán por funcionalidad.

## Catálogo, mascotas y tarifas

- El catálogo inicial y sus tarifas serán configurables por la dueña, no fijados en código.
- La especie, el peso y el pelaje son datos relevantes para elegibilidad, precio y duración. Las reglas exactas y prioridades siguen abiertas.
- El comportamiento del animal podrá registrarse como dato opcional; no será obligatorio para reservar. Su uso en cálculos o restricciones no se ha definido.
- Falta acordar si peso y pelaje son siempre obligatorios y qué alternativa ofrecer cuando el cliente los desconozca.
- El modelo de datos deberá distinguir lo necesario para reservar de la información útil que la dueña puede completar después.
- Continúan pendientes los criterios de mantenimiento, extras, intervalos de peso y tratamiento de cambios de tarifa sobre reservas existentes.

## Confirmación y rechazo de reservas

- Las reservas se confirmarán automáticamente cuando sean válidas y exista disponibilidad.
- La dueña podrá rechazar posteriormente cualquier reserva, indicando una explicación que el cliente podrá consultar.
- Esa explicación será información visible para el cliente y deberá mantenerse separada de las notas internas.
- El rechazo por el negocio debe distinguirse de la cancelación del cliente y de la no presentación. El modelo concreto de estados y cómo libera capacidad se detallarán en la propuesta de reservas.
- El canal de aviso del rechazo, la política sobre citas pasadas y la conservación del historial de cambios siguen pendientes.

## Landing y contenido

Prioridad de dispositivos confirmada por el usuario: la gran mayoría de clientes accederán desde móvil y la dueña utilizará un iPad. La adaptación móvil y tablet es requisito de la primera entrega, en vertical y horizontal, conservando el diseño de escritorio valorado positivamente. Formularios, agenda y gestión deben ser utilizables con pantalla táctil; no basta con reducir el tamaño de la versión de PC.

El usuario solicita una landing con contenido, no únicamente un botón hacia el formulario. Debe conservar la dirección visual coqueta y cuidada acordada y servir de entrada al recorrido de reserva.

Nazaret es la dueña. Lya es su antigua perra y la inspiración del nombre y diseño de La Guaupelu de Lya. La navegación pública prescindirá de accesos al panel de gestión, que tendrá una ruta propia de autenticación.

Actualmente hay poco material visual. Existe una referencia de logotipo en los archivos facilitados; el usuario podrá aportar o confirmar el activo definitivo. Podrán prepararse contenidos e imágenes provisionales claramente identificados para revisión. No se inventarán como hechos una dirección, horarios reales, credenciales, testimonios ni fotografías del negocio.

La landing mostrará el teléfono `746044453` y la dirección `C/ Dionisio Acedo n.º 6`. Nazaret podrá editar ambos datos desde su panel. Los demás textos, imágenes y la estrategia de indexación siguen pendientes de concretar.

El comportamiento acordado el 18/11/2026 se detalla en la [especificación de gestión de Nazaret](changes/gestion-nazaret/specs/gestion-duena/spec.md).

## Cancelaciones y reintentos: reglas aprobadas

El usuario aprueba la política de reintentos y establece una antelación mínima inicial de 8 horas, ajustable por la dueña desde el panel.

- Para un cliente pendiente de validación, tras la primera cancelación voluntaria en plazo podrá volver a reservar; tras la segunda necesitará revisión de la dueña para una nueva reserva.
- Cancelar exactamente con 8 horas de antelación cumple el plazo inicial. Cuando la dueña cambie la configuración, se utilizará el umbral configurado conforme a la política de aplicación a citas existentes que se defina.
- Un rechazo o cancelación por el negocio no consumirá esos intentos y permitirá volver a reservar si no hay otra restricción.
- La cancelación fuera de plazo requerirá revisión manual para una nueva reserva inicial. El sistema permitirá comunicar que no se asistirá aunque haya pasado el plazo.
- Mantener la regla ya acordada: una no presentación requiere intervención de la dueña.
- Mostrar las condiciones y los intentos restantes antes de reservar o cancelar, con acceso al contacto del negocio cuando haga falta revisión.

### Visibilidad para la dueña

- La configuración de reservas mostrará la política inicial y permitirá editar la antelación mínima, con valor inicial de 8 horas. El número de cancelaciones se mantiene como regla aprobada; no se ha acordado que sea configurable.
- La ficha del cliente mostrará su validación presencial, cancelaciones computables, posibilidad de volver a reservar y motivo por el que requiere revisión.
- El detalle de la cita distinguirá cancelación en plazo, fuera de plazo, rechazo/cancelación por el negocio y no presentación, sin confundir estas causas.
- La dueña podrá localizar los clientes que necesitan revisión mediante una lista o filtro visible en el panel; la presentación concreta se definirá en diseño.

Siguen pendientes el tratamiento de reprogramaciones, posibles restablecimientos del contador y la aplicación de cambios de antelación a citas existentes. Las reservas manuales creadas por la dueña requieren definir su relación con este límite. La política para clientes ya validados debe concretarse por separado; el límite de reintentos descrito es el de validación inicial.

## Fuera del MVP y cuestiones abiertas

- Gestión de varios empleados: fuera del MVP, preservando la posibilidad de ampliación.
- Facturación: fuera del MVP conforme a la decisión anterior.
- Cobros, indicadores económicos, WhatsApp automático y acceso técnico DEVELOPER: sin alcance de entrega cerrado.
- Pendientes principales: duración/capacidad, catálogo de demostración y reglas tarifarias, datos obligatorios, casos pendientes de cancelación/reprogramación, detalle de permisos OWNER/USER_APP y registro de tratamientos.

No se han generado todavía propuestas de implementación ni escenarios de aceptación completos. Esta definición no equivale a autorizar la implementación.
