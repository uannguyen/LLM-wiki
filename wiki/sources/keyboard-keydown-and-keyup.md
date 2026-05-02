---
title: "Keyboard: keydown and keyup"
type: source
tags: [javascript, events, keyboard, keydown, keyup, key, code]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Keyboard: keydown and keyup

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/keyboard-events

## Tóm tắt

`keydown` — key pressed; `keyup` — key released. `event.key` — character ("a", "Enter"); `event.code` — physical key ("KeyA", "Enter"). Key vs Code: `key` depends on layout; `code` = physical position. Auto-repeat: `keydown` fires repeatedly, `event.repeat = true`. `keypress` = deprecated. Modifier keys: `shiftKey`, `ctrlKey`, `altKey`, `metaKey`. Mobile keyboards: `event.key` may work but `code` unreliable.

## Điểm chính

- `event.key` = character (layout-dependent)
- `event.code` = physical key (layout-independent)
- Auto-repeat: `keydown` repeats, `event.repeat = true`
- `keypress` deprecated — dùng `keydown`
- Modifiers: `shiftKey`, `ctrlKey`, `altKey`, `metaKey`
- `preventDefault()` — ngăn character appear (nhưng không phải OS shortcuts)

## Khái niệm liên quan

[[sources/introduction-to-browser-events|Browser Events]], [[sources/browser-default-actions|Browser Default Actions]]
