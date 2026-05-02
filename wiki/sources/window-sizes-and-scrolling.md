---
title: "Window Sizes and Scrolling"
type: source
tags: [javascript, dom, window, viewport, scroll, documentElement]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Window Sizes and Scrolling

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/size-and-scroll-window

## Tóm tắt

Window geometry: `document.documentElement.clientWidth/clientHeight` — viewport size (trừ scrollbar). `window.innerWidth/innerHeight` — bao gồm scrollbar. Document full height: `Math.max(document.body.scrollHeight, document.documentElement.scrollHeight, ...)`. Scroll position: `window.pageXOffset/pageYOffset` (hoặc `scrollX/scrollY`). Scroll control: `window.scrollTo(x, y)`, `window.scrollBy(dx, dy)`, `elem.scrollIntoView(top)`. Prevent scrolling: `overflow: hidden` trên `document.body` (+ padding thay scrollbar).

## Điểm chính

- Viewport: `documentElement.clientWidth/Height` (trừ scrollbar)
- `window.innerWidth` bao gồm scrollbar
- Document height: `Math.max(body.scrollHeight, documentElement.scrollHeight, ...)`
- `pageYOffset` / `scrollY` — current scroll position
- `scrollTo(x,y)`, `scrollBy(dx,dy)`, `scrollIntoView()`
- `overflow: hidden` — ngăn scroll

## Khái niệm liên quan

[[sources/element-size-and-scrolling|Element Size and Scrolling]], [[sources/coordinates|Coordinates]]
