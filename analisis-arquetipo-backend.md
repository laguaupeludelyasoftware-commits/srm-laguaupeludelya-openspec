# Análisis inicial del arquetipo backend

Fecha: 17/11/2026.
Estado: análisis estático del código generado. No se ha compilado ni arrancado esta API durante la revisión. Los hallazgos no equivalen a correcciones realizadas ni a funcionalidades verificadas en ejecución.

## Fuentes y ubicación

- Backend: `../srm-laguaupeludelya-api/`.
- Frontend: `../srm-laguaupeludelya-web/`.
- Marco acordado: [decisiones de arquitectura](decisiones-arquitectura.md).

El inicializador `SPRING-INITIALIZER-SRM` es una herramienta auxiliar distinta de la API del producto. El perfil H2 añadido al inicializador no configura la persistencia de la API generada.

## Base existente

El backend generado usa Java 21 y Spring Boot 3.4.1. Incluye un controlador de ejemplo con servicio e implementación, registro y login, entidad de usuario, repositorio JPA y configuración de Spring Security.

La autenticación prevista recibe usuario y contraseña y emite un JWT firmado con RSA mediante RS256. La clave privada firma y la pública verifica. El token contiene nombre de usuario, autoridades y caducidad, y se recibe mediante `Authorization: Bearer ...`.

Esto acredita la presencia del código de autenticación, no un sistema terminado o validado. La firma RSA no cifra el contenido del token.

## Hallazgos del código

| Área | Evidencia y consecuencia |
| --- | --- |
| Dependencias | `pom.xml` no declara Spring Data JPA ni driver de base de datos, aunque `AppUserRepository` extiende `JpaRepository` y las entidades importan JPA/Hibernate. Debe resolverse antes de verificar compilación y arranque. |
| Persistencia | `application.properties` apunta a MySQL local con credenciales de ejemplo y `ddl-auto=update`. No corresponde a PostgreSQL, acordado para el producto. |
| Inyección | `SecurityConfig` recibe por constructor `JwtTokenFilter`; el filtro recibe `UserDetailsService`, cuyo bean se define en esa configuración. Se identifica un ciclo de construcción que debe corregirse y verificarse en arranque. |
| Roles | `AppUserEntity.Role` contiene `USER` y `ADMIN`; `CustomUserDetails` genera autoridades con prefijo `ROLE_`. |
| Autorización | La configuración exige autenticación para las rutas protegidas, sin distinguir roles ni permisos por operación. No hay matriz de acceso implementada. |
| Desactivación | El login dispone de indicadores de cuenta activa, pero el filtro JWT construye la autenticación sin comprobar `isEnabled()` o `isAccountNonLocked()`. Una cuenta desactivada no queda rechazada explícitamente por ese filtro. |
| Claves | Hay archivos RSA en `src/main/resources/secret/`, cargados desde el classpath. Se empaquetarían con la aplicación; la clave privada de producción debe externalizarse. No se ha determinado si estas claves se han publicado. |
| Registro | El registro público asigna `USER`. No se ha acordado todavía si los clientes necesitan cuentas públicas. |
| Datos y validación | Los DTO de registro/login no tienen restricciones de validación. Se recibe correo en el registro, pero no se persiste en la entidad. |
| Tokens | Caducidad configurada de una semana; no existe un mecanismo explícito de renovación o revocación. El filtro vuelve a cargar el usuario y sus autoridades en cada petición. |
| Errores | El registro duplicado lanza una excepción genérica; no se observa un contrato centralizado de errores. La carga del usuario en el filtro tampoco tiene un tratamiento explícito para usuario inexistente. |
| Integración web | No se observa configuración CORS. Deberá resolverse según los orígenes y el enrutamiento elegidos para frontend/API. |
| Frontend | En la revisión, la carpeta contiene únicamente `.git` y `.gitignore`, sin aplicación frontend creada. |

## Acceso actual declarado

| Ruta | Regla actual |
| --- | --- |
| `POST /api/auth/register` | Pública; crea usuario con rol `USER`. |
| `POST /api/auth/login` | Pública. |
| `GET /api/hello` | Requiere autenticación, sin distinción por rol. |
| `/h2-console/**` | Permitida por la configuración de seguridad, aunque la API no configura H2. |
| Otras rutas | Requieren autenticación por la regla general. |

La regla pública es `/api/auth/**`, más amplia que los dos endpoints existentes. Al añadir rutas de autenticación deberá revisarse expresamente su política de acceso.

## Orientación para discutir el backend

El usuario ha expresado que quiere control y gestión de acceso para cada endpoint. Falta convertir esa intención en reglas de comportamiento acordadas y escenarios verificables.

Propuestas pendientes de acordar:

- Definir una matriz de operaciones y roles: por ejemplo consultar agenda, modificar citas, editar tarifas y gestionar personal. Los roles definitivos y su alcance no están aprobados.
- Comprobar tanto permisos de operación como acceso al recurso concreto. Si existe acceso autenticado de clientes, consultar una mascota requerirá acreditar la relación con su propietario.
- Mantener la autorización efectiva en el backend. El frontend podrá ocultar acciones según permisos como ayuda de navegación.
- Organizar las funcionalidades nuevas por dominios de negocio, conforme al monolito modular acordado. La separación actual por capas es el punto de partida generado.
- Resolver primero dependencias, persistencia y ciclo de inyección; después verificar el arranque y concretar seguridad. Esta secuencia es una recomendación técnica, no trabajo implementado.

## Decisiones pendientes

Actualización posterior a la revisión: [Registro, roles y validación inicial](decisiones-acceso-clientes.md) resuelve el registro propio, los nombres de los cuatro roles y la restricción inicial. El backend usará H2 local y JPA conforme a [arquitectura](decisiones-arquitectura.md). Los hallazgos anteriores siguen describiendo el código revisado; estas decisiones no se han implementado. La lista siguiente refleja las cuestiones identificadas durante el análisis original y debe leerse junto con esas decisiones posteriores.

- Roles de dueña, personal y clientes, permisos de cada uno y posibles restricciones por profesional.
- Registro público frente a alta interna; identificación de clientes recurrentes.
- Creación y recuperación del acceso inicial de la dueña.
- Transporte y almacenamiento del token en el navegador, duración, renovación, cierre de sesión y revocación.
- Respuesta ante usuario desactivado, eliminado, cambios de permisos y tokens inválidos o caducados.
- Gestión de claves por entorno y rotación.
- Configuración de PostgreSQL, perfiles locales, migraciones y datos iniciales.
- Contrato de errores, validación, CORS y pruebas de autorización.

No se han aprobado aún roles adicionales, permisos concretos ni un modelo de sesión. Estas decisiones se recogerán durante la conversación y se trasladarán a propuestas OpenSpec antes de implementar las capacidades correspondientes.
