---
title: "Hello, world!"
type: source
tags: [javascript, script-tag, browser, external-scripts]
created: 2026-05-02
updated: 2026-05-02
---

# Hello, world!

**Loại**: tutorial  
**Tác giả**: javascript.info  
**Năm**: 2024  

## Tóm tắt

Bài này hướng dẫn cách nhúng JavaScript vào trang HTML thông qua thẻ `<script>`. Script có thể viết inline hoặc tham chiếu file ngoài qua thuộc tính `src`. Khi dùng `src`, nội dung inline trong thẻ `<script>` bị bỏ qua hoàn toàn — phải tách thành hai thẻ riêng nếu cần cả hai.

Thuộc tính `type` và `language` trong `<script>` không còn bắt buộc trong HTML5. Script ngoài có lợi về cache — browser tải một lần, các trang sau dùng lại từ cache.

## Điểm chính

- `<script>` tag nhúng JS vào HTML, có thể đặt ở bất kỳ đâu trong document
- `src="path/to/file.js"` để load script ngoài; một thẻ không thể vừa có `src` vừa có nội dung inline
- File JS ngoài được browser cache, tốt cho performance
- `type="text/javascript"` không cần thiết trong HTML5

## Khái niệm liên quan

[[topics/javascript-dev-environment|Môi trường phát triển JavaScript]]

## Ghi chú & trích dẫn đáng chú ý

> "If src is set, the script content is ignored." — quy tắc quan trọng khi debug
