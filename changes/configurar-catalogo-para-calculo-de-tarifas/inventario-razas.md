# Inventario inicial de razas

## Primera carga

| Fuente | Entradas incorporadas | Identificador de la fuente | Consultada |
|---|---:|---|---|
| FCI, grupos 1–10 | 344 definitivas | Número de estándar | 2026-12-08 |
| FCI, reconocimiento provisional | 20 provisionales | Número de estándar | 2026-12-08 |
| FIFe, categorías 1–4 | 48 definitivas | Código EMS | 2026-12-08 |
| FIFe, reconocimiento preliminar | 2 preliminares | Código EMS | 2026-12-08 |
| FIFe, gatos domésticos | 2 categorías documentadas | Código EMS | 2026-12-08 |

Cada fila en la migración guarda la URL, el código, el estado y la fecha de consulta. Los enlaces por grupo de la FCI se extrajeron de la nomenclatura oficial. Para FIFe se recorrieron las cuatro categorías, las entradas preliminares de raza y los gatos domésticos. Los nombres traducidos conservan el nombre de la fuente como alias de búsqueda. Las variedades cromáticas y las variedades de talla o manto aún no están incorporadas como opciones propias. [FCI](https://fci.be/es/Nomenclature/Default.aspx) · [FIFe](https://fifeweb.org/cats/breeds/)

Cada especie incluye además las tres opciones de negocio Mestizo / cruce, No lo sé y Otra raza. El listado de gestión permite consultar ambas especies, buscar, editar nombres y alias, y retirar o recuperar una raza sin cambiar su identificador.

## Ampliación española y nombres documentados

Se añadieron 19 entradas que no estaban en la primera carga. Once proceden del grupo 11 de la RSCE, entre ellas Podenco Andaluz, Maneto, Alano Español y Perro de Pastor Vasco. Las otras ocho corresponden a las razas en recuperación que enumera la RSCE y figuran en el anexo del BOE. Los nombres ya representados en FCI conservan su identificador. Los dos tipos de Pastor Vasco del BOE se conservan como una sola raza en este paso. Las variedades Iletsua y Gorbeiakoa quedan pendientes de la carga de variedades. Los grupos étnicos que la RSCE trata fuera de esta relación quedan pendientes como conjunto separado para que su estado no se confunda con el de las razas reconocidas. [Listado RSCE](https://www.rsce.es/razas-espanolas/) · [Anexo del BOE](https://boe.es/buscar/act.php?id=BOE-A-2001-11347#an)

Se guardaron 26 alias documentados junto con la URL de referencia y la fecha de consulta. La búsqueda usa estos alias además de los editables, que siguen bajo control de Nazaret. Por ejemplo, Labrador apunta a Labrador Retriever, Carlino a Pug y Westy es la grafía local de Westie para West Highland White Terrier. [Estándar FCI del Labrador](https://fci.be/Nomenclature/Standards/122g08-es.pdf) · [Nomenclatura de jueces RSCE](https://www.rsce.es/jueces-de-la-rsce/) · [Ficha AKC del Westie](https://www.akc.org/dog-breeds/west-highland-white-terrier/)

El cruce textual del tarifario local pasa de 40 a 60 coincidencias únicas sobre 93 etiquetas. El criterio compara nombre y alias completos, tras normalizar tildes, espacios y mayúsculas. Todavía quedan 33 etiquetas pendientes. Una coincidencia de catálogo identifica un candidato y requiere comprobar el resultado del presupuesto antes de migrar una regla.

## Primer inventario de variedades

Se cargaron 21 variedades operativas con identificadores propios y referencia a la raza, al estándar y a la fecha de consulta. La gestión permite buscar la raza por el nombre de una variedad activa y editar, retirar o recuperar la variedad conservando su identificador.

| Raza | Variedades cargadas | Fuente |
|---|---|---|
| Caniche | Grande, Mediano, Enano y Toy | [FCI 172](https://www.fci.be/es/nomenclature/CANICHE-172.html) |
| Pastor Belga | Groenendael, Laekenois, Malinois y Tervueren | [FCI 15](https://www.fci.be/es/nomenclature/varietes.aspx) |
| Spitz Alemán | Tipo lobo, Grande, Mediano, Pequeño y Enano / Pomerania | [FCI 97](https://www.fci.be/es/nomenclature/SPITZ-ALEMAN-97.html) |
| Teckel | Estándar, Miniatura y Kaninchen. Las diferencias de pelo se revisarán en manto. | [FCI 148](https://www.fci.be/es/nomenclature/TECKEL-148.html) |
| Perro de Pastor Vasco | Iletsua y Gorbeiakoa | [RSCE Iletsua](https://www.rsce.es/razas-espanolas-pastor-vasco/) · [RSCE Gorbeiakoa](https://www.rsce.es/razas-espanolas-pastor-vasco-gorbeiakoa/) |
| Podenco Andaluz | Talla grande, mediana y chica. Sus tipos de pelo se revisarán en manto. | [RSCE](https://www.rsce.es/razas-espanolas-podenco-andaluz/) |

Nueve etiquetas del tarifario que seguían pendientes ya tienen una variedad candidata inequívoca en el catálogo, incluidas las dos grafías de Laekenois. El cruce nominal queda en 69 de 93 al contar esas variedades. Podenco pequeño, mediano y grande siguen pendientes de revisar porque la talla sola no identifica la raza. Los precios, rangos y tiempos siguen calculándose con las reglas vigentes.

## Conciliación pendiente

- **Siguiente investigación:** comparar, entrada por entrada, las aportaciones de AKC, UKC, Royal Kennel Club, Canadian Kennel Club y Dogs Australia. Para gatos, reconciliar las entradas de FIFe y sus estados con los estándares de TICA y CFA. Registrar por entidad cuántas entradas se revisaron, son equivalentes, son específicas de la entidad o quedan pendientes; guardar la URL de cada entrada y la fecha de consulta. No sumar los totales de asociaciones como si fueran razas únicas. [AKC](https://www.akc.org/dog-breeds/) · [UKC](https://www.ukcdogs.com/breed-standards) · [Royal Kennel Club](https://www.royalkennelclub.com/search/breeds-a-to-z) · [Canadian Kennel Club](https://ckc.ca/en/home/dog-breeds/) · [Dogs Australia](https://dogsaustralia.org.au/Breed/Index/) · [TICA](https://tica.org/breed-standards/) · [CFA](https://cfa.org/Breeds/)
- Resolver las equivalencias pendientes del tarifario local antes de usar los identificadores en el cálculo. Corgi, Galgo, Setter, Foxhound, Podenco mediano y American Stanford quedan para revisión. La migración de las variedades ya identificadas, como Caniche Toy y Mediano, debe conservar las diferencias de tarifa por servicio. Pitbull queda pendiente por la distinción entre American Pit Bull Terrier y American Staffordshire Terrier. [Estándar UKC](https://www.ukcdogs.com/breed-standards/american-pit-bull-terrier) · [Historia de la raza en AKC](https://www.akc.org/expert-advice/dog-breeds/american-staffordshire-terrier-history-amstaff/)
- Conciliar las variedades de talla y manto, así como los nombres familiares en español. La carga actual permite revisar el catálogo en gestión. La selección en fichas y la aplicación de reglas siguen pendientes.

## Criterio para la siguiente carga

- La siguiente versión del inventario documentará el resultado de cada fuente, no solo el número de filas insertadas: reconocida, provisional/preliminar, doméstica, equivalente a una entrada existente, excluida con motivo o pendiente de análisis.
- Se mantendrán separados raza, variedad con efecto potencial en tarifa, sinónimo de búsqueda y clasificación propia de una asociación. Una diferencia de nombre se registrará como alias solo si la fuente respalda la equivalencia.
- El cruce actual de 69/93 es nominal e incluye candidatos de variedad. No constituye una aprobación de migración ni demuestra equivalencia de precios. El informe futuro distinguirá coincidencia de nombre, equivalencia revisada y regla aprobada.
- El trabajo de manto debe inventariar primero las opciones vigentes de la peluquería por especie y su significado en precio/duración. Después recogerá evidencia de estándares y anotará los casos que no encajan en una única categoría operativa.
