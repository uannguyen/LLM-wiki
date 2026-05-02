---
title: "Sets and Ranges [...]"
type: source
tags: [javascript, regexp]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Sets and Ranges [...]

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2023
**Link gốc**: https://javascript.info/regexp-character-sets-and-ranges

## Tóm tắt

Sets `[abc]` khớp bất kỳ ký tự nào trong dấu ngoặc vuông. Ranges `[a-z]`, `[0-9]` khớp ký tự trong khoảng đó theo Unicode code point. Excluding ranges `[^abc]` khớp mọi ký tự *ngoại trừ* những ký tự liệt kê.

Bên trong `[...]`, hầu hết ký tự đặc biệt mất ý nghĩa đặc biệt (chỉ cần escape `]`, `\`, `-`, `^`). Character classes như `\w`, `\d`, `\s` dùng được bên trong sets. Với flag `u`, sets hỗ trợ Unicode property escapes như `\p{Letter}`.

## Điểm chính

- `[abc]` = khớp a, b, hoặc c
- `[a-z]` = range từ a đến z (theo Unicode codepoint)
- `[^abc]` = NOT a, b, c — excluding range
- `[\w-]` = word char hoặc hyphen — kết hợp class với ký tự
- `[0-9A-Fa-f]` = hex digit pattern
- Với flag `u`: `[а-я]` hoạt động cho Cyrillic; `\p{Lu}` cho Unicode categories

## Khái niệm liên quan

[[concepts/regexp|Regular Expressions]], [[sources/character-classes|Character Classes]]
