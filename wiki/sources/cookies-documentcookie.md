---
title: "Cookies, document.cookie"
type: source
tags: [javascript, storage, cookies, security]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Cookies, document.cookie

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2023
**Link gốc**: https://javascript.info/cookie

## Tóm tắt

Cookies là strings nhỏ lưu trong browser, được tự động gửi kèm mọi HTTP request đến cùng domain (qua `Cookie` header). Server set cookie qua `Set-Cookie` header. Dùng chủ yếu cho authentication session.

`document.cookie` là accessor đặc biệt: đọc trả toàn bộ cookies; ghi chỉ update cookie được đề cập (không xóa cookie khác). Attributes quan trọng: `expires`/`max-age` (lifetime), `path`, `domain`, `secure`, `httpOnly`, `samesite`.

## Điểm chính

- `document.cookie` — đọc toàn bộ cookies như string `"key1=val1; key2=val2"`
- Set: `document.cookie = "user=John; expires=Tue, 19 Jan 2038 03:14:07 UTC; path=/"` — chỉ update "user"
- `httpOnly` — không truy cập qua JS (XSS protection); chỉ server set được
- `secure` — chỉ gửi qua HTTPS
- `samesite=strict/lax/none` — CSRF protection
- `max-age=0` — xóa cookie ngay lập tức
- Limit: ~4KB per cookie; ~20 cookies per domain

## Khái niệm liên quan

[[sources/localstorage-sessionstorage|LocalStorage, sessionStorage]], [[concepts/same-origin-policy|Same Origin Policy]]

## Ghi chú & trích dẫn đáng chú ý

> "`document.cookie=` does not overwrite all cookies. It only sets the mentioned cookie."
