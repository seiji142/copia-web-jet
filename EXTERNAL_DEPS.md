# External Dependencies - Jesko Jets Website

> Documentación de todos los recursos externos del proyecto.
> Fecha: 18 Abril 2026

---

## Estado Final del Proyecto

El sitio ahora funciona con recursos **mayormente locales**.

---

## Recursos Locales ✅

### Imágenes (carpeta `Image/`)

| Archivo | Estado |
|---------|--------|
| og.avif | ✅ Local |
| hero-back.webp | ✅ Local |
| hero-front.webp | ✅ Local |
| hero-front-over.webp | ✅ Local |
| hero-front-new.avif | ✅ Local |
| jet.webp | ✅ Local |
| jet-v.2.webp | ✅ Local |
| sky-about.avif | ✅ Local |
| sky-hero.webp | ✅ Local |
| globe-mask.webp | ✅ Local |
| blueprint-mask.webp | ✅ Local |
| globe-over.webp | ✅ Local |
| globe.webp | ✅ Local |
| city-mask.webp | ✅ Local |
| city-mask-mobile.webp | ✅ Local |
| clouds.webp | ✅ Local |
| benefits-pets.webp | ✅ Local |
| benefits-24h.webp | ✅ Local |
| benefits-onboard.webp | ✅ Local |
| benefits-efficient.webp | ✅ Local |
| jet-blue-print.avif | ✅ Local |
| m-jet-blue-print.avif | ✅ Local |
| window-knob-p-1080.webp | ✅ Local |
| window-knob-2-p-1080.webp | ✅ Local |
| fav_32x32.png | ✅ Local |
| fav-2_32x32.png | ✅ Local |
| globe-map.svg | ✅ Local |
| logo.svg | ✅ Local |
| landscape.svg | ✅ Local |
| radio.svg | ✅ Local |
| noise.png | ✅ Local |

### Fonts (carpeta `css/fonts/`)

| Archivo | Estado |
|---------|--------|
| GT-America-LC-Extended-Bold.woff2 | ✅ Local |
| GT-America-LC-Extended-Medium.woff2 | ✅ Local |
| GT-America-LC-Expanded-Medium.woff2 | ✅ Local |
| webflow-icons.woff2 | ✅ Local |
| webflow-custom.otf | ✅ Local |

### Scripts JS (carpeta `js/`)

| Archivo | Estado |
|---------|--------|
| gsap.min.js | ✅ Local |
| ScrollTrigger.min.js | ✅ Local |
| CustomEase.min.js | ✅ Local |
| SplitText.min.js | ✅ Local |
| lenis.min.js | ✅ Local |
| lottie.min.js | ✅ Local |
| globe.gl.js | ✅ Local |
| jquery-3.5.1.min.js | ✅ Local |
| webflow.schunk.js | ✅ Local |
| webflow.a0aa6ca1.js | ✅ Local |
| barba.core.js | ✅ Local |
| slater-module-original.js | ✅ Local (parcheado) |
| fix-tftl.js | ✅ Local (comentado) |

### CSS (carpeta `css/`)

| Archivo | Estado |
|---------|--------|
| webflow.min.css | ✅ Local |
| lenis.css | ✅ Local |

---

## Recursos Externos Restantes (No Críticos)

| # | Recurso | Tipo | Nota |
|---|--------|------|------|
| 1 | CSS extra (línea 1) | No afecta imágenes |
| 2 | Privacy Policy PDF | Link externo |
| 3 | schema.org | SEO (necesario) |
| 4 | jeskojets.com links | SEO (necesario) |
| 5 | og.mp4 (r2.dev) | Video og (no crítico) |

---

## Errores Conocidos (No Graves)

### Error CORS - Lottie JSON
- **Archivo**: `tftl-logo_white.json`
- **URL**: `https://pub-0b16d9d13b1345e190ead530877e618a.r2.dev/tftl-logo_white.json`
- **Tipo**: Warning de CORS
- **Gravedad**: NO GRAVE
- **Causa**: Script de Slater intenta cargar animación Lottie desde CDN externo

---

## Estado Final

```
copia-web-jet/
├── css/
│   ├── webflow.min.css     ✅ Local
│   └── lenis.css          ✅ Local
├── js/
│   ├── gsap.min.js        ✅ Local
│   ├── ScrollTrigger.min.js ✅ Local
│   ├── CustomEase.min.js  ✅ Local
│   ├── SplitText.min.js  ✅ Local
│   ├── lenis.min.js      ✅ Local
│   ├── lottie.min.js    ✅ Local
│   ├── globe.gl.js       ✅ Local
│   ├── jquery-3.5.1.min.js ✅ Local
│   ├── webflow.schunk.js  ✅ Local
│   ├── webflow.a0aa6ca1.js ✅ Local
│   ├── barba.core.js     ✅ Local
│   └── slater-module-original.js ✅ Local (parcheado)
├── Image/               ✅ ~30 imágenes locales
├── json/
│   └── tftl-logo_white.json ✅ Local
├── pagina.html           ✅ Actualizado
├── server.py            ✅ Servidor con CORS
└── EXTERNAL_DEPS.md     ✅ Este archivo
```

---

## Cómo Ejecutar

```bash
# Iniciar servidor
python server.py

# Abrir en navegador
http://localhost:8080/pagina.html
```

---

*Documento actualizado 18 Abril 2026*