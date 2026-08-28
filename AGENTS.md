# AGENTS.md

> **IMPORTANTE**: Los agentes están habilitados para usar modelos de IA. Ver `C:\Users\seiji\AGENTS.md` para comandos.

Static website. No build system, tests, or linting.

## Structure

```
copia-web-jet/
├── css/
│   ├── webflow.min.css    # Estilos principales (local)
│   └── lenis.css          # Smooth scroll (local)
├── js/
│   ├── gsap.min.js        # Animaciones (local)
│   ├── ScrollTrigger.min.js
│   ├── CustomEase.min.js
│   └── lenis.min.js       # Smooth scroll (local)
├── docs/
│   └── ANIMACIONES.md     # Análisis de animaciones del proyecto
├── pagina.html            # HTML principal
├── AGENTS.md              # Este archivo
└── EXTERNAL_DEPS.md       # Dependencias externas documentadas
```

## Recursos Locales vs Externos

- **Local**: CSS + GSAP/Lenis (carpetas `/css/`, `/js/`)
- **Externo**: Imágenes, jQuery, Webflow JS, Barba, Lottie, Globe.gl

Ver `EXTERNAL_DEPS.md` para lista completa.

## Edit workflow

1. Edit `pagina.html` directly
2. Open in browser to preview changes
3. Los recursos JS/CSS locales están en `/css/` y `/js/`

## Errores Conocidos (No Graves)

- **Error CORS Lottie JSON**: Aparece en consola pero no afecta funcionalidad
- Ver `EXTERNAL_DEPS.md` para detalles completos

---

## Lessons Learned (para el futuro)

1. **Buscar refs completas desde el principio** - No buscar patrones parciales, buscar las URLs completas que el usuario menciona
2. **Confiar en el usuario** - Si dice que hay refs externas, creerle y buscarlas más a fondo
3. **No asumir lo que no puedo encontrar** - Si no lo encuentro con mis búsquedas, no significa que no esté ahí
4. **CUMPLIR lo que el usuario dice** - Si el usuario pide algo (como usar Groq), hacerlo inmediatamente sin excusas

---

## Estado Final

- **Imágenes**: ~30 imágenes locales en carpeta `Image/`
- **Fonts**: En `css/fonts/` (GT-America, webflow-icons)
- **Scripts**: JS locales (GSAP, Lenis, Barba, Slater parcheado)
- **Error Barba**: Resuelto con solución de Groq (patch en fix-tftl.js fuerza async=true)