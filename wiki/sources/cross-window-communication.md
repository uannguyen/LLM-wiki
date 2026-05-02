---
title: "Cross-Window Communication"
type: source
tags: [javascript, browser, security]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Cross-Window Communication

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2023
**Link gốc**: https://javascript.info/cross-window-communication

## Tóm tắt

Same Origin Policy giới hạn access giữa windows/iframes khác origin. Cross-origin windows chỉ cho phép thay đổi `location`, không đọc được. `postMessage` API cho phép giao tiếp an toàn giữa các windows bất kể origin.

`window.postMessage(data, targetOrigin)` gửi; `window.addEventListener('message', handler)` nhận. Luôn verify `event.origin` trước khi xử lý message để tránh XSS.

## Điểm chính

- Same origin: đọc/ghi toàn bộ properties; khác origin: chỉ `location` (chỉ ghi)
- `iframe.contentWindow` — window object của iframe
- `postMessage(data, origin)` — gửi message đến window khác; `origin: "*"` = gửi bất kỳ
- `window.onmessage` hoặc `addEventListener('message', ...)` — nhận
- **Luôn check `event.origin`** trước khi xử lý message
- `event.source` — window đã gửi (để reply)
- `event.data` — data được gửi (structured clone)

## Khái niệm liên quan

[[concepts/same-origin-policy|Same Origin Policy]], [[sources/the-clickjacking-attack|Clickjacking Attack]]
