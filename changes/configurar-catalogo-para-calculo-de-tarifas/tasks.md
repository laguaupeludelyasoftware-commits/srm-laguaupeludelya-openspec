## 1. Investigación y carga

- [ ] 1.1 Elaborar el inventario comparativo por fuente oficial de razas caninas y felinas, variedades, nombres locales y alias. Registrar fecha, versión, identificador, estado y URL por entrada; medir incorporaciones, equivalencias, exclusiones y pendientes por fuente.
  - [x] Primera carga FCI y FIFe con identificadores de origen, estados y fecha de consulta.
  - [x] Añadir las razas españolas documentadas por RSCE y BOE y alias españoles con referencia.
  - [ ] Contrastar las razas caninas frente a AKC, UKC, Royal Kennel Club, Canadian Kennel Club y Dogs Australia; reconciliar discrepancias sin crear duplicados por diferencias de reconocimiento.
  - [ ] Contrastar razas felinas y estados de reconocimiento de FIFe frente a TICA y CFA; documentar equivalencias y diferencias.
  - V47 y V48 amplían el catálogo con 12 razas caninas y 14 felinas documentadas. Queda completar la conciliación por registro. [Inventario](inventario-razas.md)
- [ ] 1.2 Conciliar las fuentes por especie. Documentar las diferencias entre estándares y separar las variedades útiles para el tarifario de los sinónimos. Revisar las etiquetas ambiguas del tarifario real y conservar un registro de decisiones.
  - Conciliadas las aportaciones españolas de RSCE y BOE y una primera relación de alias de búsqueda. El cruce textual del tarifario llega a 60 de 93 etiquetas. [Inventario](inventario-razas.md)
  - Cargadas 21 variedades de seis razas con referencias FCI y RSCE. Nueve etiquetas adicionales tienen variedad candidata. [Inventario](inventario-razas.md)
- [ ] 1.3 Investigar variedades de talla y tipos de pelo que puedan cambiar una tarifa. No inferir el precio a partir de una clasificación de exposición; registrar evidencia y la decisión comercial necesaria.
- [ ] 1.4 Definir el catálogo de manto por especie a partir de las opciones que ya usa el negocio. Contrastar longitud, textura, subpelo y tipos especiales con estándares pertinentes; documentar equivalencias, combinaciones no representables y opciones que requieren decisión de Nazaret.
- [ ] 1.5 Investigar límites y precisión del peso, tramos, extras, nudos, igualas y autorizaciones. Las condiciones operativas salen del tarifario vigente y la configuración del negocio, no de registros de razas.
- [ ] 1.6 Entregar el conjunto versionado de datos reales y el informe de cobertura e incidencias. Comprobar procedencia, referencias y tratamiento de todas las etiquetas del tarifario local antes de activar la migración.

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

## Próximo bloque de trabajo

1. Completar la conciliación documental de registros oficiales caninos y felinos y ampliar `inventario-razas.md` con recuentos por fuente, equivalencias, discrepancias y pendientes.
2. Resolver con evidencia las etiquetas del tarifario que puedan identificarse; conservar como pendientes las ambiguas y mantener la regla actual para ellas.
3. Investigar y especificar los mantos operativos de perro y gato, incluyendo qué atributos son configurables y qué combinaciones necesitan decisión de Nazaret.
4. Solo después de validar ese catálogo, definir su esquema/seed y los selectores compartidos. Mantener el cálculo actual activo durante este bloque.
