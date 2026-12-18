## ADDED Requirements

### Requirement: Publicación y modalidad de los servicios
El sistema SHALL permitir a Nazaret editar la publicación, el contenido, las tarifas, las duraciones y la modalidad de reserva de cada servicio desde su panel.

#### Scenario: Oferta inicial
- **WHEN** el cliente consulta los servicios publicados
- **THEN** puede reservar directamente baño, baño y arreglo, baño y corte y corte de uñas suelto cuando estén habilitados
- **AND** Baño y Corte se ofrece como una única opción y los servicios felinos indican que contacte con Nazaret

#### Scenario: Tarifas independientes de Baño y Baño y Arreglo
- **WHEN** Nazaret configura Baño y Baño y Arreglo
- **THEN** cada servicio tiene publicación, tarifas, reglas por mascota y duraciones propias
- **AND** un ajuste en uno de los servicios afecta únicamente a ese servicio

### Requirement: Búsqueda y eliminación de tarifas por mascota
El sistema SHALL permitir a Nazaret buscar y eliminar tarifas publicadas o desactivadas desde las tarifas por mascota del servicio.

#### Scenario: Buscar en el listado del servicio
- **WHEN** Nazaret escribe en el buscador
- **THEN** el listado se filtra por nombre, especie, raza, manto, tramo de peso o estado, sin distinguir mayúsculas ni tildes
- **AND** buscar por cualquiera de las razas, variedades o mantos de una misma tarifa devuelve una sola fila con todas las selecciones
- **AND** cada resultado muestra sus condiciones, precio o rango, duración aplicable, prioridad y estado

#### Scenario: Confirmar el borrado
- **WHEN** Nazaret elige eliminar una tarifa
- **THEN** el panel solicita confirmación y explica el efecto sobre las nuevas reservas y las citas guardadas
- **AND** al confirmar se elimina exclusivamente la tarifa seleccionada del servicio correspondiente

#### Scenario: Presupuestar después de borrar una tarifa
- **WHEN** se solicita un nuevo presupuesto para una mascota que antes coincidía con la tarifa eliminada
- **THEN** se aplica la tarifa publicada compatible según las reglas vigentes
- **AND** si ninguna coincide, se usa el precio y la duración base cuando el servicio lo permite o se impide reservar si exige una tarifa compatible

### Requirement: Búsqueda de servicios en el catálogo de gestión
El sistema SHALL permitir a Nazaret buscar por nombre o descripción en todo el catálogo de servicios desde el panel.

#### Scenario: Filtrar un catálogo paginado
- **WHEN** Nazaret cambia el texto del buscador
- **THEN** el panel vuelve a la primera página y muestra las coincidencias entre los servicios publicados y desactivados, sin distinguir mayúsculas ni tildes
- **AND** el total y los controles de paginación se calculan sobre los resultados de la búsqueda

### Requirement: Presupuesto y tiempo según la mascota
El sistema SHALL mostrar el precio o la horquilla orientativa y el tiempo antes de confirmar. Las tarifas, horquillas, tiempos y reglas SHALL ser editables por Nazaret. La configuración inicial SHALL seguir el cuestionario y las tarifas validadas del PDF.

#### Scenario: Tarifa por raza y por peso
- **WHEN** se calcula el presupuesto para una raza con precio específico
- **THEN** la tarifa de raza cubre todas sus variedades salvo que coincida una regla más específica para la variedad de la mascota
- **AND** si ninguna tarifa de raza o categoría especial coincide, se buscan las reglas generales compatibles con la especie, el peso y el manto

#### Scenario: Datos desconocidos
- **WHEN** el cliente desconoce tanto la raza como el manto y el servicio o su servicio habitual exige una tarifa compatible
- **THEN** se le indica que contacte con Nazaret antes de reservar

#### Scenario: Servicio con precio base
- **WHEN** la mascota no tiene una tarifa aplicable y el servicio admite el precio base
- **THEN** la reserva usa el precio y la duración base y permite añadir los extras disponibles
- **AND** si el cliente desconoce la raza y el manto, puede reservar con esas mismas condiciones

#### Scenario: Tramos y corte de uñas
- **WHEN** se aplican las tarifas iniciales
- **THEN** 10, 25 y 40 kg pertenecen al tramo que empieza en ese peso
- **AND** el corte de uñas suelto dura 10 minutos y cuesta 5 € hasta menos de 10 kg o 10 € a partir de 10 kg

#### Scenario: Tiempo y nudos
- **WHEN** el cliente marca que su perro tiene nudos en Baño y Arreglo o Baño y Corte
- **THEN** se añade el incremento configurado de tiempo, inicialmente 30 minutos, y se informa del posible suplemento valorado en el local
- **AND** el importe del suplemento queda a valoración de Nazaret y los tiempos iniciales usan el mínimo de las horquillas sin sumar margen entre citas

### Requirement: Tarifa, extras y presupuesto en la reserva online
El sistema SHALL presentar la tarifa aplicada, los extras opcionales y el total orientativo en un paso propio entre el catálogo de servicios y la selección de fecha y hora.

#### Scenario: Seleccionar o quitar un extra
- **WHEN** la persona que reserva consulta o cambia los extras
- **THEN** cada extra muestra su precio, el tiempo que añade si corresponde y si está seleccionado
- **AND** se indica que el presupuesto se está recalculando hasta que se reciben el importe o rango y la duración actualizados
- **AND** la tarifa aplicada muestra sus condiciones por separado de los importes y tiempos añadidos

#### Scenario: Avisar de nudos
- **WHEN** el cliente activa el aviso de nudos
- **THEN** se muestra el tiempo adicional y se indica que Nazaret valorará en el local si corresponde un suplemento

### Requirement: Horas de inicio y cierre de la reserva online
El sistema SHALL ofrecer y aceptar inicios online a las horas en punto y a y media del reloj cuando la duración presupuestada quepa completa en un tramo libre del horario efectivo. El final puede coincidir con el cierre del tramo.

#### Scenario: Tiempo libre antes de la cita
- **WHEN** la tarde está libre desde las 17:00 y el servicio cabe a partir de las 18:00
- **THEN** la reserva online ofrece las 18:00 aunque quede una hora libre antes

#### Scenario: Fin del servicio al cierre
- **WHEN** un tramo libre cierra a las 14:00
- **THEN** las 12:30 son válidas para un servicio de 90 minutos
- **AND** las 12:30 se descartan si la duración presupuestada supera los 90 minutos

### Requirement: Solicitudes y ocupación de agenda
El sistema SHALL avisar a Nazaret de las solicitudes online de stripping e iguala. El hueco SHALL quedar ocupado mientras se decide.

#### Scenario: Resolución de una solicitud
- **WHEN** Nazaret aprueba, rechaza o cancela una solicitud
- **THEN** la aprobación confirma la cita en el hueco reservado y el rechazo o la cancelación lo libera
- **AND** el cliente puede consultar el estado de su solicitud

#### Scenario: Stripping autorizado
- **WHEN** Nazaret autoriza la reserva directa de stripping para un perro habitual y le asigna una duración
- **THEN** ese perro puede reservar directamente con la duración asignada

### Requirement: Mantenimiento por mascota
El sistema SHALL permitir a Nazaret controlar la tarifa de mantenimiento por mascota. El tiempo SHALL coincidir con el del servicio normal.

#### Scenario: Acceso y plazo inicial
- **WHEN** se solicita mantenimiento
- **THEN** la primera visita se cobra a tarifa normal y el mantenimiento se puede aplicar tras una visita realizada dentro de los 35 días anteriores
- **AND** para respetar la tarifa fuera de plazo, Nazaret comprueba en la agenda que faltaban huecos en plazo y que la cita corresponde al hueco disponible más cercano al cumplimiento del mes. El sistema exige que confirme expresamente la excepción

#### Scenario: Tarifa inicial del Bichón Maltés
- **WHEN** se aplica la iguala inicial de baño y corte a un Bichón Maltés elegible
- **THEN** el precio es 28 € y la duración es la del servicio normal, inicialmente 90 minutos

### Requirement: Conservación de las condiciones de la cita
El sistema SHALL calcular las nuevas reservas con la configuración vigente y guardar las condiciones aplicadas. Los cambios de catálogo SHALL afectar a las nuevas reservas. Los ajustes a citas confirmadas SHALL ser explícitos por cita.

#### Scenario: Cambio de tarifa
- **WHEN** Nazaret cambia el precio mientras hay citas confirmadas
- **THEN** las nuevas reservas usan la tarifa vigente y las citas confirmadas conservan su importe salvo ajuste explícito

#### Scenario: Eliminar una tarifa aplicada a una cita
- **WHEN** Nazaret elimina una tarifa ya aplicada a una cita, incluida una pendiente de aprobación
- **THEN** la cita conserva su estado, horario, duración, nombre de tarifa e importe o rango guardado
- **AND** el borrado no cancela citas ni genera avisos por correo

#### Scenario: Conservar la referencia histórica en las nuevas reservas
- **WHEN** se guarda una nueva reserva con una tarifa por mascota
- **THEN** se guarda el identificador de la tarifa aplicada y, en una iguala, el de la tarifa habitual si determina su duración
- **AND** los identificadores se conservan tras borrar la tarifa y quedan vacíos en las citas anteriores a esta funcionalidad
