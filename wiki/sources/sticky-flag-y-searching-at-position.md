---
title: "Sticky Flag y, Searching at Position"
type: source
tags: [javascript, regexp]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Sticky Flag y, Searching at Position

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2023
**Link gốc**: https://javascript.info/regexp-sticky

## Tóm tắt

Flag `y` (sticky) cho phép search tại vị trí *chính xác* được chỉ định bởi `regexp.lastIndex`. Khác với flag `g` (tìm tiếp từ `lastIndex`), flag `y` chỉ match tại đúng vị trí đó — không scan qua.

Ứng dụng quan trọng: viết tokenizers/lexers hiệu quả. Thay vì dùng `str.slice()` để cắt string rồi match, dùng `lastIndex` với flag `y` để "đọc" token tại vị trí hiện tại mà không tạo substring mới.

## Điểm chính

- Flag `y`: match chỉ tại `regexp.lastIndex`, không scan ahead
- Flag `g`: tìm match tiếp theo từ `lastIndex` trở đi (có thể skip characters)
- `regexp.lastIndex = pos; regexp.exec(str)` — check match tại chính xác `pos`
- Khi không match: `lastIndex` reset về 0 (với flag `y`)
- Dùng cho tokenizers: đọc tuần tự string mà không tạo substring tốn memory

## Khái niệm liên quan

[[concepts/regexp|Regular Expressions]], [[sources/patterns-and-flags|Patterns and Flags]]
