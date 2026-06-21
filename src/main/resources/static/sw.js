const CACHE_NAME = 'vidhyavahan-v17';
const STATIC_ASSETS = [
    '/',
    '/index.html',
    '/css/app.css',
    '/js/app.js',
    '/img/logo.jpg',
    '/img/lnct-logo.png',
    '/img/everion-logo.jpg',
    '/img/hero-bg.jpg',
    '/img/login-bg.jpg',
    '/manifest.json'
];

self.addEventListener('install', (event) => {
    event.waitUntil(
        caches.open(CACHE_NAME)
            .then(cache => cache.addAll(STATIC_ASSETS))
            .then(() => self.skipWaiting())
    );
});

self.addEventListener('activate', (event) => {
    event.waitUntil(
        caches.keys().then(keys =>
            Promise.all(keys.filter(k => k !== CACHE_NAME).map(k => caches.delete(k)))
        ).then(() => self.clients.claim())
    );
});

self.addEventListener('fetch', (event) => {
    const { request } = event;
    const url = new URL(request.url);

    if (request.method !== 'GET') return;

    // API calls: network-first, fall back to cache for offline
    if (url.pathname.startsWith('/api/') || url.pathname.startsWith('/buses/')) {
        event.respondWith(
            fetch(request)
                .then(resp => {
                    const clone = resp.clone();
                    caches.open(CACHE_NAME).then(cache => cache.put(request, clone));
                    return resp;
                })
                .catch(() => caches.match(request))
        );
        return;
    }

    // Static assets: stale-while-revalidate
    // Serve cached version instantly (performance), but fetch fresh copy
    // in the background so next load always has latest changes.
    event.respondWith(
        caches.open(CACHE_NAME).then(cache =>
            cache.match(request).then(cached => {
                const networkFetch = fetch(request).then(response => {
                    if (response.ok) cache.put(request, response.clone());
                    return response;
                }).catch(() => cached);

                return cached || networkFetch;
            })
        )
    );
});
