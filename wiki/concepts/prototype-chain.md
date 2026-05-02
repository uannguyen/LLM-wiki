---
title: "Prototype Chain"
type: concept
tags: [javascript, prototype, inheritance, oop]
sources: [prototypal-inheritance, f-prototype, native-prototypes, prototype-methods-without-proto, constructor-operator-new]
created: 2026-05-02
updated: 2026-05-02
---

# Prototype Chain

JavaScript implement inheritance qua **prototype chain** — mỗi object có hidden slot `[[Prototype]]` trỏ đến object prototype của nó. Khi đọc property không tìm thấy, JS tự động leo lên chain.

## [[Prototype]] và __proto__

```javascript
let animal = { eats: true };
let rabbit = { jumps: true };
Object.setPrototypeOf(rabbit, animal);  // modern API

rabbit.eats;  // true — tìm từ rabbit, không thấy, lên animal
```

`__proto__` là legacy accessor (vẫn hoạt động nhưng dùng API modern hơn):
- `Object.getPrototypeOf(obj)` — đọc prototype
- `Object.setPrototypeOf(obj, proto)` — set prototype
- `Object.create(proto)` — tạo object với prototype cho trước

## F.prototype và new

Mỗi function có property `prototype`. Khi `new F()`:
```javascript
function Animal(name) { this.name = name; }
Animal.prototype.speak = function() { return `${this.name} speaks`; };

let a = new Animal("Dog");
a.speak();  // found on Animal.prototype via [[Prototype]]
```

`a.[[Prototype]] === Animal.prototype`. Tất cả instances share cùng `Animal.prototype`.

## Native prototype chain

```
[1,2,3]  →  Array.prototype  →  Object.prototype  →  null
"str"    →  String.prototype →  Object.prototype  →  null
func     →  Function.prototype → Object.prototype → null
```

Mọi thứ đều kế thừa từ `Object.prototype` (đỉnh chain, trừ objects tạo bằng `Object.create(null)`).

## Behavior quan trọng

- **Reads** leo lên chain; **writes** luôn tạo own property (không modify prototype)
- `this` trong inherited method vẫn là original object, không phải prototype
- `obj.hasOwnProperty(key)` — kiểm tra own property (không inherited)
- `for..in` duyệt cả inherited; `Object.keys()` chỉ own

## Objects không có prototype

```javascript
let dict = Object.create(null);  // pure key-value store
// không có toString, hasOwnProperty, __proto__...
```

Dùng khi cần object thuần túy để tránh conflict với method names.

## Liên quan

- [[concepts/objects|Objects]] — reference, constructor
- [[concepts/javascript-functions|JavaScript Functions]] — Function.prototype
- [[sources/prototypal-inheritance|Source: Prototypal Inheritance]]
- [[sources/f-prototype|Source: F.prototype]]
- [[sources/native-prototypes|Source: Native Prototypes]]
