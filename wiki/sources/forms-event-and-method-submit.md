---
title: "Forms: Event and Method submit"
type: source
tags: [javascript, forms, submit, validation]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Forms: Event and Method submit

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/forms-submit

## Tóm tắt

`submit` event: fires khi form submit — 2 cách trigger: click submit button, hoặc Enter trong input field. `event.preventDefault()` — ngăn default submit (page reload). `form.submit()` — programmatic submit (KHÔNG trigger `submit` event). Validation: check values trong submit handler, preventDefault nếu invalid. Submit button: `<input type="submit">` hoặc `<button>` (default type="submit").

## Điểm chính

- `submit` event: click submit button hoặc Enter trong input
- `preventDefault()` — ngăn page reload
- `form.submit()` — programmatic, KHÔNG fire `submit` event
- `<button>` mặc định `type="submit"` trong form
- Enter submit: chỉ cần 1 input field hoặc explicit submit button

## Khái niệm liên quan

[[sources/form-properties-and-methods|Form Properties]], [[sources/browser-default-actions|Browser Default Actions]]
