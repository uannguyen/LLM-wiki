---
title: "Form Properties and Methods"
type: source
tags: [javascript, forms, elements, input, select, textarea]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Form Properties and Methods

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/form-elements

## Tóm tắt

`document.forms` — named/indexed collection. `form.elements` — named collection. `element.form` — backreference. `input.value` (text), `input.checked` (checkbox/radio), `textarea.value` (không dùng innerHTML), `select.options/selectedIndex/value`, `option.selected`. Multi-select: iterate `select.options` check `selected`. `new Option(text, value, defaultSelected, selected)`.

## Điểm chính

- `document.forms.name` hoặc `document.forms[0]`
- `form.elements.name` — truy cập input/select
- `element.form` — backreference đến parent form
- `input.value` / `input.checked` — get/set values
- `textarea.value` — KHÔNG dùng `innerHTML`
- `select.value/selectedIndex/options` — select control
- `new Option(text, value)` — tạo option

## Khái niệm liên quan

[[sources/focusing-focusblur|Focusing: focus/blur]], [[sources/forms-event-and-method-submit|Forms: submit]]
