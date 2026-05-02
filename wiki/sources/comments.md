---
title: "Comments"
type: source
tags: [javascript, comments, jsdoc, code-quality]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Comments

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/comments

## Tóm tắt

Bài viết phân biệt giữa bad comments và good comments trong JavaScript. Bad comments giải thích "what the code does" — nếu code cần comment để giải thích thì nên rewrite code cho rõ hơn (self-descriptive code). Hai kỹ thuật chính: factor out functions (tách logic thành function có tên rõ nghĩa) và create functions (thay comment bằng function calls).

Good comments gồm: mô tả architecture (high-level overview, UML), document function parameters (JSDoc với `@param`, `@return`), giải thích *why* (tại sao chọn cách giải quyết này thay vì cách khác), và ghi chú subtle/counter-intuitive code. JSDoc cho phép tạo HTML documentation tự động.

## Điểm chính

- Bad: comments giải thích "what code does" — code nên tự giải thích (self-descriptive)
- Kỹ thuật: factor out functions, tách code thành named functions thay vì comment
- Good: mô tả architecture tổng thể (bird's eye view)
- Good: JSDoc (`@param`, `@return`) cho function documentation
- Good: giải thích *why* — tại sao chọn solution này, không phải cách khác
- Good: ghi chú code subtle/counter-intuitive
- Tránh comment cho code đơn giản; chỉ comment khi không thể viết lại đơn giản hơn

## Khái niệm liên quan

[[concepts/javascript-functions|JavaScript Functions]], [[topics/code-quality|Code Quality]]

## Ghi chú & trích dẫn đáng chú ý

> "If the code is so unclear that it requires a comment, then maybe it should be rewritten instead."
