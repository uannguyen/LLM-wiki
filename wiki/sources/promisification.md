---
title: "Promisification"
type: source
tags: [javascript, promises, promisification, callbacks, util-promisify]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Promisification

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/promisify

## Tóm tắt

Chuyển callback-based function thành Promise-returning function. `promisify(f)` wraps f: gọi f với custom callback, callback resolve/reject Promise. Node.js built-in: `util.promisify()`. Variant `promisify(f, true)` cho callbacks nhiều arguments → resolve(array). Hữu ích khi migrate từ callback-style sang async/await.

## Điểm chính

- Promisification: callback → Promise wrapper
- Custom `promisify()` helper function
- Node.js: `util.promisify()` built-in
- Multi-arg callbacks: resolve([...results])
- Chỉ một lần resolve/reject — không cho repeated callbacks

## Khái niệm liên quan

[[sources/promise|Promise]], [[sources/introduction-callbacks|Introduction Callbacks]]
