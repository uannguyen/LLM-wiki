---
title: "Searching: getElement*, querySelector*"
type: source
tags: [javascript, dom, queryselector, getelementbyid, search]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Searching: getElement*, querySelector*

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/searching-elements-dom

## Tóm tắt

`document.getElementById(id)` — tìm theo id (chỉ `document`). `elem.querySelectorAll(css)` — tìm tất cả matching CSS selector, static NodeList. `elem.querySelector(css)` — first match. `elem.matches(css)` — kiểm tra element có match selector không. `elem.closest(css)` — tìm ancestor gần nhất match. `getElementsBy*` — live collections (tự cập nhật). `querySelectorAll` — static (snapshot).

## Điểm chính

- `getElementById(id)` — chỉ trên `document`, trả 1 element
- `querySelectorAll(css)` — static NodeList, mọi CSS selectors
- `querySelector(css)` — first match only
- `matches(css)` — boolean test
- `closest(css)` — tìm ancestor (kể cả chính nó)
- `getElementsBy*` — live collections; `querySelectorAll` — static
- `id` tạo global variable (legacy, không nên dùng)

## Khái niệm liên quan

[[sources/walking-the-dom|Walking the DOM]], [[sources/dom-tree|DOM Tree]]
