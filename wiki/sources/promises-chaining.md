---
title: "Promises chaining"
type: source
tags: [javascript, async, promise]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Promises chaining

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/promise-chaining

## Tóm tắt

Promise chaining giải quyết vấn đề thực hiện nhiều tác vụ async tuần tự mà không rơi vào pyramid of doom. Nguyên lý: mỗi `.then()` trả về một promise mới, cho phép gọi `.then()` tiếp theo trên đó. Kết quả từ handler của `.then()` trước trở thành input của `.then()` tiếp theo.

Lỗi phổ biến của người mới: gọi nhiều `.then()` trên cùng một promise (không phải chaining) — tất cả handlers nhận cùng giá trị gốc, không truyền cho nhau. Chaining thực sự là `.then().then().then()` — mỗi `.then()` gọi trên promise được trả về từ `.then()` trước.

Nếu handler trong `.then()` trả về một Promise, chain sẽ đợi promise đó settle trước khi tiếp tục. Điều này cho phép xây dựng chuỗi tác vụ async mà không bị nesting. "Thenable" objects (có method `.then`) được xử lý tương tự như Promise — đây là cơ chế tích hợp với thư viện bên thứ ba.

## Điểm chính

- Mỗi `.then()` trả về promise mới, cho phép chaining tiếp theo
- Giá trị return từ handler trở thành result của promise mới
- Nếu handler return một Promise, chain đợi promise đó settle
- Phân biệt: nhiều `.then()` trên cùng promise vs chaining (hoàn toàn khác nhau)
- Thenable objects (có `.then` method) được treat như Promise trong chain
- Best practice: async function nên luôn return promise để chain có thể mở rộng

## Khái niệm liên quan

[[concepts/promises|Promises]]

## Ghi chú & trích dẫn đáng chú ý

> "As a good practice, an asynchronous action should always return a promise. That makes it possible to plan actions after it; even if we don't plan to extend the chain now, we may need it later."
