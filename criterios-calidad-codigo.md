# Calidad y documentación del código

Fecha: 17/11/2026.
Estado: criterio de desarrollo acordado por el usuario. Aplicable al backend y frontend del producto, incluido el MVP. No acredita que el código generado ya lo cumpla.

## Documentación en español

El código debe permitir comprender qué hace cada operación, para qué existe y por qué se aplican sus reglas. La documentación se mantendrá junto al código y se actualizará con los cambios de comportamiento.

- En Java se utilizará Javadoc correcto para clases, interfaces y métodos propios de la aplicación. Describir propósito y responsabilidad; en cada método, explicar su papel y las reglas o decisiones relevantes, sin limitarse a repetir el nombre.
- Utilizar `@param`, `@return` y `@throws` cuando correspondan. Documentar restricciones, efectos secundarios y errores relevantes para quien invoque la operación, sin inventar garantías.
- En el frontend se utilizará JSDoc/TSDoc compatible con TypeScript para componentes, hooks, servicios, funciones y contratos propios. Explicar finalidad, entradas, resultado, estados y efectos relevantes según corresponda.
- Los comentarios internos explicarán decisiones, excepciones y motivos no evidentes, especialmente reglas de reservas, permisos, validaciones y sincronización de datos.
- Los textos explicativos estarán en español. Esto no obliga a traducir identificadores, APIs o etiquetas estándar de documentación.
- Evitar comentarios que narren cada instrucción, documentación desactualizada y explicaciones repetidas. El código trivial o generado no requiere comentarios redundantes: centrar la documentación en el contrato y el contexto útil. No se exige escribir manualmente documentación para accesores generados por Lombok.
- Distinguir comportamiento implementado de futuras ideas; no describir una intención pendiente como una garantía actual.

## Código claro y responsabilidades concretas

- Métodos, funciones y componentes con una responsabilidad concreta y nombres expresivos.
- Mantener funciones de tamaño razonable, con pocos niveles de anidación y flujo fácil de seguir. Dividir cuando existan responsabilidades distintas o complejidad que dificulte entenderlas; no imponer un límite arbitrario de líneas ni fragmentar sin aportar claridad.
- Evitar condiciones complejas repetidas, valores de negocio sin nombre, duplicación de reglas y dependencias innecesarias entre módulos.
- Mantener las reglas del negocio en los servicios/dominios del backend, sin trasladarlas a controladores, repositorios o componentes visuales.
- En frontend, separar presentación, acceso a la API y coordinación del estado cuando la complejidad lo requiera; evitar componentes que concentren formularios, consultas y reglas sin límites claros.
- Reutilizar cuando exista una necesidad real, sin crear abstracciones genéricas o interfaces de una única implementación por rutina.
- Preferir dependencias explícitas, validaciones claras y tratamiento de errores coherente, evitando ocultar fallos o capturar excepciones sin una respuesta definida.
- Aplicar estas convenciones a código nuevo y a las partes que se modifiquen, revisando la base generada antes de considerarla lista para uso.

## Criterio de revisión

Una tarea de implementación no estará terminada solo porque compile: deberá comprobarse que su código se entiende, que las responsabilidades están delimitadas y que la documentación en español refleja el comportamiento y sus motivos. Las verificaciones y pruebas se ajustarán a los riesgos del cambio; no se exige crear pruebas que solo repitan detalles de implementación.
