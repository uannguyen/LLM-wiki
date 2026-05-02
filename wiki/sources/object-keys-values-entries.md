---
title: "Object.keys, values, entries"
type: source
tags: [javascript, objects, iteration]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Object.keys, values, entries

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024

## Tóm tắt

`Object.keys()`, `Object.values()`, `Object.entries()` là các static methods để iterate qua plain objects. Khác với `Map`, cú pháp là `Object.keys(obj)` (không phải `obj.keys()`) để giữ tính linh hoạt — object của bạn có thể có method `keys()` riêng mà không conflict.

Các methods này chỉ trả về own enumerable properties (bỏ qua Symbol keys và inherited properties). Kết quả là array thực sự (không phải iterable). Pattern phổ biến: dùng `Object.entries()` + `Object.fromEntries()` để transform object giống cách transform array.

## Điểm chính

- `Object.keys(obj)` → array of string keys (own, enumerable, non-symbol)
- `Object.values(obj)` → array of values
- `Object.entries(obj)` → array of `[key, value]` pairs
- Bỏ qua Symbol keys; dùng `Object.getOwnPropertySymbols()` để lấy Symbol keys
- Transform pattern: `Object.fromEntries(Object.entries(obj).map(...))`

## Khái niệm liên quan

[[concepts/objects|Objects]], [[concepts/prototype-chain|Prototype Chain]]

## Ghi chú & trích dẫn đáng chú ý

> "The first difference is that we have to call `Object.keys(obj)`, and not `obj.keys()`. The main reason is flexibility."
