---
title: "Fetch"
type: source
tags: [javascript, network, fetch]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Fetch

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2023
**Link gốc**: https://javascript.info/fetch

## Tóm tắt

`fetch()` là API hiện đại để gửi HTTP request. Trả về Promise resolve với `Response` object khi nhận được headers (chưa có body). Để đọc body cần gọi thêm method: `response.json()`, `response.text()`, `response.blob()`, `response.arrayBuffer()`, `response.formData()`.

`fetch` chỉ reject khi có network error; HTTP 4xx/5xx không gây reject — cần check `response.ok` (true nếu status 200-299) thủ công. Gửi POST: truyền `{method: 'POST', headers: {...}, body: JSON.stringify(data)}`.

## Điểm chính

- `fetch(url)` → Promise → `Response` (headers ready)
- `await response.json()` / `.text()` / `.blob()` để đọc body
- `response.ok` = true nếu status 200-299; `response.status` = HTTP status code
- HTTP 4xx/5xx không reject — phải kiểm tra `response.ok` tường minh
- POST: `body: JSON.stringify(data)` + `"Content-Type": "application/json"`
- Body chỉ đọc được 1 lần — sau khi đọc xong không đọc lại được

## Khái niệm liên quan

[[concepts/networking|Networking]], [[sources/fetch-api|Fetch API Options]], [[sources/fetch-abort|Fetch Abort]], [[sources/fetch-cross-origin-requests|Fetch CORS]]

## Ghi chú & trích dẫn đáng chú ý

> "The promise rejects if the fetch was unable to make HTTP-request. Abnormal HTTP-statuses, such as 404 or 500 do not cause an error."
