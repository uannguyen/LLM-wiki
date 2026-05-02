---
title: "Variable scope, closure"
type: source
tags: [javascript, closure, lexical-environment, scope]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Variable scope, closure

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/closure

## Tóm tắt

Trong JavaScript, mỗi function, code block `{...}`, và script đều có một *Lexical Environment* — một object ẩn nội bộ gồm: (1) Environment Record lưu trữ tất cả biến cục bộ, và (2) một reference đến outer lexical environment. Biến thực chất là property của Environment Record này.

Khi code cần truy cập một biến, JavaScript tìm kiếm từ inner lexical environment ra outer, rồi outer hơn nữa, đến global. Function Declaration được khởi tạo ngay khi Lexical Environment được tạo, còn `let`/`const` phải đợi đến dòng khai báo (trạng thái "Uninitialized").

Khi một function được tạo, nó lưu reference đến Lexical Environment nơi nó được tạo thông qua property ẩn `[[Environment]]`. Đây là cơ chế của *closure*: function nhớ nơi nó được sinh ra và có thể truy cập các biến outer dù được gọi từ bất kỳ đâu. Trong JavaScript, tất cả function đều là closure (ngoại trừ `new Function`).

Lexical Environment được garbage collect khi không còn reference đến nó. Nếu một nested function còn tồn tại, Lexical Environment của outer function vẫn sống. V8 engine có thể tối ưu bằng cách xóa các biến không dùng, đôi khi gây khó khăn khi debug.

## Điểm chính

- Mỗi function/block/script có một Lexical Environment gồm Environment Record và outer reference
- Biến là property của Environment Record; truy cập biến = tìm kiếm theo chuỗi outer references
- Function Declaration được khởi tạo đầy đủ ngay khi Lexical Environment được tạo (hoisting thực sự)
- `let`/`const` ở trạng thái "Uninitialized" cho đến khi gặp dòng khai báo
- Mọi function lưu `[[Environment]]` — reference đến Lexical Environment nơi nó được tạo
- Closure = function nhớ outer variables của nó; mọi JavaScript function đều là closure
- Lexical Environment tồn tại chừng nào còn có function tham chiếu đến nó

## Khái niệm liên quan

[[concepts/closure|closure]], [[concepts/garbage-collection|garbage collection]], [[concepts/javascript-functions|javascript functions]]

## Ghi chú & trích dẫn đáng chú ý

> "A closure is a function that remembers its outer variables and can access them. In JavaScript, all functions are naturally closures."

> "A variable is updated in the Lexical Environment where it lives."
