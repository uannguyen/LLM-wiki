---
title: "ArrayBuffer, Binary Arrays"
type: source
tags: [javascript, binary, arraybuffer]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# ArrayBuffer, Binary Arrays

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2023
**Link gốc**: https://javascript.info/arraybuffer-binary-arrays

## Tóm tắt

`ArrayBuffer` là object cốt lõi cho binary data: vùng nhớ liên tục, fixed-length, chứa raw bytes. Không truy cập trực tiếp được — cần "view" objects. TypedArrays (`Uint8Array`, `Int32Array`, `Float64Array`, v.v.) và `DataView` cung cấp cách đọc/ghi ArrayBuffer theo từng kiểu dữ liệu khác nhau.

Toàn bộ hệ sinh thái binary trong JS: `ArrayBuffer` → views → làm việc với files, images, network, WebGL, WebAudio.

## Điểm chính

- `new ArrayBuffer(16)` — tạo 16 bytes bộ nhớ, fill bởi 0
- `ArrayBuffer` KHÔNG phải array — cần view để đọc/ghi
- TypedArrays: `Uint8Array` (8-bit unsigned), `Int16Array`, `Uint32Array`, `Float64Array`, v.v.
- `new Uint8Array(buffer)` — view 16 bytes như 16 unsigned integers
- `DataView` — flexible view, đọc/ghi nhiều kiểu khác nhau tại offset tùy ý
- `buffer.byteLength` — kích thước; view `.length` — số phần tử theo kiểu
- TypedArray có thể tạo không cần buffer trước: `new Uint8Array(16)` — tự tạo buffer

## Khái niệm liên quan

[[sources/blob|Blob]], [[sources/textdecoder-and-textencoder|TextDecoder and TextEncoder]], [[sources/fetch-download-progress|Fetch Download Progress]]
