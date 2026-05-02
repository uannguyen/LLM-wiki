---
title: "Arrow Functions, the Basics"
type: source
tags: [javascript, arrow-functions, concise-syntax, callbacks]
created: 2026-05-02
updated: 2026-05-02
---

# Arrow Functions, the Basics

**Loại**: tutorial  
**Tác giả**: javascript.info  
**Năm**: 2024  

## Tóm tắt

Arrow function là cú pháp ngắn gọn hơn Function Expression: `(args) => expression`. Nếu chỉ một argument, có thể bỏ dấu ngoặc. Nếu body phức tạp, dùng `{ ... }` và cần `return` tường minh. Arrow function đặc biệt hữu ích cho callbacks và one-liners.

Arrow function không có `this` riêng — chi tiết này sẽ quan trọng hơn ở các chủ đề về objects và context.

## Điểm chính

- `(a, b) => a + b` — không có `{}`, expression là giá trị trả về
- `n => n * 2` — một argument, bỏ được dấu ngoặc
- `() => alert("hi")` — không có argument, dấu ngoặc bắt buộc
- Multiline: `(a, b) => { let r = a + b; return r; }` — cần `return`
- Không có `this` riêng (không giống Function Expression/Declaration)
- Lý tưởng cho callbacks và inline functions ngắn

## Khái niệm liên quan

[[concepts/javascript-functions|JavaScript Functions]]  
[[sources/function-expressions|Function Expressions]]

## Ghi chú & trích dẫn đáng chú ý

> "Arrow functions are handy for simple actions, especially for one-liners."
