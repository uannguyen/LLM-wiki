---
title: "DOM Document"
type: topic
tags: [javascript, dom, tree, navigation, searching, modification, styles, geometry]
sources: [from-the-orbital-height, dom-tree, walking-the-dom, searching-getelement-queryselector, node-properties-type-tag-contents, attributes-and-properties, modifying-the-document, styles-and-classes, element-size-and-scrolling, window-sizes-and-scrolling, coordinates]
created: 2026-05-02
updated: 2026-05-02
---

# DOM Document

Tổng hợp kiến thức về Document Object Model — cách truy cập, duyệt, tìm kiếm, sửa đổi và đo lường DOM.

## Tổng quan

Browser environment: `window`, DOM, BOM, CSSOM. Xem: [[sources/from-the-orbital-height|From the Orbital Height]], [[sources/browser-environment-specs|Browser Environment]].

## DOM Tree & Navigation

HTML → tree of nodes. Navigation qua parent/child/sibling properties. Xem: [[sources/dom-tree|DOM Tree]], [[sources/walking-the-dom|Walking the DOM]].

## Searching

`getElementById`, `querySelector/All`, `matches`, `closest`, `getElementsBy*`. Xem: [[sources/searching-getelement-queryselector|Searching]].

## Node Properties

nodeType, tagName, innerHTML, textContent, outerHTML. Xem: [[sources/node-properties-type-tag-contents|Node Properties]].

## Attributes & Properties

HTML attributes ↔ DOM properties, `data-*`, `dataset`. Xem: [[sources/attributes-and-properties|Attributes and Properties]].

## Modifying DOM

createElement, append/prepend, insertAdjacentHTML, cloneNode, remove. Xem: [[sources/modifying-the-document|Modifying the Document]].

## Styles & Classes

classList, elem.style, getComputedStyle. Xem: [[sources/styles-and-classes|Styles and Classes]].

## Geometry & Coordinates

offset/client/scroll sizes, viewport vs document coords. Xem: [[sources/element-size-and-scrolling|Element Size]], [[sources/window-sizes-and-scrolling|Window Sizes]], [[sources/coordinates|Coordinates]].
