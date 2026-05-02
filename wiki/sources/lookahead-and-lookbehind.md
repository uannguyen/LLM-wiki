---
title: "Lookahead and Lookbehind"
type: source
tags: [javascript, regexp]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Lookahead and Lookbehind

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2023
**Link gốc**: https://javascript.info/regexp-lookahead-lookbehind

## Tóm tắt

Lookaround assertions cho phép match một pattern chỉ khi có/không có pattern khác đứng trước hoặc sau nó. Chúng là zero-width (không tiêu thụ ký tự).

- **Lookahead** `X(?=Y)`: khớp X nếu theo sau là Y
- **Negative lookahead** `X(?!Y)`: khớp X nếu KHÔNG theo sau là Y
- **Lookbehind** `(?<=Y)X`: khớp X nếu đứng trước là Y
- **Negative lookbehind** `(?<!Y)X`: khớp X nếu KHÔNG đứng trước là Y

Lookbehind hỗ trợ trong V8/Node từ ES2018. Cả 4 loại có thể capture group bên trong.

## Điểm chính

- `\d+(?=€)` khớp số trước ký hiệu €, không include €
- `\d+(?!€)` khớp số không theo sau bởi €
- `(?<=\$)\d+` khớp số sau ký hiệu $
- `(?<!\$)\d+` khớp số không đứng sau $
- Lookaround groups có thể capture: `(?=(regexp))` nhưng ít phổ biến

## Khái niệm liên quan

[[concepts/regexp|Regular Expressions]], [[sources/capturing-groups|Capturing Groups]]

## Ghi chú & trích dẫn đáng chú ý

> "Lookahead and lookbehind are zero-width: they test a condition but don't consume characters."
