---
title: "The old var"
type: source
tags: [javascript, var, hoisting, scope, iife]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# The old var

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/var

## Tóm tắt

`var` là cách khai báo biến từ thời đầu JavaScript, hiện nay được thay thế bởi `let` và `const`. Không giống `let`, `var` không có block scope: biến `var` khai báo trong `if`, `for`, hay bất kỳ block `{...}` nào đều "thoát" ra ngoài, chỉ bị giới hạn bởi function scope (hoặc global nếu khai báo ngoài mọi function).

Tính năng đặc biệt của `var` là *hoisting*: tất cả khai báo `var` được "nâng lên" đầu function (hoặc đầu script) khi function bắt đầu thực thi. Tuy nhiên chỉ khai báo được hoisted, không phải assignment — biến tồn tại nhưng có giá trị `undefined` cho đến khi gặp dòng gán. `var` cũng cho phép khai báo lại nhiều lần trong cùng scope mà không báo lỗi.

Trước khi có `let`/`const`, lập trình viên dùng IIFE (Immediately Invoked Function Expression) để tạo scope riêng cho biến. IIFE là một function expression được gọi ngay lập tức, thường được bọc trong dấu ngoặc `(function(){...})()` để JavaScript không nhầm với Function Declaration.

## Điểm chính

- `var` chỉ có function scope hoặc global scope, không có block scope
- Biến `var` bên trong `if`/`for` block thoát ra ngoài block đó
- `var` tolerates redeclarations: khai báo lại không gây lỗi
- Hoisting: khai báo `var` được xử lý ngay khi function/script bắt đầu, nhưng assignment vẫn ở chỗ viết
- Biến `var` global (khai báo ngoài function) trở thành property của global object (`window`)
- IIFE là workaround cũ để giả lập block scope trước khi có `let`

## Khái niệm liên quan

[[concepts/the-old-var|the old var]], [[concepts/javascript-variables|javascript variables]], [[concepts/closure|closure]]

## Ghi chú & trích dẫn đáng chú ý

> "var variables have no block scope, their visibility is scoped to current function, or global, if declared outside function."

> "Declarations are hoisted, but assignments are not."
