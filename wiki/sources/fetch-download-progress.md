---
title: "Fetch: Download Progress"
type: source
tags: [javascript, network, fetch, streams]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Fetch: Download Progress

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2023
**Link gốc**: https://javascript.info/fetch-progress

## Tóm tắt

`response.body` là `ReadableStream` cho phép đọc response body theo từng chunk, theo dõi progress. Dùng `response.body.getReader()` → loop `await reader.read()` → mỗi lần trả `{done, value}` với `value` là `Uint8Array`.

Chú ý: `fetch` chỉ track **download** progress; để track upload progress phải dùng `XMLHttpRequest` với `xhr.upload.onprogress`.

## Điểm chính

- `response.body.getReader()` → `ReadableStream` reader
- `reader.read()` → `{done: boolean, value: Uint8Array}` mỗi chunk
- Tính tổng bytes nhận được từ `value.length` để hiển thị progress bar
- Content-Length header (nếu có) dùng để tính phần trăm
- Sau khi collect tất cả chunks: `new Uint8Array(receivedLength)` → `TextDecoder().decode()`
- Upload progress: dùng `xhr.upload.onprogress`, không dùng `fetch`

## Khái niệm liên quan

[[concepts/networking|Networking]], [[sources/fetch|Fetch]], [[sources/arraybuffer-binary-arrays|ArrayBuffer, Binary Arrays]]
