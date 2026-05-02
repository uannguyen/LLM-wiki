---
title: "Error Handling with Promises"
type: source
tags: [javascript, promises, error-handling, catch, unhandledrejection]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Error Handling with Promises

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/promise-error-handling

## Tóm tắt

Promise chains tự động bắt errors — nếu executor hoặc handler throw, Promise trở thành rejected → `.catch()` bắt. `.catch()` cuối chain bắt mọi error trước đó — cả trong executor lẫn `.then()` handlers. Implicit try/catch: throw trong handler tương đương `reject()`.

**Rethrowing** trong `.catch()`: xử lý error biết, rethrow error không biết. Unhandled rejections: nếu không có `.catch()` → `unhandledrejection` event (browser) hoặc `unhandledRejection` event (Node.js). Nên luôn đặt `.catch()` cuối chain.

## Điểm chính

- `.catch()` cuối chain bắt mọi error từ executor + handlers
- Throw trong handler ≡ reject
- Rethrowing: xử lý biết, rethrow không biết
- `unhandledrejection` event cho missed catches
- `.catch()` chỉ bắt lỗi phía trên — không bắt lỗi phía dưới

## Khái niệm liên quan

[[sources/promise|Promise]], [[sources/error-handling-try-catch|Error Handling]]
