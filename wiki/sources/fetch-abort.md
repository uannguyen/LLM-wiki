---
title: "Fetch: Abort"
type: source
tags: [javascript, network, fetch]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Fetch: Abort

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2023
**Link gốc**: https://javascript.info/fetch-abort

## Tóm tắt

`AbortController` là object đặc biệt để hủy async operations, đặc biệt là `fetch`. Tạo controller → truyền `controller.signal` vào fetch options → gọi `controller.abort()` để hủy → fetch promise reject với `AbortError`.

`AbortController` là general-purpose: một controller có thể abort nhiều fetch requests cùng lúc. Cũng dùng được cho non-fetch async operations tự implement bằng cách listen event `abort` trên `signal`.

## Điểm chính

- `new AbortController()` → có `.signal` và `.abort()` method
- `fetch(url, { signal: controller.signal })` — kết nối fetch với controller
- `controller.abort()` → fetch reject với `AbortError`; `signal.aborted === true`
- Một controller abort nhiều fetches cùng lúc
- `signal.addEventListener('abort', ...)` — dùng cho custom abortable operations
- Pattern: timeout cancel → `setTimeout(() => controller.abort(), 5000)`

## Khái niệm liên quan

[[concepts/networking|Networking]], [[sources/fetch|Fetch]]
