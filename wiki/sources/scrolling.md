---
title: "Scrolling"
type: source
tags: [javascript, events, scroll, infinite-scroll, throttle]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Scrolling

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/onscroll

## Tóm tắt

`scroll` event trên `window` hoặc scrollable elements. Dùng `pageYOffset` để đọc scroll position. Use cases: show/hide elements dựa vào scroll, infinite scroll (load more khi gần bottom), "back to top" button. Không thể `preventDefault()` trên `scroll` — event fires SAU khi scroll xảy ra. Để ngăn scroll: `preventDefault()` trên event gây scroll (keydown, wheel). Throttle scroll handler cho performance.

## Điểm chính

- `scroll` event — fires after scroll happens
- `pageYOffset` — current vertical scroll position
- Infinite scroll: check `documentElement.scrollHeight - scrollTop - clientHeight < threshold`
- Không thể `preventDefault()` trên scroll event
- Ngăn scroll: prevent `wheel`, `keydown` events thay vì scroll
- Throttle handler cho performance
- CSS `overflow: hidden` cũng ngăn scroll

## Khái niệm liên quan

[[sources/window-sizes-and-scrolling|Window Sizes and Scrolling]], [[sources/introduction-to-browser-events|Browser Events]]
