---
title: "Walking the DOM"
type: source
tags: [javascript, dom, traversal, navigation, childNodes]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Walking the DOM

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/dom-navigation

## Tóm tắt

DOM navigation qua properties: `parentNode`, `childNodes`, `firstChild`, `lastChild`, `nextSibling`, `previousSibling` — bao gồm ALL nodes (text, comment). **Element-only** navigation: `parentElement`, `children`, `firstElementChild`, `lastElementChild`, `nextElementSibling`, `previousElementSibling`. `document.documentElement` = `<html>`, `document.body` = `<body>`, `document.head` = `<head>`. `childNodes` là live NodeList. Table-specific: `table.rows`, `table.tBodies`, `tr.cells`.

## Điểm chính

- All-nodes: `childNodes`, `firstChild`, `nextSibling` (bao gồm text/comment)
- Element-only: `children`, `firstElementChild`, `nextElementSibling`
- `document.body` có thể `null` nếu script trước `<body>`
- `childNodes` = live collection (NodeList), không phải Array
- `parentNode` vs `parentElement`: khác nhau tại `document.documentElement`
- Table navigation: `table.rows`, `row.cells`, `table.tBodies`

## Khái niệm liên quan

[[sources/dom-tree|DOM Tree]], [[sources/searching-getelement-queryselector|Searching]]
