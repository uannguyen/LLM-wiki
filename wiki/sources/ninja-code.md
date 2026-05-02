---
title: "Ninja Code"
type: source
tags: [javascript, anti-patterns, code-quality, humor]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Ninja Code

**Loại**: tutorial (satire)
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/ninja-code

## Tóm tắt

Bài viết châm biếm liệt kê các anti-patterns phổ biến trong JavaScript dưới dạng "ninja tricks" — tất cả đều là những thứ **không nên làm**. Các anti-patterns bao gồm: viết code quá ngắn đến mức khó hiểu (ternary lồng nhau), dùng biến 1 chữ cái, viết tắt tên biến (`list` → `lst`), dùng tên trừu tượng vô nghĩa (`data`, `value`, `item`), dùng tên giống nhau gây nhầm lẫn (`date` vs `data`).

Các anti-patterns nâng cao: dùng prefix không nhất quán (`display...`, `show...`, `render...` cho cùng hành vi), tái sử dụng biến cho mục đích khác nhau, đặt underscore vô nghĩa, shadow outer variables, và tạo side-effects ẩn trong functions có tên "pure" (`isReady()` lại modify state).

## Điểm chính

- Anti-pattern: code quá ngắn (ternary lồng nhau) khiến khó đọc
- Anti-pattern: biến 1 chữ cái (`a`, `b`, `c`) trừ loop counter `i`
- Anti-pattern: tên trừu tượng vô nghĩa (`data`, `value`, `obj`)
- Anti-pattern: prefix không nhất quán cho cùng hành vi
- Anti-pattern: tái sử dụng biến cho mục đích khác (đổi type giữa chừng)
- Anti-pattern: shadow outer variables bằng local variables cùng tên
- Anti-pattern: side-effects ẩn trong functions có tên "pure"
- Bài học chính: đặt tên rõ ràng, nhất quán, tránh clever code

## Khái niệm liên quan

[[concepts/javascript-variables|JavaScript Variables]], [[topics/code-quality|Code Quality]]

## Ghi chú & trích dẫn đáng chú ý

> "Follow all, and your code will become a valuable lesson for young developers looking for enlightenment."
