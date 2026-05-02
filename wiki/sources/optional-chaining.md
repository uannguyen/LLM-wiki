---
title: "Optional Chaining '?.'"
type: source
tags: [javascript, optional-chaining, operators]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Optional Chaining '?.'

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024

## Tóm tắt

Optional chaining `?.` cho phép truy cập property an toàn khi giá trị trước đó có thể là `null` hoặc `undefined`. Thay vì crash, nó trả về `undefined`. Giải quyết vấn đề phổ biến khi làm việc với data có thể thiếu (API responses, optional user settings...).

Short-circuit: nếu phần bên trái `?.` là `null`/`undefined`, toàn bộ phần còn lại của biểu thức bị bỏ qua. Có 3 dạng: `?.` (property), `?.()` (method call), `?.[]` (bracket access).

Chỉ dùng khi giá trị thực sự có thể vắng mặt hợp lý. Không nên dùng tràn lan vì sẽ ẩn lỗi thực sự.

## Điểm chính

- `obj?.prop` → `undefined` nếu `obj` là `null`/`undefined`, không crash
- Short-circuit: `user?.address?.street` — dừng tại `undefined` đầu tiên
- `obj?.method()` — gọi method nếu tồn tại, không crash nếu không
- `obj?.[key]` — bracket notation với optional chaining
- Chỉ guard `null`/`undefined`, không phải falsy values khác (0, '')

## Khái niệm liên quan

[[concepts/objects|Objects]], [[concepts/javascript-operators|JavaScript Operators]]

## Ghi chú & trích dẫn đáng chú ý

> "The optional chaining `?.` stops the evaluation if the value before `?.` is `undefined` or `null` and returns `undefined`."
