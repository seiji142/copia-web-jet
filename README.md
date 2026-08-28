# copia-web-jet

Sitio web estático (landing page).

## Levantar el sitio

```powershell
cd copia-web-jet
python server.py
```

Abrir: http://localhost:8080/pagina.html

## Parar el servidor

```powershell
taskkill /f /im python.exe
```

## Estructura

- `pagina.html` — HTML principal
- `css/` — Estilos (webflow, lenis)
- `js/` — Scripts (GSAP, Lenis, ScrollTrigger)
- `Image/` — Imágenes locales
- `server.py` — Servidor HTTP con CORS

## Notas

- Puerto: 8080 (configurable en server.py)
- CORS habilitado por defecto
- No requiere npm ni build