---
title: "Methods of Primitives"
type: source
tags: [javascript, primitives, wrapper-objects]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Methods of Primitives

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/primitives-methods

## Tóm tắt

JavaScript cho phép gọi methods trên primitives (string, number, boolean, symbol, bigint) như thể chúng là objects. Cơ chế hoạt động: khi truy cập method trên primitive, engine tạo ra một "object wrapper" tạm thời (`String`, `Number`, `Boolean`, `Symbol`, `BigInt`), chạy method, rồi hủy wrapper — primitive vẫn nhẹ.

Lưu ý quan trọng: **không bao giờ** dùng `new String()`, `new Number()`, `new Boolean()` vì chúng tạo object thật (truthy trong `if`). Dùng `String()`, `Number()`, `Boolean()` (không có `new`) để convert type thì OK. `null` và `undefined` không có wrapper objects → gọi method sẽ error.

## Điểm chính

- Primitives có thể gọi methods nhờ temporary object wrappers
- Wrappers: `String`, `Number`, `Boolean`, `Symbol`, `BigInt`
- Engine tối ưu hóa — có thể skip việc tạo wrapper object thật
- **Không dùng** `new Number(0)` — tạo object, luôn truthy
- Dùng `Number("123")` (không `new`) để convert type — OK
- `null` và `undefined` không có wrapper → không có methods

## Khái niệm liên quan

[[concepts/javascript-data-types|JavaScript Data Types]], [[concepts/prototype-chain|Prototype Chain]]
