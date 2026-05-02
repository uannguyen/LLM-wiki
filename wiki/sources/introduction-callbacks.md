---
title: "Introduction: callbacks"
type: source
tags: [javascript, async, callbacks]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Introduction: callbacks

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/callbacks

## Tóm tắt

Callback là pattern cơ bản nhất của lập trình bất đồng bộ trong JavaScript. Khi một hàm thực hiện tác vụ async (như tải script), ta truyền vào một callback function sẽ được gọi sau khi tác vụ hoàn tất. Đây là "callback-based style" của async programming — hàm thực hiện tác vụ phải nhận callback argument.

"Error-first callback" là convention phổ biến: tham số đầu tiên của callback là error (hoặc `null` nếu thành công), tham số tiếp theo là kết quả. Pattern này được dùng rộng rãi trong Node.js và nhiều thư viện.

Vấn đề của callbacks là "Pyramid of Doom" (còn gọi là "callback hell"): khi cần thực hiện nhiều tác vụ async tuần tự, code lồng nhau nhiều cấp, trở nên khó đọc và maintain. Giải pháp tạm thời là tách thành named functions, nhưng code vẫn bị phân mảnh. Promise là giải pháp tốt hơn.

## Điểm chính

- Callback là function được truyền làm argument, gọi khi tác vụ async hoàn tất
- Error-first callback convention: `callback(err, result)` — `null` ở tham số đầu nếu thành công
- Callback in callback tạo ra pyramid of doom khi chuỗi async dài
- Named functions giảm nesting nhưng code vẫn bị phân mảnh và khó follow
- Callbacks có thể được gọi nhiều lần (không như Promise chỉ settle một lần)
- Promise ra đời để giải quyết vấn đề của callback-based async code

## Khái niệm liên quan

[[concepts/promises|Promises]], [[concepts/async-await|Async/Await]]

## Ghi chú & trích dẫn đáng chú ý

> "That's called a 'callback-based' style of asynchronous programming. A function that does something asynchronously should provide a callback argument where we put the function to run after it's complete."
