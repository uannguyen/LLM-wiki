---
title: "Property Getters and Setters"
type: source
tags: [javascript, objects, accessors, getters-setters]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Property Getters and Setters

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024

## Tóm tắt

Có 2 loại properties: data properties (lưu giá trị) và accessor properties (getter/setter). Accessor properties trông giống data properties từ bên ngoài nhưng thực ra là functions ẩn chạy khi đọc/ghi.

Accessor descriptor dùng `get` và `set` thay vì `value` và `writable`. Không thể dùng cả hai loại cùng lúc — một property chỉ là data hoặc accessor. Getter/setter hữu ích để: tính toán virtual properties (`fullName` từ `firstName + lastName`), validation khi set giá trị, compatibility khi refactor API.

## Điểm chính

- Accessor property: `get propName() { }` và `set propName(value) { }` trong object literal
- Không có setter → property read-only; không có getter → property write-only
- Accessor descriptor: `{ get, set, enumerable, configurable }` (không có `value`/`writable`)
- Dùng để tạo "virtual" properties không có backing field
- Dùng để validate, log, hay transform khi set giá trị

## Khái niệm liên quan

[[concepts/property-descriptors|Property Descriptors]], [[concepts/objects|Objects]]

## Ghi chú & trích dẫn đáng chú ý

> "Accessor properties are represented by 'getter' and 'setter' methods. From the outside, an accessor property looks like a regular one."
