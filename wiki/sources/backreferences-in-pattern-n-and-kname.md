---
title: "Backreferences in Pattern: \\N and \\k<name>"
type: source
tags: [javascript, regexp]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Backreferences in Pattern: \N and \k<name>

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2023
**Link gốc**: https://javascript.info/regexp-backreferences

## Tóm tắt

Backreferences cho phép tham chiếu lại nội dung đã được capture bởi một group *trong chính pattern đó*. `\1` tham chiếu group 1, `\2` group 2, v.v. Named backreference: `\k<name>`.

Ứng dụng điển hình: tìm chuỗi quoted với quote type nhất quán (`(['"]).*?\1` khớp `"hello"` hoặc `'hello'` nhưng không khớp `"hello'`), hoặc tìm thẻ HTML mở/đóng trùng nhau.

## Điểm chính

- `\1` trong pattern = "khớp lại đúng nội dung group 1 đã capture"
- Named: `\k<name>` tham chiếu named group `(?<name>...)`
- Khác với `$1` trong replacement — `\1` dùng trong *pattern*, `$1` dùng trong *replacement*
- `/(['"]).*?\1/` match string được bọc bởi cùng loại quote
- Backreference phải match đúng văn bản, không phải match lại pattern

## Khái niệm liên quan

[[concepts/regexp|Regular Expressions]], [[sources/capturing-groups|Capturing Groups]]
