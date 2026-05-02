---
title: "Objects"
type: concept
tags: [javascript, objects, reference-type]
sources: [objects, object-references-copying, object-methods-this, constructor-operator-new, object-keys-values-entries, optional-chaining, object-to-primitive]
created: 2026-05-02
updated: 2026-05-02
---

# Objects

Object là kiểu dữ liệu phức tạp cơ bản nhất trong JavaScript — tập hợp key-value pairs. Khác với [[concepts/javascript-data-types|primitive types]], objects được lưu và truyền "by reference".

## Tạo và truy cập

```javascript
// Object literal
let user = { name: "John", age: 30 };

// Computed property (key động)
let key = "name";
let obj = { [key]: "value" };   // { name: "value" }

// Property shorthand
let name = "John";
let u = { name };               // { name: "John" }
```

Truy cập: dot notation `obj.key` hoặc bracket notation `obj["key"]`. Bracket bắt buộc khi key là biến hoặc có ký tự đặc biệt.

## Reference semantics

```javascript
let a = { x: 1 };
let b = a;         // copy reference, không copy object
b.x = 2;
console.log(a.x);  // 2 — cùng object!
```

Clone: `Object.assign({}, obj)` (shallow) hoặc `structuredClone(obj)` (deep).

## Methods và `this`

Function lưu trong property là method. `this` trong method trỏ đến object trước dấu chấm — được resolve lúc runtime, không phải lúc định nghĩa.

```javascript
let user = {
  name: "John",
  greet() { return `Hi, ${this.name}`; }
};
```

Arrow functions không có `this` riêng — kế thừa từ outer scope. Xem [[concepts/this-keyword|This Keyword]].

## Constructor và `new`

```javascript
function User(name) {
  this.name = name;
}
let u = new User("John");
```

`new F()`: tạo empty `this` → chạy body → return `this`. Xem [[concepts/prototype-chain|Prototype Chain]] cho prototype assignment khi dùng `new`.

## Iteration

- `for..in` — duyệt own + inherited enumerable properties
- `Object.keys(obj)` — own enumerable string keys (array)
- `Object.values(obj)` — own enumerable values (array)
- `Object.entries(obj)` — own enumerable `[key, value]` pairs (array)
- Symbol keys bị bỏ qua bởi tất cả methods trên

## Optional chaining

`obj?.prop`, `obj?.method()`, `obj?.[key]` — trả về `undefined` nếu `obj` là `null`/`undefined` thay vì throw error.

## Object-to-primitive conversion

Khi context cần primitive, JS dùng hints ("string", "number", "default") để gọi `Symbol.toPrimitive` → `valueOf` → `toString`. Xem [[concepts/type-coercion|Type Coercion]].

## Liên quan

- [[concepts/prototype-chain|Prototype Chain]] — kế thừa prototype
- [[concepts/property-descriptors|Property Descriptors]] — flags (writable, enumerable, configurable)
- [[concepts/symbol|Symbol]] — hidden property keys
- [[concepts/garbage-collection|Garbage Collection]] — memory management
