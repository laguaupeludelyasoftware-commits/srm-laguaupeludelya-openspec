# Cruce documental del 16 de diciembre de 2026

Se comparan las denominaciones de los índices consultados con las 467 entradas de las migraciones V44, V45, V47 y V48. Se incluyen alias de V45. Una fila representa una aparición en una fuente. No se deben sumar las filas como razas diferentes. La clasificación de una asociación no determina la tarifa ni el tipo de manto.

| Fuente | Entradas leídas | Candidatos únicos | Sin resolver |
|---|---:|---:|---:|
| [AKC](https://www.akc.org/akc-breeds-by-group/) | 207 | 125 | 82 |
| [RKC](https://www.royalkennelclub.com/breed-standards/) | 226 | 102 | 124 |
| [TICA](https://tica.org/breed-standards/) | 85 | 50 | 35 |
| [AUS](https://dogsaustralia.org.au/Breed/Index/) | 226 | 124 | 102 |
| [CKC1](https://www.ckc.ca/en/member-home/resources/breed-standards/individual-breed-standards-group-1/) | 37 | 6 | 31 |
| [CKC2](https://www.ckc.ca/en/member-home/resources/breed-standards/individual-breed-standards-group-2/) | 32 | 19 | 13 |
| [CKC3](https://www.ckc.ca/en/member-home/resources/breed-standards/individual-breed-standards-group-3/) | 36 | 17 | 19 |
| [CKC4](https://www.ckc.ca/en/member-home/resources/breed-standards/individual-breed-standards-group-4/) | 31 | 25 | 6 |
| [CKC5](https://www.ckc.ca/en/member-home/resources/breed-standards/individual-breed-standards-group-5/) | 25 | 10 | 15 |
| [CKC6](https://www.ckc.ca/en/member-home/resources/breed-standards/individual-breed-standards-group-6/) | 21 | 9 | 12 |
| [CKC7](https://www.ckc.ca/en/member-home/resources/breed-standards/individual-breed-standards-group-7/) | 34 | 16 | 18 |
| [UKC](https://www.ukcdogs.com/breed-standards) | 267 | 113 | 154 |
| [CFA](https://cfa.org/breeds/) | 12 | 10 | 2 |
| [CFA2019](https://catalog.cfa.org/bcBreedCodes.pdf) | 52 | 39 | 13 |

El [detalle por entrada](cruce-registros.csv) registra el orden local de lectura de cada índice o el código de consejo de CFA de 2019. La huella FNV-1a de 32 bits permite contrastar los nombres normalizados en minúsculas sin diacríticos ni caracteres fuera de a-z y 0-9. Se compara por especie con nombre y alias completos. Una coincidencia única es candidata. Las ausencias y colisiones requieren revisión. No se ha importado ninguna correspondencia.

Los índices web carecen de versión fija en este corte. CKC incluye los apartados de otras razas por grupo. Dogs Australia se recorrió en tres páginas. La lectura de UKC es parcial y se basa en fragmentos del índice de estándares. La página CFA solo permitió extraer las doce primeras fichas. Se añade aparte el directorio histórico de consejos, que incluye divisiones y comités y no certifica el estado actual. Las variantes de una misma raza figuran por separado en algunos índices, en especial TICA y RKC. Falta validar la situación de reconocimiento y cotejar cada discrepancia con la nomenclatura oficial antes de ampliar el catálogo.

## Manto y cálculo

La aplicación ofrece corto, medio, largo, doble capa, rizado, duro y desconocido para ambas especies. Mezcla longitud, textura y presencia de subpelo. Un selector único pierde información en combinaciones como pelo largo con doble capa. Las fichas de [CFA](https://cfa.org/breeds/) distinguen longitud, y la lista de [TICA](https://tica.org/breed-standards/) incluye variantes de pelo dentro de grupos de raza. No se puede deducir una tarifa de esas categorías. Queda acordar con Nazaret qué combinaciones necesitan diferencias de tiempo, y si la variedad se registra solo como dato de ficha o cambia el precio.

Se mantiene el peso de 0,1 a 150 kg con un decimal. Los límites de las tarifas incluyen el mínimo y excluyen el máximo. El cálculo vigente usa primero la raza específica y después la prioridad dentro del mismo nivel. Nudos y extras se suman al tiempo. El tiempo de iguala depende del servicio base y el autorizado depende de la mascota. No se reinterpretan reglas históricas ni se imputa un precio a los casos sin tarifa compatible.


## Referencia comercial

La [matriz inicial](matriz-inicial.csv) extrae 274 filas y 93 etiquetas de raza distintas no vacías de src/main/resources/catalog/tarifario-inicial.json de la API. El código de origen identifica la fila. Un campo vacío conserva la ausencia de valor. Comparar por servicio y origen contra la configuración real y registrar diferencias y decisiones de Nazaret antes de importar. Este archivo no contiene fichas de clientes ni confirma precios vigentes.
