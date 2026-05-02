---
title: "File and FileReader"
type: source
tags: [javascript, binary, file]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# File and FileReader

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2023
**Link gốc**: https://javascript.info/file

## Tóm tắt

`File` kế thừa từ `Blob`, thêm `name` và `lastModified`. Nhận file từ `<input type="file">` qua `input.files` (FileList), hoặc drag'n'drop.

`FileReader` đọc file/blob async với events: `load`, `error`, `progress`. Methods: `readAsText()`, `readAsDataURL()`, `readAsArrayBuffer()`. Kết quả trong `reader.result`. Hiện tại có thể dùng `await blob.text()` / `blob.arrayBuffer()` thay FileReader cho code đơn giản hơn.

## Điểm chính

- `File` = `Blob` + `name` + `lastModified`
- `input.files[0]` — lấy file từ `<input type="file">`
- `FileReader` đọc async: `reader.readAsText(file)` → `reader.onload = () => reader.result`
- `readAsDataURL(file)` — trả base64 data URL (dùng làm `src` của `<img>`)
- `readAsArrayBuffer(file)` — trả raw binary
- Modern alternative: `await file.text()`, `await file.arrayBuffer()` (Blob methods)
- `FileReader` vẫn cần cho: progress events, old browser support

## Khái niệm liên quan

[[sources/blob|Blob]], [[sources/arraybuffer-binary-arrays|ArrayBuffer, Binary Arrays]], [[sources/formdata|FormData]]
