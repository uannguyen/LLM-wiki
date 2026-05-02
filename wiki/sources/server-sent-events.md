---
title: "Server Sent Events"
type: source
tags: [javascript, network, realtime]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Server Sent Events

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2023
**Link gốc**: https://javascript.info/server-sent-events

## Tóm tắt

`EventSource` API (Server-Sent Events) cho phép server push data theo chiều server→client qua HTTP thông thường. Kết nối persistent, tự reconnect, chỉ text. Simpler than WebSocket khi không cần bi-directional.

Server gửi events theo format: `data: message\n\n`. Hỗ trợ named events, event IDs (resume sau reconnect), custom retry time.

## Điểm chính

- `new EventSource(url)` — mở kết nối persistent
- `source.onmessage = e => e.data` — nhận message
- `source.addEventListener('eventName', ...)` — named events
- Auto-reconnect sau vài giây nếu mất kết nối
- `id:` field → server gửi `Last-Event-ID` header khi reconnect
- Server response format: `data: text\n\n` (double newline = end of event)
- Chỉ one-directional (server→client), chỉ text, HTTP thường — đơn giản hơn WebSocket

## Khái niệm liên quan

[[concepts/networking|Networking]], [[sources/websocket|WebSocket]], [[sources/long-polling|Long Polling]]
