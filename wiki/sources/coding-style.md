---
title: "Coding Style"
type: source
tags: [javascript, coding-style, linter, eslint]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Coding Style

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/coding-style

## Tóm tắt

Bài viết trình bày các quy tắc coding style trong JavaScript nhằm tăng tính dễ đọc và giảm lỗi. Các chủ đề chính bao gồm: curly braces (luôn dùng Egyptian style), line length (tối đa 80-120 ký tự), indentation (2 hoặc 4 spaces, cộng vertical spacing bằng dòng trống), semicolons (nên luôn dùng), và nesting levels (giảm nesting bằng early return và `continue`).

Về function placement, có 3 cách sắp xếp: functions trước → code sau, code trước → functions sau (được ưa thích nhất vì cho thấy "what it does" trước), hoặc mixed. Style guides phổ biến gồm Google, Airbnb, StandardJS. ESLint là linter được khuyên dùng — cài qua npm, cấu hình `.eslintrc`, tích hợp editor.

## Điểm chính

- Curly braces: luôn dùng Egyptian style `if (condition) {`, kể cả one-liners
- Line length: tối đa 80-120 ký tự, split dòng dài
- Indentation: 2 hoặc 4 spaces (horizontal) + dòng trống (vertical, tối đa 9 dòng liên tục)
- Semicolons: luôn dùng để tránh ASI pitfalls
- Nesting: giảm bằng early return và `continue`
- Function placement: ưu tiên code trước, helper functions sau
- Style guides phổ biến: Google, Airbnb, StandardJS
- ESLint: linter tự động, phát hiện cả style violations lẫn bugs

## Khái niệm liên quan

[[concepts/automatic-semicolon-insertion|ASI]], [[topics/code-quality|Code Quality]]

## Ghi chú & trích dẫn đáng chú ý

> "What makes the code more readable and easier to understand? What can help us avoid errors? These are the main things to keep in mind when choosing and debating code styles."
