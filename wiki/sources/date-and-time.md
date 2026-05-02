---
title: "Date and Time"
type: source
tags: [javascript, date, time, benchmarking]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Date and Time

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/date

## Tóm tắt

`Date` object lưu cả date lẫn time, không thể tạo "only date". Tạo bằng: `new Date()` (now), `new Date(ms)` (timestamp), `new Date(string)` (parsed), `new Date(year, month, ...)` (components — month 0-indexed!). Getter methods: `getFullYear()`, `getMonth()` (0-11), `getDate()` (1-31), `getDay()` (0=Sunday). Có UTC variants (`getUTCHours()`).

**Autocorrection**: set out-of-range values tự động adjust (32 Jan → 1 Feb). Date → number = timestamp (ms since 1970). `Date.now()` nhanh hơn `new Date().getTime()` vì không tạo object. `Date.parse("YYYY-MM-DDTHH:mm:ss.sssZ")` parse ISO string. Benchmarking: chạy nhiều lần, xen kẽ, heat-up trước — `getTime()` nhanh hơn date subtraction.

## Điểm chính

- Month 0-indexed: January = 0, December = 11
- `getDay()`: 0 = Sunday, 6 = Saturday
- Autocorrection: `new Date(2013, 0, 32)` → Feb 1, 2013
- `Date.now()` cho timestamp nhanh hơn `new Date().getTime()`
- `Date.parse()` đọc ISO format `YYYY-MM-DDTHH:mm:ss.sssZ`
- Benchmark: chạy nhiều lần xen kẽ + heat-up run
- `performance.now()` cho microsecond precision trong browser

## Khái niệm liên quan

[[concepts/javascript-data-types|JavaScript Data Types]], [[concepts/objects|Objects]]
