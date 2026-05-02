---
title: "Async/Await"
type: source
tags: [javascript, async, await, promises, error-handling]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Async/Await

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/async-await

## Tóm tắt

`async function` luôn trả về Promise. `await` pause execution cho đến khi Promise settle — trong `async` functions only. Syntax sugar trên promises — code đọc như synchronous. Error handling: `try/catch` bình thường thay vì `.catch()`. `await Promise.all([...])` cho parallel operations.

Top-level `await` hoạt động trong modules. Nếu không dùng `async function`, dùng `.then()` thay thế. `await` cũng hoạt động với thenables (objects có `.then()` method).

## Điểm chính

- `async function f()` — luôn return Promise
- `await promise` — pause cho đến settle, return result
- Error: `try/catch` thay `.catch()`
- `await Promise.all([])` cho parallel
- Top-level await trong modules
- Hoạt động với thenables

## Khái niệm liên quan

[[sources/promise|Promise]], [[sources/error-handling-try-catch|Error Handling]]
