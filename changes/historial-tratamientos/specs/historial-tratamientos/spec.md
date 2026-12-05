## ADDED Requirements

### Requirement: Registro del tratamiento de una visita realizada
Nazaret SHALL poder guardar el trabajo realizado, los cambios respecto a lo reservado y observaciones para la próxima visita. El tratamiento SHALL estar disponible en la ficha de la mascota y restringido al acceso de gestión.

#### Scenario: Cerrar una visita
- **WHEN** Nazaret registra la asistencia y completa el tratamiento
- **THEN** la cita queda realizada y la ficha muestra por separado el servicio reservado y el trabajo realizado.

#### Scenario: Completar un tratamiento más tarde
- **WHEN** Nazaret abre una cita realizada sin tratamiento o corrige el que ya tiene
- **THEN** puede guardar el trabajo y la ficha muestra el contenido actualizado.

#### Scenario: Cita sin asistencia
- **WHEN** se intenta guardar el tratamiento de una cita futura, cancelada o no presentada
- **THEN** la API rechaza la operación.
