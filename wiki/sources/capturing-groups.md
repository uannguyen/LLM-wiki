---
title: "Capturing Groups"
type: source
tags: [javascript, regexp]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Capturing Groups

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2023
**Link gốc**: https://javascript.info/regexp-groups

## Tóm tắt

Capturing groups `(...)` cho phép: (1) xử lý một phần pattern như một đơn vị (áp dụng quantifier cho group), (2) trích xuất phần đó trong kết quả match, (3) dùng trong replacement với `$1`, `$2`.

Named groups `(?<name>...)` giúp code readable hơn và truy cập qua `match.groups.name`. Non-capturing groups `(?:...)` nhóm mà không capture — dùng khi chỉ cần nhóm cho quantifier, không cần kết quả. `matchAll()` trả về iterator với toàn bộ groups cho mỗi match.

## Điểm chính

- `(abc)+` áp dụng `+` cho chuỗi "abc" như một unit
- `match[1]`, `match[2]` truy cập captured groups (1-indexed)
- Named: `(?<year>\d{4})` → `match.groups.year`
- Non-capturing: `(?:...)` — nhóm không capture, tiết kiệm bộ nhớ
- `str.matchAll(/pattern/g)` trả về iterator — toàn bộ matches với groups
- Optional group không match → `undefined` trong kết quả

## Khái niệm liên quan

[[concepts/regexp|Regular Expressions]], [[sources/backreferences-in-pattern-n-and-kname|Backreferences]]

## Ghi chú & trích dẫn đáng chú ý

> "Parentheses group together a part of the regular expression, so that the quantifier applies to it as a whole."
