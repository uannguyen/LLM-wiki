---
title: "This Keyword"
type: concept
tags: [javascript, this, context, functions]
sources: [object-methods-this, arrow-functions-basics]
created: 2026-05-02
updated: 2026-05-02
---

# This Keyword

`this` trong JavaScript là **runtime binding** — giá trị của nó phụ thuộc vào cách function được gọi, không phải nơi function được định nghĩa (khác hoàn toàn với lexical scoping của variables).

## Các trường hợp binding

| Context | Giá trị của `this` |
|---------|-------------------|
| Method call `obj.method()` | `obj` |
| Regular function call `func()` (strict) | `undefined` |
| Regular function call `func()` (non-strict) | global object (`window`/`globalThis`) |
| `new F()` | object mới được tạo |
| Arrow function | kế thừa từ outer lexical scope |
| `call`/`apply`/`bind` | argument đầu tiên |

## Method call

```javascript
let user = {
  name: "John",
  greet() { console.log(this.name); }
};
user.greet();  // "John" — this = user
```

Detach method khỏi object → mất context:
```javascript
let fn = user.greet;
fn();  // undefined (strict) hoặc global.name (non-strict)
```

## Arrow functions

Arrow functions **không có `this`** riêng. `this` được lấy từ outer lexical context:

```javascript
let user = {
  name: "John",
  tasks: ["a", "b"],
  showTasks() {
    this.tasks.forEach(task => {
      console.log(this.name, task);  // this = user (từ showTasks)
    });
  }
};
```

Nếu dùng regular function trong `forEach`, `this` sẽ là `undefined` (strict mode).

## Explicit binding

- `func.call(thisArg, arg1, arg2)` — gọi ngay với `this` chỉ định
- `func.apply(thisArg, [args])` — như `call` nhưng args là array
- `func.bind(thisArg)` — trả về function mới đã fixed `this`

Xem [[concepts/javascript-functions|JavaScript Functions]] cho chi tiết.

## Liên quan

- [[concepts/objects|Objects]] — methods và this
- [[concepts/javascript-functions|JavaScript Functions]] — call/apply/bind
- [[sources/object-methods-this|Source: Object Methods, this]]
