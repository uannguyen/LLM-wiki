---
title: "Code Structure"
type: source
tags: [javascript, semicolons, comments, asi]
created: 2026-05-02
updated: 2026-05-02
---

# Code Structure

**Loại**: tutorial  
**Tác giả**: javascript.info  
**Năm**: 2024  

## Tóm tắt

Bài này giải thích cấu trúc cơ bản của mã JS: statements, semicolons, và comments. JavaScript có cơ chế automatic semicolon insertion (ASI) — tự động thêm dấu `;` sau mỗi dòng trong hầu hết trường hợp. Tuy nhiên ASI không hoạt động trước `[`, `(`, dấu `/`, dấu `+`, dấu `-` — có thể gây bug âm thầm rất khó tìm.

Recommendation: luôn dùng semicolons, không dựa vào ASI.

## Điểm chính

- Statements phân tách bằng `;`; ngắt dòng thường được coi là `;` (ASI)
- ASI thất bại khi dòng tiếp theo bắt đầu bằng `[` hoặc `(` — hai dòng bị merge thành một statement
- Code blocks `{...}` và cấu trúc như `for`, `function` không cần `;` sau
- Single-line comment: `//`; multi-line comment: `/* */`; comments không thể lồng nhau

## Khái niệm liên quan

[[concepts/automatic-semicolon-insertion|Automatic Semicolon Insertion]]

## Ghi chú & trích dẫn đáng chú ý

> "It is recommended to put semicolons between statements even if they are separated by newlines."

Ví dụ bug kinh điển:
```javascript
alert("Hello")
[1, 2].forEach(alert) // JS đọc là: alert("Hello")[1,2].forEach(alert)
```
