---
title: "Selection and Range"
type: source
tags: [javascript, dom, selection]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Selection and Range

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2023
**Link gốc**: https://javascript.info/selection-range

## Tóm tắt

`Range` object đại diện cho một đoạn trong document (cặp boundary points). `Selection` object (`window.getSelection()`) đại diện cho text được user select. JS có thể đọc, tạo, và thao tác cả hai.

`Range`: set boundaries bằng `setStart(node, offset)` / `setEnd(node, offset)`. Với text node: offset = vị trí ký tự; với element node: offset = index của child node. `Selection` wraps một hoặc nhiều `Range` objects.

## Điểm chính

- `new Range()` + `range.setStart(node, offset)` + `range.setEnd(node, offset)`
- `window.getSelection()` — Selection object (user's text selection)
- `selection.getRangeAt(0)` — lấy Range đầu tiên
- `selection.addRange(range)` / `selection.removeAllRanges()` — manipulate selection
- `range.toString()` — text content của range
- `range.deleteContents()` — xóa selected content
- Form elements: dùng `input.setSelectionRange(start, end)` — khác với document selection

## Khái niệm liên quan

[[topics/dom-document|DOM Document]]
