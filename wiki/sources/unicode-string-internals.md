---
title: "Unicode, String Internals"
type: source
tags: [javascript, unicode, strings]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Unicode, String Internals

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2023
**Link gốc**: https://javascript.info/unicode

## Tóm tắt

JavaScript strings dựa trên UTF-16. Hầu hết ký tự dùng 2 bytes (BMP — Basic Multilingual Plane), nhưng emoji và ký tự hiếm dùng 4 bytes được mã hóa bằng "surrogate pairs" (hai 2-byte code units ghép lại).

Vấn đề: `'😂'.length === 2` mặc dù trông như 1 ký tự. Chuỗi chứa surrogate pairs không thể slice tùy tiện. Giải pháp: dùng `codePointAt()` thay `charCodeAt()`, `String.fromCodePoint()` thay `fromCharCode()`.

Diacritical marks (dấu phụ) là ký tự riêng theo Unicode và có thể kết hợp tạo ký tự composite. Hai chuỗi trông giống nhau có thể không bằng nhau do thứ tự marks khác nhau — dùng `str.normalize()` để so sánh đúng.

## Điểm chính

- UTF-16: 2 bytes cho BMP chars, 4 bytes (surrogate pair) cho chars > U+FFFF
- `'😂'.length === 2` — gotcha phổ biến
- `charCodeAt(i)` trả về code unit (sai với surrogate); `codePointAt(i)` đúng
- `String.fromCodePoint(0x1F60D)` tạo emoji đúng; `fromCharCode` sai
- Unicode notations: `\xXX` (2 hex), `\uXXXX` (4 hex), `\u{XXXXXX}` (1-6 hex)
- `str.normalize()` chuẩn hóa diacritical marks để so sánh đúng
- `for...of` và spread `[...str]` đều xử lý surrogate pairs đúng

## Khái niệm liên quan

[[concepts/regexp|Regular Expressions]], [[sources/regexp-unicode|Regexp Unicode]]

## Ghi chú & trích dẫn đáng chú ý

> "We can't just split a string at an arbitrary position, e.g. take `str.slice(0, 4)` and expect it to be a valid string."
