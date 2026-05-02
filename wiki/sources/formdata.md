---
title: "FormData"
type: source
tags: [javascript, network, forms]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# FormData

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2023
**Link gốc**: https://javascript.info/formdata

## Tóm tắt

`FormData` object đại diện cho dữ liệu HTML form, dùng để submit qua `fetch` hoặc `XMLHttpRequest`. Browser encode nó thành `multipart/form-data`. Có thể tạo từ form element hoặc build thủ công.

Hỗ trợ gửi files, blobs cùng với text fields trong cùng một request. Dùng khi cần upload file kèm metadata.

## Điểm chính

- `new FormData(formElement)` — capture toàn bộ fields từ form HTML
- `formData.append(name, value)` / `formData.append(name, blob, filename)`
- `formData.set(name, value)` — set (override) existing field
- `formData.delete(name)`, `formData.get(name)`, `formData.has(name)`
- Truyền vào `fetch`: `body: formData` — tự set `Content-Type: multipart/form-data`
- File upload: `formData.append('file', fileObject)` — Blob hoặc File object

## Khái niệm liên quan

[[concepts/networking|Networking]], [[sources/fetch|Fetch]], [[sources/file-and-filereader|File and FileReader]]
