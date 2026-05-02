---
title: "DOM Tree"
type: source
tags: [javascript, dom, tree, nodes, html]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# DOM Tree

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/dom-nodes

## Tóm tắt

HTML document = DOM tree. Mọi thứ trong HTML đều là node: element nodes, text nodes (kể cả spaces/newlines), comment nodes. `document` là entry point. Browser auto-fix HTML lỗi (thêm `<html>`, `<head>`, `<body>`, đóng tags). Tables luôn có `<tbody>`. Developer Tools hiển thị DOM tree — click element để inspect.

## Điểm chính

- Mọi HTML tag → element node; text → text node; comment → comment node
- `document` node là root; `document.documentElement` = `<html>`
- Browser auto-corrects: thêm missing tags, đóng unclosed tags
- Spaces/newlines tạo text nodes (trừ trước `<head>`, sau `</body>`)
- Tables tự thêm `<tbody>` nếu thiếu
- 12 node types; phổ biến: element (1), text (3), comment (8), document (9)

## Khái niệm liên quan

[[sources/walking-the-dom|Walking the DOM]], [[sources/browser-environment-specs|Browser Environment]]
