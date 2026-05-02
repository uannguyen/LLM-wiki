---
title: "Data Types"
type: source
tags: [javascript, data-types, primitives, typeof, dynamic-typing]
created: 2026-05-02
updated: 2026-05-02
---

# Data Types

**Loại**: tutorial  
**Tác giả**: javascript.info  
**Năm**: 2024  

## Tóm tắt

JavaScript có 8 kiểu dữ liệu: 7 primitive (number, bigint, string, boolean, null, undefined, symbol) và 1 non-primitive (object). JS là dynamically typed — biến không bị ràng buộc với kiểu, có thể gán lại giá trị khác kiểu bất kỳ lúc nào.

Số trong JS là floating-point 64-bit (IEEE 754); có giá trị đặc biệt `Infinity`, `-Infinity`, `NaN`. `BigInt` dùng cho số nguyên vượt quá giới hạn `±(2^53-1)`. `typeof null === "object"` là bug lịch sử của ngôn ngữ.

## Điểm chính

- **number**: float 64-bit, bao gồm `Infinity`, `-Infinity`, `NaN` (NaN là số "không hợp lệ", lây lan qua phép tính)
- **bigint**: số nguyên tùy ý, viết thêm `n` ở cuối: `12345678901234567890n`
- **string**: dùng backtick `` ` `` cho template literals với `${expression}`
- **boolean**: `true` / `false`
- **null**: giá trị "rỗng" có chủ đích; `typeof null === "object"` là lỗi ngôn ngữ
- **undefined**: chưa được gán giá trị
- **symbol**: định danh unique cho object properties
- **object**: kiểu phức tạp duy nhất, tất cả còn lại là primitive
- `typeof x` trả về string tên kiểu; `typeof null` trả về `"object"` (sai)

## Khái niệm liên quan

[[concepts/javascript-data-types|JavaScript Data Types]]  
[[concepts/type-coercion|Type Coercion]]

## Ghi chú & trích dẫn đáng chú ý

> "For null returns 'object' – this is an error in the language, it's not actually an object."
