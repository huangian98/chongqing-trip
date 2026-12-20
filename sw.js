const CACHE='cq-trip-core-v9';
const CORE=['./index.html','./manifest.webmanifest','./assets/panda-192.png','./assets/panda-512.png','./assets/panda-maskable.png'];
self.addEventListener('install',event=>{event.waitUntil(caches.open(CACHE).then(c=>c.addAll(CORE.map(path=>new Request(path,{cache:'reload'})))).then(()=>self.skipWaiting()));});
self.addEventListener('activate',event=>{event.waitUntil(caches.keys().then(keys=>Promise.all(keys.filter(k=>k.startsWith('cq-trip-core-')&&k!==CACHE).map(k=>caches.delete(k)))).then(()=>self.clients.claim()));});
self.addEventListener('fetch',event=>{const req=event.request;if(req.method!=='GET')return;const u=new URL(req.url);if(u.origin!==self.location.origin)return; // do not prefetch or bulk-cache third-party maps
if(req.mode==='navigate'||u.pathname.endsWith('/manifest.webmanifest')){
  const fallback=req.mode==='navigate'?'./index.html':'./manifest.webmanifest';
  event.respondWith(fetch(req,{cache:'no-cache'}).catch(()=>caches.match(fallback)));
  return;
}
event.respondWith(caches.match(req).then(cached=>cached||fetch(req)));});
