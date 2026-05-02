---
title: "Modifying the Document"
type: source
tags: [javascript, dom, createElement, insertAdjacentHTML, DocumentFragment]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Modifying the Document

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/modifying-document

## Tóm tắt

Tạo nodes: `document.createElement(tag)`, `document.createTextNode(text)`. Chèn: `node.append/prepend/before/after(nodes/strings)`, `node.replaceWith()`. `elem.insertAdjacentHTML(where, html)` — chèn HTML string tại vị trí chính xác ("beforebegin", "afterbegin", "beforeend", "afterend"). `node.remove()` xóa. Move: insert existing node = move (tự động remove khỏi vị trí cũ). `node.cloneNode(deep)` — clone. `DocumentFragment` — lightweight container. Old API: `appendChild`, `insertBefore`, `replaceChild`, `removeChild`.

## Điểm chính

- `createElement(tag)` + modify + insert = tạo element
- `append/prepend/before/after` — modern insertion (accepts strings too)
- `insertAdjacentHTML(where, html)` — insert HTML string, không rewrite
- `remove()` — xóa node
- Insert existing node = auto-move
- `cloneNode(true)` — deep clone (bao gồm children)
- `document.write(html)` — legacy, chỉ during page loading

## Khái niệm liên quan

[[sources/dom-tree|DOM Tree]], [[sources/searching-getelement-queryselector|Searching]]
