## ADDED Requirements

### Requirement: Alta de ficha presencial desde la agenda
La gestión SHALL permitir a Nazaret guardar una ficha presencial y su primera mascota desde Nueva cita. La ficha SHALL quedar disponible para reservas manuales y carecer de acceso web.

#### Scenario: Cliente nuevo por teléfono
- **WHEN** Nazaret guarda una nueva ficha con el nombre del cliente y los datos válidos de la mascota
- **THEN** el formulario selecciona ambos registros y permite guardar la cita en un hueco disponible.

#### Scenario: Datos de mascota no válidos
- **WHEN** la API rechaza los datos de la primera mascota
- **THEN** no queda una ficha presencial a medio crear.

#### Scenario: Mascota nueva para un cliente existente
- **WHEN** Nazaret añade una mascota desde la reserva manual
- **THEN** la mascota queda vinculada al cliente seleccionado y se puede usar en la cita.
