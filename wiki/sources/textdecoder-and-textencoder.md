---
title: "TextDecoder and TextEncoder"
type: source
tags: [javascript, binary, encoding]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# TextDecoder and TextEncoder

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2023
**Link gốc**: https://javascript.info/text-decoder

## Tóm tắt

`TextDecoder` chuyển binary buffer (ArrayBuffer/TypedArray) thành JS string theo encoding chỉ định. `TextEncoder` làm ngược lại — encode string thành `Uint8Array` (UTF-8).

Dùng khi nhận binary data từ network/file mà thực ra là text. Hỗ trợ stream mode cho chunked decoding.

## Điểm chính

- `new TextDecoder()` — UTF-8 default; hỗ trợ `big5`, `windows-1251`, v.v.
- `decoder.decode(uint8Array)` — trả string
- `{stream: true}` option — cho chunked streams (multi-byte char split across chunks)
- `new TextEncoder()` — chỉ UTF-8
- `encoder.encode("Hello")` → `Uint8Array([72, 101, 108, 108, 111])`
- `encoder.encodeInto(str, uint8Array)` — encode vào existing buffer

## Khái niệm liên quan

[[sources/arraybuffer-binary-arrays|ArrayBuffer, Binary Arrays]], [[sources/blob|Blob]]
