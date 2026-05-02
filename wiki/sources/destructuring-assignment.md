---
title: "Destructuring Assignment"
type: source
tags: [javascript, destructuring, es6, syntax]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Destructuring Assignment

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/destructuring-assignment

## Tóm tắt

Destructuring assignment cho phép "unpack" arrays/objects vào nhiều biến. **Array destructuring**: `let [a, b] = arr` — theo thứ tự, dùng dấu phẩy để skip, `...rest` cho phần còn lại, default values với `=`. Hoạt động với mọi iterable, không chỉ arrays. Trick swap: `[a, b] = [b, a]`.

**Object destructuring**: `let {prop: varName = default} = obj` — theo tên property, không phụ thuộc thứ tự, colon `:` để rename, `...rest` cho properties còn lại. Gotcha: destructuring không dùng `let` phải wrap trong `()` vì `{}` bị hiểu là code block. **Nested destructuring** cho phép extract deep properties. **Smart function parameters**: dùng destructuring trong function params thay vì nhiều positional arguments.

## Điểm chính

- Array: `let [a, , b, ...rest] = arr` — skip, rest, default values
- Object: `let {width: w = 100, ...rest} = obj` — rename, default, rest
- Hoạt động với mọi iterable (Set, Map, string)
- Swap trick: `[a, b] = [b, a]`
- Gotcha: `{a, b} = obj` lỗi → phải `({a, b} = obj)`
- Nested: `let {size: {width}} = obj` — extract deep
- Smart params: `function f({title = "Menu", width = 100} = {})`

## Khái niệm liên quan

[[concepts/javascript-data-types|JavaScript Data Types]], [[concepts/objects|Objects]]
