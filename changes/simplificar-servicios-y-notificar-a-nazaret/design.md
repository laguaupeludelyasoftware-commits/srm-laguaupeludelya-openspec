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
