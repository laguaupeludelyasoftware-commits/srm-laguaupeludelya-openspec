## Context

El tarifario empaquetado contiene 274 reglas y 93 etiquetas de raza distintas en la revisión inicial. Conviven alias como Labrador y Labrador Retriever, variedades con precios distintos como Caniche Toy y Mediano, y nombres que necesitan revisión como Corgi, Setter y Podenco mediano. La carga de datos debe cubrir las etiquetas que se encuentren en el inventario actualizado en el momento de migrar.

## Goals / Non-Goals

- Compartir valores y referencias en los formularios del cliente, en gestión y en el cálculo de la API.
- Entregar una carga inicial amplia y trazable para perros y gatos y conservar la capacidad de mantenerla desde el panel.
- Preservar el cálculo vigente durante la transición y aprobar individualmente los cambios de importe, horquilla, duración o disponibilidad que se detecten.
- Mantener el alcance de extras por servicio y canal. Los filtros de extras por raza se podrán definir como un cambio posterior sobre las referencias compartidas.

## Decisions

### Catálogo y selectores

- Especie, raza, variedad y manto usan identificadores propios y estables en la base de datos. Cada entrada puede tener etiqueta en español, alias, relaciones con la especie o raza padre, estado y procedencia. Los códigos de registros externos se guardan como referencias.
- La ficha exige una raza del catálogo de la especie o una opción general (Mestizo, Otra raza o Desconocida). El formulario y la API validan las selecciones, incluso cuando falta el identificador.
- Los selectores largos buscan por nombres y alias sin distinguir tildes ni mayúsculas. Mestizo va primero. Las razas van en orden alfabético español. Desconocida y Otra raza están disponibles al limpiar la búsqueda. La variedad se ofrece cuando procede. Se verifica el uso con teclado, lectores de pantalla y dispositivos táctiles.
- El peso se selecciona mediante un buscador de valores numéricos permitidos, generado a partir de unidades, límites y precisión configurados. Al escribir, el cliente filtra y confirma un valor válido. Se guarda el peso exacto en kg como decimal y se conservan los pesos existentes. Nazaret elige los extremos de los tramos entre los valores configurados. Se mantiene la semántica de límite inferior incluido y superior excluido. No se asigna un peso por raza ni se redondea una ficha existente para adaptarla al catálogo.
- Los extras, la declaración de nudos y las modalidades de reserva usan las opciones habilitadas. Nazaret configura importes, horquillas, minutos, prioridades, plazos y autorizaciones con los controles y validaciones propios de cada valor. La elegibilidad de igualas y las autorizaciones individuales se resuelven desde los datos de la reserva.

### Reglas, simulación y retiro

- Una tarifa combina especie, tramo de peso y dos listas opcionales. Se admite cualquiera de las razas con su variedad asociada y cualquiera de los mantos elegidos. El editor envía una tarifa y el simulador un solo borrador. El alta en lote sigue disponible para clientes anteriores.
- La migración V59 conserva la primera selección en catalog_variant. Las tablas tariff_extra_breed y tariff_extra_coat guardan las demás en orden y se eliminan en cascada con la tarifa. Desplegar la API antes de la web.
- La coincidencia con una variedad concreta prevalece. Después se compara el alcance de raza y luego el de manto (una opción, varias, cualquiera). La prioridad descendente desempata. Revisar los solapamientos existentes, porque una tarifa con manto concreto puede adelantarse a otra de mayor prioridad sin restricción de manto.
- La simulación y las reservas manuales y online usan el mismo motor con sus respectivos canales. La simulación muestra regla aplicada, precio o rango, duración, extras, tiempo por nudos y motivo si falta cobertura. Se conserva el precio base si está habilitado para el servicio.
- Una referencia en uso se puede retirar para las nuevas selecciones y permanece en las fichas y reglas vinculadas hasta una reasignación explícita. El panel muestra sus usos antes de confirmar. Se puede eliminar una entrada sin referencias. Retirar o renombrar no recalcula citas.

### Investigación y carga inicial

- **Perros.** Inventariar la nomenclatura FCI definitiva y provisional y contrastar las razas españolas y sus nombres regionales con RSCE y BOE. Revisar las diferencias con AKC y UKC, Royal Kennel Club, Canadian Kennel Club y Dogs Australia para cubrir aportaciones regionales. [FCI](https://fci.be/es/Nomenclature/Default.aspx) · [RSCE](https://www.rsce.es/razas-espanolas/) · [BOE](https://boe.es/buscar/act.php?id=BOE-A-2001-11347#an) · [AKC](https://www.akc.org/dog-breeds/) · [UKC](https://www.ukcdogs.com/breed-standards) · [Royal Kennel Club](https://www.royalkennelclub.com/search/breeds-a-to-z) · [Canadian Kennel Club](https://ckc.ca/en/home/dog-breeds/) · [Dogs Australia](https://dogsaustralia.org.au/Breed/Index/)
- **Gatos.** Cruzar los listados y estándares reconocidos y provisionales que publiquen FIFe, TICA y CFA. Documentar las diferencias en cómo clasifican las razas, las variedades y la longitud del pelo. [FIFe](https://fifeweb.org/cats/breeds/) · [Estándares TICA](https://tica.org/breed-standards/) · [CFA](https://cfa.org/Breeds/)
- **Variedad y manto.** Usar estándares oficiales como evidencia de las variedades y características descritas. Cruzarlos con los grupos de manto que utiliza la peluquería y con sus reglas reales. Documentar las equivalencias o discrepancias y revisar con Nazaret los tipos que cambien una decisión de precio o duración. [Variedades FCI](https://fci.be/es/nomenclature/varietes.aspx) · [Ficha FCI del Caniche](https://www.fci.be/es/nomenclature/CANICHE-172.html)
- **Peso y valores operativos.** Inventariar el tarifario facilitado, la configuración publicada y sus casos límite por servicio y especie. Las referencias externas sirven para justificar la nomenclatura y los atributos observables. Los tramos, precios, tiempos y condiciones comerciales proceden del negocio y de los documentos aprobados. [Matriz de tarifas del proyecto](../ajustar-servicios-y-reservas/matriz-tarifas.md)
- Entregar fuentes, fechas de consulta, versión si existe, identificadores externos y decisiones de equivalencia. Por fuente y especie, declarar cuántas entradas se revisaron, incorporaron, unificaron, excluyeron o quedaron pendientes y por qué. Conciliar cada etiqueta y regla del tarifario local y registrar las diferencias entre estándares sin trasladarlas automáticamente al cálculo.

### Siguiente secuencia de implementación

- La primera carga prioriza una cobertura amplia de razas, variedades y nombres documentados. Nazaret podrá corregir y ampliar el catálogo y ajustar sus reglas desde gestión después de la carga. Las dudas comerciales particulares pueden quedar registradas para ese ajuste posterior, conservando el valor original y la regla vigente en las fichas y tarifas que todavía requieran una decisión.
- La primera carga de razas y la gestión de razas y variedades están implementadas y versionadas. La tabla de variedades cargadas y el cruce nominal del tarifario están en `inventario-razas.md`; estos avances no equivalen a cobertura validada para migrar reglas.
- El siguiente bloque completa la comparación de registros oficiales caninos (AKC, UKC, Royal Kennel Club, Canadian Kennel Club y Dogs Australia) y felinos (TICA y CFA frente a FIFe). Se conservan por separado el nombre publicado, el estado de reconocimiento y la equivalencia del catálogo. Un registro regional o provisional no crea por sí solo una raza duplicada ni decide una tarifa.
- Después se resuelven, con evidencia y el tarifario local, las etiquetas pendientes y las variedades de talla o pelo. Toda equivalencia que pueda alterar importe, duración o disponibilidad permanece sin migrar hasta que Nazaret la revise.
- El catálogo de manto se diseña a partir de las opciones operativas vigentes y se compara con características descritas por estándares oficiales. No se presupone que una clasificación de exposición corresponda a una categoría de peluquería ni se combinan atributos sin validar cómo afectan las reglas.
- El esquema y los selectores compartidos para nuevos campos de cálculo se abordan tras cerrar y documentar el inventario funcional correspondiente. Mientras tanto, el motor continúa usando las reglas vigentes y no se cambia el resultado de presupuestos.

### Migración y verificación

Primero se genera un informe reproducible del estado actual. Se vinculan automáticamente las coincidencias inequívocas y se preserva el valor de origen para los registros dudosos. La comparación de presupuestos incluye ambos canales, mascotas con datos incompletos, tramos en sus límites, tarifario vigente, nudos, extras, igualas y servicios con o sin precio base. Los cambios intencionales quedan identificados y aprobados. El cambio de lectura al nuevo catálogo se puede revertir durante la transición y la importación versionada es repetible sin reemplazar los identificadores ni las ediciones de Nazaret.

## Risks / Trade-offs

- Un registro puede clasificar por separado lo que otro trata como variedad. La equivalencia de un nombre no basta para decidir qué precio aplicar.
- Un catálogo exhaustivo de nombres sigue necesitando cobertura del tarifario. Ambas coberturas se miden por separado.
- Los tipos de manto relevantes para peluquería pueden combinar longitud y textura. Se valida el significado de cada opción y su relación con las reglas actuales antes de publicar nuevos grupos.
