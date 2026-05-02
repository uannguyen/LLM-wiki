---
title: "Property Descriptors"
type: concept
tags: [javascript, objects, property-descriptors, accessors]
sources: [property-flags-descriptors, property-getters-setters]
created: 2026-05-02
updated: 2026-05-02
---

# Property Descriptors

Mỗi property trong JavaScript object có descriptor — metadata mô tả behavior của property đó.

## Data property descriptor

```javascript
// { value, writable, enumerable, configurable }
let user = { name: "John" };
Object.getOwnPropertyDescriptor(user, "name");
// { value: "John", writable: true, enumerable: true, configurable: true }
```

Khi tạo property thông thường: tất cả flags là `true`. Khi dùng `Object.defineProperty` không specify: tất cả `false`.

### Flags

| Flag | Ý nghĩa | Khi `false` |
|------|---------|------------|
| `writable` | Có thể gán lại giá trị | Read-only (error trong strict mode) |
| `enumerable` | Xuất hiện trong loops | Bị bỏ qua bởi `for..in`, `Object.keys()` |
| `configurable` | Có thể xóa/sửa flags | One-way — không thể undo |

```javascript
Object.defineProperty(user, "name", { writable: false });
user.name = "Pete";  // silently ignored (non-strict) / throws (strict)
```

## Accessor property descriptor

```javascript
// { get, set, enumerable, configurable }
let user = {
  firstName: "John", lastName: "Smith",
  get fullName() { return `${this.firstName} ${this.lastName}`; },
  set fullName(val) { [this.firstName, this.lastName] = val.split(" "); }
};
```

Accessor vs data: một property chỉ là một trong hai loại — không thể có cả `value` và `get/set`.

## APIs

```javascript
Object.getOwnPropertyDescriptor(obj, prop)      // đọc descriptor
Object.getOwnPropertyDescriptors(obj)           // tất cả descriptors
Object.defineProperty(obj, prop, descriptor)    // set descriptor
Object.defineProperties(obj, { prop1: d1, prop2: d2 })

// Seal/freeze
Object.preventExtensions(obj)  // không thêm properties
Object.seal(obj)               // + non-configurable tất cả
Object.freeze(obj)             // + non-writable tất cả
```

## Copy với flags

`Object.assign()` chỉ copy values, không copy flags. Để copy kèm flags:
```javascript
let clone = Object.create(Object.getPrototypeOf(obj),
  Object.getOwnPropertyDescriptors(obj));
```

## Liên quan

- [[concepts/objects|Objects]] — object fundamentals
- [[sources/property-flags-descriptors|Source: Property Flags and Descriptors]]
- [[sources/property-getters-setters|Source: Property Getters and Setters]]
