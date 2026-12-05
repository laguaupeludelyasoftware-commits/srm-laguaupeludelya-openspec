## Context

Las mascotas y citas referencian el identificador de `app_user`. Las fichas presenciales existentes usan `CLIENT_PROFILE`.

## Goals / Non-Goals

- Converger en la misma cuenta web con independencia del alta.
- Habilitar la primera contraseña mediante un código enviado por correo. El registro público conserva su flujo actual.

## Decisions

- Crear una cuenta `USER_APP` inactiva con correo normalizado, validación presencial y contraseña pendiente. Conservar las fichas antiguas.
- Activar mediante una actualización condicional de la cuenta pendiente y abrir una sesión normal.
- La activación provisional requiere el perfil local y el ajuste `APP_AUTH_LOCAL_CLIENT_ACTIVATION_ENABLED=true`. El servidor aplica ambas condiciones.
- Spring Boot envía el código mediante la API HTTPS de Resend. Configurar `RESEND_API_KEY` y `RESEND_FROM` en el backend. El remitente de pruebas `onboarding@resend.dev` permite enviar al correo de la cuenta de Resend. Para las clientas se usará un dominio previamente verificado.
- Se guarda el hash del código en la ficha. La activación bloquea la fila mientras comprueba el código, registra los intentos fallidos y consume el código al guardar la contraseña. La solicitud de otro código espera al menos un minuto.
- Mantener separados el registro público y la entrada por pasos.

## Risks / Trade-offs

- El correo ya registrado se rechaza en el alta manual y permite reutilizar la ficha existente. La vinculación de fichas antiguas requiere un cambio posterior.
