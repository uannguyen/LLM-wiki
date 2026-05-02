---
title: "Scheduling: setTimeout and setInterval"
type: source
tags: [javascript, async, scheduling]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Scheduling: setTimeout and setInterval

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2023
**Link gốc**: https://javascript.info/settimeout-setinterval

## Tóm tắt

`setTimeout(func, delay, ...args)` chạy func một lần sau `delay` ms. `setInterval(func, delay)` lặp lại theo interval. `clearTimeout(id)` và `clearInterval(id)` hủy scheduled calls.

Gotcha quan trọng: delay tối thiểu trong browser thực tế là ~4ms (sau 5 nested calls). `setTimeout(func, 0)` không chạy ngay — chạy sau khi code hiện tại và microtask queue xong. Nested setTimeout thường tốt hơn setInterval vì đảm bảo fixed delay giữa các executions.

## Điểm chính

- `let id = setTimeout(func, 1000)` → `clearTimeout(id)` để hủy
- `let id = setInterval(func, 1000)` → `clearInterval(id)` để dừng
- Delay thực tế có thể lớn hơn delay đặt ra (busy CPU, throttling)
- Minimum delay: browser limit ~4ms cho nested timers
- `setTimeout(func, 0)` — schedule sau current execution context
- Nested setTimeout vs setInterval: nested đảm bảo gap cố định sau khi func chạy xong
- Browser throttle timers trong background tabs: delay → ít nhất 1s

## Khái niệm liên quan

[[sources/event-loop-microtasks-and-macrotasks|Event Loop]], [[concepts/javascript-functions|JavaScript Functions]]

## Ghi chú & trích dẫn đáng chú ý

> "setTimeout(func, 0) doesn't mean 'run immediately' — it schedules after the current code finishes and microtask queue is empty."
