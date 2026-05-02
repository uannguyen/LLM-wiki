---
title: "Error Handling"
type: topic
tags: [javascript, error-handling, try-catch, custom-errors, promises]
sources: [error-handling-try-catch, custom-errors-extending-error, error-handling-with-promises]
created: 2026-05-02
updated: 2026-05-02
---

# Error Handling

Tổng hợp kiến thức về xử lý lỗi trong JavaScript.

## try...catch...finally

`try...catch` bắt runtime errors. `finally` luôn chạy. Rethrowing: chỉ xử lý lỗi biết. `window.onerror` cho global handler. Xem: [[sources/error-handling-try-catch|Error Handling, try...catch]].

## Custom Errors

Extend `Error` class. Hierarchy: `ValidationError` → `PropertyRequiredError`. Wrapping exceptions: `ReadError` wrap low-level errors. Xem: [[sources/custom-errors-extending-error|Custom Errors]].

## Error Handling with Promises

`.catch()` cuối chain. Implicit try/catch trong handlers. Rethrowing. `unhandledrejection` event. Xem: [[sources/error-handling-with-promises|Error Handling with Promises]].

## Khái niệm liên quan

- [[concepts/javascript-functions|JavaScript Functions]]
- [[topics/promises-async|Promises & Async/Await]]
