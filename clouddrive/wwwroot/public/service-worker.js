const CACHE_NAME = 'clouddrive-cache-v3';
const HASHED_ASSET_RE = /-[0-9a-f]{16}(?:_bg)?\.(?:wasm|js|css)$/;

self.addEventListener('install', event => {
    self.skipWaiting();
});

self.addEventListener('activate', event => {
    event.waitUntil(
        caches.keys().then(keys =>
            Promise.all(keys.filter(k => k !== CACHE_NAME).map(k => caches.delete(k)))
        ).then(() => self.clients.claim())
    );
});

self.addEventListener('fetch', event => {
    const request = event.request;

    // Only handle same-origin GET requests for static assets
    if (request.method !== 'GET') return;

    const url = new URL(request.url);
    if (url.origin !== location.origin) return;

    // Don't intercept API, gRPC, or navigation — let the browser handle natively.
    // Calling event.respondWith(fetch(..)) wraps errors in SW handler, producing
    // "TypeError: Failed to fetch" instead of the browser's own error page.
    if (!(/\.(wasm|js|css|png|ico|woff2?|ttf|svg)$/.test(url.pathname))) return;

    if (HASHED_ASSET_RE.test(url.pathname)) {
        // Content-hashed bundles are immutable: serve from cache immediately, populate on miss.
        event.respondWith(
            caches.open(CACHE_NAME).then(cache =>
                cache.match(request).then(cached => {
                    if (cached) return cached;
                    return fetch(request).then(response => {
                        if (response.ok) cache.put(request, response.clone());
                        return response;
                    });
                })
            )
        );
        return;
    }

    // Stale-while-revalidate for other static assets: fast repeat loads with background freshness.
    event.respondWith(
        caches.open(CACHE_NAME).then(cache =>
            cache.match(request).then(cached => {
                const network = fetch(request)
                    .then(response => {
                        if (response.ok) cache.put(request, response.clone());
                        return response;
                    })
                    .catch(() => cached);
                return cached || network;
            })
        )
    );
});
