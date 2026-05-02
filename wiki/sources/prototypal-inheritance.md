---
title: "Prototypal Inheritance"
type: source
tags: [javascript, prototype, inheritance, oop]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Prototypal Inheritance

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024

## Tóm tắt

JavaScript dùng prototypal inheritance: mỗi object có hidden property `[[Prototype]]` trỏ đến object "prototype" của nó. Khi đọc property từ object mà nó không có, JS tự động tìm tiếp lên prototype chain.

`__proto__` là getter/setter của `[[Prototype]]` (legacy accessor, không phải standard property). Dùng `Object.getPrototypeOf()`/`Object.setPrototypeOf()` thay thế trong code hiện đại. Prototype chain có thể dài nhiều cấp nhưng không được có vòng tròn.

Khi method được gọi qua prototype chain, `this` vẫn là object gốc (không phải prototype). Gán property vào object luôn tạo own property — không ghi lên prototype. `for..in` duyệt cả inherited properties; `Object.keys()` chỉ trả về own properties.

## Điểm chính

- `[[Prototype]]` là internal slot; `__proto__` là legacy accessor
- Prototype chain: object → prototype → prototype.prototype → ... → `null`
- `this` trong inherited method vẫn là original object, không phải prototype
- Write luôn tạo own property, không modify prototype
- `hasOwnProperty(key)` kiểm tra own property (không inherited)

## Khái niệm liên quan

[[concepts/prototype-chain|Prototype Chain]]

## Ghi chú & trích dẫn đáng chú ý

> "When we read a property from object, and it's missing, JavaScript automatically takes it from the prototype. In programming, this is called 'prototypal inheritance'."
