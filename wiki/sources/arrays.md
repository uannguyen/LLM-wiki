---
title: "Arrays"
type: source
tags: [javascript, arrays, data-structures]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Arrays

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/array

## Tóm tắt

Array trong JavaScript là ordered collection, được tối ưu cho dữ liệu có thứ tự. Về bản chất, array là object đặc biệt — các index là key số nguyên — nhưng JavaScript engine tối ưu hóa bộ nhớ để lưu trữ liên tục (contiguous memory) khi được dùng đúng cách.

Array hoạt động như cả queue (FIFO) và stack (LIFO) thông qua các method: `push()`/`pop()` ở cuối (O(1)) và `shift()`/`unshift()` ở đầu (O(n) vì phải renumber toàn bộ phần tử). Vì vậy, thao tác ở cuối array nhanh hơn nhiều so với đầu.

Property `length` là writable — có thể truncate array bằng cách set `arr.length = n`. Nên dùng `for..of` để iterate thay vì `for..in` (chậm hơn và iterate qua tất cả properties kể cả non-numeric). Không dùng `==` để so sánh array vì chúng là object và chỉ equal khi cùng reference.

## Điểm chính

- Khai báo ưu tiên: `[]` thay vì `new Array()` (tránh trap `new Array(2)` tạo array 2 phần tử empty)
- `push`/`pop` chạy O(1); `shift`/`unshift` chạy O(n) vì phải renumber
- `arr.at(-1)` lấy phần tử cuối (hỗ trợ index âm)
- `length` = index lớn nhất + 1 (không phải số phần tử thực tế)
- Iterate: dùng `for..of`; tránh `for..in` với array
- Array là object: copy by reference, không dùng `==` để compare
- Misuse (thêm property tên chữ, tạo "holes") làm mất tối ưu hóa của engine

## Khái niệm liên quan

[[concepts/arrays|Arrays]], [[concepts/javascript-data-types|JavaScript Data Types]], [[concepts/iterables|Iterables]]

## Ghi chú & trích dẫn đáng chú ý

> "Please think of arrays as special structures to work with the ordered data. They provide special methods for that."
