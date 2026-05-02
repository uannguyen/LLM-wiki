---
title: "Error handling, try...catch"
type: source
tags: [javascript, error-handling, exceptions]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Error handling, try...catch

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/try-catch

## Tóm tắt

Cấu trúc `try...catch` cho phép "bắt" lỗi runtime để script không bị chết đột ngột. Khi có lỗi trong khối `try`, JavaScript dừng thực thi và nhảy sang `catch`, truyền vào error object chứa thông tin lỗi. Quan trọng: `try...catch` chỉ xử lý được runtime errors (exceptions), không phải parse-time errors hay lỗi trong code bất đồng bộ như `setTimeout` (phải đặt `try...catch` bên trong callback).

Error object có ba thuộc tính chính: `name` (tên lỗi như `"ReferenceError"`), `message` (mô tả lỗi), và `stack` (call stack tại thời điểm lỗi). Toán tử `throw` cho phép tạo error tùy chỉnh — nên dùng các built-in error constructors như `new SyntaxError(message)` hoặc `new Error(message)` để duy trì tính tương thích.

Kỹ thuật "rethrowing" là pattern quan trọng: `catch` chỉ xử lý lỗi mà nó biết (kiểm tra bằng `instanceof`), còn lại `throw err` để lỗi lan ra ngoài. Khối `finally` chạy trong mọi trường hợp — sau `try` (không lỗi) hoặc sau `catch` (có lỗi) — rất hữu ích cho cleanup như đo thời gian thực thi. Môi trường browser cung cấp `window.onerror` để bắt lỗi global chưa được xử lý.

## Điểm chính

- `try...catch` chỉ bắt runtime errors, không phải syntax errors hay lỗi trong async callbacks
- Error object: `name`, `message`, `stack` (non-standard nhưng được hỗ trợ rộng)
- `throw` có thể ném bất kỳ giá trị nào, nhưng nên dùng Error objects
- Rethrowing: `catch` kiểm tra `instanceof`, chỉ xử lý lỗi quen thuộc, rethrow phần còn lại
- `finally` luôn chạy, kể cả khi có `return` trong `try` hoặc `catch`
- `window.onerror` (browser) / `process.on("uncaughtException")` (Node.js) cho global error handling

## Khái niệm liên quan

[[concepts/error-handling|Error Handling]]

## Ghi chú & trích dẫn đáng chú ý

> "Catch should only process errors that it knows and 'rethrow' all others."
