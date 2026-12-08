## ADDED Requirements

### Requirement: Catálogo propio y administrable

El sistema SHALL almacenar los valores de cálculo configurables en un catálogo propio y compartir sus referencias entre las fichas, el panel y el motor de reservas.

#### Scenario: Gestionar una entrada
- **WHEN** Nazaret añade o edita una especie, raza, variedad, manto u opción de peso dentro de los límites admitidos
- **THEN** el panel valida sus relaciones y publica la opción en los selectores correspondientes
- **AND** renombrar una entrada o editar sus alias conserva su identificador y las relaciones existentes.

#### Scenario: Retirar o eliminar referencias
- **WHEN** Nazaret retira una entrada utilizada por fichas o tarifas
- **THEN** el panel muestra sus usos y, al confirmar, la excluye de nuevas selecciones
- **AND** las fichas y tarifas que ya la usan conservan la referencia hasta una reasignación explícita. El borrado definitivo solo se permite para entradas sin referencias.

### Requirement: Selección guiada de los datos de la mascota

El sistema SHALL mostrar opciones válidas para los datos de cálculo en el registro, la ficha y las altas desde gestión. Los selectores y la API SHALL validar las dependencias entre sus valores.

#### Scenario: Buscar y seleccionar raza
- **WHEN** el cliente o Nazaret abre el selector de raza tras elegir una especie
- **THEN** aparece primero Mestizo / cruce, las razas se ordenan alfabéticamente en español y se puede buscar por etiqueta o alias sin distinguir tildes ni mayúsculas
- **AND** No lo sé y Otra raza permanecen disponibles si no hay resultados. Solo se guarda una opción confirmada y una nota de Otra raza puede quedar disponible para revisión.

#### Scenario: Seleccionar variedad, manto y peso
- **WHEN** el cliente o Nazaret completa la ficha
- **THEN** la variedad se ofrece cuando corresponda a la raza y las opciones de manto corresponden a la especie
- **AND** el peso se elige de valores numéricos permitidos y buscables, conservando el valor exacto para calcular el tramo
- **AND** si cambia la especie o la raza, el formulario solicita revisar las selecciones dependientes que hayan quedado invalidadas.

#### Scenario: Usar el selector en diferentes dispositivos
- **WHEN** el cliente o Nazaret usa un selector de lista extensa
- **THEN** puede buscar, elegir y volver al formulario con teclado o controles táctiles y el estado de selección y los resultados se pueden leer con tecnología de asistencia.

### Requirement: Configuración verificable del cálculo

El panel SHALL permitir a Nazaret configurar las condiciones que afectan al precio y tiempo con los mismos valores permitidos que ve el cliente y validar sus efectos al publicar.

#### Scenario: Encontrar la regla aplicable
- **WHEN** se simula o se calcula un presupuesto con especie, raza, variedad si corresponde, manto y peso
- **THEN** el motor aplica la regla específica compatible antes que Cualquier raza y usa la prioridad configurada entre reglas del mismo nivel
- **AND** Cualquier raza incluye Mestizo / cruce, No lo sé y Otra raza. El editor permite seleccionar varias razas o categorías especiales y usa las opciones configuradas para los límites de peso
- **AND** los tramos incluyen el límite inferior y excluyen el superior. Si falta una regla compatible, usa el precio base si el servicio lo permite o explica por qué requiere revisión.

#### Scenario: Revisar el resultado antes de publicar
- **WHEN** Nazaret prueba un caso o edita una regla que coincide con otra existente
- **THEN** el panel muestra qué regla se aplicaría, su precio o rango, su duración y los ajustes que correspondan por extras, nudos, iguala o autorización
- **AND** identifica solapamientos, casos sin cobertura y cambios de resultado respecto a la configuración vigente para que se puedan revisar antes de publicar.

### Requirement: Carga inicial verificable para perros y gatos

El sistema SHALL incluir una carga inicial versionada y reproducible de datos reales para ambas especies, con trazabilidad de fuentes y verificación frente al tarifario del negocio.

#### Scenario: Revisar la cobertura de las fuentes
- **WHEN** se prepara una versión de la carga
- **THEN** se registra cada entrada de los registros oficiales seleccionados como incorporada, unificada, excluida o pendiente, con su fuente, fecha de consulta, referencia y justificación cuando proceda
- **AND** se entregan los recuentos por fuente y especie, incluyendo razas, variedades, alias y discrepancias. Las opciones de peso, grupos de manto y condiciones comerciales se contrastan con el tarifario aprobado de la peluquería y con los estándares cuando aporten evidencia relevante.

#### Scenario: Validar el tarifario vigente antes de activar la carga
- **WHEN** se comprueba la carga contra las fichas y las reglas actuales
- **THEN** se revisa cada etiqueta del tarifario local y se entrega un informe de equivalencias, datos pendientes y diferencias de presupuesto o disponibilidad por servicio
- **AND** ninguna regla con equivalencia dudosa ni cambio de resultado pendiente de aprobación se migra automáticamente al nuevo cálculo.

#### Scenario: Repetir la importación y preservar datos
- **WHEN** se repite la carga o se incorpora una nueva versión de sus datos
- **THEN** se mantienen los identificadores, las personalizaciones de Nazaret y las referencias históricas
- **AND** las citas guardadas conservan precio, duración y hora, y las fichas sin equivalencia inequívoca conservan su valor original hasta su revisión.
