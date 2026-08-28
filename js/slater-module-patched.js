// Slater Module - Patched Version
// This file replaces the problematic functions in the original Slater module

// Original functions are preserved, only problematic ones are disabled

(function() {
    console.log('Slater Module Patched - Loading...');
    
    // Disable initTFTLjson - it tries to load JSON from R2 (CORS issue)
    window.initTFTLjson = function() {
        console.log('initTFTLjson disabled (CORS issue)');
        // Do nothing - the Lottie animation won't play but site works
    };
    
    // Disable initLottieAutoplay - may load external JSONs
    window.initLottieAutoplay = function() {
        console.log('initLottieAutoplay disabled');
        // Do nothing - some Lottie animations won't play
    };
    
    // Keep initScripts but with patched versions
    window.initScripts = function() {
        // These should work fine
        if (typeof initLenis === 'function') initLenis();
        if (typeof initThemeChange === 'function') initThemeChange();
        if (typeof initCurrentTime === 'function') initCurrentTime();
        if (typeof initFavicon === 'function') initFavicon();
        if (typeof initOther === 'function') initOther();
        if (typeof initAllParallax === 'function') initAllParallax();
        if (typeof initScrollElementsReveal === 'function') initScrollElementsReveal();
        if (typeof initBlockReveal === 'function') initBlockReveal();
        if (typeof initHighlightText === 'function') initHighlightText();
        if (typeof initMagneticEffect === 'function') initMagneticEffect();
        if (typeof initGlobeMaskFollow === 'function') initGlobeMaskFollow();
        if (typeof initBtnCtaHover === 'function') initBtnCtaHover();
        if (typeof initBtnHover === 'function') initBtnHover();
        if (typeof initNavItemHover === 'function') initNavItemHover();
        if (typeof initLinkHover === 'function') initLinkHover();
        if (typeof initPopups === 'function') initPopups();
        if (typeof initMenu === 'function') initMenu();
        
        // These are disabled
        // initLottieAutoplay();
        // initTFTLjson();
        
        if (typeof initBenefitsAccordion === 'function') initBenefitsAccordion();
        if (typeof initLoopingWords === 'function') initLoopingWords();
        if (typeof initFormSuccessToggle === 'function') initFormSuccessToggle();
        if (typeof initFlickerShake === 'function') initFlickerShake();
        
        console.log('initScripts completed (with disabled Lottie functions)');
    };
    
    // Keep other essential functions
    if (typeof initPreloader !== 'undefined') {
        window.initPreloaderOriginal = initPreloader;
    }
    
    if (typeof initPageTransitions !== 'undefined') {
        window.initPageTransitionsOriginal = initPageTransitions;
    }
    
    console.log('Slater Module Patched - Ready');
})();