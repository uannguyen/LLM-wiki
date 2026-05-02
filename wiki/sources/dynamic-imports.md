---
title: "Dynamic Imports"
type: source
tags: [javascript, modules, dynamic-import, code-splitting]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Dynamic Imports

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/modules-dynamic-imports

## Tóm tắt

`import(module)` — expression, không phải statement. Trả về Promise resolve thành module object. Dùng cho lazy loading, conditional imports, computed paths. Hoạt động trong regular scripts (không cần `type="module"`). Default export: `module.default`. Không phải function — là special syntax.

## Điểm chính

- `import('./module.js')` → Promise → module object
- Lazy loading: tải khi cần, không upfront
- Default: `(await import('./m.js')).default`
- Hoạt động trong regular scripts
- Không dùng được với variable: `import(variable)` — path phải known

## Khái niệm liên quan

[[sources/modules-introduction|Modules Introduction]], [[sources/export-and-import|Export and Import]]
