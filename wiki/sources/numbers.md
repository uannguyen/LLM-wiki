---
title: "Numbers"
type: source
tags: [javascript, numbers, math, ieee754]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Numbers

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/number

## Tóm tắt

JavaScript sử dụng định dạng 64-bit IEEE-754 ("double precision floating point") cho tất cả số thông thường. Điều này có nghĩa là có giới hạn độ chính xác — các phân số như `0.1` và `0.2` không thể biểu diễn chính xác trong hệ nhị phân, dẫn đến lỗi nổi tiếng `0.1 + 0.2 !== 0.3`.

JavaScript hỗ trợ nhiều cách viết số: ký hiệu khoa học (`1e9`, `1e-6`), prefix hex (`0x`), octal (`0o`), binary (`0b`), và dấu gạch dưới làm separator (`1_000_000`). Method `toString(base)` cho phép chuyển đổi số sang bất kỳ hệ cơ số nào từ 2 đến 36.

Có hai giá trị đặc biệt: `Infinity` (khi số vượt quá 64-bit) và `NaN` (Not a Number — kết quả của phép tính không hợp lệ). Hàm `isNaN()` và `isFinite()` kiểm tra các giá trị này, trong khi `Number.isNaN()` và `Number.isFinite()` nghiêm ngặt hơn (không tự động convert kiểu). Method `Object.is()` so sánh chính xác kể cả với `NaN` và `-0`.

Để parse số từ chuỗi có đơn vị (như `"100px"`), dùng `parseInt()` hoặc `parseFloat()` thay vì toán tử `+`. `parseInt` cũng nhận tham số thứ hai để chỉ định hệ cơ số. Đối với làm tròn, JavaScript cung cấp `Math.floor`, `Math.ceil`, `Math.round`, `Math.trunc` và method `toFixed(n)` (trả về string).

## Điểm chính

- IEEE-754 double precision: 64 bit (52 bit mantissa, 11 bit exponent, 1 bit sign)
- Lỗi floating-point phổ biến: `0.1 + 0.2 === 0.30000000000000004` — dùng `toFixed()` để workaround
- Số nguyên an toàn tối đa: `Number.MAX_SAFE_INTEGER = 2^53 - 1`
- `NaN !== NaN` — phải dùng `isNaN()` hoặc `Number.isNaN()` để kiểm tra
- `parseInt(str, base)` parse chuỗi có prefix không phải số; `parseFloat()` tương tự cho số thực
- Hai số zero: `0` và `-0` (phân biệt bằng `Object.is()`)
- `Math` object cung cấp: `random()`, `max()`, `min()`, `pow()`, các hàm lượng giác

## Khái niệm liên quan

[[concepts/numbers|Numbers]], [[concepts/javascript-data-types|JavaScript Data Types]], [[concepts/type-coercion|Type Coercion]]

## Ghi chú & trích dẫn đáng chú ý

> "There's just no way to store exactly 0.1 or exactly 0.2 using the binary system, just like there is no way to store one-third as a decimal fraction."
