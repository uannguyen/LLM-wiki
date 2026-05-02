---
title: "Patterns and Flags"
type: source
tags: [javascript, regexp]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Patterns and Flags

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2023
**Link gốc**: https://javascript.info/regexp-introduction

## Tóm tắt

Regular expression (regexp) là object gồm *pattern* và *flags* tùy chọn. Có hai cú pháp: literal `/pattern/flags` và constructor `new RegExp("pattern", "flags")`. Literal dùng khi biết pattern lúc viết code; `new RegExp` dùng khi tạo pattern động từ string.

Flags kiểm soát hành vi matching: `i` (case-insensitive), `g` (tất cả kết quả, không dừng sau match đầu), `m` (multiline), `s` (dotAll — dấu `.` khớp cả newline), `u` (Unicode đầy đủ), `y` (sticky — tìm ở vị trí chính xác).

Ba phương thức cơ bản: `str.match(regexp)` trả về array kết quả (hoặc `null`); `str.replace(regexp, replacement)` thay thế; `regexp.test(str)` trả về boolean.

## Điểm chính

- `/pattern/` là RegExp literal — static, không nhúng expression được
- `new RegExp(str)` dùng khi cần dynamic pattern: `new RegExp(\`<${tag}>\`)`
- Không có flag `g`: `match()` trả về match đầu tiên kèm groups và index
- Có flag `g`: `match()` trả về array tất cả matches (không có groups)
- `regexp.test(str)` là cách nhanh nhất khi chỉ cần kiểm tra có match không

## Khái niệm liên quan

[[concepts/regexp|Regular Expressions]]

## Ghi chú & trích dẫn đáng chú ý

> "Slashes are used when we know the regular expression at the code writing time – and that's the most common situation."
