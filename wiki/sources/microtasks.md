---
title: "Microtasks"
type: source
tags: [javascript, microtasks, promises, event-loop, queueMicrotask]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Microtasks

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/microtask-queue

## Tóm tắt

Promise handlers (`.then/.catch/.finally`) luôn asynchronous — chạy qua microtask queue. Microtasks chạy sau current code xong, trước bất kỳ macrotask nào (rendering, setTimeout). `queueMicrotask(f)` thêm function vào microtask queue. Unhandled rejection: nếu Promise rejected mà không có handler khi microtask queue rỗng → `unhandledrejection` event.

## Điểm chính

- Promise handlers chạy async qua microtask queue
- Microtasks chạy trước macrotasks (setTimeout, rendering)
- `queueMicrotask(f)` — thêm microtask thủ công
- Unhandled rejection = no handler khi microtask queue rỗng

## Khái niệm liên quan

[[sources/promise|Promise]], [[concepts/execution-context|Execution Context]]
