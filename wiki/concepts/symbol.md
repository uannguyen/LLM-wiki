---
title: "Symbol"
type: concept
tags: [javascript, symbol, primitive]
sources: [symbol-type, object-to-primitive]
created: 2026-05-02
updated: 2026-05-02
---

# Symbol

`Symbol` là primitive type dùng để tạo **unique identifiers**. Mỗi `Symbol()` call tạo ra giá trị hoàn toàn độc nhất.

## Tạo và đặc điểm

```javascript
let id = Symbol("id");          // description tùy chọn (cho debug)
let id2 = Symbol("id");
id === id2;  // false — luôn unique dù cùng description

// Không auto-convert sang string:
alert(id);                      // TypeError
alert(id.toString());           // "Symbol(id)"
alert(id.description);          // "id"
```

## Hidden property keys

Symbol properties không xuất hiện trong `for..in`, `Object.keys()`, `JSON.stringify()` — dùng để thêm metadata vào object mà không affect existing code:

```javascript
let id = Symbol("id");
let user = { name: "John", [id]: 123 };

Object.keys(user);  // ["name"] — Symbol bị bỏ qua
user[id];           // 123 — vẫn accessible nếu biết symbol
```

## Global symbol registry

```javascript
// Tạo/lấy symbol toàn cục theo key
let sym = Symbol.for("sharedId");
Symbol.for("sharedId") === sym;  // true — cùng object

Symbol.keyFor(sym);  // "sharedId" — reverse lookup
```

Khác với local symbol (`Symbol()`), global symbol (`Symbol.for()`) được share across contexts.

## Well-known symbols

JavaScript dùng built-in symbols để tùy biến behavior:
- `Symbol.iterator` — custom iteration (`for..of`)
- `Symbol.toPrimitive` — custom object-to-primitive conversion
- `Symbol.hasInstance` — custom `instanceof` behavior
- `Symbol.species` — constructor cho derived objects

## Liên quan

- [[concepts/objects|Objects]] — symbol as property key
- [[concepts/type-coercion|Type Coercion]] — Symbol.toPrimitive
- [[sources/symbol-type|Source: Symbol Type]]
