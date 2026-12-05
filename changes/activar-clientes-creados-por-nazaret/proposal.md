## Why

Las fichas creadas por Nazaret necesitan acceso a la reserva online con las mascotas y citas ya registradas.

## What Changes

- El alta manual pide nombre y correo, conserva el teléfono opcional y da por hecha la validación presencial.
- El acceso público pide primero el correo y después la contraseña. Una cuenta preparada por la dueña permite establecer la primera contraseña durante las pruebas locales.
- La activación conserva la ficha, sus mascotas y sus citas. En producción, el primer acceso utiliza un código enviado por Resend.

## Capabilities

### New Capabilities

### Modified Capabilities

- `autoservicio-clientes` incorpora el alta web desde el panel y el primer acceso.

## Impact

Afecta al alta del directorio y de Nueva cita, al inicio de sesión público y a las pruebas de integración.
