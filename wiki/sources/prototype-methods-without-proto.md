---
title: "Prototype Methods, Objects Without __proto__"
type: source
tags: [javascript, prototype, modern-api]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Prototype Methods, Objects Without __proto__

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024

## Tóm tắt

`__proto__` là deprecated (vẫn hoạt động nhưng không nên dùng trong modern code). Thay bằng: `Object.getPrototypeOf(obj)` để đọc và `Object.setPrototypeOf(obj, proto)` để set prototype. `Object.create(proto)` tạo object với prototype cho trước.

"Very plain" objects: `Object.create(null)` tạo object không có prototype gì cả — không có `toString`, `hasOwnProperty`, kể cả `__proto__`. Hữu ích khi dùng object làm pure key-value store (dictionary) mà không lo conflict với built-in method names.

Brief history: `__proto__` xuất phát từ Firefox, sau đó các browser khác implement, cuối cùng được standardize trong ES2015 nhưng vẫn coi là legacy.

## Điểm chính

- Modern API: `Object.create(proto)`, `Object.getPrototypeOf()`, `Object.setPrototypeOf()`
- `Object.create(null)` = object không prototype — pure dictionary
- `__proto__` là getter/setter trên `Object.prototype`, không phải property riêng
- Gán `__proto__` trong object literal `{ __proto__: null }` vẫn OK (ES2015+)
- Thay đổi prototype sau khi tạo ảnh hưởng hiệu năng — engine JS optimize dựa trên prototype ổn định

## Khái niệm liên quan

[[concepts/prototype-chain|Prototype Chain]]

## Ghi chú & trích dẫn đáng chú ý

> "Modern methods to set up and directly access the prototype: `Object.create(proto)`, `Object.getPrototypeOf(obj)`, `Object.setPrototypeOf(obj, proto)`."
