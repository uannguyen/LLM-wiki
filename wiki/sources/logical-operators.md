---
title: "Logical Operators"
type: source
tags: [javascript, logical-operators, short-circuit, truthy, falsy]
created: 2026-05-02
updated: 2026-05-02
---

# Logical Operators

**Loại**: tutorial  
**Tác giả**: javascript.info  
**Năm**: 2024  

## Tóm tắt

`||`, `&&`, `!` trong JS không chỉ trả về `true`/`false` — chúng trả về giá trị của operand tại điểm dừng (short-circuit evaluation). `||` trả về giá trị truthy đầu tiên, hoặc giá trị cuối nếu không tìm thấy. `&&` trả về giá trị falsy đầu tiên, hoặc giá trị cuối nếu tất cả truthy. Điều này cho phép dùng `||` làm default value và `&&` làm guard.

## Điểm chính

- `||` (OR): trả về operand truthy **đầu tiên**, không tìm thấy thì trả về operand **cuối cùng**
- `&&` (AND): trả về operand falsy **đầu tiên**, tất cả truthy thì trả về operand **cuối cùng**
- `!` (NOT): chuyển đổi về boolean rồi đảo ngược; `!!` là cách convert sang boolean
- Short-circuit: JS không evaluate operand còn lại khi đã có kết quả
- `&&` có precedence cao hơn `||` — `a && b || c` là `(a && b) || c`
- Dùng `||` làm default: `let name = input || "Anonymous"` — nhưng lưu ý `0`, `""` cũng trigger default

## Khái niệm liên quan

[[concepts/javascript-operators|JavaScript Operators]]  
[[concepts/type-coercion|Type Coercion]]

## Ghi chú & trích dẫn đáng chú ý

> "OR || finds the first truthy value" — trả về giá trị gốc, không phải boolean
