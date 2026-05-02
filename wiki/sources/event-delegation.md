---
title: "Event Delegation"
type: source
tags: [javascript, events, delegation, pattern, data-action]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Event Delegation

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/event-delegation

## Tóm tắt

Delegation: đặt 1 handler trên parent thay vì mỗi child. Dùng `event.target` + `closest()` để xác định element. Pattern: `data-action` attributes cho behavior markup. Ưu điểm: ít handlers, tự động hoạt động cho dynamic elements, ít memory. Hạn chế: event phải bubble; handler trên parent → thêm CPU (nhưng thường negligible); `stopPropagation()` trên child sẽ chặn.

## Điểm chính

- 1 handler trên parent, dùng `event.target.closest('.item')` để identify
- `data-action` pattern: `<button data-action="save">` → handler dispatch
- Automatic cho dynamic content — không cần re-attach handlers
- Ít memory, ít code, dễ maintain
- Chỉ hoạt động với bubbling events
- `event.target` có thể là nested element — dùng `closest()`

## Khái niệm liên quan

[[sources/bubbling-and-capturing|Bubbling and Capturing]], [[sources/introduction-to-browser-events|Browser Events]]
