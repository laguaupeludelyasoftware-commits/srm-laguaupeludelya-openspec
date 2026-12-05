# Decisiones de arquitectura y dirección visual

Fecha: 17/11/2026.
Estado: decisiones acordadas con el usuario. Documentación de descubrimiento; no representa funcionalidades implementadas ni autoriza iniciar su implementación.

## Alcance de la decisión

La Guaupelu de Lya será una única aplicación web adaptable a móvil, tableta y ordenador, con una zona pública para clientes y una zona privada para la dueña y el personal autorizado. Ambas zonas compartirán backend y base de datos.

La separación entre frontend, backend y base de datos es técnica. No se crearán dos productos independientes para clientes y negocio, ni se dividirá el backend en microservicios inicialmente.

Las necesidades funcionales y dudas de negocio de [exploración inicial](exploracion-inicial.md) siguen vigentes. La facturación continúa excluida del MVP; cobros e indicadores económicos siguen pendientes de definición.

## Arquitectura y responsabilidades

| Elemento | Responsabilidad |
| --- | --- |
| Frontend público | Presentación del negocio, catálogo y recorrido de reserva. |
| Frontend privado | Agenda, clientes, mascotas, catálogo, tarifas, horarios y demás funciones de gestión que se incluyan en el MVP. |
| Backend compartido | Reglas de negocio, validaciones definitivas, disponibilidad, reservas, acceso a datos, autenticación y autorización. |
| Base de datos compartida | Fuente persistente común para ambas zonas, accesible mediante el backend. |

Las rutas públicas y privadas estarán diferenciadas; `/reservar` y `/gestion/agenda` son ejemplos orientativos, no rutas definitivas aprobadas.

El backend comprobará los permisos en cada operación protegida. La protección visual de rutas o botones no sustituirá la autorización del servidor. Las respuestas públicas no incluirán notas internas ni datos privados del negocio. El mecanismo concreto de autenticación y la matriz de permisos se definirán posteriormente.

Las reglas de precios y disponibilidad residirán en el backend y serán compartidas por la reserva pública y la gestión interna. El frontend podrá validar entradas y presentar estimaciones, pero no será la autoridad para confirmar precios, permisos o huecos. La estrategia de actualización de datos no implica tiempo real por WebSocket.

## Tecnologías acordadas

| Área | Elección | Uso |
| --- | --- | --- |
| Backend | Java 21 y Spring Boot 3 | API y lógica de negocio. |
| Persistencia | H2 local; PostgreSQL en Railway posteriormente | H2 para el desarrollo inicial y PostgreSQL para el despliegue. |
| Frontend | React y TypeScript | Componentes, pantallas y contratos de datos tipados. |
| Desarrollo y compilación | Vite | Entorno local y compilación del frontend. |
| Navegación | React Router | Rutas públicas y privadas. |
| Estilos | Tailwind CSS | Diseño adaptable y coherencia visual. |
| Componentes de interfaz | shadcn/ui | Base personalizable para controles, menús, diálogos y formularios. |
| Datos remotos | TanStack Query | Consultas, estados de carga/error y actualización de datos tras cambios. |
| Animaciones | CSS y Motion para React | Microinteracciones y transiciones. |
| Despliegue inicial | Railway | Alojamiento del frontend, backend y PostgreSQL. |

No se fijan todavía versiones exactas de las dependencias. Antes de implementar se comprobarán compatibilidad y soporte, especialmente de la rama Spring Boot 3 elegida. La elección acordada sigue siendo Boot 3; una migración a otra generación requerirá una decisión explícita.

Para persistencia se acuerda Spring Data JPA/Hibernate. Se usará Lombok donde reduzca código repetitivo y records para peticiones y respuestas de API (siguen siendo DTO); las entidades JPA serán clases. No se ha elegido todavía biblioteca de agenda, formularios, gráficos ni herramienta de migraciones. Se seleccionarán según las necesidades confirmadas, sin incorporar dependencias preventivamente.

H2 se usará inicialmente en el desarrollo local de la API del producto. Su modalidad en archivo o memoria y la estrategia de migraciones siguen pendientes. El modo de compatibilidad PostgreSQL no sustituye verificar el comportamiento contra PostgreSQL antes del despliegue. Esta decisión es independiente del H2 configurado en la herramienta inicializadora.

Las decisiones posteriores sobre registro propio, roles, verificación del correo y primera reserva están recogidas en [Registro, roles y validación inicial](decisiones-acceso-clientes.md). El mecanismo de sesión y la matriz detallada de permisos siguen pendientes.

## Organización interna

Backend y frontend cumplirán los [criterios de calidad y documentación del código](criterios-calidad-codigo.md): documentación en español en el propio código, Javadoc en Java y JSDoc/TSDoc en frontend, explicando qué se hace y por qué, con funciones de responsabilidad concreta y complejidad contenida.

Un único repositorio contendrá frontend y backend en carpetas separadas, con compilación y despliegue independientes. El backend será un monolito modular organizado por áreas de negocio, con límites claros y operaciones explícitas entre módulos.

Áreas iniciales orientativas: reservas, disponibilidad, clientes y mascotas, catálogo y tarifas, comunicaciones, y acceso/configuración. El desglose definitivo se establecerá en el diseño de implementación.

El frontend separará las pantallas públicas de las privadas y organizará las funcionalidades por dominio. Compartirá componentes visuales, estilos, cliente de API y utilidades cuando exista una necesidad real. No se forzará un único formulario para recorridos públicos y edición administrativa si requieren interacciones distintas.

Se priorizará claridad y reutilización práctica. No se construirán abstracciones genéricas, un sistema multiproducto ni infraestructura distribuida sin una necesidad concreta.

## Despliegue en Railway

La topología inicial prevista comprende tres servicios dentro de un proyecto Railway: frontend compilado servido mediante un servidor web, backend Spring Boot y PostgreSQL persistente.

El navegador consumirá la API; no accederá directamente a PostgreSQL ni recibirá sus credenciales. Las credenciales y secretos se configurarán fuera del código. Se utilizará conectividad privada entre backend y base de datos donde corresponda.

Quedan por concretar dominios y enrutamiento de la API, servidor del frontend y resolución de rutas al recargar, configuración de cookies/CORS según la topología, entornos, migraciones, copias de seguridad y recuperación, observabilidad y coste operativo. Railway es la plataforma inicial prevista; todavía no hay servicios desplegados.

## Dirección visual acordada

El usuario quiere una aplicación «coqueta, mona y bonita», con pequeños detalles y animaciones relacionados con el negocio y los perros. Esta dirección es un criterio del producto, no un añadido opcional al finalizar la funcionalidad.

El logotipo existente orientará la identidad: beige, topo y verde apagado, motivos caninos, dibujo lineal y útiles de peluquería. La paleta exacta, tipografías, ilustraciones y pantallas siguen pendientes de diseño; no se consideran aprobadas por esta decisión.

shadcn/ui será una base modificable, adaptada a la marca. Se mantendrá coherencia mediante colores, espaciados, formas, tipografías y estados compartidos. Los recursos visuales deberán ser propios o contar con autorización de uso; los de LenyGroomer siguen siendo material de investigación.

Ejemplos de aplicación de esta dirección, pendientes de diseño concreto:

- Transiciones suaves entre pasos de reserva.
- Respuesta visual al seleccionar servicios o mascotas.
- Una huella o ilustración discreta al confirmar una cita.
- Estados vacíos cuidados para mascotas y agenda.
- Apertura y cierre suaves de paneles y diálogos.

La zona pública podrá tener mayor expresividad visual. La agenda y los formularios de gestión priorizarán lectura rápida, precisión y respuesta inmediata, conservando la identidad de marca.

Se usará CSS para interacciones sencillas y Motion cuando aporte valor en transiciones, entradas/salidas o cambios de distribución. No se requieren inicialmente animaciones complejas, 3D ni otra plataforma de animación.

Los detalles decorativos no impedirán completar tareas ni sustituirán mensajes claros de carga, error o confirmación. Se respetará la preferencia de movimiento reducido, se conservará el uso por teclado y no se dependerá únicamente del color o movimiento para transmitir información.

## Cuestiones técnicas pendientes

- Concretar el alcance de posicionamiento en buscadores de la web pública. Vite por sí solo no define una estrategia de prerenderizado o renderizado en servidor; resolverla antes de implementar las páginas públicas si deben entregarse como HTML indexable.
- Definir autenticación, recuperación de acceso y permisos; también la acreditación del cliente recurrente.
- Elegir biblioteca de agenda tras aclarar vistas, profesionales, recursos y movimiento de citas, revisando licencias.
- Diseñar contratos de API, modelo de datos, concurrencia y prevención de reservas duplicadas tras resolver las reglas operativas.
- Definir proveedor y funcionamiento de correos y recordatorios. La elección del stack no aprueba automatización de WhatsApp.
- Concretar versiones soportadas, operación de Railway y estrategia de pruebas.

## Uso posterior en OpenSpec

Actualización de preparación técnica: el cambio [preparar-despliegue-railway](changes/preparar-despliegue-railway/proposal.md) añade perfiles local/prod, Flyway, RSA externo, CORS y Dockerfiles. Flyway es la herramienta elegida para migraciones. La API se verifica con H2; conexión PostgreSQL real y despliegue siguen pendientes de configuración externa. El frontend de demostración continúa sin integración API. La prioridad móvil/iPad se ha implementado y verificado en el cambio del prototipo.

Este documento recoge decisiones transversales aprobadas. Cuando se proponga la base técnica o una funcionalidad se referenciará desde su propuesta y diseño, y se redactarán escenarios verificables y tareas en `changes/`. No se añaden capacidades a `specs/` principal como si ya estuvieran implementadas.
