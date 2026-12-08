## Context

El prototipo documenta una gestión de demostración y el alcance del MVP ya prevé citas manuales. Este cambio define el comportamiento del panel operativo de Nazaret.

## Estado de la implementación

Revisión del 18 de noviembre de 2026. Los recorridos verificados, las referencias de código y el alcance de la comprobación en Railway figuran en [Verificación](verification.md).

- La landing consulta el contacto y el catálogo publicados por la API. El frontend de Railway reenvía las peticiones por la red privada mediante `BACKEND_URL`. El backend conserva el origen público de la web en `APP_CORS_ALLOWED_ORIGINS` para los formularios que envían `Origin`.
- El contacto inicial es `746044453` y `C/ Dionisio Acedo n.º 6`. Nazaret edita el contacto y los servicios base, con precio, duración, especies y publicación. El catálogo inicial queda vacío hasta publicar servicios aprobados.
- Nazaret gestiona el horario comercial semanal desde Horarios y reservas. Se guardan uno o varios tramos por día, sin solapamientos. La landing los muestra junto al contacto. Sin tramos guardados, indica que el horario está pendiente de publicar. La agenda de demostración todavía utiliza su configuración local.
- La dueña entra en `/acceso-gestion`. El backend crea la primera cuenta `OWNER` con `APP_OWNER_PASSWORD` y usa `nazaret` como usuario predeterminado. El panel permite cambiar la contraseña con la actual y dos entradas de la nueva.
- El cliente puede registrarse e iniciar sesión con el correo pendiente de verificar. `Mi espacio` muestra el perfil y gestiona las mascotas vinculadas a la cuenta. Nazaret consulta el directorio de clientes registrados y añade o edita esas mismas mascotas. La API comprueba el rol y la pertenencia según el recorrido.
- `/reservar` exige una sesión y conserva el servicio seleccionado al iniciar sesión o registrarse. En esta fase, incluida producción, un cliente puede reservar con el correo pendiente. El asistente, la agenda y las citas de demostración quedan en las rutas privadas de demostración.
- La agenda abre en la semana actual. Día y semana comparten la escala horaria y Mes muestra el resumen por día. El detalle se abre a la derecha en ordenador y tablet y a pantalla completa en móvil. El menú del panel sigue visible durante la comprobación de sesión y los cuatro destinos caben en dos columnas en pantallas estrechas.
- La agenda principal consulta citas persistidas. Nazaret puede crear una cita eligiendo una cuenta del directorio, una de sus mascotas y un servicio activo para esa especie. La API calcula los huecos en hora de Madrid a partir de los tramos semanales, la duración del servicio y las citas existentes. La primera versión ofrece inicios cada 15 minutos desde la apertura de cada tramo y aplica una cita a la vez, sin margen adicional. Guarda el precio y la duración aplicados en el momento de crear la cita.
- Las citas online comparten disponibilidad y agenda con las manuales. Una cita manual activa también cuenta para el límite de una cita futura al reservar online. Nazaret puede registrar asistencia, validar al cliente, marcar no presentación y cancelar con motivo visible. El plazo de cancelación se guarda por cita y los cambios de configuración se aplican a nuevas reservas.
- Desde el detalle de una cita Nazaret puede abrir la ficha del cliente y la de la mascota. La ficha del cliente permite editar nombre, teléfono y notas internas. La de la mascota reúne sus datos básicos, edad aproximada en meses, observaciones de salud e historial de citas pasadas.
- La ficha permite abrir WhatsApp con el teléfono guardado. En las citas futuras confirmadas, Nazaret puede revisar un recordatorio con mascota, servicio, fecha y hora de Madrid, abrirlo en WhatsApp y enviarlo desde esa aplicación. Los teléfonos españoles escritos con nueve cifras se abren con el prefijo +34. Para otros países se conserva el prefijo internacional guardado.
- Cada servicio admite variantes configurables por especie, raza, tipo de manto y peso. Si coinciden varias, se aplica la publicada con prioridad numérica mayor. Cada servicio exige prioridades distintas y usa su tarifa base si no hay coincidencia. El peso mínimo se incluye y el máximo se excluye. La raza se compara ignorando mayúsculas, acentos y espacios repetidos.
- Una variante permite un importe único o una horquilla orientativa y una duración. Los extras suman su importe a ambos extremos y sus minutos a la duración. Disponibilidad y confirmación usan el mismo cálculo en el backend. La cita guarda la variante, los importes y la duración confirmados. El ejemplo del panel se carga en el formulario y se guarda desactivado salvo que Nazaret lo publique.
- Queda pendiente el envío y la verificación de correo.

## Goals / Non-Goals

- Dar acceso autenticado a la dueña y permitirle gestionar la oferta, la agenda y las fichas desde el iPad.
- Mantener en la landing los datos publicados desde la configuración del negocio.
- La programación automática de recordatorios queda pendiente de definición.

## Decisions

### Ajustes del panel operativo del 21/11/2026

- Las dos tarjetas de Mi agenda comparten las fechas de inicio y fin del calendario. El recuento y las horas usan las citas confirmadas para expresar la carga prevista de todo el periodo consultado. Durante la carga o un error se muestra un guion para evitar presentar un cero como resultado.
- Los servicios, extras y ajustes por mascota se editan en una vista de trabajo de Servicios y tarifas con una salida visible al catálogo. Al sustituir las tarjetas temporalmente, el formulario gana espacio en móvil y tablet y se evita superponer un diálogo sobre la lista.
- El catálogo de extras usa el mismo buscador visual que servicios y tarifas. El filtro por nombre se aplica sobre el catálogo ya cargado y se conserva al volver de la edición.
- Horarios y reservas muestra el resumen semanal, las próximas excepciones y las reglas de reserva. Cada día indica sus tramos o cierre. La edición abre solo el día, la excepción o las reglas seleccionadas.
- El aviso de datos de demostración se limita a las rutas que los usan. Así el panel operativo identifica correctamente los datos sobre los que está trabajando Nazaret.
- Se reutilizan los contratos actuales de agenda, catálogo y configuración. La suite del navegador comprueba las vistas y el guardado con respuestas controladas de la API.
- Los selectores de los formularios de gestión usan Radix Select, en consonancia con las primitivas Radix del panel. Así, el menú puede mantener el estilo del campo y distinguir la opción seleccionada en distintos navegadores, con manejo por teclado y espacio para listas largas en diálogos o pantallas pequeñas.
- En móvil, el menú de gestión se desplaza horizontalmente en una sola fila. Las cabeceras usan el nombre de la sección y los datos o acciones útiles para el contexto.
- El directorio y el catálogo muestran el total devuelto por la API y sitúan la misma paginación encima y debajo de las tarjetas. El listado y el selector de Nueva cita buscan por nombre, alias, teléfono o correo.
- El alias se guarda en `owner_alias` y se consulta en gestión. La agenda, la ficha, el directorio y el selector muestran el alias junto al nombre habitual si difieren. El nombre habitual sigue siendo el que aparece en Mi espacio.
- La pantalla de contraseña presenta la clave actual, la nueva y su confirmación en una tarjeta compacta con un único botón de guardado.

- Usar `/acceso-gestion` y aplicar la autorización del rol `OWNER` en el backend. La primera cuenta se crea cuando se configura la contraseña por variable privada y se guarda mediante BCrypt. El usuario es `nazaret` por defecto y se puede elegir otro en el primer arranque. El arranque conserva una cuenta de dueña existente.
- Usar el catálogo gestionado por Nazaret como fuente para la reserva pública y la configuración del negocio como fuente para el contacto de la landing.
- Guardar los servicios base nuevos desactivados hasta que Nazaret elija publicarlos. Mantener el identificador al editar o desactivar y guardar en cada cita el nombre, precio y duración aplicados al crearla.
- Abrir la agenda por defecto en la semana actual, de lunes a domingo. Compartir la cuadrícula en las vistas diaria y semanal, con un día por columna, escala a la izquierda y tarjetas ajustadas al inicio y duración. La escala permanece visible al desplazar la semana. La vista mensual conserva el resumen por día. Identificar cada ficha desde la reserva asociada y obtener el historial de la mascota a partir de sus citas.
- Ofrecer la apertura directa de WhatsApp y una acción manual de envío de recordatorio asociado a la cita. Quedan por concretar el canal del recordatorio y su texto.

## Risks / Trade-offs

- Conservar los datos de servicio, precio y duración acordados en las citas existentes cuando cambie el catálogo.
- La relación entre las citas manuales y el límite de reservas de clientes pendientes de validación sigue abierta en el alcance del MVP.
