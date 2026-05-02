---
title: "Anchors: String Start ^ and End $"
type: source
tags: [javascript, regexp]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Anchors: String Start ^ and End $

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2023
**Link gốc**: https://javascript.info/regexp-anchors

## Tóm tắt

Anchors `^` và `$` không khớp ký tự mà khớp *vị trí* trong string. `^` khớp đầu string, `$` khớp cuối string. Kết hợp cả hai (`/^pattern$/`) để kiểm tra toàn bộ string có đúng format không.

Anchors có "zero width" — không tiêu thụ ký tự, chỉ kiểm tra điều kiện tại vị trí đó. Với multiline flag `m`, `^` và `$` khớp đầu/cuối mỗi dòng thay vì toàn bộ string.

## Điểm chính

- `^` = vị trí đầu string (hoặc đầu dòng với flag `m`)
- `$` = vị trí cuối string (hoặc cuối dòng với flag `m`)
- `/^\d+$/` kiểm tra string gồm toàn chữ số
- Anchors là zero-width assertions — không ảnh hưởng đến length của match
- Dùng `regexp.test("full string")` với `^...$` để validate format

## Khái niệm liên quan

[[concepts/regexp|Regular Expressions]], [[sources/multiline-mode-of-anchors-flag-m|Multiline Mode]]

## Ghi chú & trích dẫn đáng chú ý

> "Anchors have zero width — they test a condition, they don't match a character."
