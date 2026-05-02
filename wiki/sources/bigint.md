---
title: "BigInt"
type: source
tags: [javascript, bigint, numbers, data-types]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# BigInt

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/bigint

## Tóm tắt

`BigInt` là numeric type hỗ trợ integers có độ dài tùy ý. Tạo bằng suffix `n` (`1234n`) hoặc `BigInt("1234")`. Hỗ trợ các math operators nhưng division luôn làm tròn về 0 (integer division). Không thể mix BigInt với Number — phải explicit convert bằng `BigInt()` hoặc `Number()`.

Comparisons (`<`, `>`) hoạt động giữa BigInt và Number. `==` equal nhưng `===` không (khác type). Boolean: `0n` falsy, khác 0 truthy. Unary `+` không hỗ trợ trên BigInt. Polyfilling khó vì phải override operators — JSBI library là giải pháp thay thế.

## Điểm chính

- Tạo: `123n` hoặc `BigInt("123")`
- Division: `5n / 2n` = `2n` (integer, rounded toward zero)
- Không mix: `1n + 2` → Error, phải explicit convert
- `==`: `1 == 1n` true; `===`: `1 === 1n` false
- `0n` falsy; unary `+` trên BigInt → Error
- Polyfilling khó; dùng JSBI library nếu cần

## Khái niệm liên quan

[[concepts/javascript-data-types|JavaScript Data Types]], [[concepts/javascript-operators|JavaScript Operators]]
