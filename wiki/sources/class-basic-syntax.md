---
title: "Class Basic Syntax"
type: source
tags: [javascript, class, oop, constructor, class-fields]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Class Basic Syntax

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/class

## Tóm tắt

`class` trong JavaScript thực chất là function. `class User { constructor(name) {...} sayHi() {...} }` tạo function `User` từ `constructor`, đặt methods vào `User.prototype`. Không phải chỉ syntactic sugar — class có các đặc điểm riêng: phải gọi với `new`, methods non-enumerable, luôn strict mode, có `[[IsClassConstructor]]` flag.

**Class expressions**: `let User = class {...}`. **Getters/Setters**: dùng `get`/`set` trong class, tạo trên `User.prototype`. **Class fields**: `name = "John"` — đặt trên individual objects (không phải prototype). **Bound methods** bằng class fields: `click = () => {...}` fix `this` per-object, hữu ích cho event listeners.

## Điểm chính

- `class` = function; `typeof User` → `"function"`
- `constructor()` chạy khi `new`, methods vào `User.prototype`
- Phải gọi với `new`; methods non-enumerable; auto strict mode
- Class expression: `let User = class MyClass {...}`
- Getters/Setters: `get name()` / `set name(value)` trong class
- Class fields: set trên object, KHÔNG trên prototype
- `click = () => {...}` — bound method per-object, fix `this`

## Khái niệm liên quan

[[concepts/prototype-chain|Prototype Chain]], [[concepts/javascript-functions|JavaScript Functions]]
