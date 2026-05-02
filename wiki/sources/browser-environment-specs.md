---
title: "Browser environment, specs"
type: source
tags: [javascript, browser, dom, bom, window]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Browser environment, specs

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/browser-environment

## Tóm tắt

JavaScript được thiết kế ban đầu cho web browser, nhưng ngày nay chạy trên nhiều môi trường khác nhau (server, IoT, v.v.). Mỗi môi trường cung cấp một *host environment* — tập hợp các objects và functions ngoài language core. Trong browser, host environment bao gồm ba thành phần chính: `window`, DOM và BOM.

Object `window` đóng hai vai trò: là global object cho JavaScript code (mọi global function/variable đều là property của nó), và là đại diện cho browser window (cung cấp các method như `innerHeight`). Đây là điểm khởi đầu để truy cập toàn bộ browser environment.

DOM (Document Object Model) đại diện toàn bộ nội dung trang dưới dạng objects có thể thay đổi. `document` là entry point chính — qua đó có thể tạo, sửa, xóa bất cứ thứ gì trên trang. DOM được chuẩn hóa bởi WHATWG Living Standard, và cũng có CSSOM specification riêng cho CSS rules/stylesheets.

BOM (Browser Object Model) cung cấp các objects để làm việc với mọi thứ ngoài document: `navigator` (thông tin về browser/OS), `location` (URL hiện tại và redirect), các hàm như `alert/confirm/prompt`. BOM là một phần của HTML specification.

## Điểm chính

- `window` vừa là global object, vừa là browser window — hai vai trò trong một
- DOM spec: cấu trúc document, manipulations, events — https://dom.spec.whatwg.org
- CSSOM spec: stylesheets và style rules — https://www.w3.org/TR/cssom-1/
- HTML spec bao gồm cả BOM — `setTimeout`, `alert`, `location`, v.v.
- `navigator.userAgent` và `navigator.platform` — thông tin browser phổ biến nhất
- `location.href` để đọc/redirect URL
- Non-browser tools (server-side scripts) cũng có thể dùng DOM, nhưng chỉ hỗ trợ một phần spec

## Khái niệm liên quan

[[concepts/dom|DOM]], [[concepts/browser-rendering|Browser Rendering & Environment]]

## Ghi chú & trích dẫn đáng chú ý

> "A platform may be a browser, or a web-server or another host, or even a 'smart' coffee machine if it can run JavaScript."
