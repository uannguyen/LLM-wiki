---
title: "Long Polling"
type: source
tags: [javascript, network, realtime]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Long Polling

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2023
**Link gốc**: https://javascript.info/long-polling

## Tóm tắt

Long polling là kỹ thuật giả lập kết nối persistent bằng cách giữ HTTP request mở đến khi server có message. Client gửi request → server giữ kết nối (không respond ngay) → khi có message server respond → client nhận và ngay lập tức gửi request mới.

Đơn giản hơn WebSocket, không cần protocol đặc biệt. Phù hợp khi messages không thường xuyên. Nhược điểm: latency cao hơn WebSocket/SSE khi nhiều messages liên tiếp.

## Điểm chính

- Server giữ request mở đến khi có message (thay vì respond ngay với "no data")
- Client: ngay sau khi nhận response → gửi request mới (infinite loop)
- Không có message → server timeout → client gửi request mới
- Đơn giản implement, không cần hạ tầng WebSocket
- Phù hợp: chat ít người dùng, admin notifications, low-frequency updates
- Khi messages liên tục: WebSocket hoặc Server-Sent Events hiệu quả hơn

## Khái niệm liên quan

[[concepts/networking|Networking]], [[sources/websocket|WebSocket]], [[sources/server-sent-events|Server Sent Events]]
