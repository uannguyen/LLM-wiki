---
title: "Resumable File Upload"
type: source
tags: [javascript, network, file, xhr]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Resumable File Upload

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2023
**Link gốc**: https://javascript.info/resume-upload

## Tóm tắt

Resumable upload cho phép tiếp tục upload file từ điểm bị gián đoạn, quan trọng với large files. `fetch` không track upload progress nên cần dùng `XMLHttpRequest`.

Algorithm: (1) tạo `fileId` từ name+size+lastModified; (2) query server xem đã nhận bao nhiêu bytes; (3) upload phần còn lại từ offset đó với `file.slice(offset)`.

## Điểm chính

- `fileId = file.name + '-' + file.size + '-' + file.lastModified` — unique identifier
- HEAD request đến server → lấy offset (bytes đã nhận)
- `file.slice(startByte)` — cắt file từ điểm đã upload
- Upload slice với `xhr.upload.onprogress` để track tiến độ
- `xhr.setRequestHeader('X-Start-Byte', startByte)` — báo server biết offset
- `xhr.upload.onprogress` — chỉ biết data đã sent, chưa chắc server nhận được

## Khái niệm liên quan

[[sources/xmlhttprequest|XMLHttpRequest]], [[sources/file-and-filereader|File and FileReader]], [[sources/blob|Blob]]
