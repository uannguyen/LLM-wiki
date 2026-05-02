---
title: "JavaScript Engine"
type: concept
tags: [javascript, engine, v8, runtime, compilation]
sources: [an-introduction-to-javascript]
created: 2026-05-02
updated: 2026-05-02
---

# JavaScript Engine

JavaScript engine là chương trình thực thi JavaScript code. Browser nhúng sẵn engine; Node.js cũng dùng V8.

## Cách hoạt động

1. **Parse**: Đọc source code, tạo AST (Abstract Syntax Tree)
2. **Compile**: Chuyển sang machine code (JIT compilation)
3. **Optimize**: Theo dõi code đang chạy, tối ưu hóa thêm dựa trên dữ liệu thực tế

Khác với ngôn ngữ compiled truyền thống — JavaScript được JIT-compiled tại runtime, không phải trước đó.

## Các engine phổ biến

| Engine | Browser/Runtime |
|--------|----------------|
| **V8** | Chrome, Edge, Opera, Node.js, Deno |
| **SpiderMonkey** | Firefox |
| **JavaScriptCore** (Nitro) | Safari |
| **Chakra** | IE (legacy) |

V8 là engine phổ biến nhất do được dùng cả trong browser (Chrome) lẫn server (Node.js).

## Tại sao quan trọng

Khi đọc bài viết kỹ thuật nói "V8 hỗ trợ tính năng X", có nghĩa là Chrome, Edge, và Node.js đều hỗ trợ. Hiểu engine giúp lý giải tại sao một số tối ưu hóa hiệu năng lại hoạt động hoặc không hoạt động.

## Liên quan

[[concepts/ecmascript|ECMAScript]] — đặc tả mà các engine phải implement
[[sources/an-introduction-to-javascript|An Introduction to JavaScript]]
[[sources/manuals-and-specifications|Manuals and Specifications]]
