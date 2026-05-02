---
title: "Coordinates"
type: source
tags: [javascript, dom, coordinates, getBoundingClientRect, elementFromPoint]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Coordinates

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/coordinates

## Tóm tắt

2 hệ tọa độ: **window-relative** (như `position: fixed`) và **document-relative** (như `position: absolute` từ document top). `elem.getBoundingClientRect()` → `{x, y, width, height, top, right, bottom, left}` (window-relative). `document.elementFromPoint(x, y)` — element tại tọa độ window. Document coords = window coords + scroll: `pageY = clientY + scrollY`. Dùng cho positioning tooltips, menus.

## Điểm chính

- `getBoundingClientRect()` — window-relative coords
- `x/y` = `left/top`; `right` = `x + width`; `bottom` = `y + height`
- Coords có thể negative (element scrolled out of view)
- `elementFromPoint(x, y)` — top-most element tại tọa độ
- Document coords = window coords + `pageXOffset/pageYOffset`
- `right/bottom` khác CSS (CSS: distance from right/bottom edge)

## Khái niệm liên quan

[[sources/element-size-and-scrolling|Element Size and Scrolling]], [[sources/window-sizes-and-scrolling|Window Sizes and Scrolling]]
