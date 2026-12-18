# Avance del 18/12/2026

- Acceso de gestión, validación de raza, ajustes de mantos y pesos y botón de Instagram. API ab244dc y web 2a045a2, bf21ca5, 19d067a y a2893fe.
- Agenda con franjas libres sin texto visible y nombre accesible. Web 7b5d122. Pruebas dirigidas en móvil y escritorio.
- [Tarifas por mascota](../configurar-catalogo-para-calculo-de-tarifas/specs/catalogo-datos-calculo/spec.md). API c0cca8f y web 4032c13. El editor sustituye el alta en lote por una tarifa con varias razas y mantos. Aplicar V59 con la API antes de publicar la web.
- Verificación local de tarifas con 56 pruebas de API, 10 unitarias web, compilación de producción y prueba de navegador con API simulada en móvil, tableta y escritorio. Sigue pendiente contrastar el tarifario completo y ensayar reservas en ambos canales. Revisar en particular las reglas solapadas por manto.

## Historial del 17/12/2026


## Configuración por Nazaret y estado vacío de Servicios

Prioridad indicada por Samuel: preparar las funciones para que la dueña configure su catálogo desde cero. El vaciado de la base queda en manos de Samuel. No se han tocado datos reales. Si se elimina también la cuenta OWNER, revisar el apartado de primer acceso de DEPLOY_RAILWAY.md. La migración V58 solo define estructura.

Servicios sin registros usa EmptyState y permite crear el primero. Los filtros vacíos se distinguen del catálogo inicial. Mantos y pesos se configuran por especie. Las tarifas por variedad usan referencias compartidas en ficha, editor, simulador y cálculo. [Detalle y pendientes](../configurar-catalogo-para-calculo-de-tarifas/tasks.md). Tarea 3.1 del catálogo cerrada. Última comprobación local: 55/55 API con H2, 10/10 unitarias web, compilación web correcta y 21/21 casos dirigidos de navegador con API simulada en móvil estrecho, iPad y escritorio. Queda el ensayo completo de reserva por variedad y el ciclo de vida de mantos. WhatsApp Business y auditoría lógica al final.

## Último avance del catálogo

Se cierran 1.3, 1.4, 1.5 y 3.3 del catálogo. Quedan 32 casillas abiertas en seis cambios contando las subtareas. [Inventario y pruebas](../configurar-catalogo-para-calculo-de-tarifas/inventario-operativo.md). API 54/54 en H2, web 10/10 y compilación correcta. Prueba dirigida de editor y simulador 3/3 con API simulada. Importación conservadora por defecto, reemplazo con identificador coincidente explícito. Sin despliegue. Siguiente paso: conciliación de nombres y referencias del catálogo sin activar equivalencias comerciales no revisadas. Mantener para el final WhatsApp Business y auditoría lógica.

## Cierre funcional local del 17/12

Se cierran ocho tareas de este cambio. Quedan 11/17 completadas y 36 pendientes entre los seis cambios. Las notas anteriores que aparecen más abajo son históricas. Samuel reserva WhatsApp Business y la validación lógica global para el final.

- 1.2. RegistrationDisabledTest crea la ficha y dos mascotas por API. Inserta dos visitas anteriores y una futura en H2, consulta el historial desde gestión, captura el código con correo simulado y verifica la continuidad tras activación y login.
- 1.3 y 1.4. DeploymentFoundationTest cubre fechas inválidas, cumpleaños, estimación anterior, precisión, incompatibilidad de especie, conservación de variedad retirada, bloqueo de edición con cita activa y recálculo de precio y duración por ambos canales. PetForm genera un límite ISO en Madrid y valida fechas futuras. in-person-booking.spec.ts prueba alias, variedad, cambio de especie, fallo y reintento, fecha orientativa y previsualización.
- 3.1 y 3.2. shared-agenda.spec.ts comprueba bloqueo parcial y retirada, apertura por pulsación y teclado, eventos de arrastre simulados, vuelta al detalle, motivo y conflicto 409. API comprueba permisos, revisión y capacidad. Falta contraste físico en iPad y prueba integrada con dos sesiones simultáneas.
- 4.1. client-account.spec.ts cubre historial vacío, filtros, precio final, recomendación y repetición con datos actuales. Se reinician semana, página de servicios y mensajes anteriores. La consulta del presupuesto se desactiva mientras se muestra el historial.
- 4.2 y 4.3. owner-reopen.spec.ts reinicia Edge con el mismo perfil temporal con y sin persistencia y comprueba salida. owner-access.spec.ts cubre búsqueda simulada, cancelación, fallo del proveedor, coordenadas, ajuste por clic, recarga y coincidencia de los dos destinos públicos. Confirmar con Nazaret las coordenadas físicas.

Resultado posterior a los cambios: Maven 51/51, npm test 10/10 y compilación web correcta. Playwright dirigido 31/32 con cuatro omisiones previstas por ser reinicios exclusivos de escritorio. En la prueba fallida faltó la cabecera de cookie. Tras comprobar el almacenamiento por separado y esperar la respuesta antes de leer cabeceras, 6/6 en tres repeticiones de ambas modalidades. Volver a ejecutar el conjunto completo en la regresión final. Las simulaciones de red no verifican el circuito web–API–PostgreSQL.

Siguiente bloque funcional: catálogo configurable. Se añadió recuento y confirmación de retirada de variedades y conservación de la variedad retirada al editar. Quedan referencias de tarifas por nombre, opciones de manto por especie, peso configurable, importación sin sobrescribir cambios y comparación comercial antes de cambiar de motor. Para 1.1 sigue pendiente copia restaurable y ensayo de migración. No desplegar ni archivar con estas comprobaciones pendientes.

## Primera ejecución del 17/12

La repetición pendiente del día 16 terminó con 111/111 en una sola ejecución de Playwright (8,4 min, movil-estrecho, ipad y escritorio, timeout de 75000 ms). API local con H2 en 127.0.0.1:8080, respuesta HTTP 200 en /api/public/business. Varias pruebas interceptan peticiones y simulan respuestas. Quedan pendientes los recorridos completos sin simulaciones y el iPad físico.

Maven test con H2 pasó 49/49. DeploymentFoundationTest añade tres pruebas para 4.2 que conservan la cookie y el identificador, comprueban acceso inicial y exigen 401 tras caducidad en servidor, cambio de contraseña o desactivación. Web con npm test 10/10 y npm run build correcto. OpenSpec validó los 15 cambios en modo estricto sobre una copia temporal con la estructura openspec/changes.

Siguiente paso local para 4.2: cerrar y reabrir el navegador con el mismo perfil de prueba, con y sin persistencia, y verificar la salida. Para 1.1 sigue pendiente el ensayo de restauración y migración en copia aislada. No se ha ejecutado preflight.sql en datos reales ni se ha desplegado. Siguen abiertas 14 de 17 tareas de este cambio y 44 entre los seis cambios.

## Contexto del 16/12

Alcance acordado con Samuel: todos los cambios abiertos. Leer este documento y los seis tasks.md antes de continuar. El trabajo está en los árboles locales de API, web y OpenSpec. Revisar git status incluyendo archivos nuevos en cada repositorio. No se ha desplegado ni se han enviado avisos reales. Instagram configurable ya tiene commits de API 9f1c3e5, web 3aa7e28 y specs e18e9f3. El resto está pendiente de commit. Mantener los audios originales fuera del commit. No sincronizar ni archivar hasta validar el conjunto.

## Unificar reservas y gestión de clientes

Cada punto distingue implementación y comprobaciones pendientes. Las casillas de tasks.md exigen también sus pruebas.

| Tarea | Implementado y evidencia local | Siguiente comprobación |
|---|---|---|
| 1.1 | Cuenta compartida, DNI/NIE normalizado con índice único V51, conflicto genérico por correo o documento. DeploymentFoundationTest cubre altas simultáneas. V56 conserva identificadores y referencias de perfiles antiguos desactivados. | Ejecutar controles previos en copia real, resolver colisiones, contrastar altas por ambos canales y recuentos tras migrar. |
| 1.2 | Alta desde gestión, datos de identidad pendientes en fichas antiguas y acceso por activación sobre la misma cuenta. | Recorrer alta presencial, dos mascotas y varias visitas antes y después de código y primera contraseña. Verificar continuidad sin activación y mismo historial. |
| 1.3 | V51, CustomerPetService y PetForm guardan nacimiento y precisión, calculan edad y admiten fichas antiguas con estimación previa. Pruebas API de ausencia y fecha futura. | Comprobar fecha imposible, aproximada, cumpleaños y edición en los cuatro recorridos, incluidas fichas antiguas. |
| 1.4 | BreedField común en registro, perfil, gestión y reserva manual. Búsqueda por especie, alias, variedades, mestizo y desconocida. API pública con details=true, V55 añade referencias. Pruebas de navegador de alias. | Revisar desconexión, especie incompatible, variedades, invalidación de caché y nuevo presupuesto tras editar mascota. |
| 2.1–2.3 | BookingPolicyForm y V50. Intervalo configurable desde apertura, preparación 0 por defecto, antelación 2 h y horizonte 60 días iniciales. Sin topes de última cita por turno. Se conserva cancelación pactada. AppointmentService.freeStarts comparte reglas entre consulta, alta y cambio bajo control de concurrencia. Cuenta duración, extras, nudos, preparación, pendientes, excepciones y bloqueos. Admite terminar justo al cierre y comenzar al liberar una cita fuera de cuadrícula. X-Recommended-Starts destaca alternativas sin ocultar las demás. | Mantener regresión de 12:30 a 14:00 con 90, 91 y 120 minutos. Revisar si caduca una iguala entre consulta y cambio y si un ajuste solo de precio dentro de la antelación debe permitirse. |
| 3.1 | AgendaPage, plan diario y semanal, sombreado de descansos, bloqueo y desbloqueo, ratón, foco y teclado, ManualBooking lateral con hora elegida, fin y espacio disponible. Prueba shared-agenda.spec.ts. | Validar semana completa con excepción, bloqueo parcial y navegación táctil en dispositivo real. |
| 3.2 | Arrastre abre reprogramación con motivo. AppointmentEditor compara presupuesto, admite ajustes, exige confirmación y usa revisión V54. API exclusiva de gestión. Pruebas de permisos y revisiones obsoletas. | Probar arrastre, cancelación del diálogo y conflicto simultáneo en dos navegadores. Confirmar conservación del acuerdo cuando solo cambia la hora. |
| 3.3 | AppointmentNotices persiste avisos por operación y canal con datos anteriores y nuevos, motivo y enlace. Correo Resend, WhatsApp con aceptación y número separado de recordatorios. Rechazo conserva el circuito anterior de correo. V57 permite recordatorio por correo. | Completar matriz de solicitud, aprobación, alta manual, modificación, cambio de hora, rechazo y cancelación por ambas partes, con y sin activación y consentimiento. Simular error, reintento, revocación y recordatorio obsoleto. |
| 4.1 | OnlineBooking incorpora historial vacío, filtros, estado, repetición, importe final y recomendación pública V53 separada de notas internas. | Verificar privacidad entre cuentas, filtros, cancelación y repetición con tarifa, mascota y horarios modificados. |
| 4.2 | OwnerDevices y OwnerAccess, solo gestión. Cookie HttpOnly SameSite Strict, Secure fuera de localhost, 30 días. Identificador sin secreto en almacenamiento local. V52 liga la huella a la contraseña. Prueba de alta y salida. | Forzar caducidad, cambio de clave y desactivación, cerrar y reabrir navegador con opción marcada y desmarcada. |
| 4.3 | LocationPicker usa Leaflet y OpenStreetMap con búsqueda explícita Nominatim en España, marcador y clic. Dirección y coordenadas independientes. Google Maps recibe el destino público. | Verificar con ubicación confirmada por Nazaret, cancelar, guardar, recargar y abrir destino. Comprobar caída del proveedor y política de recursos en producción. |

## 5.1–5.3 Auditoría provisional

La tabla anterior cubre autenticación, clientes, mascotas, cálculo, horarios, reservas, agenda, ciclo de citas, avisos, perfil e historial y configuración. Catálogo, interfaz y calidad técnica se completan abajo. Repetir la auditoría al terminar. Las siguientes son rutas de reproducción y criterios para verificar las correcciones locales.

| ID, prioridad, tipo y estado | Reproducción e impacto | Resultado esperado, cambio y evidencia pendiente |
|---|---|---|
| AUD-001 alta, defecto corregido localmente | Borrar cliente con cita futura podía dejar una cita sin interlocutor. | OwnerClientsController bloquea el borrado en conflicto. Mantener prueba de rechazo y comprobar historial tras resolver la cita. |
| AUD-002 alta, riesgo mitigado | Reducir horario semanal con cita activa y excepción podía invalidar una cita o impedir una excepción válida. | BusinessHoursService contrasta horario efectivo. Probar con y sin excepción en el mismo día semanal. |
| AUD-003 alta, legado en transición | Buscar CLIENT_PROFILE antes de migrar. Riesgo de cuenta duplicada o pérdida de historial. | V56 convierte perfiles inactivos compatibles a USER_APP y bloquea restos. Validar referencias y activación en copia. |
| AUD-004 alta, defecto corregido localmente | Registrar simultáneamente DNI equivalente con correos distintos. Riesgo de doble identidad. | V51 y gestión del conflicto. Prueba concurrente superada. Repetir con correo existente y desde gestión. |
| AUD-005 alta, riesgo pendiente | Retirar extra usado en solicitud y cita confirmada. Riesgo de perder condiciones o aviso. | CatalogExtraArchive rechaza pendientes con correo y conserva confirmadas. Comprobar WhatsApp consentido, motivo, instantánea y ausencia de duplicados. |
| AUD-006 media, revisión parcial | Rechazar o cancelar sin motivo puede producir un aviso incompleto. | Gestión exige motivo de rechazo y cambio. Contrastar cancelaciones de cada actor con la spec y verificar contenido recibido sin notas internas. |

## Resto de cambios abiertos

* **configurar-catalogo-para-calculo-de-tarifas**. [Informe](../configurar-catalogo-para-calculo-de-tarifas/cruce-registros.md) y CSV de contraste parcial. 1.1–1.6 siguen pendientes de conciliación completa, estados y versiones, talla, pelo, manto, peso, límites, igualas y autorizaciones. No deducir precios por clasificación de raza. 2.1–2.3 cuentan con migraciones, referencias, gestión y recuento de usos, selector y alias. Verificar repetición sin pisar cambios de Nazaret y retirada o reasignación. 3.1–3.3 incluían inicialmente alta en lote por raza (sustituida en el editor el 18/12) y simulador en CatalogVariants y variants/simulate con presupuesto actual y borrador, coincidencias y ausencia de cobertura. Falta comparar la matriz completa de precios, horquillas, duración y disponibilidad. 4.1–4.3 requieren copia de fichas y presupuestos, prueba de reversión y aceptación explícita de diferencias antes de activar otro motor. Se conserva el cálculo vigente.
* **ajustar-servicios-y-reservas 4.1**. Revisar tarifario-inicial.json frente a precios publicados, casos sin raza o manto, nudos, tramos, mantenimiento y conservación de importes históricos.
* **gestion-nazaret 5.1 y 5.3**. Configurar emisor y plantillas aprobadas de recordatorio y APP_WHATSAPP_NOTICE_TEMPLATE con título, detalles y enlace. FAILED reintenta a los 10 minutos. UNKNOWN requiere revisión antes de repetir WhatsApp. Aceptación del proveedor no acredita entrega. Falta destinatario autorizado y prueba real.
* **dar-control-del-negocio-a-nazaret 4.2**. Falta edición en iPad físico y contraste público desde móvil y escritorio.
* **mejorar-seo-local 1.1–3.3**. Revisar las nueve casillas abiertas. Hay implementación local de canonical, Open Graph, marcado, robots y configuración del servidor. Confirmar dominio, ficha de empresa y métricas iniciales. Validar HTTP, HTML, sitemap, noindex, 404 y datos estructurados desplegados. Medir PageSpeed antes y después y revisar Search Console cuando haya datos.

## 5.4 Validación y orden para retomar

1. Partir del estado local. API con Maven test y H2, 46 pruebas correctas. Web con npm test, 10 correctas y npm run build correcto. Playwright inicial 106/111 y cinco repeticiones correctas tras corregir navegación, selector y simulación de negocio. Consultar resultado final abajo. Revisar cachés, datos de demostración, foco de teclado, lector de pantalla y diseño adaptable. Los simuladores de navegador no validan proveedores externos.
2. Antes de V50–V57, preparar copia restaurable y ensayar en una base aislada con el mismo motor que producción. Ejecutar preflight.sql sobre el esquema anterior, investigar duplicados sin fusionar automáticamente y confirmar que no quedan perfiles incompatibles. Comparar IDs y relaciones de cuentas, mascotas, citas, tarifas y servicios antes y después. Probar recuperación desde la copia antes de desplegar.
3. Completar las pruebas abiertas anteriores y el contraste comercial. Registrar evidencias sin datos personales. Validar cambios OpenSpec desde una estructura que contenga openspec/changes, ya que el repositorio independiente tiene changes en su raíz. Sincronizar y archivar solo al completar cada cambio.

### Ejecución local del 16/12

Playwright con los proyectos movil-estrecho, ipad y escritorio y timeout de 75000 ms obtuvo 109/111. En móvil se actualizó la expectativa de navegación en varias filas sin desplazamiento horizontal y se esperó la respuesta de búsqueda por alias antes de editar la raza. La repetición de ambos casos pasó 2/2. Falta repetir el conjunto en una sola ejecución. Hubo avisos del proxy local en /api/public/business con el puerto 8080 sin servicio. Repetir con API real de pruebas.

Archivos para retomar: [control SQL previo](preflight.sql), [274 tarifas de origen con 93 etiquetas](../configurar-catalogo-para-calculo-de-tarifas/matriz-inicial.csv). El SQL queda preparado sin ejecutar en datos reales.
