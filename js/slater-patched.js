// Slater Patched - Elimina dependencias externas problemáticas
// Este archivo hace override de las funciones de Slater que cargan recursos externos

(function() {
    console.log('Slater Patched - Loading...');
    
    // Override initTFTLjson - usar archivo local en lugar de R2
    window.initTFTLjson = function() {
        console.log('Using local TFTL JSON');
        // El archivo JSON ya está disponible localmente en json/tftl-logo_white.json
        // Si hay código que intenta cargarlo desde R2, usará el archivo local
        const lottieContainer = document.querySelector('.tftl-lottie');
        if (lottieContainer && typeof lottie !== 'undefined') {
            lottie.loadAnimation({
                container: lottieContainer,
                renderer: 'svg',
                loop: true,
                autoplay: true,
                path: 'json/tftl-logo_white.json'
            });
        }
    };
    
    // Override initLottieAutoplay - deshabilitar o usar versión local si es posible
    window.initLottieAutoplay = function() {
        console.log('Lottie autoplay - skipped (requires local JSON files)');
        // Esta función carga varios JSONs de Lottie desde外部 URLs
        // Por ahora la deshabilitamos para evitar CORS
        // Si hay animaciones Lottie críticas, necesitaríamos descargar esos JSONs también
    };
    
    // Mantener otras funciones intactas pero sin las problematicas
    // Las siguientes funciones se ejecutarán normalmente:
    // - initLenis() - ya tenemos lenis.min.js local
    // - initThemeChange() - interno
    // - initPreloader() - interno
    // - initPageTransitions() - interno (Barba)
    // - initAllParallax() - interno (GSAP)
    // - initScrollElementsReveal() - interno
    // - etc.
    
    console.log('Slater Patched - Functions overridden');
})();