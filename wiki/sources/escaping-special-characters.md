---
title: "Escaping, Special Characters"
type: source
tags: [javascript, regexp]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Escaping, Special Characters

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2023
**Link gốc**: https://javascript.info/regexp-escaping

## Tóm tắt

Các ký tự đặc biệt trong regexp cần được escape bằng `\` khi muốn match chúng theo nghĩa literal. Danh sách ký tự đặc biệt: `[ \ ^ $ . | ? * + ( )`. Dấu `/` cũng cần escape trong literal syntax nhưng không cần trong `new RegExp`.

Khi dùng `new RegExp(str)`, cần double-escape vì string cũng có escape rules riêng: để match literal `.`, viết `new RegExp("\\.")` (string `"\."` → regexp `/\./`).

## Điểm chính

- Ký tự đặc biệt: `[ \ ^ $ . | ? * + ( )` — escape bằng `\`
- `/\./` khớp dấu chấm literal; `/./` khớp bất kỳ ký tự
- `/` cần escape trong literal: `/1\/2/` khớp "1/2"
- `new RegExp` với string: `"\\."` → pattern `\.` (double-escape)
- Dùng helper function để escape user-input trước khi đưa vào `new RegExp`

## Khái niệm liên quan

[[concepts/regexp|Regular Expressions]], [[sources/patterns-and-flags|Patterns and Flags]]

## Ghi chú & trích dẫn đáng chú ý

> "When using new RegExp, we need to double-escape \\, because string quotes consume one backslash."
