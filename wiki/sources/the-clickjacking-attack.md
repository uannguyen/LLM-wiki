---
title: "The Clickjacking Attack"
type: source
tags: [javascript, security, clickjacking, iframe, X-Frame-Options]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# The Clickjacking Attack

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/clickjacking

## Tóm tắt

Clickjacking: attacker đặt iframe invisible phía trên UI element → user click vào trang attacker nhưng thực ra click vào iframe (ví dụ Facebook Like). Defenses: **server-side**: `X-Frame-Options: DENY/SAMEORIGIN` header ngăn trang bị embed trong iframe. **Client-side**: JS check `window.top !== window` → redirect. Samesite cookie attribute cũng giúp. CSS `pointer-events` trick. Modern defense: `Content-Security-Policy: frame-ancestors 'self'`.

## Điểm chính

- Clickjacking: invisible iframe trick user clicks
- `X-Frame-Options: DENY` — ngăn embedding trong iframe
- `Content-Security-Policy: frame-ancestors` — modern alternative
- JS defense: `if (top !== self) top.location = self.location`
- Samesite cookie: ngăn auth trong iframe context
- `sandbox` attribute trên iframe cũng hạn chế

## Khái niệm liên quan

[[concepts/same-origin-policy|Same Origin Policy]], [[sources/introduction-to-browser-events|Browser Events]]
