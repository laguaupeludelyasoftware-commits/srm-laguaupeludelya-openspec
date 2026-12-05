## ADDED Requirements

### Requirement: Perfiles de persistencia
La API SHALL arrancar localmente con H2 y en prod con PostgreSQL configurado externamente, usando migraciones y validación de esquema.

#### Scenario: Arranque local sin PostgreSQL
- **WHEN** se arranca la API con perfil local
- **THEN** se crea el esquema mediante Flyway y se valida con JPA sin depender de servicios remotos.

#### Scenario: Configuración prod incompleta
- **WHEN** prod no recibe conexión o claves obligatorias
- **THEN** falla el arranque, sin recurrir a H2 ni claves incluidas en recursos.

### Requirement: Secretos y acceso mínimo
La API SHALL excluir claves privadas de Git/JAR/Docker, aceptar claves externas y aplicar CORS explícito, rechazo de cuentas desactivadas y registro prod deshabilitado mientras esté incompleto.

#### Scenario: Usuario desactivado con token
- **WHEN** se presenta un JWT válido de una cuenta desactivada
- **THEN** se rechaza la petición protegida.

#### Scenario: Health sin credenciales
- **WHEN** se consulta /actuator/health sin token
- **THEN** se devuelve el estado sin datos internos sensibles.

### Requirement: Empaquetado Railway
Ambos servicios SHALL tener Dockerfile y documentación de variables; frontend sirve dist con fallback SPA y puerto proporcionado.

#### Scenario: Ruta cliente directa
- **WHEN** Nginx recibe una ruta del frontend como /gestion/clientes
- **THEN** sirve index.html para que React Router resuelva la pantalla, sin usar Vite dev.
