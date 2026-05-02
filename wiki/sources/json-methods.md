---
title: "JSON Methods, toJSON"
type: source
tags: [javascript, json, serialization]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# JSON Methods, toJSON

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/json

## Tóm tắt

JSON (JavaScript Object Notation) là format data exchange độc lập ngôn ngữ. `JSON.stringify(value, replacer, space)` serialize object → string. `JSON.parse(str, reviver)` deserialize string → object. JSON hỗ trợ: objects, arrays, strings, numbers, booleans, `null`. Bị skip: functions, Symbol keys/values, `undefined`.

**Replacer** (tham số thứ 2 của `stringify`): array of property names hoặc function `(key, value)` — dùng để filter/transform. **Space** (tham số thứ 3): số spaces cho pretty-printing. **`toJSON()`** method: nếu object có `toJSON()`, `stringify` sẽ gọi nó (Date có built-in). **Reviver** (tham số thứ 2 của `parse`): function `(key, value)` để transform values khi parse (ví dụ: convert date strings → Date objects). Circular references gây error.

## Điểm chính

- `JSON.stringify()`: object → JSON string; `JSON.parse()`: JSON string → object
- JSON skip: functions, Symbol, `undefined`
- Circular references → Error
- Replacer: array hoặc function để filter properties
- Space: number/string cho pretty-print indentation
- `toJSON()`: custom serialization (Date có built-in `toJSON`)
- Reviver: function trong `parse` để transform values (date strings → Date)
- JSON strings phải dùng double quotes, không hỗ trợ comments

## Khái niệm liên quan

[[concepts/objects|Objects]], [[concepts/javascript-data-types|JavaScript Data Types]]
