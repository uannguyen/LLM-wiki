---
title: "Word Boundary: \\b"
type: source
tags: [javascript, regexp]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Word Boundary: \b

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2023
**Link gốc**: https://javascript.info/regexp-boundary

## Tóm tắt

`\b` là word boundary assertion — khớp vị trí giữa `\w` character và `\W` (hoặc đầu/cuối string). Không tiêu thụ ký tự nào (zero-width).

`\b` hữu ích khi cần tìm từ hoàn chỉnh, tránh match một phần của từ khác. Ví dụ `/\bcat\b/` khớp "cat" trong "I have a cat" nhưng không khớp trong "catch" hay "concatenate". `\B` là inverse — khớp vị trí không phải word boundary.

## Điểm chính

- `\b` khớp giữa: word char và non-word char, hoặc word char và đầu/cuối string
- Zero-width: không thay đổi match length
- `/\bword\b/` để tìm "word" đứng độc lập (không phải một phần của từ khác)
- `\B` là complement: khớp nơi không có word boundary
- Hữu ích cho: tìm số riêng lẻ, từ hoàn chỉnh, class names trong code

## Khái niệm liên quan

[[concepts/regexp|Regular Expressions]], [[sources/anchors-string-start-and-end|Anchors]]
