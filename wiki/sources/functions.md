---
title: "Functions"
type: source
tags: [javascript, functions, parameters, return, scope, hoisting]
created: 2026-05-02
updated: 2026-05-02
---

# Functions

**Loại**: tutorial  
**Tác giả**: javascript.info  
**Năm**: 2024  

## Tóm tắt

Function Declaration là cách khai báo function trong main code flow. Function có local scope riêng — biến trong function không nhìn thấy từ bên ngoài, nhưng function có thể đọc outer variables (closure). Khi parameter được truyền vào, function làm việc với bản copy của giá trị primitive; với object thì là reference.

Parameters có thể có default values. Function luôn return một giá trị — nếu không có `return` hoặc `return;` rỗng, trả về `undefined`.

## Điểm chính

- Function Declaration: `function name(params) { ... }` — được **hoisted** (có thể gọi trước khai báo)
- Local variables chỉ tồn tại trong function; outer variables truy cập được từ trong function
- Default parameter: `function f(a, b = 1)` — dùng khi argument là `undefined`
- `return value` — thoát function và trả về giá trị; không có `return` → `undefined`
- Đặt tên hàm: dùng động từ mô tả action (`get`, `calc`, `create`, `check`, `is`)
- Một function chỉ nên làm một việc — tên mô tả chính xác thì function đang đúng hướng

## Khái niệm liên quan

[[concepts/javascript-functions|JavaScript Functions]]

## Ghi chú & trích dẫn đáng chú ý

> "Functions are actions. So their name is usually a verb."
