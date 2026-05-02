---
title: "Shadow DOM and Events"
type: source
tags: [javascript, web-components, shadow-dom, events]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Shadow DOM and Events

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2023
**Link gốc**: https://javascript.info/shadow-dom-events

## Tóm tắt

Events xảy ra trong shadow DOM được **retarget**: khi propagate ra ngoài shadow boundary, `event.target` thay đổi thành shadow host element. Điều này bảo vệ encapsulation — outer code không biết internal structure.

Ngoại lệ: slotted elements (physically ở light DOM) không bị retarget. Custom events với `composed: false` (default) không bubble ra ngoài shadow; cần `{bubbles: true, composed: true}` để bubble qua shadow boundary.

## Điểm chính

- Click bên trong shadow: bên trong thấy button, bên ngoài thấy host element
- `event.composedPath()` — full propagation path bao gồm shadow nodes
- Slotted elements: không retarget (chúng ở light DOM)
- Custom events: `new CustomEvent('name', {bubbles: true, composed: true})` để bubble ra ngoài
- `composed: false` (default) — event dừng tại shadow boundary
- Built-in events (click, input, etc.): `composed: true` — bubble qua shadow

## Khái niệm liên quan

[[sources/shadow-dom|Shadow DOM]], [[sources/introduction-to-browser-events|Browser Events]]
