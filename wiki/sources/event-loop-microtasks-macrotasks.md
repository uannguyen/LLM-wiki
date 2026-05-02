---
title: "Event Loop: Microtasks and Macrotasks"
type: source
tags: [javascript, event-loop, microtasks, macrotasks, rendering]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Event Loop: Microtasks and Macrotasks

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/event-loop

## Tóm tắt

Event loop: engine chờ tasks → thực thi → chờ tiếp. Macrotasks: setTimeout, setInterval, I/O events. Microtasks: promise handlers, queueMicrotask. **Thứ tự**: macrotask → tất cả microtasks → rendering → macrotask tiếp. Microtasks được drain hoàn toàn trước rendering. Dùng `setTimeout(f, 0)` để schedule macrotask — cho browser kịp render. Long-running tasks nên split bằng setTimeout để không block UI.

## Điểm chính

- Event loop: macrotask → drain microtasks → render → next macrotask
- Macrotasks: setTimeout, I/O, DOM events
- Microtasks: promise handlers, queueMicrotask, MutationObserver
- Microtasks drain hoàn toàn trước rendering
- `setTimeout(f, 0)` cho browser render giữa heavy computation
- Web Workers cho CPU-heavy tasks không block event loop

## Khái niệm liên quan

[[sources/microtasks|Microtasks]], [[concepts/execution-context|Execution Context]]
