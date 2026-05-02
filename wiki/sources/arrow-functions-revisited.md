---
title: "Arrow Functions Revisited"
type: source
tags: [javascript, functions, arrow]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Arrow Functions Revisited

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2023
**Link gốc**: https://javascript.info/arrow-functions

## Tóm tắt

Arrow functions không chỉ là shorthand — chúng thiếu một số tính năng của regular functions một cách có chủ ý: không có `this` riêng (lấy từ outer scope), không có `arguments` object, không thể dùng `new`.

Đây là features, không phải limitations: arrow functions được thiết kế cho callbacks và "non-method" functions, nơi muốn giữ nguyên `this` từ enclosing context (ví dụ: forEach, setTimeout callbacks bên trong methods).

## Điểm chính

- Không có `this` riêng → `this` là lexical (từ outer scope)
- Không có `arguments` object → dùng rest params `...args`
- Không thể gọi với `new` — không phải constructor
- Không có `super` riêng
- Lý tưởng cho callbacks trong methods: `arr.forEach(item => this.process(item))`
- `setTimeout(() => this.doSomething(), 1000)` — `this` vẫn là object, không phải `undefined`

## Khái niệm liên quan

[[concepts/this-keyword|This Keyword]], [[concepts/javascript-functions|JavaScript Functions]], [[sources/arrow-functions-basics|Arrow Functions, the Basics]]
