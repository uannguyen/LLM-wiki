---
title: "Conditional Branching: if, '?'"
type: source
tags: [javascript, control-flow, if-else, ternary, boolean-conversion]
created: 2026-05-02
updated: 2026-05-02
---

# Conditional Branching: if, '?'

**Loại**: tutorial  
**Tác giả**: javascript.info  
**Năm**: 2024  

## Tóm tắt

`if` statement đánh giá điều kiện và chuyển đổi về boolean. Các giá trị falsy: `0`, `""`, `null`, `undefined`, `NaN` — tất cả còn lại là truthy. Ternary operator `? :` là cách rút gọn của `if/else` cho assignments; không nên dùng ternary cho side effects (dùng `if` để dễ đọc hơn).

## Điểm chính

- Falsy values: `0`, `0n`, `""`, `null`, `undefined`, `NaN` — mọi thứ khác là truthy
- `if (condition) { ... } else if (...) { ... } else { ... }`
- Ternary: `condition ? valueIfTrue : valueIfFalse` — dùng cho expressions, không dùng cho actions
- Multiple ternary chains có thể thay thế `else if` nhưng ảnh hưởng readability

## Khái niệm liên quan

[[concepts/control-flow|Control Flow]]  
[[concepts/type-coercion|Type Coercion]]
