---
title: "Template Element"
type: source
tags: [javascript, web-components, template]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Template Element

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2023
**Link gốc**: https://javascript.info/template-element

## Tóm tắt

`<template>` element là storage cho HTML markup: browser parse nội dung (kiểm tra syntax) nhưng không render, không execute scripts, không apply styles. Nội dung "inert" cho đến khi insert vào document.

Ưu điểm so với hidden divs: chứa được HTML không hợp lệ về nesting (như `<tr>` trần), và nội dung không có side effects (no script exec, no image load).

## Điểm chính

- `template.content` — `DocumentFragment` chứa nội dung
- Nội dung inert: scripts không chạy, images không load, styles không apply
- Có thể chứa bất kỳ valid HTML kể cả `<tr>`, `<td>`, `<style>`, `<script>`
- `document.body.append(template.content.cloneNode(true))` — clone và insert
- Insert `template.content` trực tiếp: di chuyển nodes, dùng lại được với clone
- Dùng phổ biến với Custom Elements và Shadow DOM

## Khái niệm liên quan

[[sources/custom-elements|Custom Elements]], [[sources/shadow-dom|Shadow DOM]]
