---
title: "Variables"
type: source
tags: [javascript, variables, let, const, var, naming]
created: 2026-05-02
updated: 2026-05-02
---

# Variables

**Loại**: tutorial  
**Tác giả**: javascript.info  
**Năm**: 2024  

## Tóm tắt

Biến trong JS là "hộp chứa" dữ liệu, khai báo bằng `let`, `const`, hoặc `var` (cũ). `let` cho phép thay đổi giá trị; `const` không cho phép reassign sau khi khởi tạo. `var` là cú pháp cũ, có hoisting và function scope thay vì block scope — nên tránh dùng.

Quy ước đặt tên: camelCase, chỉ dùng chữ cái/số/`$`/`_`, không bắt đầu bằng số. Hằng số runtime dùng camelCase (`currentUser`); hằng số compile-time thường dùng UPPER_SNAKE_CASE (`COLOR_RED`).

## Điểm chính

- `let` — khai báo hiện đại, block-scoped, có thể thay đổi giá trị
- `const` — giá trị không thể reassign; với object/array, nội dung bên trong vẫn có thể thay đổi
- `var` — function-scoped, hoisted, có một số gotchas — dùng `let`/`const` thay thế
- Tên biến: camelCase, không dùng từ khóa JS, nên đặt tên mô tả (tránh `a`, `b`, `data`)
- Uppercase constants (`MAX_SIZE`, `COLOR_RED`) — chỉ dùng cho giá trị cứng biết trước

## Khái niệm liên quan

[[concepts/javascript-variables|JavaScript Variables]]

## Ghi chú & trích dẫn đáng chú ý

> "A variable name should have a clean, obvious meaning, describing the data that it stores."
