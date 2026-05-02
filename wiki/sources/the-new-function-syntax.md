---
title: "The new Function syntax"
type: source
tags: [javascript, function, new-function, dynamic-code]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# The new Function syntax

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/new-function

## Tóm tắt

`new Function(arg1, arg2, ..., functionBody)` là cú pháp tạo function từ string tại runtime. Đây là cách duy nhất để biến một chuỗi code nhận được động (từ server, user input, v.v.) thành function có thể thực thi.

Điểm khác biệt quan trọng: function tạo bằng `new Function` có `[[Environment]]` reference đến *global* Lexical Environment, không phải nơi nó được tạo. Điều này có nghĩa nó không thể truy cập biến local của scope xung quanh. Đây là ngoại lệ duy nhất của nguyên tắc "mọi function là closure".

Hạn chế này thực ra là ưu điểm: tránh xung đột với minifier (vì minifier đổi tên biến local, nếu function dynamic có thể truy cập outer scope, tên sẽ bị hỏng). Dữ liệu cần truyền vào function dynamic phải qua arguments tường minh.

## Điểm chính

- Cú pháp: `new Function([arg1, arg2, ...], body)` — tạo function từ string
- Dùng khi cần compile code động từ server hoặc nguồn bên ngoài
- `[[Environment]]` của `new Function` luôn trỏ đến global scope, không phải outer scope
- Đây là exception duy nhất: function tạo bằng `new Function` không phải closure của scope xung quanh
- Tương thích với minifiers vì không dựa vào tên biến local của outer scope
- Truyền data vào function dynamic phải qua arguments

## Khái niệm liên quan

[[concepts/advanced-functions|advanced functions]], [[concepts/closure|closure]]

## Ghi chú & trích dẫn đáng chú ý

> "Functions created with new Function, have [[Environment]] referencing the global Lexical Environment, not the outer one. Hence, they cannot use outer variables. But that's actually good, because it insures us from errors."
