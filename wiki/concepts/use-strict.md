---
title: "Strict Mode (use strict)"
type: concept
tags: [javascript, use-strict, strict-mode, es5, modern-js]
sources: [use-strict, javascript-specials]
created: 2026-05-02
updated: 2026-05-02
---

# Strict Mode (use strict)

Directive `"use strict"` bật chế độ strict của JavaScript — được giới thiệu trong ES5 (2009) để sửa một số hành vi lỗi của ngôn ngữ mà không phá vỡ backward compatibility.

## Kích hoạt

```javascript
"use strict"; // phải là dòng đầu tiên của script

// hoặc chỉ trong một function:
function f() {
  "use strict";
  // ...
}
```

Chỉ comments được đặt trước `"use strict"`. Không có `"no use strict"` — một khi đã bật, không tắt được.

## Những gì strict mode thay đổi

- Sử dụng biến chưa khai báo → `ReferenceError` (thay vì tạo global ngầm)
- `this` trong function thông thường là `undefined` (thay vì `window`/global)
- Duplicate parameter names → `SyntaxError`
- Gán vào read-only properties → `TypeError`
- `with` statement bị cấm
- `eval` không tạo biến trong surrounding scope

## Khi nào bật tự động

- `class` bodies
- ES modules (`import`/`export`)

## Khuyến nghị

Luôn dùng strict mode trong code mới. Khi dùng bundler/transpiler hiện đại, thường đã bật tự động.

## Liên quan

[[sources/use-strict|The Modern Mode, use strict]] · [[topics/javascript-fundamentals|JavaScript Fundamentals]]
