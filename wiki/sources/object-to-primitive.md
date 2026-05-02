---
title: "Object to Primitive Conversion"
type: source
tags: [javascript, type-conversion, objects]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Object to Primitive Conversion

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024

## Tóm tắt

Khi object được dùng trong context cần primitive (math, string concatenation), JavaScript thực hiện object-to-primitive conversion theo "hint": `"string"` (trong `alert`, template literal), `"number"` (toán học), `"default"` (operators không rõ ràng như `+` hay `==`).

Thứ tự lookup: (1) `Symbol.toPrimitive` nếu có; (2) với hint "string": `toString()` → `valueOf()`; với hint "number"/"default": `valueOf()` → `toString()`. Nếu method trả về object thay vì primitive, nó bị ignore.

Conversion result không phải lúc nào cũng phải match hint — `valueOf()` với hint "number" có thể trả về string. Điều quan trọng là phải trả về primitive (không phải object).

## Điểm chính

- 3 hints: `"string"`, `"number"`, `"default"` (hầu hết built-in operators treat "default" như "number")
- `Symbol.toPrimitive(hint)` — một method xử lý tất cả (ưu tiên cao nhất)
- Nếu không có `Symbol.toPrimitive`: string hint → `toString` rồi `valueOf`; number/default → `valueOf` rồi `toString`
- Method phải trả về primitive, không thể trả về object
- `{}.toString()` trả về `"[object Object]"` (default behavior)

## Khái niệm liên quan

[[concepts/type-coercion|Type Coercion]], [[concepts/objects|Objects]], [[concepts/symbol|Symbol]]

## Ghi chú & trích dẫn đáng chú ý

> "There are three variants of type conversion, that happen in various situations. They're called 'hints'."
