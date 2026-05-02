---
title: "Rest Parameters and Spread Syntax"
type: source
tags: [javascript, rest-parameters, spread, es6]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Rest Parameters and Spread Syntax

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/rest-parameters-spread

## Tóm tắt

`...` có hai ý nghĩa tùy ngữ cảnh: **rest parameters** (thu thập) và **spread syntax** (trải ra). Rest params (`...args` trong function definition) thu thập các arguments còn lại vào array — phải đặt cuối cùng. Spread (`...arr` trong function call) trải iterable thành danh sách arguments.

`arguments` object (legacy): array-like và iterable nhưng không phải array thật (không có `map`, `filter`). Arrow functions không có `arguments` riêng — lấy từ outer function. Spread dùng để copy arrays/objects: `[...arr]`, `{...obj}` — shallow copy. `Array.from()` hoạt động với cả iterable lẫn array-like, spread chỉ với iterables.

## Điểm chính

- Rest: `function f(a, b, ...rest)` — thu thập arguments thừa vào array
- Rest phải luôn ở cuối: `function f(...rest, a)` → Error
- Spread: `Math.max(...arr)` — trải array thành list
- Copy: `[...arr]` shallow copy array; `{...obj}` shallow copy object
- `arguments`: legacy, array-like, không có ở arrow functions
- `Array.from()` > spread: hoạt động cả với array-like objects
- Kết hợp: `[0, ...arr1, 2, ...arr2]` — merge arrays

## Khái niệm liên quan

[[concepts/javascript-functions|JavaScript Functions]], [[concepts/objects|Objects]]
