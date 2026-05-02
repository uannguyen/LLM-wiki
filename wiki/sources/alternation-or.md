---
title: "Alternation (OR) |"
type: source
tags: [javascript, regexp]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Alternation (OR) |

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2023
**Link gốc**: https://javascript.info/regexp-alternation

## Tóm tắt

Alternation `|` trong regexp hoạt động như OR: `a|b` khớp "a" hoặc "b". Khác với character class `[ab]`, alternation có thể dùng cho chuỗi nhiều ký tự: `cat|dog` khớp "cat" hoặc "dog".

Alternation có precedence thấp nhất trong regexp, nên `^a|b$` là `(^a)|(b$)` chứ không phải `^(a|b)$`. Cần dùng capturing hoặc non-capturing group để giới hạn scope: `^(a|b)$`.

## Điểm chính

- `a|b` = a hoặc b; `cat|dog` = "cat" hoặc "dog"
- `[ab]` chỉ cho single characters; `|` cho arbitrary expressions
- Precedence thấp: `gr(a|e)y` = "gray" hoặc "grey"
- Không dùng group: `gray|grey` cũng được nhưng `gr(a|e)y` ngắn gọn hơn
- Alternation trong group: `(html|css|javascript)` khớp tên ngôn ngữ

## Khái niệm liên quan

[[concepts/regexp|Regular Expressions]], [[sources/capturing-groups|Capturing Groups]]
