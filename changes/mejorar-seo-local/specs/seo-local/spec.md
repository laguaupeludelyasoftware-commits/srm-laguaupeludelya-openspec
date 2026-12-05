## ADDED Requirements

### Requirement: Landing preparada para búsquedas locales

La landing SHALL presentar el nombre del negocio, su actividad y Cáceres en el HTML inicial y ofrecer un título y una descripción ajustados al servicio público.

#### Scenario: Lectura de la respuesta inicial

- **WHEN** se solicita la portada pública sin ejecutar JavaScript
- **THEN** la respuesta 200 incluye el título, la descripción y contenido legible que identifica a La Guaupelu de Lya como peluquería para perros y gatos en Cáceres.

#### Scenario: Edición de textos relacionados con el SEO

- **WHEN** Nazaret abre el editor de un texto de la portada que contribuye al SEO o el editor de sus metadatos
- **THEN** el panel explica qué papel tiene el campo y cómo cambiarlo con lenguaje claro
- **AND** la edición conserva el ciclo de borrador, vista previa y publicación.

### Requirement: Control de indexación por ruta

La web SHALL publicar una URL canónica HTTPS para la landing y distinguir las páginas públicas indexables de las rutas operativas y las inexistentes.

#### Scenario: Rastreo de la portada pública

- **WHEN** un buscador consulta la landing y los archivos de rastreo del dominio
- **THEN** la canonical y el sitemap apuntan a la misma URL pública y los recursos necesarios para renderizarla se pueden rastrear.

#### Scenario: Acceso directo a una ruta operativa o inexistente

- **WHEN** se solicita registro, inicio de sesión, reserva, cuenta, gestión o una URL inexistente
- **THEN** las rutas operativas conservan su funcionalidad y comunican `noindex`, y las inexistentes devuelven HTTP 404 con una página útil en la navegación directa.

### Requirement: Datos verificables del negocio

La landing SHALL publicar datos estructurados del negocio acordes con sus datos de contacto, dirección y horarios publicados.

#### Scenario: Lectura de los datos estructurados

- **WHEN** se consulta una landing con los datos públicos del negocio disponibles
- **THEN** un bloque `LocalBusiness` identifica el negocio, su URL, teléfono, dirección y horario regular publicado, y coincide con los datos que usa la web.
