## Why

Las fichas y las tarifas aceptan nombres de raza libres. Dos nombres para la misma raza pueden producir presupuestos distintos o dejar una mascota sin tarifa. También existen reglas generales por manto y peso, así que normalizar la raza solo resuelve una parte del cálculo.

## What Changes

- Mantener en la base de datos un catálogo compartido con identificadores propios para especie, raza, variedad, manto y opciones de peso. Nazaret podrá gestionar las entradas y las reglas dentro del panel.
- Usar selectores con búsqueda donde el volumen lo requiera. Las fichas y el editor de tarifas consultarán las mismas opciones.
- Publicar una carga inicial documentada para perros y gatos, cruzada con registros oficiales y con el tarifario vigente. Entregar el inventario de cobertura, alias, conflictos y decisiones.
- Validar las combinaciones al guardar, permitir simular el presupuesto desde el panel y revisar las reglas incompatibles o sin cobertura antes de publicar.
- Migrar los datos existentes conservando el texto original cuando haya dudas y mantener las condiciones guardadas de las citas.

## Capabilities

### New Capabilities

- `catalogo-datos-calculo` — catálogo compartido, carga verificable, configuración de reglas y evolución segura de los datos que intervienen en el presupuesto.

### Modified Capabilities

- La selección de mascota, la reserva guiada y el presupuesto existentes se integran bajo los requisitos de la nueva capacidad.

## Impact

Afecta al registro, perfil, alta y edición de mascotas desde gestión, reservas manuales y online, tarifas por mascota, importación inicial, presupuestos y disponibilidad. La investigación y la carga forman parte de la implementación. Esta propuesta define sus entregables y controles.
