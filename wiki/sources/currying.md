---
title: "Currying"
type: source
tags: [javascript, currying, functional-programming, partial-application]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Currying

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/currying-partials

## Tóm tắt

Currying biến đổi function `f(a, b, c)` thành `f(a)(b)(c)` — không gọi function, chỉ transform. Cơ chế: mỗi lần gọi với 1 argument trả về wrapper mới cho đến khi đủ arguments thì gọi function gốc.

Use case chính: tạo **partial functions** từ function tổng quát. Ví dụ: `log(date, importance, message)` → curry → `logNow = log(new Date())` → `debugNow = logNow("DEBUG")`. Implementation nâng cao dùng `func.length` để check đủ args chưa — nếu đủ thì `func.apply()`, chưa đủ thì trả wrapper mới. Lưu ý: currying yêu cầu function có fixed number of arguments (không dùng được với rest params).

## Điểm chính

- Currying: `f(a, b, c)` → `f(a)(b)(c)` — transform, không call
- Use case: tạo partial functions (`logNow`, `debugNow`)
- Advanced impl: check `args.length >= func.length` → call hoặc trả wrapper
- Yêu cầu: function phải có fixed number of arguments
- Không dùng được với `...args` (rest parameters)
- Lodash: `_.curry()` cho phép gọi cả bình thường lẫn curried

## Khái niệm liên quan

[[concepts/closure|Closure]], [[concepts/javascript-functions|JavaScript Functions]]
