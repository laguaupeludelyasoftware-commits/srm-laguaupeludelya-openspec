## 1. Diagnóstico en producción

- [ ] 1.1 Confirmar el dominio público y revisar en Search Console la portada, la canonical detectada y las URLs operativas que aparezcan indexadas. Guardar una referencia de impresiones, clics y consultas locales si hay datos.
  - Dominio confirmado como `https://www.laguaupeludelya.es/`. Pendiente la parte de Search Console.
- [ ] 1.2 Verificar el Perfil de Empresa y cotejar el nombre, categoría, dirección, teléfono, horario y enlace web con los datos del local.
- [ ] 1.3 Registrar una medición móvil de la landing con PageSpeed Insights y distinguir datos de campo de datos de laboratorio.
  - La API de PageSpeed devolvió 429. Referencia móvil de laboratorio con Lighthouse antes de los cambios. Rendimiento 76/100, LCP 4,7 s, CLS 0 y TBT 60 ms. Pendiente cotejar datos de campo.

## 2. Implementación futura

- [x] 2.1 Actualizar título, descripción y texto local del HTML inicial. Mantener el contenido editable y explicar en el panel el papel de los campos relacionados con el SEO.
- [ ] 2.2 Configurar canonical, sitemap y robots en producción. Aplicar `noindex` a las rutas operativas y devolver 404 en rutas inexistentes sin romper recargas de rutas válidas.
  - Implementado y comprobado en Nginx local. Pendiente el despliegue. El dominio sin www redirige actualmente con 302.
- [ ] 2.3 Añadir y validar `LocalBusiness` con los datos confirmados del local. Revisar las vistas previas de enlaces compartidos y añadir Open Graph si se necesita.
  - Implementados `LocalBusiness` y Open Graph a partir de los datos publicados. Pendiente el cotejo con el Perfil de Empresa y verificar las vistas previas en producción.
- [ ] 2.4 Corregir los cuellos de botella que muestre la medición móvil, empezando por los que afecten al contenido inicial.
  - Preparadas conexiones tempranas a las fuentes, prioridad del logotipo principal y compresión HTTP. Pendiente medir el efecto en producción y decidir sobre variantes de imagen.

## 3. Verificación tras desplegar

- [ ] 3.1 Inspeccionar las respuestas HTTP y el HTML inicial y renderizado. Probar accesos directos a landing, reservas, cuenta, gestión y una URL inexistente.
  - Verificación local con Nginx y Playwright. Pendiente repetir las comprobaciones en el dominio público después de desplegar la API y la web.
- [ ] 3.2 Validar el marcado del negocio, enviar el sitemap y comprobar la portada con la inspección de URL de Search Console.
- [ ] 3.3 Repetir la medición móvil y volver a consultar la cobertura e impresiones locales cuando haya datos suficientes.

La implementación local de esta sesión quedó en API `98ddf84` y web `cfeefae`. Los ajustes de publicación y las comprobaciones en el dominio público siguen pendientes.


[Seguimiento transversal y pendientes del 16/12/2026](../unificar-reservas-y-gestion-de-clientes/avance-implementacion.md)
