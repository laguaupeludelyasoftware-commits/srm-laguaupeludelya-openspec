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

#### Scenario: Editar mantos y pesos por especie
- **WHEN** Nazaret abre «Mantos y pesos» y elige Perro o Gato
- **THEN** el panel separa el intervalo de peso de la lista de mantos. Alinea mínimo, máximo e incremento en una fila cuando hay espacio y los apila en pantallas estrechas
- **AND** permite escribir un manto por línea y avisa antes de retirar opciones al guardar. Las fichas y tarifas guardadas conservan sus valores.

### Requirement: Selección guiada de los datos de la mascota

El sistema SHALL mostrar opciones válidas para los datos de cálculo en el registro, la ficha y las altas desde gestión. Los selectores y la API SHALL validar las dependencias entre sus valores.

#### Scenario: Buscar y seleccionar raza
- **WHEN** el cliente o Nazaret abre el selector de raza tras elegir una especie
- **THEN** el selector ofrece Mestizo, Otra raza y Desconocida, seguidas de las razas ordenadas alfabéticamente en español. Permite buscar por nombre, alias o variedad sin distinguir tildes ni mayúsculas
- **AND** la ficha requiere una raza del catálogo de la especie o una opción general. La variedad debe pertenecer a la raza elegida.

#### Scenario: Rechazar una raza inventada
- **WHEN** se introduce un nombre ajeno al catálogo y a las opciones generales en una ficha, una tarifa o una simulación
- **THEN** el formulario pide elegir una opción válida y la API rechaza también el envío sin identificador. Un alias sirve para buscar la raza que se guardará
- **AND** el campo vacío en la tarifa admite cualquier raza. En el simulador se usa la primera raza de la tarifa si la hay.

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
- **AND** Cualquier raza incluye Mestizo, Otra raza y Desconocida. El editor usa los límites de peso configurados por especie
- **AND** los tramos incluyen el límite inferior y excluyen el superior. Si falta una regla compatible, usa el precio base si el servicio lo permite o explica por qué requiere revisión.

#### Scenario: Resolver varias coincidencias
- **WHEN** más de una tarifa publicada cumple la especie, el peso, la raza y el manto de la mascota
- **THEN** prevalece la coincidencia con su variedad concreta. Una variedad de otra raza dentro de la misma tarifa no le da preferencia
- **AND** a igualdad de variedad se prefiere una sola raza frente a varias y estas frente a cualquier raza. A continuación se compara un manto frente a varios y estos frente a cualquier manto
- **AND** en el mismo nivel gana la prioridad numérica más alta. El simulador y las reservas utilizan el mismo orden.

#### Scenario: Revisar el resultado antes de publicar
- **WHEN** Nazaret prueba un caso o edita una regla que coincide con otra existente
- **THEN** el panel muestra qué regla se aplicaría, su precio o rango, su duración y los ajustes que correspondan por extras, nudos, iguala o autorización
- **AND** identifica solapamientos, casos sin cobertura y cambios de resultado respecto a la configuración vigente para que se puedan revisar antes de publicar.

### Requirement: Una tarifa para varias razas y mantos

El panel SHALL permitir crear y editar una única tarifa por servicio con hasta 50 selecciones de raza o variedad y hasta 60 mantos. Todas las combinaciones comparten nombre, precio o rango, duración aplicable, prioridad, límites de peso y estado de publicación.

#### Scenario: Combinar selecciones
- **WHEN** Nazaret elige tres razas y marca dos mantos en el desplegable
- **THEN** una sola tarifa cubre las seis combinaciones que cumplan las demás condiciones. Basta con una coincidencia en cada lista y una lista vacía deja ese criterio sin restringir
- **AND** el simulador compara un único borrador con la tarifa vigente y cada tarifa coincidente se muestra una sola vez.

#### Scenario: Editar las condiciones sin duplicar la tarifa
- **WHEN** Nazaret vuelve a abrir la tarifa
- **THEN** puede quitar individualmente las etiquetas de raza y variedad, añadir otras y marcar o desmarcar mantos. La última raza válida del buscador también se incluye al guardar
- **AND** cambiar de especie vacía ambas selecciones. Se rechazan mantos repetidos, selecciones duplicadas y combinar una raza completa con una variedad de esa misma raza
- **AND** guardar actualiza la misma tarifa y todas sus combinaciones para futuros cálculos. Las citas guardadas conservan sus condiciones.

#### Scenario: Conservar tarifas anteriores
- **WHEN** se habilita la selección múltiple en un catálogo existente
- **THEN** cada tarifa anterior conserva su identidad, prioridad y condiciones. Las tarifas independientes no se fusionan automáticamente
- **AND** el recuento de usos de razas y variedades incluye también las selecciones adicionales. Al eliminar la tarifa se eliminan sus asociaciones.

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
