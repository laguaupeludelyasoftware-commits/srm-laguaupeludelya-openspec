## ADDED Requirements

### Requirement: Correos de verificación y primera contraseña

Los correos de acceso SHALL usar una plantilla coherente con la identidad visual de La Guaupelu de Lya, legible en móvil y acompañada de una versión de texto plano.

#### Scenario: Verificación del registro público

- **WHEN** se envía o reenvía el enlace de verificación de una cuenta registrada en la web
- **THEN** el correo presenta el botón para verificar la dirección, un enlace alternativo y el plazo de 24 horas.

#### Scenario: Primera contraseña de una cuenta creada en peluquería

- **WHEN** se emite el código de primer acceso de una cuenta creada por Nazaret
- **THEN** el correo muestra los seis dígitos como texto seleccionable, explica dónde introducirlos para establecer la contraseña e indica que caducan en diez minutos.

#### Scenario: Lectura en un cliente de correo con imágenes bloqueadas

- **WHEN** se abre cualquiera de los dos mensajes sin descargar imágenes
- **THEN** se pueden identificar el negocio, la acción y el plazo, y usar el enlace o copiar el código.
