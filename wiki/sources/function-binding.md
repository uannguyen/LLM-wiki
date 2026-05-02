---
title: "Function Binding"
type: source
tags: [javascript, bind, this, partial-application]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Function Binding

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/bind

## Tóm tắt

Khi truyền object method như callback (ví dụ: `setTimeout(user.sayHi, 1000)`), `this` bị mất vì method được tách khỏi object. Hai giải pháp: **wrapper function** (arrow function hoặc anonymous function) — đơn giản nhưng dễ bị lỗi nếu `user` thay đổi trước khi callback chạy. **`func.bind(context, ...args)`** — trả về "bound variant" với `this` cố định, an toàn hơn.

`bind` cũng hỗ trợ **partial application**: fix một số arguments đầu tiên. `mul.bind(null, 2)` tạo `double` function. Nếu cần partial mà không fix `this`, tự implement `partial()` dùng `func.call(this, ...argsBound, ...args)`. Mass binding: loop `for (key in user)` hoặc `_.bindAll()`.

## Điểm chính

- `setTimeout(user.sayHi, 1000)` → mất `this`
- Wrapper: `() => user.sayHi()` — OK nhưng fragile nếu `user` thay đổi
- `bind`: `let f = func.bind(user)` — fix `this` permanently
- Partial: `func.bind(null, 2)` — fix first arg, `this` = null
- Custom `partial()`: fix args mà giữ `this` từ caller
- Mass binding: loop hoặc `_.bindAll()`

## Khái niệm liên quan

[[concepts/this-keyword|this Keyword]], [[concepts/closure|Closure]], [[concepts/javascript-functions|JavaScript Functions]]
