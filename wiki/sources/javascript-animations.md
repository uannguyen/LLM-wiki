---
title: "JavaScript Animations"
type: source
tags: [javascript, animation]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# JavaScript Animations

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2023
**Link gốc**: https://javascript.info/js-animation

## Tóm tắt

JS animations cần thiết khi CSS không đủ: path phức tạp, canvas animations, timing functions tùy chỉnh. Cách cũ: `setInterval` (không đồng bộ với refresh rate). Cách chuẩn: `requestAnimationFrame` (rAF) — gọi callback trước mỗi repaint, synced với screen refresh rate (~60fps).

Pattern: tính `timePassed` từ start → tính `progress` (0 đến 1) → áp dụng easing function → update DOM.

## Điểm chính

- `requestAnimationFrame(callback)` → gọi callback trước repaint (60fps)
- Callback nhận `timestamp` (DOMHighResTimeStamp) — dùng để tính thời gian đã qua
- `cancelAnimationFrame(id)` — hủy scheduled frame
- Pattern: `progress = timePassed / duration` → `draw(easing(progress))`
- Easing functions: `linear`, `easeIn`, `easeOut`, `bounce`, v.v.
- rAF tự pause khi tab ẩn (không lãng phí CPU)
- JS animations: flexible hơn CSS nhưng phải quản lý frame loop thủ công

## Khái niệm liên quan

[[sources/css-animations|CSS Animations]], [[sources/bezier-curve|Bezier Curve]]
