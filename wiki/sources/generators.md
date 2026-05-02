---
title: "Generators"
type: source
tags: [javascript, generators, yield, iterator, composition]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Generators

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/generators

## Tóm tắt

`function*` tạo generator function — trả về generator object, không chạy code ngay. `next()` chạy đến `yield` tiếp theo → `{value, done}`. Generators là iterable — dùng được `for..of`, spread `...`. `for..of` bỏ qua `return` value (chỉ lấy `yield`).

**Generator composition**: `yield*` delegate sang generator khác — compose nhiều generators. **Two-way communication**: `next(arg)` truyền value vào generator → thành result của `yield`. `generator.throw(err)` ném error vào `yield`. `generator.return(value)` kết thúc sớm.

## Điểm chính

- `function*` + `yield` — lazy evaluation
- `next()` → `{value, done}`; `for..of` bỏ qua return value
- Generators are iterable — `for..of`, spread `...` hoạt động
- `yield*` — delegate composition
- `next(arg)` — truyền value vào generator (two-way)
- `generator.throw(err)` — ném error; `.return(value)` — kết thúc sớm

## Khái niệm liên quan

[[sources/iterables|Iterables]], [[sources/asyncawait|Async/Await]]
