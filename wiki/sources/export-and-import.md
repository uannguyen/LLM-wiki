---
title: "Export and Import"
type: source
tags: [javascript, modules, export, import, re-export]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Export and Import

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/import-export

## Tóm tắt

**Named exports**: `export { x, y }` / `import { x, y } from`. **Default export**: `export default class/function/value` / `import Name from`. Mỗi file nên có 1 convention: hoặc named hoặc default. **Re-export**: `export { x } from './module'` — forward exports mà không import. `export * from` forward tất cả named (không default). `import *` as namespace.

## Điểm chính

- Named: `export { x }` ↔ `import { x }`; rename với `as`
- Default: `export default` ↔ `import AnyName`
- Re-export: `export { x } from` — proxy module
- `export * from` — forward all named, không default
- `import()` — dynamic (xem Dynamic imports)

## Khái niệm liên quan

[[sources/modules-introduction|Modules Introduction]], [[sources/dynamic-imports|Dynamic Imports]]
