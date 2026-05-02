---
title: "Modules, Introduction"
type: source
tags: [javascript, modules, import, export, esm]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Modules, Introduction

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/modules-intro

## Tóm tắt

Module = 1 file. `export` đánh dấu public API, `import` nhập. Browser: `<script type="module">`. Module features: luôn strict mode, module-level scope (không global), evaluated once (shared exports). `import.meta.url` cho URL. Top-level `this` = undefined.

Browser-specific: module scripts deferred, async trên inline, external scripts cùng src chỉ chạy 1 lần, cần CORS cho cross-origin. Bare modules không được phép trong browser. Build tools (Webpack) bundle modules cho production. History: AMD → CommonJS → UMD → ESM (standard).

## Điểm chính

- Module = file; `export`/`import` cho interchange
- Luôn strict mode; module-level scope; evaluated once
- `<script type="module">` trong browser
- Deferred loading; async trên inline scripts
- Bare modules (`import 'lodash'`) cần bundler
- `import.meta.url`; top-level `this` = undefined
- Build tools: Webpack bundle, tree-shaking, minify

## Khái niệm liên quan

[[sources/export-and-import|Export and Import]], [[concepts/use-strict|Strict Mode]]
