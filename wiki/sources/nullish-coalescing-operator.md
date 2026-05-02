---
title: "Nullish Coalescing Operator '??'"
type: source
tags: [javascript, nullish-coalescing, operators, null, undefined]
created: 2026-05-02
updated: 2026-05-02
---

# Nullish Coalescing Operator '??'

**Loại**: tutorial  
**Tác giả**: javascript.info  
**Năm**: 2024  

## Tóm tắt

Operator `??` (nullish coalescing) trả về vế phải khi vế trái là `null` hoặc `undefined` — không phải bất kỳ giá trị falsy nào. Đây là điểm khác biệt then chốt với `||`: `||` trigger trên `0`, `""`, `false`, còn `??` thì không.

`??` không được dùng trực tiếp với `||` hoặc `&&` trong một expression không có dấu ngoặc — syntax error phòng tránh nhầm lẫn precedence.

## Điểm chính

- `a ?? b` → trả về `a` nếu `a` không phải `null`/`undefined`, ngược lại trả về `b`
- Khác `||`: `0 ?? "default"` → `0` (giữ lại); `0 || "default"` → `"default"` (loại bỏ)
- Dùng khi muốn giữ `0`, `""`, `false` là giá trị hợp lệ, chỉ fallback khi thực sự là `null`/`undefined`
- Precedence thấp (bằng `||`); không thể combine với `||`/`&&` trực tiếp — phải dùng ngoặc

## Khái niệm liên quan

[[concepts/javascript-operators|JavaScript Operators]]  
[[sources/logical-operators|Logical Operators]]

## Ghi chú & trích dẫn đáng chú ý

> "The nullish coalescing operator `??` provides a short way to choose the first 'defined' value from a list."
