---
title: "Networking trong JavaScript"
type: concept
tags: [javascript, network, fetch, xhr]
sources: [fetch, fetch-api, fetch-abort, fetch-cross-origin-requests, fetch-download-progress, xmlhttprequest, websocket, url-objects, formdata, long-polling, server-sent-events]
created: 2026-05-02
updated: 2026-05-02
---

# Networking trong JavaScript

Tổng quan các cơ chế giao tiếp mạng từ browser.

## Fetch API (hiện đại)

```javascript
let response = await fetch(url, options);
if (!response.ok) throw new Error(`HTTP ${response.status}`);
let data = await response.json();
```

- Trả về Response object; body đọc một lần
- Không reject khi HTTP error (4xx/5xx) — phải check `response.ok`
- `AbortController` + `signal` để cancel

## XMLHttpRequest (legacy)

Vẫn cần cho: upload progress tracking, old browser support.
```javascript
xhr.upload.onprogress = e => console.log(e.loaded / e.total);
```

## Real-time Communication

| Method | Direction | Protocol | Auto-reconnect |
|--------|-----------|----------|----------------|
| Long Polling | bi-dir (simulated) | HTTP | manual |
| Server-Sent Events | server→client | HTTP | built-in |
| WebSocket | bi-directional | WS | manual |

- **Long polling**: đơn giản nhất, phù hợp low-frequency updates
- **SSE / EventSource**: streaming từ server, HTTP thông thường, simpler than WS
- **WebSocket**: real-time bi-dir, game/trading/chat, cần `wss://` trên production

## CORS

- Simple requests: browser check `Access-Control-Allow-Origin` trên response
- Non-simple (PUT/DELETE/custom headers): preflight OPTIONS request trước
- Credentials: cần `credentials: 'include'` + server `ACAC: true` + specific origin

## URL

`new URL(str)` — parse URL; `url.searchParams.append(k, v)` — safe query params.

## Nguồn

[[sources/fetch|Fetch]], [[sources/xmlhttprequest|XMLHttpRequest]], [[sources/websocket|WebSocket]], [[sources/server-sent-events|Server Sent Events]], [[sources/long-polling|Long Polling]], [[sources/fetch-cross-origin-requests|Fetch CORS]], [[sources/url-objects|URL Objects]]
