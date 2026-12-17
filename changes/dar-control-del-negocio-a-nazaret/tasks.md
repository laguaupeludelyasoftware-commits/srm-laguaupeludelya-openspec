## 1. Configuración

- [x] 1.1 Inventariar textos y valores comerciales visibles en portada, reserva y cuenta. Vincular cada valor editable a su campo de gestión.
- [x] 1.2 Incorporar la persistencia de la configuración del panel mediante las actualizaciones de base de datos de cada despliegue. Si un ajuste posterior afecta al catálogo, los horarios o las citas guardadas, comprobar esos datos como parte del ajuste.

## 2. Portada, catálogo y contacto

- [x] 2.1 Implementar borrador, vista previa y publicación para los textos principales de portada. Mostrar la versión publicada al cliente.
- [x] 2.2 Extender la edición al nombre público y los textos secundarios. Mantener operativos los borradores anteriores.
- [x] 2.3 Permitir ordenar y destacar servicios en la portada.
- [x] 2.4 Permitir editar por separado llamada, WhatsApp y mapa. Verificar sus enlaces públicos y preservar la ubicación al migrar.
- [x] 2.5 Permitir sustituir el logotipo y la foto, guardarlos en WebP y editar sus textos alternativos. Consumir los metadatos publicados en el HTML inicial.

## 3. Operativa de reservas

- [x] 3.1 Editar modalidad de reserva por servicio y especie y extras por canal. Aplicar las condiciones compartidas al presupuesto, la disponibilidad y el alta.
- [x] 3.2 Configurar el intervalo y los límites de inicio en gestión y comprobar que las citas guardadas mantienen sus condiciones y ocupación.

## 4. Verificación

- [x] 4.1 Verificar publicación, permisos y preservación de la configuración ante cambios inválidos.
  - Maven verificó permisos y el rechazo de borradores inválidos o desactualizados. Playwright verificó la subida del logo y la foto, la vista previa y la publicación en iPhone emulado y escritorio. Nginx local comprobó el HTML inicial con metadatos publicados y con la API no disponible. Commits backend 0b6d892 y frontend 13c6a07.
- [ ] 4.2 Probar el ciclo de edición en un iPad físico y comprobar el resultado público y las reservas en móvil y escritorio.
  - La edición y la publicación de portada y contacto, los horarios y las reglas de reserva, los extras y el formulario de servicios se comprobaron con Playwright en móvil estrecho, iPad emulado y escritorio.

## 5. Experiencia de edición en gestión

- [x] 5.1 Mostrar la portada completa con lápices de edición y un acceso a los metadatos al final. Verificar borradores, imágenes y publicación. Web `6d074ee`, `1a87fa9`.
- [x] 5.2 Mostrar el contacto publicado y el estado de los recordatorios con sus editores independientes. Web `3842063`.
- [x] 5.3 Rediseñar las tarjetas y el formulario de extras y agrupar el formulario de servicios con vista previa en directo. Web `30ed1f9`, `414df0d`.
- [x] 5.4 Renombrar Portada a Contenido web y mostrar el selector antes de cargar una vista previa. Editar el titular, el texto y la imagen compartida de acceso y registro, incluida la variante que viene de Reservar cita. API `aa65903` y web `85633ba`.
- [x] 5.5 Añadir Perfil del cliente al selector. Editar y publicar su imagen de forma independiente de la de acceso y registro. API `457e852` y web `94e15b2`.


[Seguimiento transversal y pendientes del 16/12/2026](../unificar-reservas-y-gestion-de-clientes/avance-implementacion.md)
