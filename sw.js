const CACHE='jarvis-v3';
const ESSENCIAL=['./','./index.html','./manifest.json','./icon.svg','./icon-192.png','./icon.png'];
self.addEventListener('install', e => { e.waitUntil(caches.open(CACHE).then(c => Promise.all(ESSENCIAL.map(a => c.add(a).catch(() => {})))).then(() => self.skipWaiting())); });
self.addEventListener('activate', e => { e.waitUntil(caches.keys().then(ks => Promise.all(ks.filter(k => k !== CACHE).map(k => caches.delete(k)))).then(() => self.clients.claim())); });
self.addEventListener('fetch', e => { if(e.request.method!=='GET')return; e.respondWith(fetch(e.request).then(r => { if(r&&r.ok){const c=r.clone();caches.open(CACHE).then(cache => cache.put(e.request,c)).catch(()=>{});} return r; }).catch(() => caches.match(e.request).then(g => g || caches.match('./index.html')))); });
