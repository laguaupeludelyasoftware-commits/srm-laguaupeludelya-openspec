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

### Requirement: Presupuesto y tiempo según la mascota
El sistema SHALL mostrar el precio o la horquilla orientativa y el tiempo antes de confirmar. Las tarifas, horquillas, tiempos y reglas SHALL ser editables por Nazaret. La configuración inicial SHALL seguir el cuestionario y las tarifas validadas del PDF.

#### Scenario: Tarifa por raza y por peso
- **WHEN** se calcula el presupuesto para una raza con precio específico
- **THEN** se aplica su tarifa con independencia de si el ejemplar es toy o estándar
- **AND** para mestizos y razas sin tarifa específica, se aplica la regla de peso y manto correspondiente

#### Scenario: Datos desconocidos
- **WHEN** el cliente desconoce tanto la raza como el manto
- **THEN** se le indica que contacte con Nazaret antes de reservar

#### Scenario: Tramos y corte de uñas
- **WHEN** se aplican las tarifas iniciales
- **THEN** 10, 25 y 40 kg pertenecen al tramo que empieza en ese peso
- **AND** el corte de uñas suelto dura 10 minutos y cuesta 5 € hasta menos de 10 kg o 10 € a partir de 10 kg

#### Scenario: Tiempo y nudos
- **WHEN** el cliente marca que su perro tiene nudos en Baño y Arreglo o Baño y Corte
- **THEN** se añade el incremento configurado de tiempo, inicialmente 30 minutos, y se informa del posible suplemento valorado en el local
- **AND** el importe del suplemento queda a valoración de Nazaret y los tiempos iniciales usan el mínimo de las horquillas sin sumar margen entre citas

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
