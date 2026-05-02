---
title: "Introduction to Browser Events"
type: source
tags: [javascript, events, addEventListener, handler, dom-events]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Introduction to Browser Events

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/introduction-browser-events

## Tóm tắt

Event = tín hiệu từ DOM. 3 cách gán handler: HTML attribute `onclick="..."`, DOM property `elem.onclick = function`, `elem.addEventListener(event, handler, options)`. `addEventListener` cho phép nhiều handlers, hỗ trợ options: `once`, `capture`, `passive`. `removeEventListener` cần cùng function reference. Event object: `event.type`, `event.currentTarget`, `event.clientX/Y`. `this` = `event.currentTarget`. Object/class handlers: `handleEvent(event)` method.

## Điểm chính

- `addEventListener(event, handler, options)` — cách chuẩn
- `removeEventListener` — cần cùng function reference
- Event object: `type`, `target`, `currentTarget`, coords
- `this` trong handler = element handler được gán
- `handleEvent(event)` — object-based handler pattern
- `once: true` — auto-remove sau 1 lần
- HTML attribute handlers: không nên dùng (separation of concerns)

## Khái niệm liên quan

[[sources/bubbling-and-capturing|Bubbling and Capturing]], [[sources/event-delegation|Event Delegation]]
