---
title: "JavaScript Variables"
type: concept
tags: [javascript, variables, let, const, var, scope, hoisting]
sources: [variables, javascript-specials]
created: 2026-05-02
updated: 2026-05-02
---

# JavaScript Variables

Biến JS là container lưu trữ giá trị. Có 3 keyword khai báo: `let`, `const`, `var`.

## let

```javascript
let message = "Hello";
message = "World"; // có thể thay đổi
```

- Block-scoped: chỉ tồn tại trong `{...}` khai báo nó
- Không thể khai báo lại cùng tên trong cùng scope
- Không hoisted (TDZ — Temporal Dead Zone)

## const

```javascript
const PI = 3.14159;
PI = 3; // TypeError!

const obj = { name: "Alice" };
obj.name = "Bob"; // OK — object bên trong vẫn mutable
```

- Block-scoped như `let`
- Không thể **reassign** (nhưng object/array bên trong vẫn mutable)
- Phải khởi tạo ngay khi khai báo

## var (cũ — nên tránh)

```javascript
function f() {
  var x = 1;
  if (true) {
    var x = 2; // cùng biến! var là function-scoped
  }
  console.log(x); // 2
}
```

- Function-scoped (hoặc global), không phải block-scoped
- Hoisted lên đầu function với giá trị `undefined`
- Cho phép khai báo lại cùng tên

## Quy ước đặt tên

- camelCase: `userName`, `totalPrice`
- Chỉ dùng chữ cái, số, `$`, `_`; không bắt đầu bằng số
- UPPER_SNAKE_CASE cho compile-time constants: `MAX_SIZE`, `BASE_URL`
- Tránh tên chung chung: `data`, `value`, `a`, `b`

## Liên quan

[[sources/variables|Variables]] · [[topics/javascript-fundamentals|JavaScript Fundamentals]]
