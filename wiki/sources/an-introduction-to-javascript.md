---
title: "An Introduction to JavaScript"
type: source
tags: [javascript, overview, engine, transpilation, security]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# An Introduction to JavaScript

**Loại**: tutorial chapter
**Nguồn gốc**: javascript.info
**Link gốc**: https://javascript.info/intro

## Tóm tắt

JavaScript được tạo ra ban đầu để "làm web page sống động". Điểm đặc biệt là nó chạy dưới dạng plain text script, không cần compile trước. Ngày nay JS không chỉ chạy trên browser mà còn trên server và bất kỳ thiết bị nào có JavaScript engine.

Ba điểm làm JS độc đáo: tích hợp hoàn toàn với HTML/CSS, đơn giản với những thứ đơn giản, và được hỗ trợ mặc định trên mọi browser. Không ngôn ngữ browser nào khác kết hợp được cả ba.

## Điểm chính

- **JavaScript engine**: Browser nhúng engine (V8 cho Chrome/Edge, SpiderMonkey cho Firefox). Engine parse → compile → optimize → chạy machine code
- **Khả năng in-browser**: Thao tác DOM, xử lý sự kiện, AJAX, cookies, localStorage
- **Giới hạn in-browser**: Không đọc/ghi file tùy ý, bị ràng buộc bởi [[concepts/same-origin-policy|Same Origin Policy]]
- **Transpiled languages**: [[concepts/transpilation|TypeScript, CoffeeScript, Dart...]] được chuyển đổi sang JS trước khi chạy

## Khái niệm liên quan

[[concepts/javascript-engine|JavaScript Engine]], [[concepts/same-origin-policy|Same Origin Policy]], [[concepts/transpilation|Transpilation]], [[concepts/ecmascript|ECMAScript]]

## Trích dẫn đáng chú ý

> "JavaScript is the only browser technology that combines these three things: full integration with HTML/CSS, simple things done simply, supported by all major browsers."
