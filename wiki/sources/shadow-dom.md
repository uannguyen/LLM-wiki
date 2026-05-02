---
title: "Shadow DOM"
type: source
tags: [javascript, web-components, shadow-dom]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Shadow DOM

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2023
**Link gốc**: https://javascript.info/shadow-dom

## Tóm tắt

Shadow DOM cung cấp encapsulation cho components: một "shadow tree" riêng biệt, ẩn khỏi document chính, có styles scope riêng. Browser đã dùng kỹ thuật này cho các built-in controls (`<input type="range">`, `<video>`, v.v.).

`elem.attachShadow({mode: 'open'})` tạo shadow root. `mode: 'open'` cho phép JS bên ngoài truy cập qua `elem.shadowRoot`; `mode: 'closed'` ẩn hoàn toàn. Styles trong shadow DOM không ảnh hưởng document và ngược lại.

## Điểm chính

- `elem.attachShadow({mode: 'open'})` → `shadowRoot`
- Shadow tree: hidden subtree, không accessible qua `querySelector` thông thường
- Styles scoped: CSS bên trong shadow DOM không leak ra ngoài
- `mode: 'open'` → có thể truy cập `element.shadowRoot` từ bên ngoài
- `mode: 'closed'` → `element.shadowRoot === null` — encapsulation hoàn toàn
- Browser DevTools: có thể xem shadow DOM qua "Show user agent shadow DOM"
- Element có thể có light tree VÀ shadow tree; browser render shadow tree

## Khái niệm liên quan

[[sources/custom-elements|Custom Elements]], [[sources/shadow-dom-styling|Shadow DOM Styling]], [[sources/shadow-dom-slots-composition|Shadow DOM Slots]], [[sources/shadow-dom-and-events|Shadow DOM and Events]]
