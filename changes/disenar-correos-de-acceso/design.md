## Context

`ResendActivationMail` envía dos mensajes en texto plano mediante Resend. El registro público envía un enlace de verificación con 24 horas de validez. El primer acceso de una cuenta creada por Nazaret envía un código de seis dígitos con diez minutos de validez. El registro público ya aplica las esperas progresivas de reenvío de 1, 3, 5 y 10 minutos.

## Goals / Non-Goals

- Dar a ambos mensajes una identidad común, reconocible y legible en una pantalla estrecha.
- Mostrar un botón de verificación y su enlace alternativo en el correo de registro. Presentar los seis dígitos como texto seleccionable en el correo de primera contraseña.
- Mantener los plazos, los límites y los puntos de entrada del flujo actual. La entrega seguirá usando el remitente y la integración configurados en Resend.

## Decisions

- Preparar una estructura HTML común con estilos simples y dos cuerpos diferenciados. Priorizar una columna, buen contraste y la paleta crema y verde de la web. Usar el nombre del negocio como texto visible.
- Enviar también el equivalente en texto plano. En ambas versiones deben quedar claros el propósito, la acción y la caducidad.
- Mantener la generación y validación del enlace y del código en los servicios actuales. El servicio de correo solo compone el mensaje y lo entrega a Resend.
- Revisar ambos mensajes con datos de prueba. Verificar que la información sigue siendo legible cuando el cliente de correo bloquea las imágenes.

## Risks / Trade-offs

- Los clientes de correo aplican estilos distintos. La estructura y la acción principal deben seguir siendo comprensibles con estilos limitados.
- El enlace y el código son credenciales temporales. Las previsualizaciones y pruebas usan valores ficticios y evitan registrar credenciales reales.
