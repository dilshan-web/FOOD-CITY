const CACHE_NAME = 'dsk-pos-offline-v2';
const ASSETS = [
  './',
  './index.html',
  './pos_icon.ico',
  './tailwindcss.js',
  './chart.umd.min.js',
  './html5-qrcode.min.js',
  './all.min.css',
  './fa-solid-900.woff2',
  './fa-regular-400.woff2',
  './fa-brands-400.woff2',
  './fa-v4compatibility.woff2',
  './fonts.css',
  './sinhala_1.woff2',
  './latin_2.woff2',
  './latin_3.woff2',
  './latin_4.woff2',
  './latin_5.woff2',
  './latin_6.woff2',
  './latin_7.woff2',
];

self.addEventListener('install', (event) => {
  event.waitUntil(
    caches.open(CACHE_NAME).then((cache) => cache.addAll(ASSETS)).then(() => self.skipWaiting())
  );
});

self.addEventListener('activate', (event) => {
  event.waitUntil(
    caches.keys().then((keys) =>
      Promise.all(keys.filter((k) => k !== CACHE_NAME).map((k) => caches.delete(k)))
    ).then(() => self.clients.claim())
  );
});

self.addEventListener('fetch', (event) => {
  event.respondWith(
    caches.match(event.request).then((cached) => cached || fetch(event.request).catch(() => cached))
  );
});
