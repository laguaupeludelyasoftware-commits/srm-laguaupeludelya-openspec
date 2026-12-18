## Avance del 17/12/2026

Samuel prioriza que Nazaret configure el catálogo desde el panel, incluso sin servicios ni usuarios anteriores. Samuel gestionará el vaciado. No cargar datos comerciales ni modificar bases reales. Las decisiones de nomenclatura, importación de datos y precios quedan fuera de esta entrega funcional.

V58 añade referencias opcionales de raza y variedad en las tarifas y configuración de pesos y mantos por especie, sin insertar servicios, usuarios ni precios. En Servicios y tarifas se ofrece crear el primer servicio, gestionar razas y configurar Mantos y pesos. Se valida en la API el incremento respecto al mínimo y el máximo inclusivo del catálogo. El extremo superior de una tarifa continúa siendo exclusivo. La variedad prevalece sobre la raza, luego se aplican reglas generales y dentro de cada nivel gana la prioridad mayor. Una regla sin identificadores conserva la comparación anterior por nombre.

El nombre del manto actúa como clave dentro de la especie. Cambiarlo retira la opción anterior sin reasignar tarifas ni fichas. Para completar 2.1–2.3 quedan el identificador de manto independiente del nombre, el recuento de sus usos y la revisión de combinaciones y accesibilidad. La validación 3.2 incluye presupuesto común y simulación por variedad. Falta prueba integrada de disponibilidad y confirmación con los nuevos parámetros.

[Inventario operativo, fuentes, decisiones y pruebas](inventario-operativo.md). Completadas 1.3–1.5 y 3.3 para el tarifario local. En 2.1 se protege la repetición de la carga incluso con identificador nuevo. Consultar DEPLOY_RAILWAY.md para el reemplazo explícito. En 3.2 se comparte la aplicación de reglas y el cálculo de suplementos con el simulador. Falta integrar las referencias pendientes y contrastar la disponibilidad real. No se han migrado equivalencias ni cambiado precios publicados.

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
- [x] 1.3 Investigar variedades de talla y tipos de pelo que puedan cambiar una tarifa. No inferir el precio a partir de una clasificación de exposición; registrar evidencia y la decisión comercial necesaria.
- [x] 1.4 Definir el catálogo de manto por especie a partir de las opciones que ya usa el negocio. Contrastar longitud, textura, subpelo y tipos especiales con estándares pertinentes; documentar equivalencias, combinaciones no representables y opciones que requieren decisión de Nazaret.
- [x] 1.5 Investigar límites y precisión del peso, tramos, extras, nudos, igualas y autorizaciones. Las condiciones operativas salen del tarifario vigente y la configuración del negocio, no de registros de razas.
- [ ] 1.6 Entregar el conjunto versionado de datos reales y el informe de cobertura e incidencias. Comprobar procedencia, referencias y tratamiento de todas las etiquetas del tarifario local antes de activar la migración.

## 2. Persistencia y gestión

- [ ] 2.1 Añadir el esquema, identificadores y restricciones del catálogo. Implementar una importación repetible que conserve las modificaciones de Nazaret.
- [ ] 2.2 Implementar consulta y gestión con permisos de dueña, filtrado por especie, búsqueda por alias y retirada segura con recuento de usos.
  - Consulta, edición y recuento de fichas y tarifas vinculadas a razas y variedades. [Inventario](inventario-razas.md)
  - Gestión de variedades por raza y búsqueda por variedad activa.
- [ ] 2.3 Integrar selectores accesibles y reactivos en registro, perfil, altas y ediciones de gestión y formularios de reserva. Validar todas las combinaciones en la API.

## 3. Tarifas y cálculo

- [x] 3.1 Implementar selección múltiple de razas, variedades y mantos en una sola tarifa, condiciones generales, dependencias, prioridades y tramos en el editor de tarifas.
- [ ] 3.2 Adaptar el motor común de presupuesto, disponibilidad y confirmación y verificar extras, nudos, igualas y autorizaciones en ambos canales.
- [x] 3.3 Incorporar el simulador y mostrar solapamientos, combinaciones sin cobertura y diferencias de precio, horquilla, tiempo o disponibilidad antes de publicar.

## 4. Migración y verificación

- [ ] 4.1 Generar un informe previo de fichas, tarifas y presupuestos. Vincular coincidencias claras y revisar con Nazaret las ambiguas y cualquier diferencia de resultado.
- [ ] 4.2 Verificar repetición de la carga, retirada y reasignación de referencias, reversión de la transición y preservación de citas existentes.
- [ ] 4.3 Ejecutar pruebas de API y navegador en móvil, tablet y escritorio con perros y gatos, entradas especiales, alias, límites de peso y cambios de configuración. Validar el catálogo inicial completo y su informe de cobertura antes de activar el nuevo cálculo.

## Próximo bloque de trabajo

1. Completar el ciclo de vida de los mantos y la revisión de dependencias en los selectores.
2. Ensayar alta, presupuesto, disponibilidad y confirmación con reglas nuevas y datos temporales en ambos canales.
3. Mantener separada la investigación de registros y la conciliación de datos antiguos. No aplicar equivalencias ni importar tarifas por iniciativa propia.


[Seguimiento transversal y pendientes del 16/12/2026](../unificar-reservas-y-gestion-de-clientes/avance-implementacion.md)
