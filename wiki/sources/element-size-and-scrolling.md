---
title: "Element Size and Scrolling"
type: source
tags: [javascript, dom, geometry, offset, client, scroll]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Element Size and Scrolling

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/size-and-scroll

## Tóm tắt

Geometry properties: `offsetParent/offsetLeft/offsetTop` — positioned ancestor và position. `offsetWidth/offsetHeight` — full outer size (border + padding + content + scrollbar). `clientLeft/clientTop` — border width (+ scrollbar nếu RTL). `clientWidth/clientHeight` — content + padding (KHÔNG scrollbar). `scrollWidth/scrollHeight` — full scrollable size. `scrollLeft/scrollTop` — scroll position (writable). Tất cả = pixels, integers (rounded). Không dùng `getComputedStyle` cho width — CSS `width` có thể "auto" hoặc bao gồm scrollbar tùy `box-sizing`.

## Điểm chính

- `offsetWidth/Height` — full outer size (border-box)
- `clientWidth/Height` — visible content (padding-box, trừ scrollbar)
- `scrollWidth/Height` — full scrollable area
- `scrollTop/Left` — scroll offset (writable!)
- `offsetParent` — nearest positioned ancestor
- Hidden elements: tất cả geometry = 0
- Không dùng `getComputedStyle(width)` — unreliable

## Khái niệm liên quan

[[sources/window-sizes-and-scrolling|Window Sizes and Scrolling]], [[sources/coordinates|Coordinates]]
