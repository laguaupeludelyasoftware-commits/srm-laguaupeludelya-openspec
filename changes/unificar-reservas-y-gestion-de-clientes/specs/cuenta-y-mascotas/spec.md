## ADDED Requirements

### Requirement: Una cuenta por cliente

El sistema SHALL exigir el mismo nombre, correo, teléfono, DNI o NIE válido y primera mascota en el registro web, el alta desde Clientes y el alta durante una reserva manual. Solo el cliente establece su contraseña.

#### Scenario: Documento duplicado

- **WHEN** se intenta repetir un DNI o NIE normalizado, incluso con distinto correo, espacios, minúsculas o altas simultáneas
- **THEN** la base de datos garantiza unicidad y la aplicación evita la segunda cuenta y cualquier mascota huérfana. Informa del conflicto sin atribuirlo erróneamente al correo ni exponer datos de terceros.

#### Scenario: Primera entrada tras varias visitas

- **GIVEN** Nazaret creó una cuenta y registró varios servicios para dos mascotas antes de su primer acceso
- **WHEN** el titular introduce su correo, acredita el código de activación y establece su contraseña
- **THEN** entra en la misma cuenta con los datos, mascotas, historial completo y próximas citas sin registrarse de nuevo. El acceso posterior utiliza su contraseña habitual.
- **AND** si nunca accede, Nazaret sigue gestionando esa misma cuenta. No existe un directorio separado de fichas presenciales.

### Requirement: Nacimiento obligatorio

El sistema SHALL exigir fecha de nacimiento exacta u orientativa y calcular la edad a partir de ella en todos los canales, incluida la edición por gestión.

#### Scenario: Fecha desconocida o inválida

- **WHEN** se desconoce el día exacto
- **THEN** se permite una fecha orientativa marcada como aproximada. Se rechazan fechas vacías, imposibles o futuras en interfaz y API.
- **AND** al consultar la mascota se ve la edad actualizada y se conserva la precisión al editar otros datos.

### Requirement: Catálogo común y cálculo de tarifa

El sistema SHALL compartir búsqueda, alias, variedades, filtrado por especie y validaciones en registro, perfil, alta y edición por gestión, reserva manual y configuración de tarifas.

#### Scenario: Selección en cualquier formulario

- **WHEN** se busca una raza por nombre o alias de perro o gato
- **THEN** se ofrecen las mismas coincidencias por especie. Cambiar de especie limpia selecciones incompatibles. Se distinguen carga, error con reintento y ausencia de resultados.
- **AND** para la mascota se ofrecen Mestizo, Otra raza y Desconocida. En una tarifa general se permite dejar la raza vacía.

#### Scenario: Recalcular tras editar una mascota

- **WHEN** se modifican raza, peso o manto y se consulta un servicio en ambos canales bajo las mismas condiciones
- **THEN** se actualizan tarifa, precio, duración y disponibilidad sin reutilizar resultados previos. Si se exige tarifa compatible y falta, se explica cómo contactar con la peluquería y se impide confirmar con un importe arbitrario.
