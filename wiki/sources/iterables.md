---
title: "Iterables"
type: source
tags: [javascript, iterables, symbol-iterator, array-from]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Iterables

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/iterable

## Tóm tắt

Iterable objects là generalization của arrays — bất kỳ object nào implement `Symbol.iterator` đều dùng được với `for..of`. Protocol: `obj[Symbol.iterator]()` trả về iterator object có method `next()`, mỗi lần gọi trả về `{done: Boolean, value: any}`.

Phân biệt quan trọng: **Iterable** (có `Symbol.iterator`) vs **Array-like** (có indexes và `length`). String vừa iterable vừa array-like. `Array.from(obj, mapFn, thisArg)` chuyển cả iterable lẫn array-like thành Array thật. String iterator xử lý đúng surrogate pairs (emoji, ký tự đặc biệt).

## Điểm chính

- `Symbol.iterator` → trả về iterator với method `next()` → `{done, value}`
- `for..of` chỉ hoạt động với iterables (có `Symbol.iterator`)
- Iterable ≠ Array-like: iterable có `Symbol.iterator`, array-like có indexes + `length`
- String là cả iterable lẫn array-like, xử lý đúng surrogate pairs
- `Array.from(obj)` chuyển iterable/array-like → Array thật
- `Array.from(str)` xử lý surrogate pairs tốt hơn `str.split("")`
- Infinite iterators khả thi — dùng `break` để dừng

## Khái niệm liên quan

[[concepts/javascript-data-types|JavaScript Data Types]], [[concepts/symbol|Symbol]]
