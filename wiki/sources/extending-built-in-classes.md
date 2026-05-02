---
title: "Extending Built-in Classes"
type: source
tags: [javascript, class, extends, built-in, Symbol.species]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Extending Built-in Classes

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/extend-natives

## Tóm tắt

Built-in classes (Array, Map, Error...) có thể extended. `class PowerArray extends Array` — methods như `filter()`, `map()` trả về instances của PowerArray (không phải Array). `Symbol.species` — getter tĩnh cho phép override constructor dùng trong built-in methods. Built-in classes KHÔNG kế thừa static methods lẫn nhau (`Array` không inherit `Object.keys`).

## Điểm chính

- `extends Array/Map/Error` — thêm methods tùy chỉnh
- Built-in methods (`filter`, `map`) dùng `constructor[Symbol.species]` cho result type
- `Symbol.species` — override để methods trả plain Array thay vì subclass
- Static methods không inherited giữa built-ins

## Khái niệm liên quan

[[sources/class-inheritance|Class Inheritance]], [[sources/static-properties-and-methods|Static Properties and Methods]]
