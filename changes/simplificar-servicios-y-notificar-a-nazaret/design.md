## Context

Esta propuesta sustituye, en caso de conflicto con ajustar-servicios-y-reservas, configurar-catalogo-para-calculo-de-tarifas y gestion-nazaret, la referencia a otro servicio para mantenimiento, la aprobación forzosa por iguala, las excepciones por perro y el precio base supletorio.

## Goals / Non-Goals

Una sola ficha y un solo recorrido de reserva. Avisos internos para la dueña. Quedan fuera suscripciones, cobros recurrentes y nuevos envíos externos.

## Decisions

- Guardar tipo, plazo y segundo importe en el catálogo existente. Resolver en servidor tarifa, continuidad y extras en ese orden. Usar fechas locales de Madrid. Mostrar estimación hasta elegir día y volver a comprobar al guardar. Conservar tarifa, motivo e importe en la cita.
- Propuesta para reservas anticipadas sin asistencia acreditada entre medias: mostrar el descuento como condicionado y revisar al registrar asistencia o ausencia. No subir automáticamente un importe confirmado. Mantener el precio pactado ante cambios de catálogo.
- Obtener pendientes de los estados reales de citas y cuentas, incluidos los anteriores al despliegue. Identificar cada tarea por tipo y entidad. Guardar lectura por dueña y evento. Actualizar al abrir el panel, recuperar el foco y terminar acciones. Verificar permisos también en los enlaces.

## Risks / Trade-offs

Inventariar servicios sin tarifas y relaciones de mantenimiento antes de migrar. Reutilizar tarifas compatibles y conservar identificadores e historial. Revisar con Nazaret las equivalencias dudosas y precios ausentes antes de activar el cambio. Conservar una copia reversible y comprobar que las citas existentes mantienen importe, duración y estado. Retirar las reglas antiguas solo después de verificar la migración.

## Decisiones de implementación

La elección Normal o Iguala se hace al crear la ficha. Las tarifas se añaden desde «Tarifas por mascota» al guardarla. En una iguala, la duración se comparte entre sus dos precios. Los importes de los extras quedan incluidos en los dos totales de la reserva. Se guarda también el plazo para calcular el precio al cambiar la fecha aunque se edite o retire la tarifa.

Una cita anticipada sin asistencia acreditada usa inicialmente la tarifa de inicio. Al registrar asistencia, se revisan las citas siguientes de esa mascota e iguala. Solo se aplica automáticamente una rebaja. Una ausencia no renueva el plazo. Al mover la cita, la dueña ve el nuevo total y el servidor vuelve a comprobarlo antes de guardar. Las citas anteriores a V60 conservan las condiciones originales porque carecen de ambos totales.

La campana muestra tareas actuales y las 100 actividades más recientes. Se actualiza al abrir, al recuperar el foco y cada 30 segundos, además de tras validar o resolver una solicitud. La actividad comienza con las reservas web creadas desde V60. Los pendientes incluyen los anteriores. El contador solo suma tareas. Abrir una actividad registra su lectura para esa cuenta de gestión.

## Compatibilidad con las propuestas anteriores

Al consolidar, prevalecen los escenarios de esta propuesta sobre «Mantenimiento por mascota», «Solicitudes y ocupación de agenda», las excepciones por perro y la opción de precio base. Los campos históricos se conservan para facilitar la transición. Las relaciones de mantenimiento antiguas no participan en el presupuesto. La validación presencial y la verificación de correo siguen siendo independientes.
