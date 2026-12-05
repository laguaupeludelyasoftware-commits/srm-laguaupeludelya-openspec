# Registro, roles y validación inicial de clientes

Fecha: 17/11/2026.
Estado: decisiones del descubrimiento y actualización de lo implementado el 21/11/2026. Complementa las decisiones de arquitectura. La [spec de autoservicio](specs/autoservicio-clientes/spec.md) recoge el comportamiento vigente.

## Decisiones aplicadas el 21/11/2026

| Decisión | Motivo |
| --- | --- |
| Mostrar «Iniciar sesión» al visitante y un avatar con iniciales al cliente. Dentro del menú se muestran su nombre, correo, perfil, citas y cierre de sesión. | La cabecera indica de forma visible si la sesión está activa. El perfil centraliza mascotas y recordatorios, por lo que se retiraron esos accesos duplicados del avatar. |
| Abrir «Mis citas» desde el avatar y separar el listado del formulario «Solicitar cita». Tras confirmar, abrir el listado. | Las citas existentes se pueden localizar sin recorrer el formulario, incluida la reserva recién confirmada. |
| Integrar la primera ficha de mascota como paso previo al formulario de reserva y seleccionar la ficha recién creada. | La especie determina qué servicios se pueden mostrar. El cliente completa el dato necesario en el mismo recorrido y puede continuar con el servicio elegido si es compatible. |
| Presentar los huecos de la agenda en un calendario semanal y comprobarlos de nuevo en el servidor al confirmar. | La duración del servicio y sus extras debe caber en el horario de atención sin solapar otra cita. Otra persona puede ocupar el hueco entre la pantalla y la confirmación. |
| Explicar el límite de una cita futura en «Solicitar cita» a las cuentas pendientes y dirigir a «Mis citas» si ya tienen una. La API comunica el estado de validación presencial y devuelve el código de conflicto correspondiente. | El límite protege la agenda frente al abuso mientras se comprueba la cuenta en persona. Un mensaje específico explica el motivo y permite gestionar la cita existente. |

Para los cambios posteriores de comportamiento, actualizar la spec aplicable y registrar el motivo en el documento de decisiones o de diseño correspondiente, con la fecha y la verificación realizada cuando proceda.

## Registro y acceso

En la primera fase se puede crear una cuenta, iniciar sesión y reservar sin verificar el correo, también en producción. La cuenta conserva la verificación pendiente en la base de datos. El envío y la comprobación del correo se incorporarán en la tarea 4.4. El registro por sí solo tampoco vincula al cliente con una ficha existente.

- Para reservar online será obligatorio tener cuenta e iniciar sesión.
- El acceso público a `/reservar` pide iniciar sesión y ofrece crear una cuenta. Si se llega desde un servicio de la landing, se conserva la selección. El asistente de demostración queda dentro del panel de gestión.
- Se ofrecerá registro propio mediante formulario, correo y contraseña. Google y otros proveedores de acceso quedan fuera de la solución acordada.
- La verificación se añadirá después de conectar las reservas reales. El formato del enlace o código, su caducidad, reenvíos y límites se definirán en la tarea 4.4.
- El registro público asignará exclusivamente `USER_APP`; no permitirá elegir roles de gestión.
- La presentación del negocio y sus servicios podrá consultarse sin cuenta. Esto no determina todavía si la consulta de disponibilidad será pública.

## Roles

| Identificador interno | Presentación en interfaz | Responsabilidad general |
| --- | --- | --- |
| `OWNER` | Dueña | Gestión completa del negocio y del personal. |
| `STAFF` | Personal | Gestión operativa conforme a los permisos que se definan. |
| `USER_APP` | Cliente | Acceso a sus propios datos, mascotas y reservas. |
| `DEVELOPER` | Desarrollador | Acceso técnico limitado, pendiente de concretar. |

En Spring Security se utilizará la convención `ROLE_OWNER`, `ROLE_STAFF`, `ROLE_USER_APP` y `ROLE_DEVELOPER`. `USER_APP` sustituye al nombre propuesto `CUSTOMER`; el `USER` del arquetipo tampoco es el nombre final acordado.

La matriz de permisos por operación sigue pendiente. Tener un rol no sustituye comprobar la titularidad del recurso: un cliente no podrá acceder a mascotas ni reservas de otro cliente. El frontend adaptará las acciones visibles, pero la autorización efectiva se aplicará en el backend.

En Mi espacio, una cuenta autenticada puede añadir, consultar y editar sus mascotas. El backend obtiene la cuenta del token y guarda la relación con la mascota en la base de datos. El formulario recoge nombre, especie, peso aproximado, raza, pelaje y notas. El rol `OWNER` accede desde el directorio de clientes registrados a las mismas fichas y puede añadir o editar sus mascotas. Las citas reales se gestionan desde el flujo de reserva autenticado.

El rol técnico no garantiza aislamiento de pruebas en producción. El acceso de desarrollador no autoriza a alterar citas reales ni comunicaciones sin restricciones. La propuesta de un entorno de pruebas independiente y cualquier eventual aislamiento de datos de prueba siguen pendientes de concretar; no se ha aprobado un modo de pruebas dentro de producción.

## Tres dimensiones separadas

Se mantendrán independientes:

1. Rol y permisos de la cuenta.
2. Verificación del correo.
3. Validación del cliente por parte de la dueña tras su asistencia presencial.

Verificar un correo no valida presencialmente al cliente. La validación presencial tampoco verifica por sí sola el control del correo. Una restricción de nuevas reservas no debe impedir por sí misma consultar o cancelar una cita existente dentro de las reglas permitidas.

## Restricción inicial de reservas

- Una cuenta con sesión, pendiente de validación presencial, podrá tener una única cita futura activa entre todas sus mascotas.
- El límite no es de una reserva para toda la vida de la cuenta. Tras la primera cancelación voluntaria en plazo podrá volver a reservar; tras la segunda necesitará revisión de la dueña. El plazo inicial es de al menos 8 horas antes de la cita, ajustable por la dueña. Cancelar fuera de plazo requiere revisión; un rechazo o cancelación por el negocio no consume intentos. Véase la política y visibilidad en el panel en [Alcance del MVP](alcance-mvp.md).
- Si el cliente no se presenta, necesitará intervención de la dueña para volver a reservar.
- La dueña podrá marcar la asistencia y validar al cliente desde su panel en una misma acción, manteniendo asistencia y validación como datos distintos. Se registrará quién valida y cuándo.
- Tras la validación presencial, una cuenta puede mantener hasta cinco citas futuras activas. Cuentan las confirmadas y las pendientes de aprobación, entre todas sus mascotas.
- El backend deberá garantizar el límite incluso ante solicitudes simultáneas. No bastará con deshabilitar botones en el frontend.
- Si se ofrece reprogramación, deberá sustituir la cita anterior sin dejar dos huecos ocupados; aún no se ha acordado el alcance de esa función.

La restricción reduce el abuso por cuenta, pero no garantiza impedir que una persona cree varias cuentas. Las medidas adicionales contra automatización y sus umbrales se diseñarán sin presentar la verificación de correo como prueba de identidad presencial.

## Alta manual por la dueña

- La dueña podrá crear clientes con la validación presencial inicial ya aprobada.
- El cliente recibirá una invitación para verificar su correo y establecer su contraseña. La dueña no necesitará elegir ni conocer la contraseña.
- La ficha del cliente y su cuenta de acceso se mantendrán separadas, permitiendo gestionar clientes presenciales sin obligarles a activar el acceso web.
- La vinculación con fichas existentes deberá evitar duplicados y asociaciones sin acreditar. Introducir un correo o teléfono no bastará por sí solo para apropiarse de una ficha.

## Reglas pendientes antes de implementar

Actualización: [Alcance del MVP](alcance-mvp.md) confirma reservas automáticas, rechazo posterior por la dueña con motivo consultable y política de reintentos aprobada, visible en el panel. La gestión de personal queda fuera de la primera entrega.

- Tratamiento de reprogramaciones, restablecimiento de intentos, reservas manuales y cambios del plazo sobre citas existentes; política posterior a la validación presencial.
- Procedimiento de rehabilitación tras no presentación y posibles bloqueos explícitos de cuenta.
- Si la validación se mantiene, puede retirarse o requiere nuevas comprobaciones en algún supuesto.
- Campos obligatorios del registro, recuperación de contraseña y cambio de correo.
- Invitaciones, verificación de correo, envío de mensajes y vinculación con clientes existentes.
- Matriz de permisos, asignación de roles, acceso inicial de la dueña y alcance de `DEVELOPER`.
- Duración y renovación de sesiones, cierre, revocación y gestión de claves RSA.

Las decisiones pendientes se trasladarán a escenarios verificables cuando se acuerde su implementación.
