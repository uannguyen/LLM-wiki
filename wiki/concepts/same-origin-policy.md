---
title: "Same Origin Policy"
type: concept
tags: [javascript, security, browser, cors]
sources: [an-introduction-to-javascript]
created: 2026-05-02
updated: 2026-05-02
---

# Same Origin Policy

Same Origin Policy (SOP) là cơ chế bảo mật của browser ngăn JavaScript từ một origin truy cập tài nguyên của origin khác. Đây là một trong những giới hạn cốt lõi của in-browser JavaScript.

## "Origin" là gì?

Origin = **protocol + domain + port**. Hai URL cùng origin khi cả ba thành phần đều giống nhau:

- `http://example.com` và `https://example.com` → **khác origin** (khác protocol)
- `http://example.com` và `http://api.example.com` → **khác origin** (khác subdomain)
- `http://example.com:80` và `http://example.com:8080` → **khác origin** (khác port)

## Tại sao cần SOP

Không có SOP, một trang web độc hại có thể đọc dữ liệu từ tab Gmail đang mở của user (cookie, nội dung email) bằng JavaScript.

## Giới hạn chính

- Tab/window từ origin khác không thể đọc DOM hoặc dữ liệu của nhau
- Không thể gửi AJAX request đến domain khác mà không có sự đồng ý của server đó
- Không thể truy cập localStorage/cookies của domain khác

## Cách vượt qua (hợp lệ)

- **CORS** (Cross-Origin Resource Sharing): Server thêm HTTP headers cho phép origin cụ thể
- **postMessage API**: Hai window/tab giao tiếp có kiểm soát
- **JSONP** (legacy): Dùng `<script>` tag để bypass (không dùng nữa)

## Liên quan

[[sources/an-introduction-to-javascript|An Introduction to JavaScript]]
