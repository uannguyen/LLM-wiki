---
title: "Page: DOMContentLoaded, load, beforeunload, unload"
type: source
tags: [javascript, events, page-lifecycle, DOMContentLoaded, load, unload]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Page: DOMContentLoaded, load, beforeunload, unload

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/onload-ondomcontentloaded

## Tóm tắt

3 lifecycle events: `DOMContentLoaded` (DOM ready, trên `document`), `load` (tất cả resources loaded, trên `window`), `beforeunload/unload` (user leaving). `DOMContentLoaded` đợi `<script>` tags (trừ async/defer). Stylesheets block DOMContentLoaded nếu có script sau chúng. `document.readyState`: "loading" → "interactive" (DOM parsed) → "complete" (all loaded). `readystatechange` event. `beforeunload` — confirm leaving. `unload` — cleanup, `navigator.sendBeacon()`.

## Điểm chính

- `DOMContentLoaded`: DOM ready (trên `document`)
- `load`: tất cả resources (images, styles) loaded (trên `window`)
- `beforeunload`: confirm dialog trước leaving
- `unload`: cleanup, `sendBeacon()` cho analytics
- Scripts block `DOMContentLoaded` (trừ `async`/`defer`)
- `document.readyState`: "loading" → "interactive" → "complete"
- `readystatechange` event cho tracking

## Khái niệm liên quan

[[sources/scripts-async-defer|Scripts: async, defer]], [[sources/resource-loading-onload-and-onerror|Resource Loading]]
