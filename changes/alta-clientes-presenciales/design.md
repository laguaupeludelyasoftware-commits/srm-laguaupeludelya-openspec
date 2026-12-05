## Context

La agenda y las mascotas usan el identificador del cliente en `app_user`. El registro web crea cuentas con rol `USER_APP`.

## Goals / Non-Goals

- Guardar la ficha presencial y la primera mascota juntas.
- Reutilizar las operaciones de ficha, mascotas y agenda.
- Dejar la invitación y la vinculación acreditada con cuentas web para otro cambio.

## Decisions

- Representar la ficha presencial con una identidad operativa `CLIENT_PROFILE`, inactiva y sin correo ni credenciales utilizables. El cliente no puede iniciar sesión con ella.
- El formulario de cita guarda la ficha y selecciona la mascota resultante. La cita se confirma por separado con las validaciones de disponibilidad habituales.
- Mostrar nombre y teléfono al seleccionar una ficha presencial, y distinguirla de una cuenta web en el directorio.

## Risks / Trade-offs

- Si se guarda la ficha y después se cierra el formulario de cita, la ficha seguirá disponible en el directorio.
