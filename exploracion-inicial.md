# La Guaupelu de Lya: exploración inicial

Estado: descubrimiento con decisiones de arquitectura y dirección visual acordadas el 17/11/2026. Las necesidades funcionales siguen pendientes de definición detallada; este documento no autoriza implementación.

## Fuentes

- Requisitos facilitados por la clienta, transcritos por el usuario en la conversación del 15/11/2026.
- `archivos_facilitados/Tarifas Estandarizadas de Peluquería Canina.pdf`: seis páginas revisadas mediante extracción de texto y renderizado.
- `archivos_facilitados/logotipo.jpeg`: revisado visualmente.
- Indicación del usuario: libertad para añadir pequeños detalles visuales relacionados con el negocio y los perros.

## Método y organización

OpenSpec 1.5.0 inicializado con integración Codex y esquema `spec-driven` en la raíz del proyecto. En Windows, `OpenSpec` y `openspec` corresponden a la misma carpeta; los archivos originales se conservan donde estaban.

La definición del MVP continúa en descubrimiento. Ya existe el cambio [prototipo-web-inicial](changes/prototipo-web-inicial/proposal.md), con propuesta, escenarios, diseño y tareas para el frontend local de demostración. No equivale a funcionalidad de producción ni a API integrada. Las dudas no se convertirán silenciosamente en requisitos. Las especificaciones principales describirán comportamiento implementado; los cambios vivirán en `changes/` hasta su sincronización y archivo.

## Necesidades expresadas por la clienta

| Área | Necesidad declarada |
| --- | --- |
| Reservas públicas | Servicios guiados por tamaño, peso, raza y manto; precio orientativo calculado desde tarifas configurables; identificación de clientes existentes y registro de nuevos; selección de mascota; disponibilidad y prevención de reservas duplicadas. |
| Horarios | Horarios distintos por día, excepciones por fecha, descansos, vacaciones, cierres y bloqueos por franja. |
| Comunicaciones | Confirmación por correo a cliente y negocio; recordatorios por correo o WhatsApp; botón de contacto por WhatsApp. |
| Agenda interna | Vistas diaria, semanal y mensual; creación y edición manual; movimiento, cancelación, bloqueos y asignación de profesional; posibilidad de varios peluqueros. |
| Estados | Pendiente, confirmada, presentada, no presentada y cancelada; modificación manual. |
| Clientes | Nombre, apellidos, teléfono, correo, dirección y DNI; citas pasadas y futuras; notas internas privadas. |
| Mascotas | Propietario, nombre, especie, raza, peso, tamaño, sexo, nacimiento y edad calculada cuando sea posible; alergias, salud, comportamiento, manejo y preferencias de acabado. |
| Servicios y tarifas | Crear, modificar, eliminar o desactivar servicios; precios por servicio y características del animal; catálogo compartido con el portal. |
| Facturas | PDF asociado a cliente y mascota; envío por correo y compartición por WhatsApp; historial. |
| Indicadores | Citas por día, semana y mes; facturación por esos periodos y evolución. |

Estas necesidades describen el alcance solicitado, pero todavía no fijan prioridades, reglas detalladas ni compromisos de entrega.

## Lo que aportan los archivos

Aclaración del usuario: el PDF es una referencia inicial, no una tarifa definitiva. La aplicación debe permitir configurar y modificar las tarifas para cubrir los criterios descritos por la clienta (servicio, raza, tamaño, peso y características del manto). No se deben fijar los precios ni las reglas del PDF en el código. Quedan pendientes el alcance concreto de esa configuración, la prioridad entre reglas coincidentes y el tratamiento de excepciones. Esta aclaración no confirma cómo se aplican cambios de tarifa a reservas existentes.

El PDF contiene baño y arreglo, baño y corte, baño y stripping, igualas/mantenimiento cada 3-4 semanas, y suplementos o servicios sueltos. El mantenimiento se condiciona a periodicidad y ausencia de nudos. Hay precios concretos por raza y horquillas por categoría. La nota final permite variaciones por volumen de pelo, comportamiento y estado del manto. No se proporcionan duraciones.

Ambigüedades que requieren validación:

- Los límites de peso se solapan en 10 y 25 kg; las expresiones de las tablas de mantenimiento tampoco son idénticas a las generales.
- En baño y arreglo, la categoría mediana de pelo largo indica 28-35 €, pero enumera Caniche Mediano, Cocker y Schnauzer Mediano a 25 €.
- En baño y corte, la categoría mediana indica 35-45 €, pero enumera Schnauzer Mediano a 33 €.
- Falta decidir si prevalecen raza, peso real, manto o una excepción manual, y qué hacer si no existe coincidencia.
- No está definido si los suplementos se añaden fuera de la horquilla orientativa o quedan incluidos en ella.
- El PDF menciona animales exóticos en servicios sueltos; el logotipo incluye servicio felino, mientras el encargo se centra en perros.

El logotipo aporta tonos beige, topo y verde apagado, dibujo lineal de perro, huellas, tijeras, secador y motivos vegetales. Puede orientar el diseño; no constituye por sí solo una guía de marca aprobada.

## Criterio visual indicado por el usuario

Existe libertad para incorporar pequeños detalles vinculados con el negocio y los perros. Propuesta pendiente de concretar: huellas discretas, ilustraciones de mascotas y útiles de peluquería, especialmente en bienvenida y estados vacíos. La legibilidad, el contraste, los formularios y la consulta de la agenda deben conservar prioridad. No se han aprobado pantallas, tipografía ni paleta definitiva.

## Decisiones de alcance confirmadas

- Se ha acordado una única aplicación web con zona pública y privada, frontend React/TypeScript, backend Java 21/Spring Boot 3, PostgreSQL y despliegue inicial en Railway. Las responsabilidades, tecnologías auxiliares, organización modular y dirección visual están recogidas en [Decisiones de arquitectura y dirección visual](decisiones-arquitectura.md).

- La facturación queda fuera del MVP por indicación expresa del usuario. La generación de facturas PDF, su emisión, historial y envío o compartición corresponden a una fase posterior; siguen formando parte de la visión general.
- Esta exclusión no decide si el MVP registra cobros, importes finales o estadísticas económicas: deben aclararse por separado. Un resumen de importes de citas no equivale a facturación emitida.

## Referencia funcional analizada

Se ha analizado `https://lenygroomer.es/` a petición del usuario. El informe [Análisis de LenyGroomer](research/lenygroomer.md) detalla evidencias, limitaciones, comparación con el encargo y candidatos para futuras especificaciones. Las funciones de la referencia no se consideran automáticamente aprobadas para este proyecto.

## Preguntas que condicionan la definición

Actualización del 17/11/2026: las decisiones de [registro, roles y validación inicial](decisiones-acceso-clientes.md) resuelven parte de las preguntas siguientes: cuenta e inicio de sesión obligatorios para reservar, registro propio sin Google, correo verificado, rol `USER_APP`, validación presencial y límite inicial de una cita futura activa. Las preguntas originales se conservan como trazabilidad; no deben interpretarse como desconocimiento de esas decisiones. Los plazos de cancelación, reintentos, confirmación y permisos detallados siguen abiertos.

### Operación y capacidad

1. ¿Se atenderán perros, gatos y/o exóticos desde el inicio? ¿Qué servicios se podrán reservar online para cada especie?
2. ¿Cuántos profesionales habrá al abrir? ¿Puede cada uno atender más de un animal simultáneamente? ¿Se comparten bañeras, mesas u otros recursos limitantes?
3. ¿Cuánto dura cada servicio según el animal? ¿Hay tiempos de limpieza, márgenes o fases que permitan solapar trabajos? ¿Qué casos requieren valoración antes de reservar?
4. ¿Cuáles son los horarios iniciales, descansos y reglas para citas que atraviesen un descanso o el cierre?

### Reserva y acceso del cliente

5. ¿La reserva se confirma automáticamente o necesita aceptación? Si queda pendiente, ¿ocupa capacidad y hasta cuándo?
6. ¿Podrá el cliente cancelar o cambiar la cita? ¿Con qué antelación? ¿Habrá señal, pago online o penalizaciones? Nada de esto está confirmado.
7. ¿Cómo se acredita la identidad para acceder a una ficha existente? Introducir un teléfono o correo no demuestra ser su titular. ¿Existen datos previos que importar o se empieza sin clientes?
8. ¿Una reserva admite una mascota y un servicio principal, varios servicios o varias mascotas? ¿El cliente elige profesional o lo asigna el negocio?

### Tarifas

9. Confirmado: el PDF es una referencia y las tarifas deben ser configurables. Pendiente: ¿qué regla prevalece cuando coinciden raza, peso, tamaño o manto? ¿Cómo se configuran los pesos frontera, las razas no listadas y las excepciones? ¿Qué ocurre con el precio estimado de reservas existentes cuando se cambia una tarifa?
10. ¿Se muestra una cifra, un rango o un precio desde? ¿Quién establece el importe final y cuándo se comunica o acepta una variación?
11. ¿Cómo se obtiene, conserva y pierde la tarifa de mantenimiento? ¿Se aplica automáticamente o la autoriza la peluquera? ¿Cómo se aplican y combinan suplementos?

### Gestión, comunicaciones y facturación

12. ¿Qué distingue pendiente de confirmada? ¿Hace falta registrar servicio finalizado y cobrado, además de la asistencia?
13. ¿Quién puede consultar notas, datos del animal, tarifas, facturas e indicadores? ¿Qué datos serán obligatorios para reservar y cuáles se completarán internamente?
14. ¿Cuándo se envían recordatorios, por qué canal y qué ocurre si fallan? ¿Compartir por WhatsApp significa abrir una conversación para envío manual o enviar automáticamente desde el sistema?
15. Facturación excluida del MVP. Para una fase posterior: ¿se necesita un sistema completo de facturación o integración con el que use la gestoría? Confirmar con la clienta y su asesor los datos fiscales, impuestos, numeración, rectificaciones y obligaciones aplicables antes de definir la solución. Este documento no determina requisitos legales.
16. ¿Se registrarán pagos, métodos de pago, anticipos, devoluciones o deudas? ¿Facturación significa importe emitido, cobrado o valor de los servicios realizados? ¿Cómo se cuentan citas canceladas y no presentadas?

### Entrega y mantenimiento

17. Facturación fuera del MVP, confirmado. ¿Qué otras funciones son imprescindibles para abrir y cuáles pueden esperar? ¿Hay fecha objetivo y presupuesto de desarrollo y de servicios recurrentes?
18. ¿Se usará desde móvil, tableta y/o ordenador? ¿Se necesita funcionar sin conexión? ¿Quién gestionará alojamiento, dominio, soporte y recuperación de datos?

## Próximo paso

Las decisiones más recientes de operación, panel, especies, confirmación automática, historial de tratamientos y landing están en [Alcance del MVP](alcance-mvp.md). También recoge la política de reintentos aprobada, su visibilidad para la dueña y la antelación inicial de 8 horas ajustable desde el panel; identifica por separado los casos aún pendientes.

Actualización del 17/11/2026: el usuario ha generado el arquetipo en `srm-laguaupeludelya-api` y creado el directorio `srm-laguaupeludelya-web`. La revisión estática y los puntos pendientes están documentados en [Análisis inicial del arquetipo backend](analisis-arquetipo-backend.md). Existe código base generado; esto no implica funcionalidades del negocio implementadas ni autenticación verificada en ejecución.

Revisar primero operación, duración/capacidad, reglas de reserva, tarifas y alcance de la primera entrega. Las respuestas de la clienta y las propuestas del equipo deben quedar identificadas por separado. Después se podrá redactar una propuesta OpenSpec con límites y cuestiones abiertas explícitos. La base tecnológica ya está acordada en el documento de decisiones; el modelo de datos y las reglas funcionales detalladas siguen pendientes.
