---
title: "Focusing: focus/blur"
type: source
tags: [javascript, events, focus, blur, tabindex, focusin, focusout]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Focusing: focus/blur

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/focus-blur

## Tóm tắt

`focus` — element nhận focus; `blur` — mất focus. `elem.focus()` / `elem.blur()` — programmatic. `focus/blur` KHÔNG bubble — dùng `focusin/focusout` (bubble) hoặc `addEventListener` với `capture: true`. `tabindex` — làm bất kỳ element nào focusable (tabindex="-1" chỉ programmatic, không tab). `document.activeElement` — element đang focused. Delegation với focus: dùng `focusin/focusout`. `autofocus` attribute.

## Điểm chính

- `focus/blur` KHÔNG bubble
- `focusin/focusout` — bubble version
- `tabindex` — enable focus cho mọi element
- `tabindex="-1"` — chỉ focus programmatic (không tab)
- `document.activeElement` — current focused element
- `elem.focus()` / `elem.blur()` — programmatic control
- Event delegation: dùng `focusin/focusout`

## Khái niệm liên quan

[[sources/form-properties-and-methods|Form Properties]], [[sources/introduction-to-browser-events|Browser Events]]
