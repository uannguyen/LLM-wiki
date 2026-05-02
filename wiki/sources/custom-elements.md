---
title: "Custom Elements"
type: source
tags: [javascript, web-components, custom-elements]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Custom Elements

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2023
**Link gốc**: https://javascript.info/custom-elements

## Tóm tắt

Custom Elements cho phép định nghĩa HTML elements mới với behavior tùy chỉnh. Hai loại: Autonomous (`extends HTMLElement`) và Customized built-in (`extends HTMLButtonElement`, v.v.). Định nghĩa qua `customElements.define('tag-name', Class)`.

Lifecycle callbacks: `connectedCallback` (thêm vào DOM), `disconnectedCallback` (xóa khỏi DOM), `attributeChangedCallback` (attribute thay đổi), `adoptedCallback` (move sang document khác).

## Điểm chính

- Tag name phải có hyphen: `<my-element>`, `<user-card>` (phân biệt với HTML chuẩn)
- `customElements.define('tag-name', MyClass)`
- Lifecycle: `connectedCallback`, `disconnectedCallback`, `attributeChangedCallback`, `adoptedCallback`
- `static get observedAttributes()` — khai báo attributes cần theo dõi
- Autonomous: `class MyEl extends HTMLElement` — element hoàn toàn mới
- Customized built-in: `class FancyBtn extends HTMLButtonElement` + `{extends: 'button'}`
- `customElements.get('tag-name')` — lấy class đã đăng ký
- `customElements.upgrade(elem)` — upgrade element tạo bằng HTML (chưa được define)

## Khái niệm liên quan

[[sources/shadow-dom|Shadow DOM]], [[sources/template-element|Template Element]]
