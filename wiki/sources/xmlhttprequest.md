---
title: "XMLHttpRequest"
type: source
tags: [javascript, network, xhr]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# XMLHttpRequest

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2023
**Link gốc**: https://javascript.info/xmlhttprequest

## Tóm tắt

`XMLHttpRequest` (XHR) là API cũ để gửi HTTP request từ browser. Mặc dù `fetch` đã thay thế phần lớn use cases, XHR vẫn cần cho: support old browsers, upload progress tracking (`xhr.upload.onprogress`), và một số tính năng đặc thù.

Flow cơ bản: `new XMLHttpRequest()` → `xhr.open(method, url)` → `xhr.send(body)` → listen events `load`/`error`/`progress`. XHR hỗ trợ cả sync (không khuyến khích) và async mode. Cũng support upload progress, timeout, abort.

## Điểm chính

- 3 bước: `new XMLHttpRequest()` → `.open(method, url)` → `.send(body)`
- Events: `load` (done), `error` (network fail), `progress` (download progress)
- `xhr.status` = HTTP status; `xhr.response` = response body
- `xhr.upload.onprogress` — track upload progress (fetch không làm được)
- `xhr.timeout = 10000` + `xhr.ontimeout` handler
- `xhr.abort()` — hủy request
- `xhr.responseType = "json"|"blob"|"arraybuffer"` — auto-parse response

## Khái niệm liên quan

[[concepts/networking|Networking]], [[sources/fetch|Fetch]], [[sources/resumable-file-upload|Resumable File Upload]]
