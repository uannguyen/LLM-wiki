---
title: "Constructor, operator new"
type: source
tags: [javascript, objects, constructor, new]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Constructor, operator new

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024

## Tóm tắt

Constructor functions là cách tạo nhiều objects cùng loại. Convention: đặt tên bằng PascalCase. Khi gọi với `new`, JavaScript: (1) tạo empty object và gán cho `this`, (2) chạy function body (thêm properties vào `this`), (3) trả về `this`.

`new.target` bên trong function trả về function đó nếu được gọi với `new`, hoặc `undefined` nếu không. Dùng để detect xem function có được gọi đúng cách không.

Return trong constructor: nếu return một object, object đó được trả về thay vì `this`. Nếu return primitive hoặc không return, `this` được trả về (behavior bình thường).

## Điểm chính

- `new Func()` → tạo object mới, gán `this`, chạy body, return `this`
- Convention: tên constructor viết hoa chữ cái đầu (PascalCase)
- `new.target` để kiểm tra function được gọi với `new` hay không
- Return object trong constructor → override `this`; return primitive → ignored
- Có thể gọi `new function() {}` (anonymous constructor, dùng cho single-use complex objects)

## Khái niệm liên quan

[[concepts/objects|Objects]], [[concepts/prototype-chain|Prototype Chain]]

## Ghi chú & trích dẫn đáng chú ý

> "Constructor functions should only be called using `new`. Such a call implies a creation of empty `this` at the start and returning the populated one at the end."
