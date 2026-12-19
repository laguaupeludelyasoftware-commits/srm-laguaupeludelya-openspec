## ADDED Requirements

### Requirement: Alta de un servicio
El catálogo SHALL ofrecer «Servicio normal» e «Iguala» al pulsar «Nuevo servicio». Ambos comparten ficha, listado, edición, extras, agenda y reserva.

#### Scenario: Configurar una iguala
- **WHEN** Nazaret elige Iguala
- **THEN** configura el plazo máximo en días (35 por defecto) y para cada tarifa un precio inicial y otro frecuente inferior, sin vincular otro servicio ni duplicar la oferta

#### Scenario: Servicio normal
- **WHEN** elige Servicio normal
- **THEN** configura tarifas habituales sin campos de continuidad ni casillas de coincidencia obligatoria o autorización individual

### Requirement: Tarifa compatible obligatoria
El sistema SHALL exigir una tarifa publicada compatible con la mascota en ambos tipos de servicio, tanto en web como en gestión, sin recurrir al precio base.

#### Scenario: Mascota sin tarifa
- **WHEN** se conocen servicio y mascota y ninguna tarifa coincide según las reglas de especie, peso, manto o raza
- **THEN** la web detiene la reserva antes de elegir hora, explica el motivo y ofrece «Llamar a la peluquería» mediante tel con el teléfono configurado del local
- **AND** la API impide crear la cita sin coincidencia

### Requirement: Continuidad por mascota e iguala
El sistema SHALL calcular el precio según la última asistencia anterior de la misma mascota a la misma iguala y la fecha elegida, sumando después los extras una sola vez.

#### Scenario: Inicio y renovación
- **WHEN** la tarifa es de 40 € y 30 € con plazo de 35 días
- **THEN** la primera sesión cuesta 40 €, a los 35 días desde una asistencia cuesta 30 € y a los 36 vuelve a 40 €
- **AND** una asistencia tras la interrupción inicia otro plazo y el presupuesto explica el precio aplicado

#### Scenario: Cambio de fecha
- **WHEN** una reprogramación supera el plazo
- **THEN** se presenta el nuevo cálculo antes de confirmar, sin contar cancelaciones, ausencias, reservas futuras, otras mascotas ni otros servicios

### Requirement: Modalidad única por servicio y especie
El sistema SHALL aplicar la modalidad configurada para perro o gato sin autorizaciones individuales en ficha, formulario o API ni excepciones por tipo de servicio.

#### Scenario: Directa o con aprobación
- **WHEN** hay tarifa compatible y disponibilidad
- **THEN** la modalidad directa confirma incluso una iguala y la modalidad con aprobación ocupa el hueco pendiente de decisión en cada solicitud aunque exista una autorización antigua

#### Scenario: Contacto
- **WHEN** la especie tiene modalidad de llamada
- **THEN** se ofrece llamar al local sin crear solicitud ni bloquear agenda
