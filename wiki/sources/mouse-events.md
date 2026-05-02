---
title: "Mouse Events"
type: source
tags: [javascript, events, mouse, click, mousedown, mouseup, dblclick]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Mouse Events

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/mouse-events-basics

## Tóm tắt

Mouse event order: `mousedown` → `mouseup` → `click`. `dblclick` sau 2 rapid clicks. `event.button`: 0=left, 1=middle, 2=right. Modifier keys: `event.shiftKey`, `ctrlKey`, `altKey`, `metaKey` (boolean). Coordinates: `clientX/Y` (window), `pageX/Y` (document). `contextmenu` event cho right-click. Disable selection: `mousedown` + `preventDefault()` hoặc CSS `user-select: none`.

## Điểm chính

- Order: `mousedown` → `mouseup` → `click`; double: + `dblclick`
- `event.button`: 0=left, 1=middle, 2=right
- Modifiers: `shiftKey`, `ctrlKey`, `altKey`, `metaKey`
- `clientX/Y` = window; `pageX/Y` = document
- `contextmenu` — right-click menu
- Prevent text selection: `preventDefault()` on `mousedown`

## Khái niệm liên quan

[[sources/moving-the-mouse-mouseoverout-mouseenterleave|Moving the Mouse]], [[sources/pointer-events|Pointer Events]]
