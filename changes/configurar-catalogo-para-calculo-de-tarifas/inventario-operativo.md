# Catálogo y tarifas · 17/12/2026

Base de contraste: `catalog/tarifario-inicial.json`, [matriz de origen](matriz-inicial.csv), CatalogImport, CatalogVariants, CustomerPetService y AppointmentService. Los datos corresponden al paquete local. Falta comparar la configuración publicada y las fichas reales en copia aislada. Los estándares se consultaron el 17/12/2026 para identificar rasgos. Solo el tarifario del negocio acredita importes y tiempos.

## Tallas y tipos de pelo que pueden cambiar el resultado

| Caso | Evidencia y efecto local | Decisión de migración |
|---|---|---|
| Caniche | [FCI 172](https://www.fci.be/Nomenclature/Standards/172g09-en.pdf) distingue cuatro tallas y pelaje rizado o acordonado. Arreglo Toy 22–26 € y 60 min, Mediano 25 € y 90 min, Grande 40 € y 120 min. Corte genérico 35 € y 120 min, Mediano 40 € y 150 min, Grande 45 € y 150 min. | Conservar las tres etiquetas específicas. Confirmar con Nazaret el alcance de la genérica, Enano y acordonado. No convertir altura o peso en talla automáticamente. |
| Schnauzer | [FCI 183](https://www.fci.be/Nomenclature/Standards/183g02-en.pdf) y [FCI 182](https://www.fci.be/Nomenclature/Standards/182g02-en.pdf) separan miniatura y estándar. Corte Mini y Mediano cuestan 33 €, pero duran 90 y 105 min. Stripping cuesta 40 € por 90 min y 45 € por 135 min respectivamente. | Mantener referencias diferentes incluso si coincide el precio. Confirmar Mediano como estándar antes de vincular. |
| Teckel | [FCI 148](https://www.fci.be/Nomenclature/Standards/148g04-en.pdf) combina tres tallas y tres tipos de pelo. Arreglo Corto 20 € y 45 min, Largo o Duro 22 € y 60 min. Stripping Duro 40 € y 90 min. | Seleccionar manto observado. No deducirlo de la talla. Confirmar si el servicio debe distinguir tamaños. |
| Pastor belga | [FCI 15](https://www.fci.be/es/nomenclature/PERRO-DE-PASTOR-BELGA-15.html) y variedades del inventario local. Arreglo Laekenois o Lakenois 30 € y 90 min, Groenendael, Malinois y Tervueren 35 € y 120 min. | Tratar las dos grafías como candidatas de la misma variedad. Conservar ambas reglas hasta comprobar todas las referencias. |
| Podenco | Arreglo pequeño 20 € y 45 min, mediano 25–28 € y 60 min, grande 30 € y 90 min. La talla por sí sola no acredita una raza. | Mantener las etiquetas y consultar a Nazaret qué poblaciones incluye cada tramo. |

## Mantos operativos

La API actual admite en ambas especies Corto, Medio, Largo, Doble capa, Rizado, Duro y No lo sé. En las 274 reglas caninas hay 231 sin condición de manto, 8 Corto, 3 Medio, 12 Largo, 9 Doble capa y 11 Duro. Rizado y No lo sé carecen de condiciones específicas en el paquete. Una regla sin condición no equivale a una ficha que declara desconocimiento.

| Dimensión | Perro | Gato | Conversión conservadora |
|---|---|---|---|
| Longitud | Corto, Medio, Largo | Corto, Medio, Largo. El [Maine Coon de CFA](https://cfa.org/wp-content/uploads/2024/03/maine-coon-standard.pdf) ilustra que la longitud cambia entre zonas. | Mantener el valor existente. Confirmar si semilargo corresponde a Medio o Largo. |
| Textura | Rizado, Duro. El Teckel de pelo duro también presenta subpelo. | Conservar Rizado y Duro en fichas existentes hasta confirmar qué opciones se ofrecerán. | Registrar la textura independientemente de la longitud cuando se apruebe el catálogo. |
| Subpelo | Doble capa | Doble capa si se observó y confirmó | No inferir longitud ni textura. Un manto largo con subpelo no cabe en el campo único actual. |
| Especial y desconocido | Acordonado pendiente. No lo sé para incertidumbre. | El [Sphynx de CFA](https://cfa.org/breed/sphynx/) puede tener vello fino. Falta una categoría de pelo escaso o sin pelo. | No equiparar estas condiciones a Corto ni a No lo sé. Confirmar tratamiento y servicio antes de habilitarlas. |

El catálogo propuesto mantiene separadas longitud, textura, subpelo y condiciones especiales. Falta acordar con Nazaret qué combinación prevalece al calcular y qué servicios felinos se pueden reservar. Se mantienen los valores vigentes en la interfaz y la base de datos.

## Peso, suplementos y autorizaciones

- Ficha y simulación aceptan 0,1–150 kg con hasta un decimal significativo. Una tarifa admite límites vacíos. El mínimo está incluido y el máximo excluido. No redondear. Uñas a 9,9 kg cuesta 5 € y a 10 kg cuesta 10 €, ambos de 10 min. Revisar también 24,9/25, 39,9/40 y 150. Un máximo de 150 excluye 150. Sin máximo sí puede cubrirlo.
- 271 reglas activas y 3 inactivas. Permanecen inactivas Corte por debajo de 3,1 kg e Iguala de baño para Pastores y Dogos de 25 a menos de 40 kg. La coincidencia por raza prevalece sobre la general y después decide la prioridad descendente. No unificar etiquetas por compartir precio.
- La carga define ocho extras manuales sin minutos y ninguno online. Activos: nudos localizados 5 € y generalizados 15 € para arreglo y corte, muda 5 € para baño, arreglo y corte, garrapata o espiga 5 € e infestación 10 € también para stripping. Tres referencias inactivas: uñas exótico, retoque y retoque exótico. Los extras suman a ambos extremos del precio. El aviso de nudos añade 30 min en arreglo y corte caninos independientemente del suplemento monetario.
- Stripping requiere aprobación online salvo autorización individual canina con duración propia. Las tres igualas toman los minutos del servicio habitual, no el minuto técnico del archivo. Requieren una visita atendida del servicio base o la propia iguala. Plazo inicial de 35 días inclusive, configurable. Fuera de plazo se necesita confirmar la excepción para mantener el precio. El canal online requiere aprobación. La primera visita corresponde al servicio habitual.
- El paquete carga ocho servicios para perro. No permite deducir precios felinos. Las opciones de contacto directo, aprobación, minutos por nudos, extras y autorizaciones deben contrastarse con el servicio publicado antes de migrar.

## Evidencia local y límites

CatalogImportTest compara las 274 filas importadas con el JSON en H2. Verifica conservación de identificadores de reglas y ediciones al repetir la carga, además de reemplazo explícito y reversión por ambigüedad. DeploymentFoundationTest comprueba lotes, límites, canal, autorización, extras, nudos, plazo y que simular no publique. El simulador compara un caso cada vez y un hueco útil introducido manualmente. No sustituye una consulta de disponibilidad real ni verifica la última visita de un cliente.

La comparación de las filas almacenadas no demuestra que todos los presupuestos tras una migración sean equivalentes. Quedan la conciliación documental, la vinculación de variedades a reglas, el contraste con datos reales y la aceptación comercial de las diferencias.
