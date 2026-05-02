---
title: "URL Objects"
type: source
tags: [javascript, network, url]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# URL Objects

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2023
**Link gốc**: https://javascript.info/url

## Tóm tắt

Class `URL` built-in cung cấp interface tiện lợi để parse và tạo URLs. Tuy không bắt buộc (fetch chấp nhận string), `URL` giúp tránh lỗi khi build URL động với query params.

Các thuộc tính: `href`, `protocol`, `hostname`, `port`, `pathname`, `search`, `hash`, `username`, `password`. `url.searchParams` là `URLSearchParams` object có methods `append()`, `set()`, `delete()`, `has()`, `get()` — tự động encode/decode.

## Điểm chính

- `new URL('https://site.com/path?q=1')` — parse URL
- `new URL('/path', baseUrl)` — relative URL với base
- `url.searchParams.append('key', 'value')` — thêm query param (auto-encoded)
- `url.toString()` / string coercion — trả về full URL string
- `URLSearchParams` có thể tạo độc lập: `new URLSearchParams({a: 1, b: 2})`
- `encodeURIComponent()` / `decodeURIComponent()` cho manual encoding

## Khái niệm liên quan

[[concepts/networking|Networking]], [[sources/fetch|Fetch]]
