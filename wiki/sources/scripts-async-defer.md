---
title: "Scripts: async, defer"
type: source
tags: [javascript, script, async, defer, loading, performance]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Scripts: async, defer

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/script-async-defer

## Tóm tắt

Scripts block HTML parsing. **`defer`**: download parallel, execute AFTER DOM parsed, BEFORE `DOMContentLoaded`. Giữ document order. Chỉ cho external scripts. **`async`**: download parallel, execute NGAY khi ready (load-first order). Dùng cho independent scripts (analytics, ads). `DOMContentLoaded` không đợi async. Dynamic scripts (`document.createElement('script')`) = async mặc định; set `script.async = false` cho ordered execution.

## Điểm chính

- No attribute: block parsing, execute immediately
- `defer`: parallel download, execute after DOM, giữ order
- `async`: parallel download, execute ASAP, load-first order
- `defer` chỉ cho external scripts (src attribute)
- `DOMContentLoaded` đợi `defer`, KHÔNG đợi `async`
- Dynamic scripts: async by default
- `script.async = false` cho ordered dynamic scripts

## Khái niệm liên quan

[[sources/page-domcontentloaded-load-beforeunload-unload|Page Lifecycle]], [[sources/modules-introduction|Modules]]
