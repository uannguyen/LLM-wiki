---
title: "Basic Operators, Maths"
type: source
tags: [javascript, operators, arithmetic, precedence, assignment]
created: 2026-05-02
updated: 2026-05-02
---

# Basic Operators, Maths

**Loại**: tutorial  
**Tác giả**: javascript.info  
**Năm**: 2024  

## Tóm tắt

Bài này bao gồm các toán tử số học cơ bản, unary/binary `+`, toán tử gán, increment/decrement, và operator precedence. Đáng chú ý: binary `+` với string sẽ concatenate thay vì cộng số — đây là nguồn bug phổ biến. Unary `+` ép kiểu giá trị sang number (tương đương `Number()`).

## Điểm chính

- Toán tử số học: `+`, `-`, `*`, `/`, `%` (remainder), `**` (exponentiation)
- Binary `+` với string → concatenation: `"1" + 2 === "12"`; unary `+x` → numeric conversion
- `++` / `--`: prefix trả về giá trị **sau** thay đổi; postfix trả về giá trị **trước**
- Compound assignment: `+=`, `-=`, `*=`, `/=`, `%=`
- Operator precedence: unary `+/-` > `**` > `*/%` > `+-` > assignments
- Bitwise operators hoạt động trên số nguyên 32-bit: `&`, `|`, `^`, `~`, `<<`, `>>`, `>>>`
- Comma operator `,` cho phép nhiều expression trong một câu lệnh, trả về giá trị cuối

## Khái niệm liên quan

[[concepts/javascript-operators|JavaScript Operators]]  
[[concepts/type-coercion|Type Coercion]]

## Ghi chú & trích dẫn đáng chú ý

> "If any of the operands is a string, the other one is converted to string too." — binary `+`
