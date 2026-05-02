---
title: "Comparisons"
type: source
tags: [javascript, comparisons, equality, strict-equality, null, undefined]
created: 2026-05-02
updated: 2026-05-02
---

# Comparisons

**Loại**: tutorial  
**Tác giả**: javascript.info  
**Năm**: 2024  

## Tóm tắt

Các toán tử so sánh trả về boolean. Khi so sánh giá trị khác kiểu với `==`, JS ép kiểu về number. Strict equality `===` không ép kiểu — đây là cách an toàn để so sánh. Cặp `null`/`undefined` có hành vi đặc biệt: `null == undefined` là `true`, nhưng cả hai đều `false` khi so sánh với bất kỳ giá trị nào khác bằng `==`.

`null` khi so sánh `>`, `<`, `>=`, `<=` được chuyển thành `0`; `undefined` thành `NaN` — dẫn đến kết quả kỳ lạ như `null > 0` là `false` nhưng `null >= 0` là `true`.

## Điểm chính

- `==` ép kiểu về number khi so sánh khác type; `===` không ép kiểu
- String so sánh theo Unicode code point từng ký tự (lexicographic)
- `null == undefined` → `true`; `null === undefined` → `false`
- `null >= 0` → `true` nhưng `null == 0` → `false` (hành vi inconsistent)
- `undefined` so sánh với bất kỳ số nào đều `false` (kể cả `undefined == 0`)
- Rule of thumb: tránh dùng `>`, `<`, `>=`, `<=` với biến có thể là `null`/`undefined`

## Khái niệm liên quan

[[concepts/type-coercion|Type Coercion]]  
[[concepts/javascript-operators|JavaScript Operators]]

## Ghi chú & trích dẫn đáng chú ý

> "Be careful when using comparisons like > or < with variables that can occasionally be null/undefined."
