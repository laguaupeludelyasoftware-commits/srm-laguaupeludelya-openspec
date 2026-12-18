## ADDED Requirements

### Requirement: Recordar dispositivo solo en gestión

El sistema SHALL ofrecer únicamente en el acceso de Nazaret la opción voluntaria de recordar el dispositivo durante 30 días.

#### Scenario: Presentar el acceso de gestión

- **WHEN** Nazaret abre el formulario de acceso
- **THEN** la casilla muestra únicamente «Recordar en este dispositivo» y el botón «Entrar» queda debajo en cualquier ancho de pantalla.

#### Scenario: Reabrir el navegador

- **WHEN** Nazaret marcó la opción y vuelve dentro del plazo con sesión válida y permisos vigentes
- **THEN** recupera el acceso sin guardar su contraseña. Cerrar sesión, revocar el acceso, cambiar credenciales o agotar el plazo obliga a identificarse de nuevo.
- **AND** sin marcar la opción se mantiene la sesión temporal. Los clientes carecen de esta opción y deben identificarse al iniciar una nueva sesión.

### Requirement: Mapa del negocio

La gestión SHALL permitir buscar una dirección, seleccionar y desplazar un marcador y previsualizar la ubicación sin exigir Google Maps ni un proveedor concreto.

#### Scenario: Ajustar la entrada del local

- **WHEN** Nazaret desplaza el marcador y guarda
- **THEN** se conservan las coordenadas independientemente del texto de dirección y tanto el mapa público como Cómo llegar utilizan el mismo destino. Cancelar conserva la ubicación anterior.
