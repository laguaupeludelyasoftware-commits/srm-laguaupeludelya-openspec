## Context

Frontend vacío; backend generado aún sin corregir. Aplicar criterios de calidad y decisiones de descubrimiento, sin dar por implementada seguridad de servidor.

## Goals / Non-Goals

**Goals:** prototipo local adaptable con landing, área cliente y panel de gestión; formularios y acciones demostrativas coherentes; documentación en español.

**Non-Goals:** API, correos reales, contraseñas almacenadas, autenticación de producción, SEO definitivo, facturación y personal.

## Decisions

- Ampliación solicitada: la mayoría de clientes accederán por móvil y la dueña usará iPad. Priorizar controles táctiles, inputs sin zoom de iOS, listados legibles y agenda con desplazamiento contenido. Conservar diseño de escritorio. Verificar con pruebas Playwright de desarrollo y navegador instalado cuando la herramienta CUA no está disponible.

- React/TypeScript/Vite, Router, Tailwind, componentes de composición al estilo shadcn/ui con primitivas Radix para diálogos, Motion y Query. Se evita Next porque ya hay backend independiente y el prototipo no resuelve todavía indexación.
- Componentes compartidos y funcionalidades por dominio, repositorio local versionado de demostración y reglas puras comprobables. Query prepara la frontera de datos; no inventar endpoints.
- Paleta crema/salvia/topo, tipografía editorial, logotipo facilitado y motivos vectoriales. Sin testimonios o datos comerciales inventados.
- Selector explícito de demostración en vez de login falso. Registro simulado sin almacenar contraseña, paso visible de verificación simulada y accesos diferenciados cliente/dueña.
- Servicio y precio se copian en cada cita para conservar su contexto al editar catálogo. Duración y horarios de ejemplo se usan solo para el prototipo de una profesional y una cita cada vez, sin convertir esta hipótesis en decisión definitiva de negocio.
- Rechazar requiere motivo; asistencia permite validar. Cancelaciones aplican el umbral configurado y la política inicial en datos locales.

## Risks / Trade-offs

- Estado local manipulable → aviso permanente de demostración, sin datos reales, sin claims de seguridad.
- Huso horario y concurrencia → usar hora local para demostración; aclarar que backend implementará Europe/Madrid y control transaccional.
- Reglas abiertas → documentar simplificaciones y no ampliar el alcance funcional de producción silenciosamente.

## Migration Plan

Instalación npm, compilación y arranque local. API se conectará en un cambio posterior sustituyendo el adaptador local. No se publica ni se toca la API. Para restablecer, eliminar la única clave local de demostración desde el panel.

## Open Questions

Duraciones definitivas, datos obligatorios finales, indexación, política sobre citas existentes al cambiar plazo y reprogramación.
