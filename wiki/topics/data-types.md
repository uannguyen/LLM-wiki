---
title: "Data Types (Mở rộng)"
type: topic
tags: [javascript, data-types, primitives, iterables, json, destructuring]
sources: [methods-of-primitives, strings, numbers, type-conversions, iterables, arrays, array-methods, map-and-set, weakmap-and-weakset, weakref-and-finalizationregistry, destructuring-assignment, date-and-time, json-methods, bigint]
created: 2026-05-02
updated: 2026-05-02
---

# Data Types (Mở rộng)

Tổng hợp kiến thức chuyên sâu về các kiểu dữ liệu trong JavaScript, ngoài 8 primitive types cơ bản.

## Primitive Wrappers

Primitives có thể gọi methods nhờ temporary object wrappers (`String`, `Number`, `Boolean`, `Symbol`, `BigInt`). Engine tạo wrapper → gọi method → hủy wrapper. Không bao giờ dùng `new Number()`. Xem: [[sources/methods-of-primitives|Methods of Primitives]].

## Type Conversions

Ba loại conversion: String (`String()`), Numeric (`Number()`), Boolean (`Boolean()`). Gotchas: `undefined` → `NaN`, `"0"` → `true`. Xem: [[sources/type-conversions|Type Conversions]].

## Strings & Numbers

Chi tiết về string methods, Unicode, template literals. Number methods, `parseInt`/`parseFloat`, precision issues. Xem: [[sources/strings|Strings]], [[sources/numbers|Numbers]].

## Iterables

Protocol `Symbol.iterator` + `next()`. Phân biệt iterable vs array-like. `Array.from()` chuyển đổi. Xem: [[sources/iterables|Iterables]].

## Collections: Array, Map, Set

Array methods (`map`, `filter`, `reduce`...). Map/Set cho key-value và unique values. WeakMap/WeakSet cho weak references. Xem: [[sources/arrays|Arrays]], [[sources/array-methods|Array Methods]], [[sources/map-and-set|Map and Set]], [[sources/weakmap-and-weakset|WeakMap and WeakSet]].

## Destructuring

Unpack arrays/objects vào biến. Smart function parameters. Nested destructuring. Xem: [[sources/destructuring-assignment|Destructuring Assignment]].

## Date & JSON

Date object (month 0-indexed!), autocorrection, benchmarking. JSON serialize/deserialize, replacer/reviver, `toJSON()`. Xem: [[sources/date-and-time|Date and Time]], [[sources/json-methods|JSON Methods]].

## BigInt & WeakRef

BigInt cho arbitrary-length integers. WeakRef + FinalizationRegistry cho memory-sensitive caching. Xem: [[sources/bigint|BigInt]], [[sources/weakref-and-finalizationregistry|WeakRef and FinalizationRegistry]].

## Khái niệm liên quan

- [[concepts/javascript-data-types|JavaScript Data Types]] — 8 primitive types cơ bản
- [[concepts/type-coercion|Type Coercion]] — implicit conversion
- [[concepts/objects|Objects]] — reference semantics
- [[concepts/garbage-collection|Garbage Collection]] — liên quan WeakRef
