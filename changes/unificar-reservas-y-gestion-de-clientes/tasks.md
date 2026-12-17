[Estado, evidencias y próximos pasos del 17/12/2026](avance-implementacion.md). Las casillas abiertas incluyen trabajo parcial.

## 1. Cuenta y mascotas

- [ ] 1.1 Verificar datos y referencias de los tres repositorios antes de migrar. Conservar servicios y tarifas. Unificar cuenta, campos obligatorios, DNI/NIE único y errores de duplicidad en ambos canales. Probar altas simultáneas.
- [x] 1.2 Probar alta por Nazaret, varias mascotas y visitas, activación por código y primera contraseña, acceso al mismo historial y uso continuado sin acceso web.
- [x] 1.3 Sustituir meses por nacimiento obligatorio y precisión. Probar fechas imposibles, futuras y aproximadas en alta, perfil, gestión y reserva manual.
- [x] 1.4 Compartir razas y variedades con tarifas. Probar alias, mestizos, especie, desconocidas, fallos de catálogo y actualización de precio y duración tras editar.

## 2. Disponibilidad

- [x] 2.1 Sustituir el intervalo online fijo y retirar topes mañana/tarde. Incorporar editor con ejemplos, preparación y antelación común. Mantener el plazo de cancelación por cita.
- [x] 2.2 Compartir horario efectivo y cálculo de huecos entre consulta, alta y reprogramación. Probar cierres a 90, 91 y 120 minutos, extras, nudos, descansos, excepciones, bloqueos y concurrencia.
- [x] 2.3 Probar inicio tras cita fuera de cuadrícula y recomendaciones sin ocultar alternativas.

## 3. Agenda y comunicaciones

- [x] 3.1 Implementar franjas, sombreado, bloqueos, panel lateral y previsualización. Probar día, semana, ratón, teclado y móvil.
- [x] 3.2 Implementar arrastre y edición exclusiva de gestión con confirmación, motivo, recálculo y ajustes manuales. Probar conflictos sin perder la cita y prohibir edición por el cliente también en API.
- [ ] 3.3 Registrar avisos por cambio y canal. Verificar la matriz de eventos, cuenta sin activar, preferencias de WhatsApp, motivos, privacidad, reintentos y recordatorios obsoletos.

## 4. Historial, sesión y ubicación

- [x] 4.1 Probar historial vacío, filtros, importes, recomendaciones, cancelación y nueva reserva con condiciones actualizadas.
- [x] 4.2 Probar persistencia opcional solo en gestión, caducidad a 30 días y revocación.
- [x] 4.3 Probar búsqueda, marcador, guardado, cancelación y coincidencia con el destino público.

## 5. Auditoría transversal y validación integral al final

- [ ] 5.1 Tras los bloques anteriores, contrastar especificaciones, interfaz, API, persistencia, comunicaciones y pruebas en los 14 ámbitos acordados. Cubrir autenticación, clientes, mascotas, catálogo, cálculo, horarios, reservas, agenda, ciclo de citas, avisos, perfil e historial, configuración, interfaz y calidad técnica.
- [ ] 5.2 Revisar expresamente los hallazgos preliminares AUD-001 a AUD-006. Evaluar borrado de cuentas con citas futuras sin aviso, cambios semanales frente a excepciones, restos de CLIENT_PROFILE, conflictos de correo y DNI, retirada de extras con solicitudes o citas y motivos opcionales de cancelación. Verificar antes de dar por resuelto cada caso.
- [ ] 5.3 Registrar por hallazgo identificador, prioridad, categoría, estado, reproducción, evidencia, comportamiento actual y esperado, impacto, solución y pruebas. Diferenciar defectos, riesgos, decisiones sustituidas y mejoras. Revisar también cachés, código de demostración, accesibilidad y diseño adaptable.
- [ ] 5.4 Ejecutar regresión integral en entorno de pruebas, documentar pendientes, contrastar requisitos y sincronizar las specs solo al completar el cambio.
