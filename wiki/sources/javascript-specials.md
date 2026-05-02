---
title: "JavaScript Specials"
type: source
tags: [javascript, summary, cheatsheet, fundamentals]
created: 2026-05-02
updated: 2026-05-02
---

# JavaScript Specials

**Loại**: tutorial  
**Tác giả**: javascript.info  
**Năm**: 2024  

## Tóm tắt

Chương tổng kết (recap) toàn bộ phần JavaScript Fundamentals — liệt kê các điểm đáng chú ý và gotchas về code structure, strict mode, variables, operators, loops, switch, và functions. Đây là cheatsheet nhanh cho phần basics.

## Điểm chính

- ASI: newline thường = semicolon, nhưng không trước `[` hoặc `(`
- `use strict` bật modern JS mode — đặt đầu script
- `let`/`const` là block-scoped; `var` là function-scoped (cũ, nên tránh)
- `null`/`undefined` là hai giá trị "empty" riêng biệt; `??` kiểm tra cả hai
- `===` so sánh không ép kiểu; `==` có ép kiểu
- `||` và `&&` short-circuit và trả về giá trị gốc (không phải boolean)
- 3 cách khai báo function: Declaration (hoisted), Expression (không hoisted), Arrow (ngắn, không có `this`)
- `for(;;)` là cú pháp infinite loop phổ biến

## Khái niệm liên quan

[[topics/javascript-fundamentals|JavaScript Fundamentals]]

## Ghi chú & trích dẫn đáng chú ý

> Bài này không có nội dung mới — chỉ tổng hợp các chương trước. Dùng làm tài liệu ôn tập.
