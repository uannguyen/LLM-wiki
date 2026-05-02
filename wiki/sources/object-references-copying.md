---
title: "Object References and Copying"
type: source
tags: [javascript, objects, reference, cloning]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Object References and Copying

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024

## Tóm tắt

Không giống primitive, object được lưu trữ và truyền "by reference". Một biến object không chứa object đó trực tiếp mà chứa địa chỉ bộ nhớ (reference) của nó. Gán object cho biến khác chỉ copy reference, không copy object — hai biến cùng trỏ đến một object.

So sánh object bằng `==` hay `===` chỉ là `true` khi chúng là cùng một reference. Để clone object, dùng `Object.assign(dest, src)` (shallow clone) hoặc `structuredClone(obj)` (deep clone). Shallow clone không xử lý nested objects; `structuredClone` xử lý nested nhưng không clone functions.

## Điểm chính

- Primitive copy by value; object copy by reference
- `let b = a` với object → b và a cùng trỏ đến một object
- `Object.assign({}, obj)` = shallow clone (nested objects vẫn là shared reference)
- `structuredClone(obj)` = deep clone, hỗ trợ vòng tròn tham chiếu nhưng không clone functions
- `const obj` vẫn cho phép modify properties; chỉ không cho phép reassign biến

## Khái niệm liên quan

[[concepts/objects|Objects]]

## Ghi chú & trích dẫn đáng chú ý

> "A variable assigned to an object stores not the object itself, but its 'address in memory' – in other words 'a reference' to it."
