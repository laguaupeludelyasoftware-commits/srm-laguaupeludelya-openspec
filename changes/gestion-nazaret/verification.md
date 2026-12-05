# Revisión del 18 de noviembre de 2026

## Alcance verificado

| Área | Implementación revisada | Comprobación realizada |
| --- | --- | --- |
| Integración web y API | Proxy de Railway por red privada. Consulta pública de contacto, servicios y horario. Carga inicial de datos comerciales con Flyway. | Consulta del contacto en Railway y lectura de extremo a extremo con H2 local. Pruebas de reinicio y carga concurrente. |
| Acceso de Nazaret | Inicio y cierre de sesión, comprobación de `OWNER`, alta inicial desde variables privadas y cambio de contraseña con confirmación. | API con H2 y navegador. La contraseña anterior deja de funcionar tras el cambio. Una cuenta de cliente recibe acceso denegado en gestión. |
| Contacto, catálogo y horario | Edición y publicación de datos comerciales. Alta y desactivación de servicios base. Horario con varios tramos por día y días cerrados. | Pruebas con API real y H2 desde el panel hasta la landing. Se rechazaron solapamientos sin alterar el horario previo. |
| Cuentas y mascotas | Registro e inicio de sesión por correo, perfil, mascotas vinculadas y directorio de Nazaret. | Pruebas de correos duplicados, aislamiento entre cuentas y edición de una mascota desde el panel con lectura posterior desde Mi espacio. |
| Entrada a reservas | `/reservar` pide sesión, conserva el servicio elegido y muestra el estado de disponibilidad del flujo. La demostración vive dentro del panel privado. | Navegador con API local y H2. Se comprobó la redirección anónima, el registro y la consulta del perfil con el correo pendiente. |
| Agenda y navegación | Semana por defecto, escala en Día y Semana, resumen en Mes, detalle adaptable y menú visible durante la comprobación de sesión. | Pruebas específicas en siete tamaños para el detalle de cita y 24 pruebas de acceso y comportamiento adaptable en escritorio, iPad y móvil estrecho emulados. |

## Revisión de repositorios y entorno

- Frontend revisado en `3533cd4` y backend en `cea4e3e`. Ambas ramas locales coincidían con su referencia local a `origin/main` al revisar. El commit activo de cada servicio en Railway queda por comprobar de forma independiente.
- La última verificación local del backend registró 19 pruebas de Maven con H2. La compilación Vite y las pruebas de navegador del último ajuste del panel pasaron.
- En Railway se observó que el GET público devolvía JSON, mientras que el POST de inicio de sesión con `Origin` devolvía `403 Invalid CORS request`. El diagnóstico fue alinear `APP_CORS_ALLOWED_ORIGINS` con el origen HTTPS exacto del frontend y redesplegar el backend. El resultado del inicio de sesión tras esa corrección queda pendiente de confirmación.
- La agenda, la disponibilidad y las citas de ejemplo siguen usando datos locales del navegador. La persistencia del catálogo, el horario comercial y las fichas ya usa la API. El horario publicado aún no alimenta el cálculo de disponibilidad de la agenda de demostración.

## Trabajo abierto

- Verificación por correo y disponibilidad y reservas reales con persistencia.
- Variantes y extras del catálogo y reglas de cálculo.
- Edición completa de fichas de clientes, datos adicionales e historial de mascotas y acceso a ambas fichas desde la agenda.
- WhatsApp, recordatorios y creación manual de citas persistidas.

## Verificación de los ajustes del 21/11/2026

| Commit web | Comprobación |
| --- | --- |
| `8698dfd` | Compilación de producción y pruebas en escritorio, iPad y móvil estrecho. Se verificaron los totales por día, semana y mes, el catálogo integrado y el guardado de un turno partido. La prueba general del menú público móvil falló en la primera ejecución y pasó al repetirla por separado. |
| `1f4f097` | Comprobación de TypeScript y ocho pruebas de navegador en escritorio y móvil estrecho. Se verificaron la selección y el guardado en citas, la reprogramación, el alta presencial y la apertura por teclado con cierre por Escape en el catálogo. |

Las pruebas de estos dos ajustes usaron respuestas controladas de la API.

## Verificación del 29/11/2026

- Paginación, búsqueda y archivo de clientes en los commits backend d4fa58b y frontend c24e84e. Pasaron Maven, la compilación y 22 pruebas en iPhone emulado y escritorio.
- Archivo de servicios en los commits backend f1c030f y frontend 2652970. Pasaron Maven, la compilación y ocho pruebas en iPhone emulado y escritorio.
- La agenda, las citas manuales, el historial y los ajustes de catálogo ya están conectados a la API. Siguen abiertas la verificación por correo y las pruebas con WhatsApp Business real.

## Avance y verificación del 03/12/2026

| Cambio | Commits y comprobación |
| --- | --- |
| Inicio de reservas online en punto y a y media y cierre inclusivo | API `7435da9`, web `cd116e7`. Maven pasó 28 pruebas, incluidos los casos acordados de las 18:00 y las 12:30 y el rechazo al acabar después del cierre. |
| Paginación y navegación adaptable | API `4bb3c1a`, `c5cd20a`, web `f70c413`, `29e880b`, `fe43778`, `43b3e6a`. Playwright comprobó los controles superiores e inferiores, los totales, la fila de botones en móvil, el desplazamiento del menú y el espaciado del catálogo. |
| Alias interno de clientes | API `ace59f2`, `abe9a69`, web `98f805c`, `61ab981`. Maven pasó 29 pruebas. Se verificaron los nombres repetidos, la búsqueda por nombre y alias, el borrado del alias y la privacidad de la cuenta. Playwright comprobó el directorio, el selector y la agenda. |
| Portada editable | Web `6d074ee`, `1a87fa9`. Playwright comprobó la edición de textos e imágenes al recorrer la portada, los metadatos, la vista previa y la publicación. |
| Horarios, contacto y contraseña | Web `49307f6`, `3842063`, `9621faa`, `e6e3ff6`. Playwright comprobó el turno partido, los bloqueos con citas, las reglas de reserva, el contacto publicado, la configuración de recordatorios y el cambio de contraseña. |
| Editores de extras y servicios | Web `30ed1f9`, `414df0d`. Playwright comprobó la creación y edición del catálogo, la asignación de extras a un servicio y la actualización de la vista previa. |

La compilación web pasó. Las pruebas responsive utilizaron móvil estrecho, iPad emulado y escritorio en los recorridos indicados, con respuestas controladas de la API. La revisión en un iPad físico, la comprobación de los importes del catálogo publicado, la verificación por correo y la prueba con el emisor real de WhatsApp siguen pendientes.
