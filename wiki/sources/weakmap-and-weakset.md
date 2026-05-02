---
title: "WeakMap and WeakSet"
type: source
tags: [javascript, weakmap, weakset, garbage-collection, memory-management]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# WeakMap and WeakSet

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/weakmap-weakset

## Tóm tắt

`WeakMap` và `WeakSet` là phiên bản "yếu" (weak) của `Map` và `Set`. Điểm khác biệt cốt lõi: chúng không ngăn garbage collector xóa các object được dùng làm key/value. Khi object mất tất cả strong reference, nó sẽ tự động bị xóa khỏi WeakMap/WeakSet.

Vì không thể biết thời điểm GC chạy, WeakMap/WeakSet **không hỗ trợ iteration** và không có `size`, `keys()`, `values()`, `entries()`. WeakMap chỉ có `get`, `set`, `delete`, `has`; WeakSet chỉ có `add`, `has`, `delete`.

Hai use case phổ biến: (1) lưu trữ metadata liên kết với object mà không ảnh hưởng lifetime của object (ví dụ: đếm visits của user — khi user object bị xóa, count tự xóa theo); (2) caching — cache kết quả tính toán với object key, khi object không còn cần thiết thì cache tự clean up.

## Điểm chính

- Key của WeakMap phải là object (không được là primitive)
- WeakMap/WeakSet không ngăn GC — "weak reference" đến key objects
- Không có `size`, không iterate được — số phần tử hiện tại không xác định được
- Use case 1: additional data storage gắn với object lifetime
- Use case 2: caching kết quả computation theo object (cache tự clean up)
- WeakSet chỉ lưu object (không phải primitive), dùng cho "yes/no facts" về object

## Khái niệm liên quan

[[concepts/map-and-set|Map and Set]], [[concepts/garbage-collection|Garbage Collection]], [[sources/map-and-set|Source: Map and Set]], [[sources/weakref-and-finalizationregistry|Source: WeakRef and FinalizationRegistry]]

## Ghi chú & trích dẫn đáng chú ý

> "WeakMap and WeakSet are used as 'secondary' data structures in addition to the 'primary' object storage. Once the object is removed from the primary storage, if it is only found as the key of WeakMap or in a WeakSet, it will be cleaned up automatically."
