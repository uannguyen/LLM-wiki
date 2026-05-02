---
title: "Strings"
type: source
tags: [javascript, strings, unicode, utf16]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Strings

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/string

## Tóm tắt

String trong JavaScript luôn được encode theo UTF-16, không phụ thuộc vào encoding của trang. Có ba loại quote: single (`'`), double (`"`), và backtick (`` ` ``). Backtick hỗ trợ template literals với `${expression}`, multiline string, và tagged templates.

String là immutable — không thể thay đổi ký tự tại chỗ mà phải tạo string mới. Truy cập ký tự bằng `str[index]` (trả về `undefined` nếu âm) hoặc `str.at(index)` (hỗ trợ index âm). So sánh string dựa trên mã Unicode, nên cần dùng `localeCompare()` cho so sánh đa ngôn ngữ đúng đắn.

Các method quan trọng: `indexOf()`/`lastIndexOf()` tìm vị trí substring; `includes()`, `startsWith()`, `endsWith()` trả về boolean; `slice()` lấy substring (khuyến nghị dùng thay vì `substring()` hoặc `substr()`); `toLowerCase()`/`toUpperCase()` đổi case; `trim()` xóa whitespace đầu/cuối; `split()` tách thành array.

## Điểm chính

- String là immutable: mọi operation đều trả về string mới
- Internal format: UTF-16 — một số Unicode codepoint cần 2 "surrogate pairs"
- Ba loại quote; backtick hỗ trợ interpolation `${...}` và multiline
- `str.at(-1)` lấy ký tự cuối cùng (hỗ trợ index âm)
- `slice(start, end)` ưu tiên dùng hơn `substring()` (không hỗ trợ index âm) và `substr()` (deprecated)
- `localeCompare()` cần thiết để so sánh chính xác với ngôn ngữ có dấu
- `codePointAt()` và `String.fromCodePoint()` làm việc với Unicode code points

## Khái niệm liên quan

[[concepts/strings|Strings]], [[concepts/javascript-data-types|JavaScript Data Types]]

## Ghi chú & trích dẫn đáng chú ý

> "Strings can't be changed in JavaScript. It is impossible to change a character."
