---
title: "Async Iteration and Generators"
type: source
tags: [javascript, async-generators, async-iteration, for-await-of]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Async Iteration and Generators

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/async-iterators-generators

## Tóm tắt

Async iterables: `[Symbol.asyncIterator]()` trả object với `next()` returning Promise. Dùng `for await..of` loop. Async generators: `async function*` — `yield` values asynchronously, có thể `await` bên trong. Spread `...` không hoạt động với async iterables. Use case: paginated API fetching, streaming data.

## Điểm chính

- `[Symbol.asyncIterator]` → `next()` returns Promise
- `for await..of` — iterate async
- `async function*` — async generator, yield + await
- Spread `...` không hoạt động — chỉ `for await..of`
- Use case: paginated fetches, data streams

## Khái niệm liên quan

[[sources/generators|Generators]], [[sources/asyncawait|Async/Await]]
