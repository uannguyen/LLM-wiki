---
title: "Character Classes"
type: source
tags: [javascript, regexp]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Character Classes

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2023
**Link gốc**: https://javascript.info/regexp-character-classes

## Tóm tắt

Character classes là ký hiệu đặc biệt trong regexp để khớp một loại ký tự. Các class phổ biến: `\d` (digit 0-9), `\w` (word: `[a-zA-Z0-9_]`), `\s` (space/tab/newline), và inverse của chúng `\D`, `\W`, `\S`.

Dấu chấm `.` là class đặc biệt khớp "bất kỳ ký tự nào" ngoại trừ newline `\n`. Với flag `s` (dotAll), `.` khớp cả newline. Để khớp mọi ký tự kể cả newline mà không dùng flag `s`, dùng `[\s\S]` hoặc `[\d\D]`.

## Điểm chính

- `\d` = `[0-9]`, `\w` = `[a-zA-Z0-9_]`, `\s` = whitespace
- Uppercase versions là inverse: `\D` = not digit, `\W` = not word, `\S` = not space
- `.` không khớp newline theo mặc định; flag `s` làm cho `.` khớp tất cả
- Khoảng trắng quan trọng trong regexp: `\d-\d` khác `\d - \d`
- `[\s\S]` là cách portable để khớp "bất kỳ ký tự nào" kể cả newline

## Khái niệm liên quan

[[concepts/regexp|Regular Expressions]], [[sources/sets-and-ranges|Sets and Ranges]]

## Ghi chú & trích dẫn đáng chú ý

> "A space is a character. Equal in importance with any other character."
