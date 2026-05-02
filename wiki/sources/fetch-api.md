---
title: "Fetch API"
type: source
tags: [javascript, network, fetch]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Fetch API

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2023
**Link gốc**: https://javascript.info/fetch-api

## Tóm tắt

Tài liệu đầy đủ về tất cả options của `fetch()`. Hầu hết options ít dùng nhưng quan trọng khi cần: `mode` (cors/same-origin/no-cors), `credentials` (omit/same-origin/include), `cache`, `redirect`, `integrity`, `keepalive`, `signal`.

`referrer`/`referrerPolicy` kiểm soát HTTP Referer header. `integrity` cho Subresource Integrity (hash check). `keepalive: true` cho phép request tiếp tục sau khi tab đóng (analytics). `signal` kết nối với `AbortController`.

## Điểm chính

- `mode: "cors"` (default) — cho phép cross-origin; `"same-origin"` — chặn cross-origin
- `credentials: "include"` — gửi cookies kể cả cross-origin
- `cache: "no-store"` — bypass cache hoàn toàn
- `integrity: "sha256-..."` — verify checksum của response
- `keepalive: true` — request sống sau khi trang đóng (dùng cho analytics/beacon)
- `signal: controller.signal` — AbortController integration

## Khái niệm liên quan

[[concepts/networking|Networking]], [[sources/fetch|Fetch]], [[sources/fetch-abort|Fetch Abort]]
