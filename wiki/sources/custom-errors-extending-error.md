---
title: "Custom errors, extending Error"
type: source
tags: [javascript, error-handling, oop, inheritance]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Custom errors, extending Error

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/custom-errors

## Tóm tắt

Khi phát triển ứng dụng, ta thường cần custom error classes để phản ánh các loại lỗi cụ thể (như `ValidationError`, `HttpError`, `NotFoundError`). Cách tốt nhất là kế thừa từ class `Error` built-in — điều này cho phép dùng `instanceof` để kiểm tra loại lỗi, đồng thời giữ các thuộc tính `message`, `name`, `stack`. Khi extend, phải gọi `super(message)` trong constructor và đặt lại `this.name` đúng giá trị.

Để tránh phải gán `this.name` thủ công trong mỗi class, có thể tạo một base class trung gian dùng `this.name = this.constructor.name`. Từ đó, tất cả custom errors kế thừa từ base này sẽ tự động có `name` đúng. Chuỗi kế thừa có thể nhiều cấp: `PropertyRequiredError extends ValidationError extends MyError extends Error`.

Kỹ thuật "wrapping exceptions" giúp đơn giản hóa error handling ở tầng cao hơn: thay vì kiểm tra nhiều loại lỗi cụ thể, ta tạo một `ReadError` bao bọc tất cả, lưu lỗi gốc vào `cause` property. Code gọi chỉ cần kiểm tra `instanceof ReadError` và truy cập `err.cause` khi cần chi tiết.

## Điểm chính

- Kế thừa `Error` cho phép dùng `instanceof` và `err.name` để phân biệt loại lỗi
- Phải gọi `super(message)` và gán `this.name` trong constructor của custom error
- Pattern base class: `this.name = this.constructor.name` tự động đặt tên đúng
- Ưu tiên `instanceof` hơn `err.name === "..."` vì instanceof hoạt động với inheritance
- Wrapping exceptions: bọc low-level errors thành high-level errors, lưu nguyên nhân gốc trong `cause`
- Error hierarchy phản ánh domain logic (ví dụ: `HttpTimeoutError extends HttpError`)

## Khái niệm liên quan

[[concepts/error-handling|Error Handling]]

## Ghi chú & trích dẫn đáng chú ý

> "Wrapping exceptions is a widespread technique: a function handles low-level exceptions and creates higher-level errors instead of various low-level ones."
