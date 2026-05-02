---
title: "Functions (Nâng cao)"
type: topic
tags: [javascript, functions, recursion, closures, decorators, currying, binding]
sources: [recursion-and-stack, rest-parameters-and-spread-syntax, currying, function-binding, reference-type, decorators-and-forwarding]
created: 2026-05-02
updated: 2026-05-02
---

# Functions (Nâng cao)

Tổng hợp kiến thức chuyên sâu về functions trong JavaScript, bao gồm các patterns, techniques và internal mechanics.

## Recursion

Function gọi chính nó. Base case + recursive step. Execution context stack lưu state khi nested call. Loop thường tốt hơn về memory, recursion tốt hơn về readability. Linked list là recursive data structure. Xem: [[sources/recursion-and-stack|Recursion and Stack]].

## Rest Parameters & Spread

`...args` trong definition = rest (thu thập); trong call = spread (trải ra). `arguments` là legacy array-like object. Spread copy arrays/objects (shallow). Xem: [[sources/rest-parameters-and-spread-syntax|Rest Parameters and Spread]].

## Decorators & call/apply

Decorator pattern: wrapper function thay đổi behavior (caching, logging). `func.call(context, ...args)` và `func.apply(context, args)` cho explicit `this`. Method borrowing: `[].join.call(arguments)`. Xem: [[sources/decorators-and-forwarding|Decorators and Forwarding]].

## Function Binding

`func.bind(context)` fix `this` permanently — giải quyết "losing this" khi pass method as callback. Partial application: `func.bind(null, arg1)`. Xem: [[sources/function-binding|Function Binding]].

## Currying

Transform `f(a,b,c)` → `f(a)(b)(c)`. Tạo partial functions. Yêu cầu fixed number of arguments. Xem: [[sources/currying|Currying]].

## Reference Type (Internal)

Spec type `(base, name, strict)` giải thích cách `this` propagate qua dot `.` call. Assignment/ternary discard reference → mất `this`. Xem: [[sources/reference-type|Reference Type]].

## Khái niệm liên quan

- [[concepts/closure|Closure]] — functions và lexical environment
- [[concepts/this-keyword|this Keyword]] — dynamic context binding
- [[concepts/execution-context|Execution Context]] — call stack và context
- [[concepts/javascript-functions|JavaScript Functions]] — basics
