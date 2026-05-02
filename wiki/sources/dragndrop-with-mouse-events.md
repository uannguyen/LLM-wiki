---
title: "Drag'n'Drop with Mouse Events"
type: source
tags: [javascript, events, drag-drop, mousedown, mousemove]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Drag'n'Drop with Mouse Events

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/mouse-drag-and-drop

## Tóm tắt

Drag algorithm: `mousedown` → set flag → `mousemove` (move element) → `mouseup` (drop). Key: dùng `position: absolute` + `left/top`. Phải `document.addEventListener('mousemove/mouseup')` (không phải trên element — mouse có thể rời element). `preventDefault` trên `dragstart` cho native drag. Drop target: `elementFromPoint()` — cần tạm thời `display:none` dragged element, tìm element bên dưới, rồi restore.

## Điểm chính

- `mousedown` → track → `mousemove` position → `mouseup` drop
- `position: absolute` + `left/top` cho positioning
- Listeners trên `document` (không element) — mouse có thể rời
- `ondragstart = () => false` — disable native browser drag
- `elementFromPoint()` — tìm drop target bên dưới
- Shift calculation: giữ offset ban đầu `shiftX/Y`

## Khái niệm liên quan

[[sources/mouse-events|Mouse Events]], [[sources/pointer-events|Pointer Events]]
