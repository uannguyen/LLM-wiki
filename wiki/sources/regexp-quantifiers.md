---
title: "Quantifiers +, *, ? and {n}"
type: source
tags: [javascript, regexp]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Quantifiers +, *, ? and {n}

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2023
**Link gốc**: https://javascript.info/regexp-quantifiers

## Tóm tắt

Quantifiers chỉ định số lần lặp lại của một phần pattern. Cú pháp `{n}` cho số chính xác, `{n,m}` cho khoảng, `{n,}` cho ít nhất n lần. Shorthand: `+` = `{1,}`, `*` = `{0,}`, `?` = `{0,1}`.

Mặc định quantifiers là *greedy*: match càng nhiều càng tốt. Thêm `?` sau quantifier để chuyển sang *lazy* mode (match ít nhất có thể).

## Điểm chính

- `{n}` = chính xác n lần; `{n,m}` = từ n đến m lần; `{n,}` = ít nhất n lần
- `+` = một hoặc nhiều; `*` = không hoặc nhiều; `?` = không hoặc một
- Greedy (mặc định): engine thử match nhiều nhất có thể, backtrack nếu cần
- Lazy (`+?`, `*?`, `??`): engine thử match ít nhất có thể
- `\d{2,4}` khớp 2-4 chữ số; `colou?r` khớp "color" và "colour"

## Khái niệm liên quan

[[concepts/regexp|Regular Expressions]], [[sources/greedy-and-lazy-quantifiers|Greedy and Lazy Quantifiers]]
