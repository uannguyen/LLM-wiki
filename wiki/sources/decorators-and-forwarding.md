---
title: "Decorators and Forwarding, call/apply"
type: source
tags: [javascript, decorators, call, apply, caching, forwarding]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Decorators and Forwarding, call/apply

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/call-apply-decorators

## Tóm tắt

**Decorator** là wrapper function thay đổi behavior của function gốc mà không sửa code. Ví dụ: `cachingDecorator(func)` tạo wrapper có cache bằng `Map`. Lợi ích: reusable, tách biệt logic, composable (combine nhiều decorators).

Khi decorator dùng với object methods, cần forward `this` bằng `func.call(this, ...args)`. `func.call(context, arg1, arg2)` gọi function với `this` = context. `func.apply(context, args)` tương tự nhưng nhận array-like. Call forwarding: `return func.apply(this, arguments)`. **Method borrowing**: mượn method từ array cho `arguments` — `[].join.call(arguments)`. Lưu ý: decorated function mất properties của function gốc.

## Điểm chính

- Decorator: wrapper thay đổi behavior, không sửa function gốc
- `cachingDecorator`: cache kết quả bằng `Map`, reusable
- `func.call(context, ...args)`: gọi với explicit `this`
- `func.apply(context, args)`: nhận array-like, engine optimize tốt hơn
- Call forwarding: `return func.apply(this, arguments)`
- Method borrowing: `[].join.call(arguments)` — mượn array methods
- Multi-arg caching: hash function tạo key từ nhiều arguments
- Decorated function mất properties gốc (cần Proxy để giữ)

## Khái niệm liên quan

[[concepts/this-keyword|this Keyword]], [[concepts/closure|Closure]], [[concepts/javascript-functions|JavaScript Functions]]
