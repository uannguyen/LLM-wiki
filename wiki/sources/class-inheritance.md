---
title: "Class Inheritance"
type: source
tags: [javascript, class, inheritance, super, extends, home-object]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Class Inheritance

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/class-inheritance

## Tóm tắt

`class Child extends Parent` thiết lập `Child.prototype.__proto__ = Parent.prototype`. Override method: ghi đè trong child class. Gọi parent method: `super.method()`. Gọi parent constructor: `super()` — **bắt buộc** gọi trước `this` trong derived constructor (derived constructor không tự tạo object, phải nhờ parent).

**Class field override gotcha**: parent constructor luôn dùng field value của chính nó, không dùng overridden field (vì field khởi tạo after `super()` cho derived class). Methods thì override đúng. **`[[HomeObject]]`**: mỗi method nhớ object chứa nó — `super` dùng `[[HomeObject]].__proto__` để tìm parent method. Nên không copy method có `super` giữa objects. Arrow functions không có `super` riêng — lấy từ outer function.

## Điểm chính

- `extends`: `Child.prototype.__proto__` = `Parent.prototype`
- `super()`: gọi parent constructor — BẮT BUỘC trước `this`
- `super.method()`: gọi parent method
- Derived constructor: `[[ConstructorKind]]: "derived"` — không tự tạo object
- Class fields override: parent constructor dùng field CỦA CHÍNH NÓ
- `[[HomeObject]]`: methods nhớ object chứa nó → `super` resolve đúng
- Không copy method có `super` giữa objects — `[[HomeObject]]` cố định
- `extends` hỗ trợ expression: `class User extends f("Hello")`

## Khái niệm liên quan

[[concepts/prototype-chain|Prototype Chain]], [[concepts/this-keyword|this Keyword]]
