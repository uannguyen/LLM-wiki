---
title: "Resource Loading: onload and onerror"
type: source
tags: [javascript, events, onload, onerror, script-loading, resource]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Resource Loading: onload and onerror

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/onload-onerror

## Tóm tắt

`script.onload` — script loaded và executed. `script.onerror` — loading failed (không phải execution errors). `img.onload/onerror` — image loading. Cross-origin scripts: errors không accessible trừ khi server set `Access-Control-Allow-Origin` + script tag có `crossorigin` attribute. `link.onload/onerror` cho CSS. Hầu hết resources hỗ trợ `load/error` events. `iframe.onload` — fires cho cả success và error.

## Điểm chính

- `script.onload` — loaded + executed successfully
- `script.onerror` — loading failed (404, network error)
- `img.onload/onerror` — image loading tracking
- Cross-origin: cần CORS headers + `crossorigin` attribute
- `load/error` events cho hầu hết resources (script, img, link)
- `iframe.onload` — fires luôn (success hoặc error)

## Khái niệm liên quan

[[sources/scripts-async-defer|Scripts: async, defer]], [[concepts/same-origin-policy|Same Origin Policy]]
