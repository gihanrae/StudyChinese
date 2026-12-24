const C='study-chinese-v42';
self.addEventListener('install',e=>{self.skipWaiting();e.waitUntil(caches.open(C).then(c=>c.addAll(['./','index.html','manifest.webmanifest','icon-192.png','icon-512.png','css/app.css','js/app.js','data/vocab.js','data/practice.js','data/paper-grain.png','data/paper-mottle.png','data/strokes.js','vendor/hanzi-writer.min.js']).catch(()=>{})))});
self.addEventListener('activate',e=>e.waitUntil(caches.keys().then(k=>Promise.all(k.filter(n=>n!==C).map(n=>caches.delete(n)))).then(()=>self.clients.claim())));
self.addEventListener('fetch',e=>{
  if(e.request.method!=='GET'||e.request.url.includes('translate_tts'))return;
  e.respondWith(caches.open(C).then(async c=>{
    try{
      const r=await fetch(e.request);
      if(r&&(r.ok||r.type==='opaque'))c.put(e.request,r.clone());
      return r;
    }catch(err){
      return (await c.match(e.request))||Response.error();
    }
  }));
});
