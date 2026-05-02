---
title: "Object Methods, this"
type: source
tags: [javascript, objects, this, methods]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Object Methods, this

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024

## Tóm tắt

Methods là functions được lưu trong object properties. Bên trong method, `this` trỏ đến object "trước dấu chấm" — object đang gọi method đó. Đây là runtime value, không phải lexical binding.

Điểm quan trọng: `this` trong JavaScript **không bị ràng buộc** với function. Cùng một function có thể có `this` khác nhau tùy context gọi. Gọi function không qua object (`func()` thay vì `obj.func()`) thì `this` là `undefined` trong strict mode hoặc global object trong non-strict.

Arrow functions không có `this` riêng — `this` của arrow function được lấy từ lexical scope bên ngoài (outer function/context). Đây là feature quan trọng của arrow functions.

## Điểm chính

- Method shorthand: `{ greet() { ... } }` thay vì `{ greet: function() { ... } }`
- `this` được resolve lúc runtime, không phải lúc function được định nghĩa
- Cùng function reference, khác context gọi → khác `this`
- Arrow functions không có `this` riêng, kế thừa từ outer scope
- Method chaining: return `this` để chain calls

## Khái niệm liên quan

[[concepts/this-keyword|This Keyword]], [[concepts/objects|Objects]]

## Ghi chú & trích dẫn đáng chú ý

> "The value of `this` is defined at run-time. When a function is declared, it may use `this`, but that `this` has no value until the function is called."
