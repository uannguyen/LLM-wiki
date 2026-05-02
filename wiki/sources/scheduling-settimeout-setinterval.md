---
title: "Scheduling: setTimeout and setInterval"
type: source
tags: [javascript, settimeout, setinterval, scheduling, async]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Scheduling: setTimeout and setInterval

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/settimeout-setinterval

## Tóm tắt

`setTimeout(func, delay, ...args)` chạy function một lần sau `delay` milliseconds. `setInterval(func, delay, ...args)` chạy lặp lại sau mỗi `delay` ms. Cả hai trả về timer ID để có thể hủy bằng `clearTimeout`/`clearInterval`. Đây không phải là phần của JavaScript spec mà là Web API (browser) / Node.js API.

Nested `setTimeout` là alternative linh hoạt hơn `setInterval`: delay được tính từ sau khi function *hoàn thành*, trong khi `setInterval` tính từ khi function *bắt đầu* — nếu execution lâu hơn delay, các call có thể liên tiếp không nghỉ. Nested `setTimeout` đảm bảo tối thiểu `delay` ms giữa hai lần gọi.

`setTimeout(func, 0)` schedule function chạy ngay sau khi current script hoàn thành. Đây là kỹ thuật quan trọng để "yield" cho event loop. Browser giới hạn nested timer sau 5 lần phải tối thiểu 4ms. Scheduling không đảm bảo exact delay vì phụ thuộc CPU load, tab background mode, battery saving.

## Điểm chính

- `setTimeout(func, delay)`: chạy 1 lần; `setInterval`: chạy lặp lại
- Hủy timer: `clearTimeout(id)` / `clearInterval(id)`
- Nested `setTimeout` linh hoạt hơn `setInterval`: delay chính xác hơn, tránh overlap
- `setTimeout(func, 0)`: chạy sau script hiện tại hoàn thành, không phải ngay lập tức
- Browser: sau 5 nested calls, minimum delay bị force lên 4ms
- Scheduling không đảm bảo chính xác tuyệt đối

## Khái niệm liên quan

[[concepts/advanced-functions|advanced functions]], [[concepts/javascript-engine|javascript engine]]

## Ghi chú & trích dẫn đáng chú ý

> "The nested setTimeout ensures a minimum delay between the end of one call and the beginning of the subsequent one."

> "Please note that all scheduling methods do not guarantee the exact delay."
