---
title: "JavaScript Fundamentals"
type: topic
tags: [javascript, fundamentals, core-language, basics]
sources: [hello-world, code-structure, use-strict, variables, data-types, basic-operators-maths, comparisons, conditional-branching, logical-operators, nullish-coalescing-operator, loops-while-and-for, switch-statement, functions, function-expressions, arrow-functions-basics, javascript-specials]
created: 2026-05-02
updated: 2026-05-02
---

# JavaScript Fundamentals

Tổng hợp các khái niệm cốt lõi của JavaScript — dựa trên series javascript.info phần 1 (The JavaScript Language).

## Nhúng JS vào HTML

Script nhúng qua `<script>` tag, có thể inline hoặc load file ngoài (`src`). File ngoài được browser cache. Xem [[sources/hello-world|Hello, world!]].

## Cấu trúc Code

- Statements phân cách bằng `;`
- ASI tự động chèn `;` nhưng có gotchas — xem [[concepts/automatic-semicolon-insertion|ASI]]
- Luôn dùng `;` tường minh để tránh bug

## Strict Mode

`"use strict"` ở đầu script bật modern JS. Class/module tự động dùng strict mode. Xem [[concepts/use-strict|Strict Mode]].

## Variables

| Keyword | Scope | Hoisted | Reassignable |
|---------|-------|---------|--------------|
| `let` | Block | ❌ (TDZ) | ✅ |
| `const` | Block | ❌ (TDZ) | ❌ |
| `var` | Function | ✅ (undefined) | ✅ |

Dùng `const` mặc định, `let` khi cần reassign, tránh `var`. Xem [[concepts/javascript-variables|JavaScript Variables]].

## Data Types

8 kiểu: `number`, `bigint`, `string`, `boolean`, `null`, `undefined`, `symbol`, `object`. JS là dynamically typed. Xem [[concepts/javascript-data-types|JavaScript Data Types]].

## Type Coercion

JS tự động ép kiểu — nguồn gốc của nhiều gotchas. Điểm quan trọng nhất:

- `===` không ép kiểu; `==` có ép kiểu → **luôn dùng `===`**
- `null == undefined` là `true` — ngoại lệ hữu ích duy nhất của `==`
- `||` short-circuit và trả về giá trị gốc, không phải boolean
- `??` chỉ fallback khi `null`/`undefined`; `||` fallback khi falsy (bao gồm `0`, `""`)

Xem [[concepts/type-coercion|Type Coercion]].

## Operators

- Arithmetic: `+`, `-`, `*`, `/`, `%`, `**`
- Logical: `||`, `&&`, `!`, `??`
- Comparison: `===`, `!==`, `>`, `<`, `>=`, `<=`

Xem [[concepts/javascript-operators|JavaScript Operators]].

## Control Flow

- `if / else if / else`, ternary `? :`
- `switch` (so sánh `===`, nhớ `break`)
- `while`, `do...while`, `for`
- `break` / `continue`, labels cho nested loops

Xem [[concepts/control-flow|Control Flow]].

## Functions

3 dạng: Declaration (hoisted), Expression (không hoisted), Arrow (ngắn, không có `this`).

```javascript
function f() {}           // Declaration — hoisted
const f = function() {}; // Expression
const f = () => {};      // Arrow
```

Xem [[concepts/javascript-functions|JavaScript Functions]].

## Liên quan

[[topics/javascript-dev-environment|Môi trường phát triển JavaScript]] · [[sources/javascript-specials|JavaScript Specials (cheatsheet)]]
