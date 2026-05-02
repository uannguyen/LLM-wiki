---
title: "Node Properties: Type, Tag and Contents"
type: source
tags: [javascript, dom, nodeType, innerHTML, textContent]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Node Properties: Type, Tag and Contents

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/basic-dom-node-properties

## Tóm tắt

DOM hierarchy: EventTarget → Node → Element → HTMLElement → HTMLInputElement... `nodeType`: 1 (element), 3 (text), 8 (comment). `nodeName`/`tagName`: tên tag (tagName chỉ cho elements). `innerHTML` — get/set HTML content (parse + render). `outerHTML` — bao gồm element chính nó. `textContent` — text only, safe từ XSS. `nodeValue`/`data` — cho text/comment nodes. `hidden` property — tương đương `display:none`.

## Điểm chính

- DOM class hierarchy: EventTarget → Node → Element → HTMLElement → ...
- `nodeType`: 1=element, 3=text, 8=comment (read-only)
- `innerHTML`: get/set HTML; `innerHTML += "..."` = full rewrite
- `outerHTML`: bao gồm chính element đó
- `textContent`: text only, XSS-safe khi set
- `hidden = true` ≡ `display: none`
- `data` property cho text/comment nodes

## Khái niệm liên quan

[[sources/dom-tree|DOM Tree]], [[sources/attributes-and-properties|Attributes and Properties]]
