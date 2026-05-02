---
title: "Polyfills and Transpilers"
type: source
tags: [javascript, polyfills, transpilers, babel, compatibility]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Polyfills and Transpilers

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/polyfills

## Tóm tắt

Bài viết giải thích hai công cụ để chạy code JavaScript hiện đại trên engine cũ: transpilers và polyfills. Transpiler (như Babel) dịch syntax mới sang syntax cũ — ví dụ `height ?? 100` thành `(height !== undefined && height !== null) ? height : 100`. Polyfill bổ sung các built-in functions mới mà engine cũ thiếu — ví dụ implement `Math.trunc()` bằng `Math.ceil`/`Math.floor`.

Sự khác biệt chính: transpiler xử lý **syntax** mới (operators, constructs), polyfill xử lý **functions** mới (APIs, methods). Cả hai thường tích hợp vào build system (webpack + babel-loader). core-js là thư viện polyfill phổ biến cho phép chọn lọc features cần dùng.

## Điểm chính

- Transpiler: dịch syntax mới → syntax cũ (Babel là transpiler phổ biến nhất)
- Polyfill: bổ sung functions mới cho engine cũ (core-js là thư viện phổ biến)
- Transpiler cho syntax (operators, constructs); Polyfill cho functions (APIs, methods)
- Build system: webpack + babel-loader tự động transpile mỗi khi code thay đổi
- Tài nguyên kiểm tra compatibility: compat-table (JS), caniuse (browser APIs)

## Khái niệm liên quan

[[concepts/transpilation|Transpilation]], [[concepts/ecmascript|ECMAScript]], [[topics/code-quality|Code Quality]]

## Ghi chú & trích dẫn đáng chú ý

> "A script that updates/adds new functions is called 'polyfill'. It 'fills in' the gap and adds missing implementations."
