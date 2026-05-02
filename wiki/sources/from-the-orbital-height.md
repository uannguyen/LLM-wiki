---
title: "From the Orbital Height"
type: source
tags: [javascript, dom, overview, browser-environment]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# From the Orbital Height

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/browser-environment

## Tóm tắt

JavaScript chạy trong host environment. Browser cung cấp `window` object — root với 3 vai trò: global object, browser window, DOM entry point. **DOM** (Document Object Model): `document` object — WHATWG standard. **BOM** (Browser Object Model): `navigator`, `location`, `alert/confirm/prompt`, `setTimeout/setInterval` — HTML specification. **CSSOM**: CSS rules và styling. Tất cả specifications: DOM = WHATWG, BOM + JS = ECMA + HTML spec.

## Điểm chính

- `window` = global object + browser window + DOM entry
- DOM: `document` → tree of HTML elements
- BOM: `navigator`, `location`, `screen`, `alert/prompt`
- CSSOM: CSS object model
- Standards: WHATWG (DOM), ECMA-262 (JS), HTML spec (BOM)

## Khái niệm liên quan

[[sources/browser-environment-specs|Browser Environment, Specs]], [[sources/dom-tree|DOM Tree]]
