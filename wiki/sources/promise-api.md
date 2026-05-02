---
title: "Promise API"
type: source
tags: [javascript, promises, promise-all, promise-race, promise-any]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Promise API

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/promise-api

## Tóm tắt

6 static methods: `Promise.all(promises)` — đợi tất cả fulfilled, reject nếu bất kỳ reject (short-circuit). `Promise.allSettled(promises)` — đợi tất cả settle, trả `{status, value/reason}[]`. `Promise.race(promises)` — trả kết quả first settled (win/lose). `Promise.any(promises)` — first fulfilled, AggregateError nếu tất cả reject. `Promise.resolve(value)` / `Promise.reject(error)` — tạo settled promises nhanh.

## Điểm chính

- `Promise.all()`: parallel, fail-fast — reject ngay khi 1 reject
- `Promise.allSettled()`: đợi hết, báo cả success lẫn failure
- `Promise.race()`: first settled (resolve hoặc reject)
- `Promise.any()`: first fulfilled; AggregateError nếu tất cả reject
- `Promise.resolve()/reject()`: shorthand cho settled promises

## Khái niệm liên quan

[[sources/promise|Promise]], [[sources/promises-chaining|Promises Chaining]]
