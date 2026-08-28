// Fix for Barba.js XMLHttpRequest timeout error
// Solution from Groq - Patch XMLHttpRequest to handle sync timeout

(function() {
    'use strict';
    
    console.log('Fix TFTL - Loading...');
    
    // Patch fetch to intercept external requests
    const originalFetch = window.fetch;
    window.fetch = function(input, init) {
        const url = typeof input === 'string' ? input : (input && input.url) || '';
        
        if (url.includes('r2.dev') && url.includes('tftl')) {
            console.log('Fix TFTL - Intercepted fetch:', url);
            return fetch('json/tftl-logo_white.json');
        }
        
        return originalFetch.apply(this, arguments);
    };
    
    // Patch XMLHttpRequest.open to force async and handle timeout
    const originalOpen = XMLHttpRequest.prototype.open;
    XMLHttpRequest.prototype.open = function(method, url, async, user, password) {
        // Redirect TFTL requests to local
        if (url && url.includes('r2.dev') && url.includes('tftl')) {
            console.log('Fix TFTL - Intercepted XMLHttpRequest:', url);
            url = 'json/tftl-logo_white.json';
            async = true;
        }
        
        // Force async for all requests to prevent timeout error
        return originalOpen.call(this, method, url, true, user, password);
    };
    
    // Override initTFTLjson
    window.initTFTLjson = function() {
        console.log('Fix TFTL - Overridden - Loading local JSON');
    };
    
    console.log('Fix TFTL - Ready (Groq solution applied)');
})();