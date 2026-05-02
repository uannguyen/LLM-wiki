---
title: "Symbol Type"
type: source
tags: [javascript, symbol, primitive]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Symbol Type

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024

## Tóm tắt

`Symbol` là primitive type đại diện cho unique identifier. Mỗi `Symbol()` tạo ra một giá trị duy nhất, kể cả khi có cùng description. Symbol không tự-convert sang string (phải gọi `.toString()` hoặc `.description`).

Symbol dùng làm "hidden" property keys — không xuất hiện trong `for..in`, `Object.keys()`. Hữu ích để thêm metadata vào object của third-party mà không conflict với properties của họ.

Global symbol registry: `Symbol.for(key)` trả về (hoặc tạo) một symbol toàn cục theo tên. `Symbol.keyFor(sym)` trả về tên. Well-known symbols (system symbols) như `Symbol.iterator`, `Symbol.toPrimitive` dùng để tùy biến built-in behaviors.

## Điểm chính

- `Symbol("desc") !== Symbol("desc")` — luôn unique
- Không tự-convert: `alert(Symbol("id"))` sẽ throw TypeError
- Symbol property bị bỏ qua bởi `for..in`, `Object.keys()`, `JSON.stringify()`
- Global registry: `Symbol.for("key")` — giống nhau trên toàn codebase/module
- Well-known symbols: `Symbol.iterator`, `Symbol.toPrimitive`, `Symbol.hasInstance`...

## Khái niệm liên quan

[[concepts/symbol|Symbol]], [[concepts/objects|Objects]]

## Ghi chú & trích dẫn đáng chú ý

> "Symbols are guaranteed to be unique. Even if we create many symbols with exactly the same description, they are different values."
