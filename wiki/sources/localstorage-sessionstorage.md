---
title: "LocalStorage, sessionStorage"
type: source
tags: [javascript, storage]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# LocalStorage, sessionStorage

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2023
**Link gốc**: https://javascript.info/localstorage

## Tóm tắt

Web Storage API gồm `localStorage` và `sessionStorage` — lưu key/value pairs trong browser, không gửi lên server. Phân biệt: `localStorage` persist qua restart browser, shared giữa tất cả tabs/windows cùng origin; `sessionStorage` chỉ tồn tại trong tab hiện tại, mất khi đóng tab.

Cả hai có cùng API: `setItem`, `getItem`, `removeItem`, `clear`, `key(index)`, `length`. Event `storage` trên `window` cho phép các tabs khác nhau sync khi localStorage thay đổi.

## Điểm chính

- `localStorage.setItem(key, value)` — lưu; `getItem(key)` — đọc; `removeItem(key)` — xóa
- Chỉ lưu strings — cần `JSON.stringify`/`JSON.parse` cho objects
- `localStorage`: persistent (không expire), shared across tabs, ~5-10MB
- `sessionStorage`: chỉ trong tab hiện tại, mất khi đóng tab
- `window.onstorage` — event khi localStorage thay đổi (từ tab khác)
- Scope: per origin (protocol + domain + port)
- KHÔNG dùng cho sensitive data — JS có thể đọc (XSS risk)

## Khái niệm liên quan

[[sources/cookies-documentcookie|Cookies]], [[sources/indexeddb|IndexedDB]]
