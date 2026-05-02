---
title: "CSS Animations"
type: source
tags: [javascript, animation, css]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# CSS Animations

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2023
**Link gốc**: https://javascript.info/css-animations

## Tóm tắt

CSS animations gồm hai cơ chế: **transitions** (animate khi property thay đổi) và **keyframes animations** (định nghĩa sequence). Transitions đơn giản hơn; keyframes mạnh hơn cho complex animations.

JS có thể control CSS animations: listen `transitionend`/`animationend` events, thêm/xóa CSS classes, dùng `elem.style.transition` để set dynamically. CSS animations thường mượt hơn JS animations vì browser có thể optimize (GPU compositing).

## Điểm chính

- `transition: property duration timing-function delay` — shorthand
- `transition-timing-function`: `linear`, `ease`, `ease-in`, `ease-out`, `ease-in-out`, `cubic-bezier(...)`
- `@keyframes` + `animation: name duration timing` — complex multi-step
- `transitionend` event — khi transition hoàn thành
- `animationend`, `animationiteration` events
- `elem.style.transition = ''` để remove → reset ngay lập tức
- CSS custom properties trigger transitions khi thay đổi

## Khái niệm liên quan

[[sources/bezier-curve|Bezier Curve]], [[sources/javascript-animations|JavaScript Animations]]
