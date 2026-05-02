---
title: "Browser Default Actions"
type: source
tags: [javascript, events, preventDefault, default-actions]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Browser Default Actions

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/default-browser-action

## Tóm tắt

Nhiều events có default actions (click link → navigate, form submit → reload). `event.preventDefault()` — ngăn default. `return false` trong HTML attribute cũng ngăn (nhưng không nên dùng). `event.defaultPrevented` — kiểm tra đã prevented chưa. `passive: true` — báo browser handler sẽ KHÔNG gọi `preventDefault()` (optimize scroll performance). Một số events trigger events khác: `mousedown` trên `<input>` → `focus`.

## Điểm chính

- `event.preventDefault()` — ngăn browser default action
- `passive: true` — promise không preventDefault (scroll optimization)
- `event.defaultPrevented` — boolean check
- `return false` chỉ hoạt động trong HTML attribute handlers
- Follow-up events: prevent mousedown → no focus
- `addEventListener` + `passive` cho touch/scroll events

## Khái niệm liên quan

[[sources/introduction-to-browser-events|Browser Events]], [[sources/bubbling-and-capturing|Bubbling and Capturing]]
