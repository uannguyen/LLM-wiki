---
title: "Property Flags and Descriptors"
type: source
tags: [javascript, objects, property-descriptors]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Property Flags and Descriptors

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024

## Tóm tắt

Mỗi object property có 3 flags bên cạnh giá trị: `writable` (có thể gán lại), `enumerable` (xuất hiện trong loops), `configurable` (có thể xóa/thay đổi flags). Khi tạo property thông thường, cả 3 là `true`.

`Object.getOwnPropertyDescriptor(obj, prop)` để đọc descriptor. `Object.defineProperty(obj, prop, descriptor)` để tạo/sửa property với flags tùy chỉnh. Non-writable property throw error trong strict mode khi cố gán. Non-enumerable property không xuất hiện trong `for..in` hay `Object.keys()`.

Seal/freeze methods: `Object.preventExtensions()` (không thêm property mới), `Object.seal()` (non-configurable toàn bộ), `Object.freeze()` (non-writable + non-configurable toàn bộ).

## Điểm chính

- Flags mặc định khi tạo property thường: `writable: true, enumerable: true, configurable: true`
- Flags mặc định khi dùng `defineProperty`: tất cả `false` nếu không specify
- `configurable: false` là one-way road — không thể undo
- `Math.PI` là ví dụ của non-writable, non-enumerable, non-configurable
- `Object.getOwnPropertyDescriptors(obj)` copy toàn bộ với flags (khác `Object.assign`)

## Khái niệm liên quan

[[concepts/property-descriptors|Property Descriptors]], [[concepts/objects|Objects]]

## Ghi chú & trích dẫn đáng chú ý

> "Making a property non-configurable is a one-way road. We cannot change it back with defineProperty."
