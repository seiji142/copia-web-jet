# Animaciones del Proyecto copia-web-jet

Este proyecto es una réplica del sitio jeskojets.com y usa varias tecnologías de animación.

---

## Tecnologías de Animación

| Tecnología | Archivo | Función |
|------------|---------|---------|
| **GSAP** | gsap.min.js | Animaciones principales |
| **ScrollTrigger** | ScrollTrigger.min.js | Animaciones basadas en scroll |
| **CustomEase** | CustomEase.min.js | Curvas de easing personalizadas |
| **Barba.js** | barba.core.js | Transiciones entre páginas |
| **Lottie** | lottie.min.js | Animaciones vectoriales (JSON) |
| **Globe.gl** | globe.gl.js | Globo 3D interactivo |
| **Lenis** | lenis.min.js | Smooth scroll |

---

## Animaciones Identificadas

| # | Animación | Descripción | Tecnología |
|---|-----------|-------------|------------|
| 1 | **Hero animations** | Animaciones del banner principal | GSAP + ScrollTrigger |
| 2 | **Parallax scroll** | Efecto parallax en imágenes | ScrollTrigger |
| 3 | **Globo 3D** | Mapa interactivo mundial | Globe.gl |
| 4 | **Text reveal** | Revelado de texto al hacer scroll | GSAP |
| 5 | **Marquee** | Texto animado en movimiento continuo | CSS animation |
| 6 | **Transiciones de página** | Transiciones fluidas entre páginas | Barba.js |
| 7 | **Smooth scroll** | Scroll suave | Lenis |
| 8 | **Lottie animations** | Animaciones de logo (TFTL) | Lottie + JSON |

---

## Detalles de las Animaciones

### 1. Globo interactivo
- Usa `globe.gl.js` con máscara SVG y datos de ciudades
- Muestra rutas de vuelos a ciudades como New York, Cairo, Hong Kong, etc.

### 2. Parallax
- Imágenes con efecto parallax en scroll (`parallax="w"`)
- Se aplica a imágenes de beneficios y media

### 3. Reveal de texto
- Efectos `data-div-reveal="true"` y `data-highlight-text=""`
- Revelan contenido al hacer scroll

### 4. Transiciones Barba
- Transiciones con `data-barba="wrapper"` y `data-barba="container"`
- Permite navegación sin recargar la página

### 5. Cards con animaciones
- Factoids y beneficios con animaciones al hacer scroll
- ScrollTrigger para activar animaciones

### 6. Marquee
- Texto animado con `animation: marquee 48s linear infinite reverse`
- Usado en secciones de texto continuo

---

## Archivos Relevantes

```
js/
├── gsap.min.js              # Core GSAP
├── ScrollTrigger.min.js     # ScrollTrigger
├── CustomEase.min.js        # Easing
├── globe.gl.js              # Globo 3D
├── lottie.min.js            # Lottie player
├── lenis.min.js             # Smooth scroll
├── barba.core.js            # Page transitions
├── slater-module-original.js # Script de Webflow
├── slater-module-patched.js  # Script parcheado
├── slater-patched.js        # Script parcheado
└── fix-tftl.js              # Fix para Lottie y Barba

json/
└── tftl-logo_white.json     # Animación Lottie del logo TFTL
```

---

## Notas Técnicas

- **Error CORS Lottie JSON**: Aparece en consola pero no afecta funcionalidad (ver EXTERNAL_DEPS.md)
- **Barba timeout**: Resuelto con solución de Groq (patch en fix-tftl.js fuerza async=true)
- **Globo 3D**: Usa datos de ciudades desde código JavaScript embebido

---

*Documento generado automaticamente*