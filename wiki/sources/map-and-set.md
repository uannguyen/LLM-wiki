---
title: "Map and Set"
type: source
tags: [javascript, map, set, data-structures]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Map and Set

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/map-set

## Tóm tắt

`Map` là collection key-value như Object nhưng cho phép key thuộc bất kỳ type nào (kể cả object và `NaN`). Object luôn convert key sang string nên khi dùng object làm key sẽ bị nhầm thành `"[object Object]"`. Map dùng thuật toán `SameValueZero` để so sánh key (giống `===` nhưng `NaN === NaN`). Thứ tự iteration của Map theo thứ tự insertion.

`Set` là collection các giá trị unique — mỗi giá trị chỉ xuất hiện một lần. Thêm giá trị trùng lặp không có tác dụng. Set tối ưu hóa kiểm tra tính duy nhất tốt hơn array với `find()`. Cả Map và Set đều hỗ trợ `for..of`, `forEach`, và các iterator method (`keys()`, `values()`, `entries()`).

Có thể convert qua lại giữa Map và Object: `Object.entries(obj)` để tạo Map từ Object, `Object.fromEntries(map)` để tạo Object từ Map. Map và Set đều preserve insertion order khi iterate.

## Điểm chính

- `Map` key có thể là bất kỳ type nào: object, function, `NaN`, primitive
- `Map` có `.size` property; Object không có
- `Map` preserve insertion order (như Object từ ES2015+, nhưng Map đảm bảo chính thức hơn)
- `Set` đảm bảo unique values; `set.add()` idempotent
- `Set.forEach` callback nhận `(value, value, set)` — value xuất hiện 2 lần để compatible với Map
- Convert: `new Map(Object.entries(obj))` và `Object.fromEntries(map)`
- Không dùng `map[key]` — dùng `map.get(key)` để không mất các tính năng của Map

## Khái niệm liên quan

[[concepts/map-and-set|Map and Set]], [[sources/weakmap-and-weakset|Source: WeakMap and WeakSet]]

## Ghi chú & trích dẫn đáng chú ý

> "Map can also use objects as keys." — điểm khác biệt quan trọng nhất so với Object
