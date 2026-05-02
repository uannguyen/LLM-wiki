---
title: "Array Methods"
type: source
tags: [javascript, arrays, functional-programming]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Array Methods

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/array-methods

## Tóm tắt

JavaScript cung cấp bộ method phong phú cho array, chia thành các nhóm: thêm/xóa, tìm kiếm, transform, và iterate. `splice(start, deleteCount, ...items)` là "Swiss army knife" — có thể xóa, chèn, thay thế phần tử tại vị trí bất kỳ và trả về phần tử đã xóa. `slice(start, end)` tạo bản copy không mutate array gốc.

Nhóm tìm kiếm: `indexOf()`/`lastIndexOf()` dùng strict equality `===`; `includes()` xử lý `NaN` đúng hơn `indexOf()`; `find(fn)` trả về phần tử đầu tiên thỏa điều kiện; `filter(fn)` trả về tất cả phần tử thỏa điều kiện.

Nhóm transform: `map(fn)` tạo array mới từ kết quả function; `sort(fn)` sắp xếp in-place (mặc định so sánh như string — cần truyền comparator cho số); `reduce(fn, initial)` tích lũy một giá trị từ array; `forEach(fn)` iterate không trả về gì. `Array.isArray()` để kiểm tra type thay vì `typeof`.

## Điểm chính

- `splice` mutates array; `slice` không mutate (tạo array mới)
- `sort()` mặc định so sánh như string: `[1, 2, 15].sort()` cho `[1, 15, 2]` — phải dùng `(a, b) => a - b`
- `includes()` xử lý `NaN` đúng; `indexOf()` thì không
- `reduce(fn, initialValue)`: luôn cung cấp `initialValue` để tránh lỗi với array rỗng
- `find()` trả về phần tử; `findIndex()` trả về index; `findLastIndex()` tìm từ cuối
- `flat(depth)` và `flatMap(fn)` làm phẳng array đa chiều
- `Array.isArray(value)` kiểm tra array (không dùng `typeof`)

## Khái niệm liên quan

[[concepts/arrays|Arrays]], [[sources/arrays|Source: Arrays]]

## Ghi chú & trích dẫn đáng chú ý

> "The items are sorted as strings by default." — lý do cần truyền comparator function cho `sort()`
