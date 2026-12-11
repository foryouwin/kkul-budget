// ⚠️ 앱 파일을 수정해서 다시 올릴 때마다 이 VERSION 값을 꼭 올려주세요.
//    (index.html 안의 APP_VERSION 도 같은 값으로 맞춰주세요)
const VERSION = '1.0.1';
const CACHE = 'kkul-' + VERSION;
const ASSETS = [
  './',
  './index.html',
  './manifest.webmanifest',
  './icons/icon-192.png',
  './icons/icon-512.png',
  './icons/apple-touch-icon.png'
];

self.addEventListener('install', (e) => {
  // 캐시 우회(reload)로 항상 서버의 최신 파일을 받아 저장
  e.waitUntil(
    caches.open(CACHE).then((c) =>
      Promise.all(ASSETS.map((u) => fetch(new Request(u, { cache: 'reload' })).then((r) => c.put(u, r))))
    )
  );
  // 자동으로 바로 교체하지 않고, 앱의 [업데이트] 버튼을 기다림
});

self.addEventListener('message', (e) => {
  if (e.data === 'SKIP_WAITING') self.skipWaiting();
  if (e.data === 'GET_VERSION' && e.source) e.source.postMessage({ type: 'VERSION', version: VERSION });
});

self.addEventListener('activate', (e) => {
  e.waitUntil(
    caches.keys()
      .then((keys) => Promise.all(keys.filter((k) => k.startsWith('kkul-') && k !== CACHE).map((k) => caches.delete(k))))
      .then(() => self.clients.claim())
  );
});

self.addEventListener('fetch', (e) => {
  const req = e.request;
  if (req.method !== 'GET') return;
  const url = new URL(req.url);
  if (url.origin !== location.origin) return; // 폰트 등 외부 리소스는 브라우저에 맡김
  e.respondWith(
    caches.match(req, { ignoreSearch: true }).then((hit) => {
      if (hit) return hit;
      if (req.mode === 'navigate') return caches.match('./index.html').then((r) => r || fetch(req));
      return fetch(req);
    })
  );
});
