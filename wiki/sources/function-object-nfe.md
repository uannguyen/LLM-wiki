---
title: "Function object, NFE"
type: source
tags: [javascript, function, nfe, named-function-expression]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Function object, NFE

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/function-object

## Tóm tắt

Trong JavaScript, function là object — "callable action object". Điều này có nghĩa function có thể được gán property, truyền tham chiếu, và xử lý như bất kỳ object nào khác. Mỗi function có sẵn hai property: `name` (tên function, được JavaScript suy ra từ context nếu không viết tường minh) và `length` (số tham số chính thức, không tính rest parameters).

Lập trình viên có thể thêm custom properties vào function để lưu state — ví dụ đếm số lần gọi với `func.counter`. Đây là cách thay thế closure trong một số trường hợp, với sự khác biệt là property trên function có thể được truy cập/sửa từ bên ngoài, còn biến trong closure thì không.

Named Function Expression (NFE) là Function Expression có tên. Tên này có hai đặc điểm: (1) cho phép function tự gọi lại chính nó bên trong, và (2) không visible từ bên ngoài. NFE hữu ích khi cần reference ổn định đến function trong đệ quy, tránh dependency vào tên biến bên ngoài có thể thay đổi.

## Điểm chính

- Function là object; có thể có thêm property tùy ý
- `func.name`: tên function, được infer từ context (assignment, object method, v.v.)
- `func.length`: số tham số chính thức (rest parameters không được tính)
- Custom properties trên function: thay thế closure nhưng accessible từ ngoài
- NFE: Function Expression có tên nội bộ, chỉ visible bên trong function
- NFE name cho phép self-reference ổn định trong recursion, không bị ảnh hưởng khi biến bên ngoài thay đổi

## Khái niệm liên quan

[[concepts/advanced-functions|advanced functions]], [[concepts/closure|closure]], [[concepts/javascript-functions|javascript functions]]

## Ghi chú & trích dẫn đáng chú ý

> "A property assigned to a function like sayHi.counter = 0 does not define a local variable counter inside it. Variables are not function properties and vice versa. These are just parallel worlds."
