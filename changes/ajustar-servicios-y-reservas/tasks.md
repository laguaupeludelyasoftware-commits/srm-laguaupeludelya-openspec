## 1. Configuración y presupuesto

- [x] 1.1 Preparar una matriz de carga revisable del PDF y el cuestionario. Contrastar los cuatro ejemplos, los límites de peso y las filas ambiguas. Véase [Matriz de tarifas iniciales](matriz-tarifas.md).
- [x] 1.2 Extender el catálogo y su API con modalidades de reserva, reglas y tiempos editables. Preservar servicios, mascotas y citas existentes durante la migración.
- [x] 1.3 Compartir cálculo de presupuesto, minutos y disponibilidad en alta online y manual. Incorporar precios por raza y por peso y manto, declaración de nudos y comprobación de cambios del presupuesto al guardar.

## 2. Solicitudes y mantenimiento

- [x] 2.1 Incorporar solicitudes pendientes, aviso en el panel y aprobación, rechazo y cancelación. Hacer que la ocupación del hueco sea atómica y respete las políticas de agenda.
- [x] 2.2 Gestionar autorización de stripping, duración individual, elegibilidad para iguala y excepción por falta de hueco.

## 3. Landing, reserva y gestión

- [x] 3.1 Mostrar los servicios publicados y la acción que corresponda. Incorporar identificación de la mascota, presupuesto orientativo, casilla de nudos y estado de la solicitud.
- [x] 3.2 Permitir editar la configuración desde el catálogo y gestionar autorizaciones, igualas y solicitudes desde el panel de Nazaret.

## 4. Verificación

- [ ] 4.1 Verificar tarifas iniciales, ejemplos y límites, casos sin raza ni manto, nudos, mantenimiento y preservación de citas tras editar precios.
  - Los ejemplos y límites se contrastaron en la matriz y se probó el cálculo de nudos y mantenimiento con datos locales. Falta comprobar los importes configurados en el catálogo que Nazaret publique.
- [x] 4.2 Verificar concurrencia de reservas, aprobación y liberación del hueco, permisos y recorridos de cliente y gestión en móvil y escritorio.
  - Maven verifica la ocupación simultánea, la cancelación, el permiso de aprobación, la autorización individual de stripping y la excepción de iguala. Playwright verifica catálogo, landing, reserva y edición de la autorización en móvil y escritorio.

## 5. Horarios de reserva online

- [x] 5.1 Aplicar inicios en punto y a y media y permitir que la cita termine justo al cierre. Verificar los casos acordados y la validación al guardar.
  - La API verificó los huecos de las 18:00 y las 12:30 para citas de 90 minutos, el rechazo fuera de la cuadrícula y el rechazo al superar el cierre por un minuto. El intervalo y la última hora configurables se aplican desde gestión. Commits de API `7435da9` y web `cd116e7`.


[Seguimiento transversal y pendientes del 16/12/2026](../unificar-reservas-y-gestion-de-clientes/avance-implementacion.md)
