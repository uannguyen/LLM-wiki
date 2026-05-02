---
title: "JavaScript Data Types"
type: concept
tags: [javascript, data-types, primitives, typeof, dynamic-typing, bigint, symbol]
sources: [data-types]
created: 2026-05-02
updated: 2026-05-02
---

# JavaScript Data Types

JavaScript có 8 kiểu dữ liệu. 7 kiểu **primitive** (bất biến, không phải object) và 1 kiểu **object**.

## 7 Primitive Types

| Kiểu | Mô tả | Ví dụ |
|------|-------|-------|
| `number` | Float 64-bit, bao gồm `Infinity`, `-Infinity`, `NaN` | `42`, `3.14`, `NaN` |
| `bigint` | Số nguyên độ chính xác tùy ý | `9007199254740991n` |
| `string` | Chuỗi ký tự; backtick cho template literals | `"hi"`, `` `${x}` `` |
| `boolean` | `true` hoặc `false` | `true` |
| `null` | Giá trị "rỗng" có chủ đích | `null` |
| `undefined` | Biến chưa được gán giá trị | `undefined` |
| `symbol` | Định danh unique cho object properties | `Symbol("id")` |

## Object Type

Tất cả kiểu không phải primitive đều là object: arrays, functions, plain objects. Objects có thể chứa nhiều giá trị và có thể mutate.

## Dynamic Typing

```javascript
let x = 42;     // number
x = "hello";    // string — OK trong JS
x = true;       // boolean — OK
```

Biến không bị ràng buộc với kiểu — kiểu là thuộc tính của **giá trị**, không phải của biến.

## typeof operator

```javascript
typeof 42          // "number"
typeof "hi"        // "string"
typeof true        // "boolean"
typeof undefined   // "undefined"
typeof null        // "object"  ← bug lịch sử!
typeof {}          // "object"
typeof []          // "object"
typeof function(){} // "function"  ← thực ra là object, nhưng typeof đặc biệt
```

## Gotchas

- `typeof null === "object"` — bug trong ngôn ngữ, `null` không phải object
- `NaN` thuộc kiểu `number`; `NaN !== NaN` (dùng `Number.isNaN()` để kiểm tra)
- `number` không thể biểu diễn chính xác số nguyên lớn hơn `2^53 - 1` — dùng `bigint`

## Liên quan

[[sources/data-types|Data Types]] · [[concepts/type-coercion|Type Coercion]] · [[topics/javascript-fundamentals|JavaScript Fundamentals]]
