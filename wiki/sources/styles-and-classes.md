---
title: "Styles and Classes"
type: source
tags: [javascript, dom, css, className, classList, style, getComputedStyle]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Styles and Classes

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/styles-and-classes

## Tóm tắt

Ưu tiên CSS classes hơn inline styles. `elem.className` — get/set toàn bộ class string. `elem.classList` — `add/remove/toggle/contains` — quản lý từng class. `elem.style.cssPropertyName` — set inline styles (camelCase: `backgroundColor`). Reset: `elem.style.property = ""`. `elem.style.cssText` — set toàn bộ inline style string. `getComputedStyle(elem, pseudo)` — đọc resolved CSS values. Lưu ý: `:visited` bị hạn chế vì security.

## Điểm chính

- Ưu tiên CSS classes > inline styles
- `classList.add/remove/toggle/contains` — quản lý classes
- `elem.style.prop` = inline style (camelCase)
- `style.cssText` — set full inline style string
- `getComputedStyle(elem)` — resolved computed values
- CSS units bắt buộc: `elem.style.width = "100px"` (không phải `100`)
- `:visited` styles bị hạn chế (privacy)

## Khái niệm liên quan

[[sources/attributes-and-properties|Attributes and Properties]], [[sources/element-size-and-scrolling|Element Size and Scrolling]]
