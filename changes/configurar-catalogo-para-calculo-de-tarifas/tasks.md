## 1. Investigación y carga

- [ ] 1.1 Elaborar un inventario por fuente oficial de razas caninas y felinas, variedades, nombres locales y alias. Revisar los registros indicados en el diseño y registrar fecha, versión, identificador y estado de cada entrada.
- [ ] 1.2 Conciliar las fuentes por especie. Documentar las diferencias entre estándares y separar las variedades útiles para el tarifario de los sinónimos. Revisar las etiquetas ambiguas del tarifario real y conservar un registro de decisiones.
  - Conciliadas las aportaciones españolas de RSCE y BOE y una primera relación de alias de búsqueda. El cruce textual del tarifario llega a 60 de 93 etiquetas. [Inventario](inventario-razas.md)
  - Cargadas 21 variedades de seis razas con referencias FCI y RSCE. Nueve etiquetas adicionales tienen variedad candidata. [Inventario](inventario-razas.md)
- [ ] 1.3 Investigar y documentar los mantos por especie, límites y precisión del peso, tramos, extras, nudos, igualas y autorizaciones. Contrastar los datos morfológicos con estándares pertinentes y las condiciones operativas con el tarifario vigente de Nazaret.
- [ ] 1.4 Entregar el conjunto versionado de datos reales y el informe de cobertura e incidencias. Comprobar la procedencia de las entradas, la ausencia de referencias rotas y el tratamiento de todas las etiquetas del tarifario local.

## 2. Persistencia y gestión

- [ ] 2.1 Añadir el esquema, identificadores y restricciones del catálogo. Implementar una importación repetible que conserve las modificaciones de Nazaret.
- [ ] 2.2 Implementar consulta y gestión con permisos de dueña, filtrado por especie, búsqueda por alias y retirada segura con recuento de usos.
  - Primera entrega de razas con las nomenclaturas FCI y FIFe, consulta y edición en gestión. Falta integrar los usos de fichas y tarifas y completar el resto del catálogo. [Inventario](inventario-razas.md)
  - Gestión de variedades por raza y búsqueda por variedad activa.
- [ ] 2.3 Integrar selectores accesibles y reactivos en registro, perfil, altas y ediciones de gestión y formularios de reserva. Validar todas las combinaciones en la API.

## 3. Tarifas y cálculo

- [ ] 3.1 Implementar selección múltiple, condiciones generales, dependencias, prioridades y tramos en el editor de tarifas.
- [ ] 3.2 Adaptar el motor común de presupuesto, disponibilidad y confirmación y verificar extras, nudos, igualas y autorizaciones en ambos canales.
- [ ] 3.3 Incorporar el simulador y mostrar solapamientos, combinaciones sin cobertura y diferencias de precio, horquilla, tiempo o disponibilidad antes de publicar.

## 4. Migración y verificación

- [ ] 4.1 Generar un informe previo de fichas, tarifas y presupuestos. Vincular coincidencias claras y revisar con Nazaret las ambiguas y cualquier diferencia de resultado.
- [ ] 4.2 Verificar repetición de la carga, retirada y reasignación de referencias, reversión de la transición y preservación de citas existentes.
- [ ] 4.3 Ejecutar pruebas de API y navegador en móvil, tablet y escritorio con perros y gatos, entradas especiales, alias, límites de peso y cambios de configuración. Validar el catálogo inicial completo y su informe de cobertura antes de activar el nuevo cálculo.
