---
title: "Pointer Events"
type: source
tags: [javascript, events, pointer, touch, pen, pointerCapture]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Pointer Events

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/pointer-events

## Tóm tắt

Pointer events thay thế mouse + touch events — unified API. Events: `pointerdown/up/move/over/out/enter/leave/cancel`. Properties: `pointerId`, `pointerType` ("mouse"/"pen"/"touch"), `isPrimary`, `width/height`, `pressure`. **Pointer capture**: `elem.setPointerCapture(pointerId)` — tất cả events chuyển về elem cho đến `pointerup/cancel`. Multi-touch: mỗi finger = separate `pointerId`. Nên dùng `touch-action: none` CSS để ngăn browser gestures.

## Điểm chính

- Unified: thay thế mouse + touch events
- `pointerType`: "mouse" / "pen" / "touch"
- `setPointerCapture(id)` — redirect events về element
- Multi-touch: mỗi finger riêng `pointerId`
- CSS `touch-action: none` — ngăn browser scroll/zoom gestures
- Pointer events map 1:1 với mouse events (+ extra props)

## Khái niệm liên quan

[[sources/mouse-events|Mouse Events]], [[sources/dragndrop-with-mouse-events|Drag'n'Drop]]
