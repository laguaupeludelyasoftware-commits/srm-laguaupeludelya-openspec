## Context

La API aún apunta a MySQL y no compila por dependencias JPA ausentes. El frontend compila, pero solo dispone de scripts de desarrollo. Se preparará el primer commit sin acceder a servicios externos del usuario.

## Goals / Non-Goals

**Goals:** compilación y arranque verificables, H2 local, PostgreSQL configurable, migraciones, RSA sin secretos en repositorio, contenedores y guía Railway.

**Non-Goals:** desplegar, escribir en PostgreSQL real, integrar frontend/API, completar registro verificado ni permisos del negocio.

## Decisions

- Perfil por defecto local con H2 en memoria; prod exige JDBC, usuario/contraseña y claves RSA externas. Docker activa prod explícitamente para evitar H2 accidental en Railway.
- Flyway común crea app_user y Hibernate valida; no usar update. Esquema mínimo compatible con H2/PostgreSQL y la entidad existente, sin migrar todavía los roles del arquetipo.
- Claves locales efímeras y claves prod en variables Base64 (PEM o DER codificado); comprobar correspondencia del par al arrancar. No reutilizar claves generadas que residen en recursos. Excluirlas de Git, Docker y JAR sin borrar los originales locales.
- Eliminar dependencia del filtro en el constructor de SecurityConfig; inyectarlo en el método de la cadena. CORS por lista explícita y health público sin detalles. Rechazar cuentas desactivadas en el filtro.
- Registro público prod deshabilitado hasta implementar la verificación. Local conserva el flujo generado para pruebas. No confundirlo con identidad MVP completa.
- Docker multietapa: Maven/Java21 para API, Node22/Nginx para frontend. Nginx respeta PORT y fallback SPA. Railway usa Dockerfiles sin comandos de arranque personalizados.

## Risks / Trade-offs

- Sin Docker Engine local → no afirmar contenedores ni PostgreSQL real verificados; probar JAR/H2 y configurar documentación.
- H2 no equivale a PostgreSQL → verificación real pendiente, sin escribir en la DB del usuario.
- Claves locales efímeras → tokens locales dejan de valer al reiniciar, documentado.
- Registro deshabilitado en prod → health y ejemplo protegido desplegables; identidad real pendiente, documentada.

## Migration Plan

Subir código tras revisión del usuario. Configurar variables por referencias Railway y claves nuevas. Flyway requiere DB vacía o historial compatible; no activar baseline automático sobre tablas previas.

## Open Questions

Dominios y nombre real del servicio PostgreSQL, reglas de identidad/roles pendientes e integración del prototipo.
