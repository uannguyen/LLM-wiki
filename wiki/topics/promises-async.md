---
title: "Promises & Async/Await"
type: topic
tags: [javascript, promises, async, await, microtasks, event-loop]
sources: [introduction-callbacks, promise, promises-chaining, error-handling-with-promises, promise-api, promisification, asyncawait, microtasks, event-loop-microtasks-macrotasks]
created: 2026-05-02
updated: 2026-05-02
---

# Promises & Async/Await

Tổng hợp kiến thức về asynchronous programming trong JavaScript.

## Callbacks

Cách tiếp cận cơ bản. Error-first convention. Pyramid of Doom. Xem: [[sources/introduction-callbacks|Introduction Callbacks]].

## Promise Basics

Constructor, executor, resolve/reject, then/catch/finally. Xem: [[sources/promise|Promise]].

## Promise Chaining

`.then()` returns new Promise → chainable. Thenable objects. Xem: [[sources/promises-chaining|Promises Chaining]].

## Promise API

`Promise.all`, `.allSettled`, `.race`, `.any`, `.resolve`, `.reject`. Xem: [[sources/promise-api|Promise API]].

## Error Handling

`.catch()` cuối chain, rethrowing, unhandledrejection. Xem: [[sources/error-handling-with-promises|Error Handling with Promises]].

## Promisification

Chuyển callback → Promise. `util.promisify()`. Xem: [[sources/promisification|Promisification]].

## Async/Await

`async function`, `await`, try/catch, `await Promise.all()`. Xem: [[sources/asyncawait|Async/Await]].

## Microtasks & Event Loop

Microtask queue, macrotask queue, rendering order. Xem: [[sources/microtasks|Microtasks]], [[sources/event-loop-microtasks-macrotasks|Event Loop]].

## Khái niệm liên quan

- [[topics/error-handling|Error Handling]]
- [[concepts/execution-context|Execution Context]]
