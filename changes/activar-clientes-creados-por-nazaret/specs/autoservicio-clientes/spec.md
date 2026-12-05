## ADDED Requirements

### Requirement: Cuenta web creada por la dueña
El sistema SHALL crear una cuenta web pendiente de contraseña y validada presencialmente al guardar un alta manual con nombre y un correo que aún no esté registrado. El teléfono será opcional.

#### Scenario: Alta manual
- **WHEN** la dueña guarda una ficha con un correo nuevo
- **THEN** la cuenta conserva su identidad al activarse y puede acceder a sus mascotas, citas y reserva online.

#### Scenario: Correo ya usado
- **WHEN** la dueña intenta guardar una ficha con un correo ya registrado
- **THEN** el sistema informa del conflicto y conserva la ficha existente.

### Requirement: Entrada y primera contraseña
El sistema SHALL solicitar primero el correo. Para una cuenta activa, pedirá la contraseña. Para una cuenta pendiente, enviará un código de seis dígitos y solicitará el código y la primera contraseña. El código caduca a los diez minutos y admite cinco comprobaciones fallidas. La activación sin comprobar el correo estará disponible únicamente en pruebas locales autorizadas.

#### Scenario: Activación por correo
- **WHEN** la clienta introduce el código vigente y una primera contraseña válida
- **THEN** el sistema consume el código, da por verificado el correo y abre sesión sobre la ficha existente.

#### Scenario: Primer acceso de una cuenta manual
- **WHEN** la clienta introduce el correo de su cuenta pendiente y una primera contraseña válida en el entorno de pruebas habilitado
- **THEN** se activa la cuenta existente y se abre su sesión con la validación presencial ya concedida.

#### Scenario: Acceso posterior
- **WHEN** la clienta vuelve a entrar con el mismo correo
- **THEN** se solicita la contraseña existente y se utiliza el acceso habitual.

#### Scenario: Activación provisional deshabilitada
- **WHEN** se solicita establecer una contraseña por el recorrido provisional fuera del entorno habilitado
- **THEN** la cuenta sigue pendiente y no se abre sesión.
