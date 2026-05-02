---
title: "Type Conversions"
type: source
tags: [javascript, type-conversion, coercion]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Type Conversions

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/type-conversions

## Tóm tắt

Ba loại type conversion phổ biến nhất: String, Numeric, Boolean. String conversion dùng `String(value)` — kết quả khá hiển nhiên (`false` → `"false"`, `null` → `"null"`). Numeric conversion xảy ra tự động trong math operations hoặc dùng `Number(value)` — `undefined` → `NaN`, `null` → `0`, `true/false` → `1/0`, string trim whitespace rồi parse. Boolean conversion: `0`, `""`, `null`, `undefined`, `NaN` → `false`; mọi giá trị khác → `true`.

Hai gotcha quan trọng: `undefined` là `NaN` khi convert sang number (không phải `0`), và `"0"` cùng `" "` là `true` khi convert sang boolean (non-empty string).

## Điểm chính

- String: `String(value)` — `false` → `"false"`, `null` → `"null"`
- Numeric: `Number(value)` — `undefined` → `NaN`, `null` → `0`, `""` → `0`
- Boolean: `Boolean(value)` — falsy: `0`, `""`, `null`, `undefined`, `NaN`
- Gotcha: `undefined` → `NaN` (number), không phải `0`
- Gotcha: `"0"` và `" "` → `true` (boolean), vì non-empty string

## Khái niệm liên quan

[[concepts/type-coercion|Type Coercion]], [[concepts/javascript-data-types|JavaScript Data Types]]
