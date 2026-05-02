---
title: "Blob"
type: source
tags: [javascript, binary, blob]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Blob

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2023
**Link gốc**: https://javascript.info/blob

## Tóm tắt

`Blob` (Binary Large Object) là higher-level object cho binary data, phổ biến trong browser (File API). Gồm optional `type` (MIME) và `blobParts`. Blob là immutable — không sửa được nội dung, chỉ slice để tạo blob mới.

Dùng để tạo download links (`URL.createObjectURL(blob)`), upload files, làm việc với images. `Blob` có thể convert sang `ArrayBuffer` (qua `blob.arrayBuffer()`) và ngược lại.

## Điểm chính

- `new Blob(parts, {type: 'text/html'})` — tạo blob từ strings/buffers
- `blob.size`, `blob.type` — kích thước và MIME type
- `blob.slice(start, end, type)` — tạo sub-blob (giống `Array.slice`)
- `URL.createObjectURL(blob)` — tạo `blob:` URL để download hoặc set `src`
- `URL.revokeObjectURL(url)` — giải phóng bộ nhớ khi không cần nữa
- `await blob.text()` / `blob.arrayBuffer()` — đọc nội dung
- `File` kế thừa từ `Blob` — thêm `name` và `lastModified`

## Khái niệm liên quan

[[sources/arraybuffer-binary-arrays|ArrayBuffer, Binary Arrays]], [[sources/file-and-filereader|File and FileReader]]
