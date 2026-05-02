---
title: "Promise"
type: source
tags: [javascript, async, promise]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Promise

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/promise-basics

## Tóm tắt

Promise là object đặc biệt trong JavaScript đóng vai trò cầu nối giữa "producing code" (code thực hiện tác vụ async) và "consuming code" (code cần kết quả). Constructor nhận một executor function với hai tham số `resolve` và `reject` do JavaScript engine cung cấp. Executor chạy ngay lập tức và phải gọi `resolve(value)` khi thành công hoặc `reject(error)` khi thất bại.

Promise có ba trạng thái: `pending` (ban đầu), `fulfilled` (sau `resolve`), `rejected` (sau `reject`). Trạng thái là final — chỉ có thể thay đổi một lần. Consuming functions đăng ký qua `.then(onFulfilled, onRejected)`, `.catch(onRejected)`, và `.finally(onFinally)`.

`.finally()` khác `.then(f,f)` ở chỗ: handler không nhận arguments, truyền qua result/error cho handler tiếp theo, và không nên return giá trị. So với callbacks, Promise cho phép đăng ký handler bất kỳ lúc nào (kể cả sau khi đã settled), và cho phép nhiều handlers trên cùng một promise.

## Điểm chính

- Ba trạng thái: `pending` → `fulfilled` hoặc `rejected` (một chiều, không đảo ngược)
- Executor chạy đồng bộ ngay khi `new Promise()` được tạo
- `.then(onFulfilled, onRejected)` — cả hai tham số đều optional
- `.catch(f)` tương đương `.then(null, f)`
- `.finally(f)` chạy luôn, không có argument, pass-through result/error
- Promise settled trước khi đăng ký handler → handler vẫn chạy (async via microtask)
- Nên dùng Error objects khi reject, không dùng primitive values

## Khái niệm liên quan

[[concepts/promises|Promises]], [[concepts/event-loop|Event Loop]]

## Ghi chú & trích dẫn đáng chú ý

> "A promise that is either resolved or rejected is called 'settled', as opposed to an initially 'pending' promise."
