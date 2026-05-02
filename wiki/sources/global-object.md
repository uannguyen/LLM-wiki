---
title: "Global object"
type: source
tags: [javascript, global-object, window, globalThis]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Global object

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/global-object

## Tóm tắt

Global object cung cấp các biến và function có thể truy cập từ bất kỳ đâu. Trong browser nó là `window`, trong Node.js là `global`. `globalThis` là tên chuẩn hóa được thêm gần đây, hoạt động trên mọi môi trường. Tất cả property của global object đều có thể truy cập trực tiếp (ví dụ `alert()` thay vì `window.alert()`).

Biến `var` khai báo ở top-level và Function Declaration sẽ trở thành property của global object trong browser (không áp dụng với modules). `let`/`const` thì không. Đây là behavior cũ chỉ tồn tại vì lý do backward compatibility. Khuyến nghị không dựa vào điều này và tránh dùng biến global.

Global object còn được dùng để kiểm tra sự tồn tại của feature và thêm polyfill cho các môi trường cũ.

## Điểm chính

- Browser: `window`; Node.js: `global`; chuẩn mới: `globalThis`
- Tất cả property của global object truy cập được mà không cần prefix
- `var` ở top-level và Function Declaration → property của `window` (chỉ trong browser, không phải modules)
- `let`/`const` ở top-level không trở thành property của global object
- Dùng global object để kiểm tra feature support và thêm polyfills
- Hạn chế tối đa việc dùng biến global; prefer explicit function parameters/returns

## Khái niệm liên quan

[[concepts/javascript-variables|javascript variables]], [[concepts/the-old-var|the old var]]

## Ghi chú & trích dẫn đáng chú ý

> "Using global variables is generally discouraged. There should be as few global variables as possible."
