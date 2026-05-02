---
title: "Reference Type"
type: source
tags: [javascript, reference-type, this, internals]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Reference Type

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/reference-type

## Tóm tắt

Reference Type là specification type nội bộ giải thích cách `this` hoạt động trong method calls. Khi truy cập `obj.method`, dot `.` không trả về function mà trả về Reference Type — bộ ba `(base, name, strict)`: `(user, "hi", true)`. Khi `()` gọi trên Reference Type, nó nhận đủ thông tin để set `this` đúng.

Bất kỳ operation nào khác (assignment, ternary, comma) đều discard Reference Type, chỉ giữ lại function value → mất `this`. Đó là lý do `(user.name == "John" ? user.hi : user.bye)()` bị lỗi — ternary discard reference. Chỉ `obj.method()` hoặc `obj['method']()` giữ `this` đúng. Giải pháp: `func.bind()`.

## Điểm chính

- Reference Type: `(base, name, strict)` — internal spec type
- Dot `.` trả về Reference Type, không chỉ function value
- `()` trên Reference Type → set `this` = `base`
- Assignment/ternary/comma discard Reference Type → mất `this`
- Chỉ `obj.method()` và `obj['method']()` giữ `this` đúng

## Khái niệm liên quan

[[concepts/this-keyword|this Keyword]], [[concepts/javascript-functions|JavaScript Functions]]
