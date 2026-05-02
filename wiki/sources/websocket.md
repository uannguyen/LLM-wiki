---
title: "WebSocket"
type: source
tags: [javascript, network, websocket]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# WebSocket

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2023
**Link gốc**: https://javascript.info/websocket

## Tóm tắt

WebSocket cung cấp kết nối persistent, bi-directional giữa browser và server. Sau handshake HTTP ban đầu, giao thức chuyển sang WebSocket — không cần tạo HTTP request mới cho mỗi message. Phù hợp cho real-time apps: game, trading, chat.

URL scheme: `ws://` (unencrypted, dùng `wss://` cho production). 4 events: `open`, `message`, `error`, `close`. Gửi data: `socket.send(data)` — hỗ trợ string, ArrayBuffer, Blob. Nhận: `socket.onmessage = e => e.data`.

## Điểm chính

- `new WebSocket("wss://host/path")` — tạo và kết nối
- 4 events: `open`, `message`, `error`, `close`
- `socket.send(data)` gửi; `event.data` nhận
- `wss://` = WebSocket over TLS (như HTTPS) — luôn dùng trên production
- `socket.readyState`: 0=CONNECTING, 1=OPEN, 2=CLOSING, 3=CLOSED
- Close codes: 1000 (normal), 1006 (connection lost abnormally)
- Khác EventSource: bi-directional, binary support; nhưng phức tạp hơn

## Khái niệm liên quan

[[concepts/networking|Networking]], [[sources/server-sent-events|Server Sent Events]], [[sources/long-polling|Long Polling]]
