---
title: "Eval: Run a Code String"
type: source
tags: [javascript, eval, security, dynamic-code]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Eval: Run a Code String

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/eval

## Tóm tắt

`eval(code)` chạy string code, trả result của statement cuối. Truy cập outer variables (closure). Strict mode: eval có scope riêng, không thay đổi outer scope. Modern JS hiếm khi cần eval — dùng `new Function()` thay thế (không truy cập local scope, chỉ global). **Security risk**: eval code từ untrusted source → XSS. Minifier không rename variables trong eval scope.

## Điểm chính

- `eval(code)` — chạy string code, trả last result
- Truy cập outer scope (non-strict)
- Strict mode: eval scope riêng
- `new Function()` — safer alternative, chỉ global scope
- Security: KHÔNG eval untrusted input
- Minifier issues: biến trong eval scope không rename

## Khái niệm liên quan

[[concepts/javascript-functions|JavaScript Functions]], [[concepts/use-strict|Strict Mode]]
