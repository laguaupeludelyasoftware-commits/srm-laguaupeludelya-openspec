## 1. Acceso al panel

- [x] 1.1 Añadir la pantalla de inicio de sesión en una ruta propia y retirar los accesos al panel de la navegación pública.
- [x] 1.2 Conectar la autenticación de la dueña y comprobar los permisos en las rutas y operaciones de gestión.
- [x] 1.3 Permitir que la dueña cambie su contraseña indicando la actual y confirmando la nueva.
- [x] 1.4 Mantener el menú visible durante la navegación y mostrar los destinos en una fila con desplazamiento horizontal en móvil.

## 2. Landing y configuración

- [x] 2.1 Revisar los textos visibles para identificar a Nazaret como dueña y conservar las referencias a Lya que correspondan a la marca y a su historia.
- [x] 2.2 Publicar los datos iniciales de contacto y añadir su edición desde el panel.
- [x] 2.3 Gestionar los servicios base persistidos y aplicar precios, duraciones y publicación al flujo público de reserva.
- [x] 2.4 Definir las reglas de variantes y extras y completar su gestión para las nuevas reservas.
  - Se configuran por servicio las condiciones de las variantes, su prioridad, precio fijo u orientativo y duración. Los extras suman precio y tiempo. La API calcula los huecos y guarda los valores al confirmar. El panel permite cargar un ejemplo editable y desactivado.
- [x] 2.5 Guardar y publicar el horario semanal de atención, incluidos turnos partidos. Verificado de punta a punta con H2.

## 3. Agenda, fichas y contacto

- [x] 3.1 Abrir la agenda en vista semanal y dibujar la escala horaria y las tarjetas según inicio y duración. Verificado en escritorio, móvil e iPad emulado.
- [x] 3.2 Completar la edición de clientes y mascotas, mostrar el historial de citas y enlazar ambas fichas desde la agenda.
- [x] 3.3 Incorporar el acceso directo a WhatsApp y definir e implementar el envío manual de recordatorios.
  - La sección pública de contacto también abre WhatsApp con el teléfono publicado por el negocio.
- [x] 3.4 Verificar y completar el flujo de reserva manual y acordar su relación con los límites de reserva de clientes pendientes de validación.
  - La prueba de integración confirma que la cita manual se guarda en la agenda, aparece en Mis citas y se aplica al límite de las reservas online.
- [x] 3.5 Aplicar la misma escala a la vista diaria y conservar el resumen mensual.
- [x] 3.6 Mostrar el detalle de cita a la derecha en ordenador y tablet y a pantalla completa en móvil.

## 4. Cuenta de cliente y reservas reales

- [x] 4.1 Conectar el registro, el inicio de sesión y el perfil de cliente a la API con la verificación pendiente.
- [x] 4.2 Guardar las mascotas vinculadas a la cuenta y permitir su edición desde Mi espacio y el directorio de Nazaret.
- [x] 4.3 Exigir sesión en `/reservar`, conservar el servicio elegido y limitar el asistente de demostración al panel privado.
- [x] 4.4 Incorporar el envío y la verificación del correo. Definir caducidad y reenvío.
  - El registro público envía por Resend un enlace de un solo uso, válido durante 24 horas. La pantalla de espera permite reenviar el enlace y retoma el servicio seleccionado al detectar la verificación. El alta desde el panel utiliza un código de seis dígitos, válido durante 10 minutos, para establecer la primera contraseña.
- [x] 4.5 Conectar la disponibilidad y las citas a la API con los tramos comerciales, el catálogo y las mascotas reales. Aplicar los permisos y la política de reservas acordada.
  - La API exige correo verificado para las nuevas reservas online. Aplica una cita futura activa si la validación presencial está pendiente y hasta cinco tras la validación, entre todas las mascotas de la cuenta. Las solicitudes pendientes de aprobación cuentan para ambos límites.
  - Las citas manuales activas y online comparten agenda y capacidad y se incluyen en el límite de nuevas reservas online. Cada cita conserva el plazo de cancelación vigente al confirmarla.

## 5. Recordatorios automáticos por WhatsApp

- [ ] 5.1 Configurar el número emisor y la plantilla de recordatorio en WhatsApp Business Platform. Recoger y guardar el teléfono y la aceptación del cliente para recibir avisos de su cita.
  - Mi espacio ya guarda el teléfono y la aceptación. Pendiente configurar el número emisor, el token y la plantilla aprobada en Meta.
- [x] 5.2 Permitir a Nazaret configurar la antelación. Programar el recordatorio para citas confirmadas, excluir las canceladas, adaptar la programación a cambios de fecha y evitar entregas duplicadas.
- [ ] 5.3 Registrar los estados y fallos de envío y verificar el recorrido con un destinatario de prueba antes de activarlo en producción.
  - Se guardan el resultado y la referencia de cada solicitud a Meta y se muestran en el panel. Pendientes la prueba con el emisor real y la confirmación de entrega mediante webhook.

## 6. Ajustes de uso del panel operativo

- [x] 6.1 Calcular el recuento y la duración de citas confirmadas del periodo visible y retirar el aviso de prototipo en el panel operativo.
- [x] 6.2 Integrar las vistas de servicios, extras y ajustes por mascota en el catálogo de gestión.
- [x] 6.3 Mostrar el resumen semanal, las próximas excepciones y las reglas de reserva con editores por día o ajuste. Web `49307f6`.
- [x] 6.4 Unificar el estilo y el manejo por teclado de los selectores de citas, fichas de mascotas y ajustes por mascota.
- [x] 6.5 Paginar los listados de clientes y servicios en servidor y buscar clientes desde el directorio y «Nueva cita».
- [x] 6.6 Archivar fichas y servicios con confirmación y conservar el historial. Verificar los bloqueos por citas activas e igualas dependientes.
- [x] 6.7 Mostrar la paginación y sus totales encima y debajo del directorio y del catálogo, también en listados de una página. Alinear los botones en móvil y separar los controles de las tarjetas de servicios.
- [x] 6.8 Permitir editar y buscar alias internos y mostrar el alias junto al nombre habitual en gestión. Verificar que la API de la cuenta del cliente no expone el alias.
- [x] 6.9 Simplificar las cabeceras, separar el botón de acceso del campo de contraseña y compactar el formulario de cambio de contraseña.

## Avance del 4 de diciembre de 2026

| Área | Resultado | Commits |
|---|---|---|
| Contraseña de gestión | Cambio en tres pasos con un campo visible y un indicador de progreso. En escritorio, el formulario aprovecha todo el ancho y los pasos quedan a la izquierda. | Web `2ca6a75`, `98c6e64` |
| Clientes y mascotas | Las tarjetas distinguen el alias con una etiqueta y muestran el nombre registrado debajo. La ficha agrupa Guardar y Eliminar, dispone de un panel de mascotas y vuelve al directorio tras borrar la ficha. | Web `e8f83e2`, `48523a3` |
| Alta desde el panel | La ficha nace validada presencialmente. El primer acceso usa un código por correo para establecer la contraseña y conserva mascotas y citas. | API `e504e58`, web `32c5992` |
| Registro público | Verificación por enlace y pantalla de espera. La API impide las reservas hasta verificar el correo. | API `b23c28d`, web `73f22d8`, `8fd4619` |
| Capacidad de reserva | El máximo es de una cita futura activa antes de la validación presencial y cinco después. La sexta se rechaza. Cancelar una cita libera una plaza. | API `5ea2fb0`, web `8fd4619` |

La última revisión pasó 33 pruebas de backend, 18 de navegador en móvil y escritorio y la compilación web. Se confirmó manualmente la llegada del correo de registro y el primer acceso de una cuenta creada en el panel. Queda por comprobar en Railway la versión con la pantalla de espera y el nuevo límite.


[Seguimiento transversal y pendientes del 16/12/2026](../unificar-reservas-y-gestion-de-clientes/avance-implementacion.md)
