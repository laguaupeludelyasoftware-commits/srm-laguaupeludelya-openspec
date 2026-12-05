## ADDED Requirements

### Requirement: Landing propia y navegación adaptable
El frontend SHALL presentar una landing con identidad propia, servicios, proceso de reserva y contacto pendiente, navegable en móvil y escritorio con movimiento reducido.

#### Scenario: Explorar la presentación
- **WHEN** una persona abre la raíz
- **THEN** puede consultar contenido y acceder al recorrido de reserva o al modo demostración sin información comercial falsa.

#### Scenario: Uso táctil y adaptación a iPad
- **WHEN** se abre en teléfono o tablet, en orientación vertical u horizontal
- **THEN** los formularios no requieren zoom, los controles principales permiten uso táctil, la página no desborda horizontalmente y la agenda/listados conservan acciones accesibles sin alterar la composición de escritorio.

### Requirement: Registro y cliente de demostración
El prototipo SHALL identificar las simulaciones, permitir registro sin guardar contraseñas, verificación simulada, alta de mascota y creación de cita usando catálogo y disponibilidad de ejemplo.

#### Scenario: Primera reserva
- **WHEN** un cliente de demostración con correo marcado como verificado elige mascota, servicio y hueco válido
- **THEN** se crea una cita confirmada y se muestra en su área y en la agenda de la dueña.

#### Scenario: Límite inicial y cancelación
- **WHEN** un cliente pendiente tiene una cita futura activa o requiere revisión
- **THEN** no puede crear otra cita y puede consultar el motivo; las cancelaciones aplican el umbral inicial de 8 horas y segunda cancelación requiere revisión.

### Requirement: Gestión demostrativa
El prototipo SHALL permitir a la dueña consultar agenda, buscar clientes, validar clientes, rechazar con motivo y registrar asistencia; editar servicios, horarios y antelación.

#### Scenario: Rechazo explicado
- **WHEN** la dueña rechaza una cita introduciendo motivo
- **THEN** el cliente ve ese motivo y no aumenta su contador de cancelaciones.

#### Scenario: Configuración visible
- **WHEN** la dueña cambia la antelación mínima o catálogo y guarda
- **THEN** los nuevos datos se conservan al recargar y se usan en el prototipo, con política visible en configuración y estado en ficha.

### Requirement: Datos locales y calidad
El frontend SHALL contener solo datos ficticios y persistir cambios locales de demostración, con opción de restablecimiento y documentación en español.

#### Scenario: Reiniciar el ejemplo
- **WHEN** se confirma restablecer la demostración
- **THEN** se recuperan los datos iniciales sin afectar archivos, API ni otros datos del navegador.
