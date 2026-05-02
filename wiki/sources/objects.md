---
title: "Objects"
type: source
tags: [javascript, objects, properties]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Objects

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024

## Tóm tắt

Object trong JavaScript là tập hợp các cặp key-value, dùng để lưu trữ dữ liệu phức tạp. Có thể tạo object bằng object literal `{}` hoặc `new Object()`. Properties có thể được truy cập qua dot notation (`obj.key`) hoặc bracket notation (`obj["key"]`).

Bracket notation cho phép dùng computed properties — key được tính toán động từ một expression. Property shorthand (`{name}` thay vì `{name: name}`) rút gọn khai báo khi tên biến trùng tên property. Tên property không có giới hạn — có thể là bất kỳ string nào, kể cả reserved words.

Toán tử `in` kiểm tra property tồn tại (phân biệt với `undefined`). Vòng lặp `for..in` duyệt qua tất cả enumerable properties, bao gồm inherited properties; integer properties được sắp xếp theo số, còn lại theo thứ tự tạo.

## Điểm chính

- Object là kiểu dữ liệu tham chiếu (reference type), không phải primitive
- Computed properties: `let key = "name"; let obj = { [key]: "value" }`
- Toán tử `in` trả về `true` ngay cả khi giá trị là `undefined` (khác với check `=== undefined`)
- `for..in` duyệt cả inherited properties; `Object.keys()` chỉ trả về own properties
- Integer properties tự động được sort; string properties giữ nguyên thứ tự insertion

## Khái niệm liên quan

[[concepts/objects|Objects]], [[concepts/prototype-chain|Prototype Chain]]

## Ghi chú & trích dẫn đáng chú ý

> "An object can be created with figure brackets {…} with an optional list of properties."
