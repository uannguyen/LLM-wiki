---
title: "Function Expressions"
type: source
tags: [javascript, function-expression, callbacks, hoisting, first-class-function]
created: 2026-05-02
updated: 2026-05-02
---

# Function Expressions

**Loại**: tutorial  
**Tác giả**: javascript.info  
**Năm**: 2024  

## Tóm tắt

Function Expression là cú pháp tạo function trong context của một expression: `let f = function() {}`. Vì function là giá trị first-class trong JS, chúng có thể gán vào biến, truyền vào hàm khác, và return từ hàm. Khi truyền function vào hàm khác như argument, gọi là callback.

Sự khác biệt then chốt với Function Declaration: Function Expression **không** được hoisted — chỉ tạo khi thực thi đến dòng đó. Điều này ảnh hưởng đến khi nào function có thể được gọi.

## Điểm chính

- Function Expression: `let f = function(params) { ... };` — tạo function và gán vào biến
- Function là **first-class value**: có thể copy, truyền như argument, gán lại
- **Không hoisted**: Function Expression chỉ tồn tại từ khi dòng đó chạy
- Function Declaration **có hoisted**: có thể gọi trước khi khai báo trong cùng scope
- Callback: function truyền vào function khác để được gọi sau (`ask(question, yes, no)`)
- Function Declaration dùng cho function chính của code; Function Expression dùng khi cần linh hoạt hơn (conditional creation, callbacks)

## Khái niệm liên quan

[[concepts/javascript-functions|JavaScript Functions]]

## Ghi chú & trích dẫn đáng chú ý

> "A Function Expression is created when the execution reaches it and is usable only from that moment."
