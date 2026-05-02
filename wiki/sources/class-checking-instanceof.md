---
title: "Class Checking: instanceof"
type: source
tags: [javascript, instanceof, type-checking, symbol-hasinstance]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Class Checking: instanceof

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/instanceof

## Tóm tắt

`obj instanceof Class` kiểm tra obj có thuộc Class (hoặc class kế thừa) không. Internal: duyệt prototype chain `obj.__proto__`, `obj.__proto__.__proto__`... so sánh với `Class.prototype`. Custom: override bằng `static [Symbol.hasInstance](obj)`.

`Object.prototype.toString` — "typeof on steroids": `{}.toString.call(value)` trả `[object Number]`, `[object Array]`, `[object Function]`... Custom bằng `Symbol.toStringTag`. So sánh: `typeof` cho primitives (string), `instanceof` cho objects (boolean), `{}.toString` cho cả hai (string).

## Điểm chính

- `instanceof`: duyệt prototype chain so với `Class.prototype`
- `Symbol.hasInstance`: custom logic cho `instanceof`
- `isPrototypeOf()`: `Class.prototype.isPrototypeOf(obj)` ≡ `instanceof`
- Thay đổi `prototype` sau khi tạo object → `instanceof` trả false
- `{}.toString.call(value)`: "typeof on steroids" — hoạt động cả primitives + objects
- `Symbol.toStringTag`: custom `[object ...]` label

## Khái niệm liên quan

[[concepts/prototype-chain|Prototype Chain]], [[concepts/javascript-data-types|JavaScript Data Types]]
