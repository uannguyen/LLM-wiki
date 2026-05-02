---
title: "Browser Storage"
type: concept
tags: [javascript, storage, browser]
sources: [cookies-documentcookie, localstorage-sessionstorage, indexeddb]
created: 2026-05-02
updated: 2026-05-02
---

# Browser Storage

So sánh các cơ chế lưu trữ phía client.

## Tổng quan

| | Cookies | localStorage | sessionStorage | IndexedDB |
|-|---------|--------------|----------------|-----------|
| Capacity | ~4KB | ~5-10MB | ~5-10MB | hàng GB |
| Gửi lên server | Có (tự động) | Không | Không | Không |
| Expiry | Có thể set | Không expire | Đóng tab | Không expire |
| Scope | Origin + path | Origin | Tab + origin | Origin |
| Transactions | Không | Không | Không | Có |
| Async | Không | Không | Không | Có |

## Cookies

- Set qua `document.cookie = "key=val; options"` hoặc server `Set-Cookie` header
- Attributes: `expires`/`max-age`, `path`, `domain`, `secure`, `httpOnly`, `samesite`
- `httpOnly` = không đọc được qua JS (chống XSS)
- `samesite=strict` chống CSRF

## localStorage / sessionStorage

```javascript
localStorage.setItem('key', JSON.stringify(obj));
const obj = JSON.parse(localStorage.getItem('key'));
```
- `storage` event trên `window` khi tab khác thay đổi localStorage

## IndexedDB

Dành cho offline apps, lượng data lớn. Dùng transactions, indexes. API event-based → dùng wrapper `idb` cho async/await.

## Nguồn

[[sources/cookies-documentcookie|Cookies]], [[sources/localstorage-sessionstorage|LocalStorage, sessionStorage]], [[sources/indexeddb|IndexedDB]]
