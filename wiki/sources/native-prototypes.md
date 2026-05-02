---
title: "Native Prototypes"
type: source
tags: [javascript, prototype, built-in]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Native Prototypes

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024

## Tóm tắt

Tất cả built-in objects (Array, Date, Function...) có methods được lưu trong prototypes của chúng. Ví dụ `[1,2,3].toString()` đến từ `Array.prototype.toString`. Mọi thứ đều kế thừa từ `Object.prototype` ở đỉnh chain (null ở trên cùng).

Primitive values (number, string, boolean) khi gọi method sẽ được tự động wrap vào wrapper object (`Number`, `String`, `Boolean`) — methods đến từ prototypes của các wrapper này. `null` và `undefined` không có wrapper.

Có thể modify native prototypes (polyfilling), nhưng không nên trong production code vì dễ gây conflict. Exception: khi polyfill các methods chưa được browser support.

## Điểm chính

- `Array.prototype` → `Object.prototype` → `null` (prototype chain của mọi array)
- Methods của Number, String đến từ `Number.prototype`, `String.prototype`
- Gọi `"str".toUpperCase()` → JS tạo `new String("str")` tạm thời → gọi method → discard
- Có thể "borrow" methods: `obj.join = Array.prototype.join`
- Modifying native prototypes = risky, chỉ dùng cho polyfills

## Khái niệm liên quan

[[concepts/prototype-chain|Prototype Chain]]

## Ghi chú & trích dẫn đáng chú ý

> "All built-in objects follow the same pattern: the methods are stored in the prototype. The object itself stores only the data."
