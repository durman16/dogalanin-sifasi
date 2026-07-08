// Basit service worker — uygulamayı "kurulabilir" yapar ve arayüz kabuğunu
// çevrimdışı önbelleğe alır. (Modelin kendisi PC'de çalışır, o internetsiz zaten.)
const CACHE = "ai-sohbet-v1";
const ASSETS = ["./index.html", "./manifest.json", "./icon.png"];

self.addEventListener("install", (e) => {
  e.waitUntil(caches.open(CACHE).then((c) => c.addAll(ASSETS)));
  self.skipWaiting();
});

self.addEventListener("activate", (e) => {
  e.waitUntil(
    caches.keys().then((keys) =>
      Promise.all(keys.filter((k) => k !== CACHE).map((k) => caches.delete(k)))
    )
  );
  self.clients.claim();
});

self.addEventListener("fetch", (e) => {
  const url = new URL(e.request.url);
  // Ollama API isteklerine dokunma — her zaman ağdan geçsin.
  if (url.port === "11434" || url.pathname.startsWith("/api/")) return;
  // Arayüz dosyaları: önce önbellek, yoksa ağ.
  e.respondWith(caches.match(e.request).then((r) => r || fetch(e.request)));
});
