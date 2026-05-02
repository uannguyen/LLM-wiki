---
title: "Events: change, input, cut, copy, paste"
type: source
tags: [javascript, events, change, input, clipboard, cut, copy, paste]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Events: change, input, cut, copy, paste

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/events-change-input

## Tóm tắt

`change` — fires khi value thay đổi VÀ element mất focus (text input) hoặc ngay lập tức (select, checkbox). `input` — fires MỌI thay đổi value (keystroke, paste, speech). Không trigger cho arrow keys, non-value keys. `cut/copy/paste` — clipboard events. `event.clipboardData` — read/write clipboard. `event.preventDefault()` ngăn clipboard action. `input` event không thể `preventDefault()`.

## Điểm chính

- `change`: fires on blur (text) hoặc immediately (select/checkbox)
- `input`: fires mọi value change — real-time
- `input` KHÔNG thể `preventDefault()`
- `cut/copy/paste`: clipboard events
- `event.clipboardData.getData('text/plain')` — đọc clipboard
- `clipboardData.setData()` — modify clipboard content

## Khái niệm liên quan

[[sources/form-properties-and-methods|Form Properties]], [[sources/focusing-focusblur|Focusing]]
