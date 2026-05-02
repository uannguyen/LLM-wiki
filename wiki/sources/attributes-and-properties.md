---
title: "Attributes and Properties"
type: source
tags: [javascript, dom, attributes, properties, dataset]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Attributes and Properties

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/dom-attributes-and-properties

## Tóm tắt

HTML attributes → DOM properties (phần lớn auto-sync). Standard attributes tạo properties; non-standard thì không. `elem.getAttribute(name)` / `setAttribute(name, value)` / `removeAttribute(name)` / `hasAttribute(name)`. Attributes luôn string; properties có types (`checked` → boolean, `style` → object). Sync: thay đổi attribute → property cập nhật (nhưng `input.value` chỉ one-way). `data-*` attributes → `elem.dataset.*` properties (camelCase).

## Điểm chính

- Standard HTML attributes ↔ DOM properties (auto-sync)
- Non-standard attributes: chỉ qua `getAttribute()`
- Attributes = always string; properties = typed
- `input.value`: property → attribute sync one-way only
- `data-*` → `dataset.camelCase` (ví dụ `data-order-state` → `dataset.orderState`)
- `elem.attributes` — iterable collection of Attr objects
- CSS: `[data-*]` selector hoạt động cho custom attributes

## Khái niệm liên quan

[[sources/node-properties-type-tag-contents|Node Properties]], [[sources/styles-and-classes|Styles and Classes]]
