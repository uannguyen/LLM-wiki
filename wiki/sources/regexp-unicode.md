---
title: "Regexp Unicode"
type: source
tags: [javascript, regexp, unicode]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Regexp Unicode

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2023
**Link gốc**: https://javascript.info/regexp-unicode

## Tóm tắt

Flag `u` kích hoạt full Unicode support trong regexp. Không có flag này, regexp xử lý 4-byte characters (emoji, hiếm chars) như hai 2-byte characters riêng biệt — gây kết quả sai.

Với flag `u`: (1) 4-byte chars được xử lý đúng như một ký tự; (2) Unicode property escapes `\p{...}` có thể dùng để match theo category. Ví dụ: `\p{Letter}` khớp chữ cái mọi ngôn ngữ, `\p{Currency_Symbol}` khớp ký hiệu tiền tệ, `\p{sc=Han}` khớp chữ Hán.

## Điểm chính

- Không có flag `u`: `'😄'.match(/./)` trả về nửa surrogate pair
- Flag `u`: `'😄'.match(/./u)` trả về đúng emoji
- `\p{L}` hay `\p{Letter}` = chữ cái mọi ngôn ngữ (cần flag `u`)
- `\p{N}` = digits; `\p{P}` = punctuation; `\p{S}` = symbols
- `\p{sc=Cyrillic}` = Cyrillic; `\p{sc=Han}` = Chinese; v.v.
- `\p{Hex_Digit}` = ký tự hex 0-9, a-f, A-F
- IE không hỗ trợ flag `u`; cần polyfill cho old browsers

## Khái niệm liên quan

[[concepts/regexp|Regular Expressions]], [[sources/unicode-string-internals|Unicode, String Internals]], [[sources/sets-and-ranges|Sets and Ranges]]
