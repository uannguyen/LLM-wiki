---
title: "F.prototype"
type: source
tags: [javascript, prototype, constructor, functions]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# F.prototype

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024

## Tóm tắt

Mỗi function đều có property `prototype` (là plain object với property `constructor` trỏ lại function đó). Khi dùng `new F()`, `[[Prototype]]` của object mới được gán bằng `F.prototype`.

`F.prototype` chỉ là một property thông thường của function — không liên quan đến `[[Prototype]]` của function. Nếu sau khi tạo object, ta gán lại `F.prototype = newObj`, thì object đã tạo trước đó vẫn trỏ đến prototype cũ.

Mặc định `F.prototype` là `{ constructor: F }`. Nếu ghi đè toàn bộ `F.prototype`, property `constructor` bị mất — cần thêm lại thủ công hoặc chỉ add properties thay vì replace.

## Điểm chính

- `new F()` gán `F.prototype` làm `[[Prototype]]` của object mới
- `F.prototype` khác với `[[Prototype]]` của F (là `Function.prototype`)
- Mặc định: `F.prototype = { constructor: F }` 
- `obj.constructor === F` cho phép tạo object cùng loại khi không biết class: `new obj.constructor()`
- Ghi đè `F.prototype = {...}` sẽ mất `constructor` — nên add từng property thay thế

## Khái niệm liên quan

[[concepts/prototype-chain|Prototype Chain]]

## Ghi chú & trích dẫn đáng chú ý

> "When a new object is created with `new F()`, the object's `[[Prototype]]` is set to `F.prototype`."
