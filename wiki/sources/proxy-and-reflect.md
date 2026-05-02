---
title: "Proxy and Reflect"
type: source
tags: [javascript, proxy, reflect, metaprogramming, traps]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Proxy and Reflect

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/proxy

## Tóm tắt

`Proxy` wraps object, intercepts operations qua "traps" (handlers): `get`, `set`, `has`, `deleteProperty`, `apply`, `construct`... `Reflect` cung cấp methods tương ứng — dùng trong traps để forward operations. Internal invariants: proxy phải tuân thủ spec (ví dụ non-writable property phải return đúng value).

Use cases: validation (`set` trap), default values (`get` trap), private properties (`has`/`get` traps filter `_` prefix), `Proxy.revocable()` cho revocable access. Limitations: `===` không intercept, internal slots (Map, Set, private fields) cần workaround. Array-like behavior hoạt động nhờ proxy forwarding.

## Điểm chính

- `new Proxy(target, handler)` — intercept operations
- Traps: get, set, has, deleteProperty, apply, construct, ownKeys...
- `Reflect` — forward default behavior từ trong traps
- Validation: `set` trap kiểm tra types
- `Proxy.revocable()` — thu hồi access
- Limitations: không intercept `===`, internal slots cần bind

## Khái niệm liên quan

[[concepts/objects|Objects]], [[concepts/prototype-chain|Prototype Chain]]
