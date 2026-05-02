---
title: "Shadow DOM Styling"
type: source
tags: [javascript, web-components, shadow-dom, css]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Shadow DOM Styling

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2023
**Link gốc**: https://javascript.info/shadow-dom-style

## Tóm tắt

Styles trong shadow DOM được scope hoàn toàn: không ảnh hưởng document, document styles không ảnh hưởng shadow (ngoại trừ inherited CSS properties như `color`, `font`). Dùng `<style>` hoặc `<link rel="stylesheet">` bên trong shadow DOM.

Các CSS selectors đặc biệt: `:host` (shadow host element), `:host(selector)` (conditional), `:host-context(selector)` (host có ancestor match), `::slotted(selector)` (slotted light DOM elements).

## Điểm chính

- Shadow DOM styles scoped: không leak ra/vào
- `:host` selector → style host element từ bên trong shadow
- `:host(.big)` → style host chỉ khi có class "big"
- `::slotted(h1)` → style slotted `<h1>` elements
- Inherited CSS properties (`color`, `font-size`) CÓ pass qua shadow boundary
- CSS custom properties (`--var`) cũng pass qua → design tokens cho component API
- `<link rel="stylesheet">` trong shadow DOM: HTTP-cached, efficient cho multiple instances

## Khái niệm liên quan

[[sources/shadow-dom|Shadow DOM]], [[sources/shadow-dom-slots-composition|Shadow DOM Slots]]
