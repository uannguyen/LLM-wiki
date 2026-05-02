---
title: "Mixins"
type: source
tags: [javascript, mixins, oop, composition, events]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Mixins

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/mixins

## Tóm tắt

JavaScript chỉ hỗ trợ single inheritance (`[[Prototype]]`). **Mixin** giải quyết bằng cách copy methods vào prototype: `Object.assign(User.prototype, sayHiMixin)`. Mixin có thể kế thừa lẫn nhau qua `__proto__` và dùng `super` (dựa vào `[[HomeObject]]`).

**EventMixin** ví dụ thực tế: cung cấp `.on(name, handler)`, `.off(name, handler)`, `.trigger(name, ...args)`. Dùng `Object.assign(Menu.prototype, eventMixin)` để bất kỳ class nào đều có thể emit events. Cẩn thận: mixin có thể overwrite methods có sẵn nếu trùng tên.

## Điểm chính

- JS chỉ hỗ trợ single inheritance; mixin = workaround
- `Object.assign(Class.prototype, mixin)` — copy methods
- Mixin có thể dùng `super` (nhờ `[[HomeObject]]`)
- EventMixin: `.on()`, `.off()`, `.trigger()` — reusable event system
- Cẩn thận naming conflicts khi dùng mixins

## Khái niệm liên quan

[[concepts/prototype-chain|Prototype Chain]], [[sources/class-inheritance|Class Inheritance]]
