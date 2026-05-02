---
title: "Static Properties and Methods"
type: source
tags: [javascript, class, static, factory-method]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Static Properties and Methods

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/static-properties-methods

## Tóm tắt

`static` methods/properties thuộc class, không thuộc instances. `static compare(a, b)` tương đương `Class.compare = function(...)`. `this` trong static method = class constructor. Use cases: comparison functions (`Article.compare`), factory methods (`Article.createTodays()`), database operations (`Article.remove()`).

Static properties: `static publisher = "..."`. Static members được **inherited** qua prototype chain: `extends` tạo 2 links — `Rabbit.__proto__ = Animal` (cho statics) và `Rabbit.prototype.__proto__ = Animal.prototype` (cho instance methods). Gọi static trên instance → Error.

## Điểm chính

- `static method()`: thuộc class, không thuộc instance
- `this` trong static = class constructor
- Use cases: compare, factory methods, database ops
- `static property = value`: class-level data
- Static members inherited qua `extends`
- `extends` tạo 2 `[[Prototype]]` links
- Gọi static trên instance → Error

## Khái niệm liên quan

[[concepts/prototype-chain|Prototype Chain]], [[sources/class-basic-syntax|Class Basic Syntax]]
