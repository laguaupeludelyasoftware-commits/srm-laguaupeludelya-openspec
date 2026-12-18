## Context

Acuerdo del 15 de diciembre de 2026. La especificación vigente de autoservicio, los cambios anteriores de alta presencial, activación, gestión, tarifas, excepciones y reprogramación describen distintas etapas. Para el trabajo pendiente prevalecen los escenarios de esta propuesta donde haya discrepancias. Mantener el resto de garantías, incluida la verificación de correo, la validación presencial y los límites de cuenta.

## Goals / Non-Goals

**Objetivos.** Una cuenta con todo su historial, una captura coherente de datos y un cálculo común para una sola profesional. Gestión conserva la edición exclusiva. Cada bloque lleva pruebas específicas.

**Fuera del alcance inmediato.** Implementar campañas de cumpleaños, gestionar empleados, aceptar contrarreservas, permitir excepciones manuales a la capacidad o realizar la auditoría exhaustiva antes de los cambios. La fecha aproximada sirve para estimar la edad y debe distinguirse de un cumpleaños confirmado.

## Decisions

1. Mantener un identificador de cuenta estable. Separar primera contraseña, verificación de correo y validación presencial. Auditar dependencias de CLIENT_PROFILE antes de retirar ese modelo. Usar una única validación de documento y un índice único en base de datos. El alta de cuenta y mascota es atómica.
2. Compartir los campos y validaciones de mascota entre registro, perfil, clientes y reserva manual. Usar referencias estables al catálogo o las opciones generales. Conservar los datos históricos pendientes de revisión y rechazar nuevas denominaciones libres. Una tarifa general admite raza vacía. La fecha civil de nacimiento sustituye la edad almacenada. Actualizar también la ficha de salud de gestión.
3. Derivar la disponibilidad del horario efectivo de Madrid. Restar bloqueos y ocupaciones, incluidas solicitudes pendientes. Generar candidatos desde la apertura de cada tramo y desde la liberación efectiva tras una cita. Aplicar antelación, preparación, duración y conflictos tanto al mostrar como al guardar. Excluir únicamente la cita movida al comprobar su nueva ubicación.
4. Recomendar primero los extremos de huecos válidos que eviten dividirlos. Mantener orden cronológico y destacar visualmente la recomendación. El objetivo es reducir la fragmentación sin prometer un óptimo de demanda futura.
5. Conservar precio y duración pactados al mover solo de hora. Al cambiar servicio, extras o nudos, recalcular y mostrar el resultado antes de confirmar. Revisar la vigencia de mantenimiento si cambia la fecha. Validar de nuevo cualquier duración manual. Guardar la cita y sus avisos pendientes en una operación atómica, con un identificador por cambio y canal.
6. Diferenciar el precio presupuestado del final y separar recomendaciones compartidas de notas privadas. La edición de una selección durante el asistente termina al confirmar la cita. Desde ese momento el cliente solo puede consultar o cancelar.
7. La persistencia opcional de gestión deberá ser revocable y respetar los permisos actuales. El mapa empleará coordenadas y dirección pública por separado. Elegir proveedor al implementar, evitando costes recurrentes innecesarios.

## Risks / Trade-offs

- Se declaran únicamente datos de servicios, sin clientes, reservas ni mascotas reales. Comprobar el entorno antes de migrar. Priorizar conservar catálogo y tarifas. Ningún borrado forma parte de esta propuesta.
- Las pruebas antiguas fijan los inicios online a :00 y :30. Sustituir solo esas expectativas, conservando el control de cierre exacto y concurrencia.
- La disponibilidad compartida se refiere a tiempo y capacidad. Mantener permisos por rol, límites de cuenta y condiciones comerciales de cada servicio.
- Distinguir envío pendiente, enviado y fallido. Un fallo del proveedor exige reintento sin duplicar la reserva ni revertir el cambio. El consentimiento de recordatorios no se presupone extensible a cualquier aviso.
- Validar al implementar los detalles de preparación entre turnos, redondeo de fechas aproximadas y tratamiento de cancelaciones tras un cambio tardío de Nazaret. No introducir penalizaciones nuevas por defecto.

## Migration Plan

Seguir el orden de tareas. Verificar los datos antes de cambiar restricciones, preservar referencias, probar en un entorno aislado y prever restauración antes de migrar. Sincronizar la especificación vigente solo tras implementar y validar. Reservar la revisión transversal completa para el final.
