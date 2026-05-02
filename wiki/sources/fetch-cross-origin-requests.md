---
title: "Fetch: Cross-Origin Requests"
type: source
tags: [javascript, network, cors, security]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Fetch: Cross-Origin Requests

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2023
**Link gốc**: https://javascript.info/fetch-crossorigin

## Tóm tắt

CORS (Cross-Origin Resource Sharing) kiểm soát truy cập cross-origin. Origin = protocol + domain + port. Phân biệt hai loại request: **simple requests** (GET/POST với standard headers) gửi thẳng nhưng browser check `Access-Control-Allow-Origin` trên response; **non-simple requests** (PUT/DELETE, custom headers, JSON) phải qua **preflight** OPTIONS request trước.

Server phải trả về `Access-Control-Allow-Origin: *` (hoặc specific origin) để cho phép. Với credentials (cookies), cần `credentials: "include"` phía client và `Access-Control-Allow-Credentials: true` + specific origin (không dùng `*`) phía server.

## Điểm chính

- Simple request: GET/POST + standard headers → browser check ACAO header trên response
- Non-simple: preflight OPTIONS request → server trả ACAO + ACAM headers → rồi mới gửi actual request
- `Access-Control-Allow-Origin: *` cho phép tất cả; hoặc specific origin
- `Access-Control-Allow-Methods`, `Access-Control-Allow-Headers` trong preflight response
- Credentials: `credentials: "include"` + server `ACAC: true` + specific origin (không `*`)
- JS chỉ đọc được "safe" response headers; muốn đọc custom headers cần server expose qua `ACEH`

## Khái niệm liên quan

[[concepts/same-origin-policy|Same Origin Policy]], [[concepts/networking|Networking]], [[sources/fetch|Fetch]]
