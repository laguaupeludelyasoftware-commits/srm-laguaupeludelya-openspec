# Verificación

- Maven verify correcto: 8 pruebas de integración/unidad, sin fallos.
- Flyway aplica V1 en H2; Hibernate valida; persistencia, token real, usuario eliminado/desactivado, CORS y registro cerrado comprobados.
- JAR arrancado en local por puerto 8081: health HTTP 200 y estado UP.
- Archivo JAR inspeccionado: cero entradas secret/ o PEM. Las claves originales no estaban versionadas.
- Frontend compilado con TypeScript/Vite correctamente.
- Dockerfiles y guías incluidas para cada repositorio. Docker Engine no disponible: contenedores y PostgreSQL real no ejecutados. No se ha accedido ni escrito en Railway.
- Flyway gestionado por Boot 3.4.1 advierte que H2 2.3 es posterior a su versión probada. Las migraciones y pruebas pasan; verificar compatibilidad real PostgreSQL antes de datos del negocio.
- Sin commit, push ni despliegue desde esta sesión. Variables, dominios y nuevas claves deben configurarse en Railway.
