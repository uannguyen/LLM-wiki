---
title: "Methods of RegExp and String"
type: source
tags: [javascript, regexp]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Methods of RegExp and String

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2023
**Link gốc**: https://javascript.info/regexp-methods

## Tóm tắt

Tổng hợp toàn bộ các methods làm việc với regexp trong JS. Phía String: `match()`, `matchAll()`, `search()`, `replace()`, `replaceAll()`, `split()`. Phía RegExp: `regexp.exec()`, `regexp.test()`.

`matchAll()` là phiên bản cải tiến của `match /g`: trả về iterable với đầy đủ capturing groups cho mỗi match. `regexp.exec()` kết hợp với loop cho phép iterate thủ công với `lastIndex`. `replace()` nhận function callback với đầy đủ thông tin match — mạnh nhất cho transformations phức tạp.

## Điểm chính

- `str.match(re)` không có `g`: first match + groups + index; có `g`: array of all matches (no groups)
- `str.match(re)` trả về `null` khi không match (không phải `[]`) — cần `|| []` guard
- `str.matchAll(re/g)` → iterable, mỗi element có groups; dùng `for...of` hoặc `Array.from`
- `str.search(re)` → index hoặc -1; chỉ tìm match đầu tiên
- `str.replace(re, str|func)` — string arg chỉ thay first match; cần `/g` để thay tất cả
- `str.replaceAll(str, replacement)` — thay tất cả occurrences của string
- `$&` = toàn bộ match; `$1`, `$2` = groups; `$<name>` = named group trong replacement
- `regexp.exec(str)` với `lastIndex`: iterate thủ công, trả về full match info mỗi lần
- `regexp.test(str)` với `lastIndex` và flag `g`/`y`: advance position

## Khái niệm liên quan

[[concepts/regexp|Regular Expressions]], [[sources/capturing-groups|Capturing Groups]], [[sources/patterns-and-flags|Patterns and Flags]]
