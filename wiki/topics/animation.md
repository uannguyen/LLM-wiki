---
title: "Animation trong Browser"
type: topic
tags: [javascript, animation, css]
sources: [bezier-curve, css-animations, javascript-animations]
created: 2026-05-02
updated: 2026-05-02
---

# Animation trong Browser

Tổng hợp kiến thức về animations trong browser.

## CSS Animations

- [[sources/css-animations|CSS Animations]] — transitions, keyframes, timing functions
- [[sources/bezier-curve|Bezier Curve]] — `cubic-bezier(x1,y1,x2,y2)`, control points

## JavaScript Animations

- [[sources/javascript-animations|JavaScript Animations]] — `requestAnimationFrame`, easing functions

## Khi nào dùng gì?

- **CSS transitions**: đơn giản, browser-optimized (GPU), cho property changes
- **CSS keyframes**: multi-step, loop, delay
- **JS animations**: canvas, complex path, custom timing, không dùng được CSS
