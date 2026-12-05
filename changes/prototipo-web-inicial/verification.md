# Verificación del prototipo

Fecha: 17/11/2026.

## Comprobaciones realizadas

- `npm test`: 10 pruebas correctas. Umbral exacto de 8 horas, plazo configurable, correo sin verificar, cupo inicial, cancelaciones, cuentas validadas y disponibilidad sin solapamientos.
- `npm run build`: TypeScript y compilación Vite correctos. Carga diferida por rutas para separar landing y panel.
- `npm run format:check`: formato consistente con Prettier.
- HTTP 200 de landing, registro, reserva, área cliente, agenda, clientes, catálogo, configuración, entrada TypeScript y logotipo.
- `npm audit --omit=dev --json`: sin vulnerabilidades reportadas en dependencias de ejecución al comprobar.
- Avisos transitivos en herramientas de desarrollo relacionados con picomatch: documentados en README; no se fuerza una degradación de Vite. Vitest se retiró y las pruebas utilizan Node nativo.

## Límite de revisión

Actualización posterior: se ha podido realizar QA mediante pruebas de desarrollo Playwright con WebKit y Edge, sin depender de CUA. 35 pruebas correctas en siete proyectos: 320×740, 390×844, 844×390, 768×1024, 834×1194, 1194×834 y escritorio 1440×1000. Incluyen las ocho rutas principales, menú móvil, reserva/cancelación completas, ficha de clientes, formularios a 16px, agenda semanal/mensual, controles táctiles y guardado de configuración. Se revisaron capturas de landing móvil/escritorio y agenda iPad. Se detectó y corrigió un desbordamiento en iPad durante carga de fuentes. No se ha probado hardware iPad real; la emulación WebKit no garantiza todos los comportamientos del Safari del dispositivo.

El intento inicial con CUA descrito debajo se conserva como historial, no como estado actual de QA.

Se intentó abrir el prototipo con `cua.createBrowserTab`. La herramienta devolvió `Computer Use native pipe is unavailable`. No se ha podido comprobar visualmente escritorio/móvil, foco real en diálogos ni completar recorridos E2E. Los escenarios de interfaz están implementados, pero no se presentan como verificados con navegador. Las respuestas HTTP no prueban el renderizado React.

## Alcance entregado

Frontend de demostración independiente de la API, con datos ficticios persistidos localmente. No modifica el backend ni implementa autenticación, correo, autorización o reservas de producción. No se ha publicado.

Las limitaciones, simplificaciones de horario/tarifas, rutas, instalación y restablecimiento están documentadas en `srm-laguaupeludelya-web/README.md`. El panel demuestra agenda, validación, historial, catálogo y configuración; edición avanzada de perfiles, citas manuales completas, pausas, excepciones, motor tarifario y demás funciones del MVP continúan pendientes de implementación posterior.
