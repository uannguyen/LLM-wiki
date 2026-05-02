---
title: "Automatic Semicolon Insertion (ASI)"
type: concept
tags: [javascript, semicolons, asi, gotcha]
sources: [code-structure]
created: 2026-05-02
updated: 2026-05-02
---

# Automatic Semicolon Insertion (ASI)

JavaScript tự động chèn dấu `;` sau một số dòng khi parsing — gọi là Automatic Semicolon Insertion (ASI). Hầu hết trường hợp ASI hoạt động đúng, nhưng có những trường hợp ngoại lệ gây bug âm thầm.

## Cơ chế

Khi parser gặp lỗi do thiếu `;`, nó thử chèn `;` vào cuối dòng trước. ASI **không** chèn `;` khi dòng tiếp theo bắt đầu bằng:

- `[` — square bracket
- `(` — parenthesis  
- `/`, `+`, `-` — operator có thể là phần tiếp theo của expression

## Ví dụ bug kinh điển

```javascript
alert("Hello")
[1, 2].forEach(alert)
// JS đọc thành: alert("Hello")[1, 2].forEach(alert) → TypeError
```

```javascript
let a = 1
let b = 2
let c = a + b
(a + b).toString() // JS đọc thành: let c = a + b(a + b).toString()
```

## Quy tắc an toàn

Luôn dùng semicolons — đặc biệt ở cuối dòng kết thúc bằng `return`, `break`, `continue`, `throw`. Sau code blocks `{...}` và cấu trúc loop không cần `;`.

```javascript
// Gotcha với return
return
  { value: 1 }; // trả về undefined vì ASI chèn ; sau return!

// Phải viết:
return {
  value: 1
};
```

## Liên quan

[[sources/code-structure|Code Structure]] · [[topics/javascript-fundamentals|JavaScript Fundamentals]]
