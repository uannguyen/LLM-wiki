---
title: "Shadow DOM Slots, Composition"
type: source
tags: [javascript, web-components, shadow-dom]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Shadow DOM Slots, Composition

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2023
**Link gốc**: https://javascript.info/slots-composition

## Tóm tắt

`<slot>` elements trong Shadow DOM cho phép composition: light DOM content được "render" vào các vị trí trong shadow DOM. Khác với move DOM nodes — content vẫn ở light DOM, chỉ rendered tại vị trí slot.

Named slots: `<slot name="title">` nhận `<h2 slot="title">`. Default slot (không có name) nhận mọi unslotted content. Flattened DOM là kết quả rendered kết hợp shadow + slotted light content.

## Điểm chính

- `<slot name="username">` — named slot, nhận `<span slot="username">`
- `<slot>` — default slot, nhận mọi light DOM nodes không có `slot` attr
- Content ở light DOM; chỉ visual rendering xảy ra tại shadow
- `slot.assignedNodes()` — lấy nodes được assigned vào slot
- `slot.assignedElements()` — chỉ elements (không có text nodes)
- `slotchange` event — khi slot content thay đổi
- Styles: slotted elements vẫn dùng document styles; shadow styles dùng `::slotted()`

## Khái niệm liên quan

[[sources/shadow-dom|Shadow DOM]], [[sources/shadow-dom-styling|Shadow DOM Styling]]
