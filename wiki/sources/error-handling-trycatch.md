---
title: "Error Handling, try...catch"
type: source
tags: [javascript, error-handling]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Error Handling, try...catch

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2023
**Link gốc**: https://javascript.info/try-catch

## Tóm tắt

`try...catch` bắt runtime errors (không phải parse errors). `catch(err)` nhận Error object với `name`, `message`, `stack`. `finally` block luôn chạy dù có lỗi hay không — dùng cho cleanup.

`throw` tạo custom errors. Pattern rethrow: catch → check error type → nếu không xử lý được thì throw lại. `window.onerror` (browser) và `process.on('uncaughtException', ...)` (Node.js) là global error handlers.

## Điểm chính

- `try...catch` chỉ bắt **runtime** errors; syntax errors (parse time) không bắt được
- Error object: `err.name` (type), `err.message` (description), `err.stack`
- `finally` chạy kể cả khi có `return` bên trong `try` hoặc `catch`
- `throw new Error("msg")` — throw Error object (không nhất thiết phải là Error)
- Pattern rethrow: `if (err instanceof SyntaxError) {...} else throw err`
- `window.addEventListener('error', ...)` — global error handler cho uncaught errors
- `try...catch` không bắt được async errors — cần `try...catch` bên trong async/await

## Khái niệm liên quan

[[topics/error-handling|Error Handling]], [[sources/error-handling-with-promises|Error Handling with Promises]]
