---
title: "Transpilation"
type: concept
tags: [javascript, typescript, transpiler, build-tools]
sources: [an-introduction-to-javascript]
created: 2026-05-02
updated: 2026-05-02
---

# Transpilation

Transpilation là quá trình chuyển đổi source code từ ngôn ngữ này sang ngôn ngữ khác ở cùng mức abstraction (khác với compilation — thường chuyển sang mức thấp hơn như machine code).

Trong hệ sinh thái JavaScript, transpilation thường có nghĩa là chuyển TypeScript/CoffeeScript/... sang JavaScript để chạy trên browser.

## Các ngôn ngữ transpile sang JS

| Ngôn ngữ | Đặc điểm | Phát triển bởi |
|----------|----------|---------------|
| **TypeScript** | Static typing, OOP rõ ràng | Microsoft |
| **CoffeeScript** | Cú pháp gọn hơn, Ruby-inspired | — |
| **Flow** | Type annotations (khác approach với TS) | Facebook/Meta |
| **Dart** | Ngôn ngữ độc lập, có engine riêng | Google |
| **Brython** | Viết Python, transpile sang JS | — |
| **Kotlin/JS** | Kotlin target JavaScript | JetBrains |

## Thực tế hiện tại

TypeScript đã trở thành tiêu chuẩn de facto cho dự án JS lớn. Hầu hết framework hiện đại (Angular, Vue 3, NestJS) đều dùng TypeScript mặc định.

Dù dùng ngôn ngữ transpiled, vẫn cần hiểu JavaScript cốt lõi để debug và hiểu output.

## Liên quan

[[concepts/ecmascript|ECMAScript]] — đích đến của transpilation
[[concepts/javascript-engine|JavaScript Engine]] — chạy code sau khi transpile
[[sources/an-introduction-to-javascript|An Introduction to JavaScript]]
