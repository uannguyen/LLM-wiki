---
title: "Popups and Window Methods"
type: source
tags: [javascript, browser, window]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Popups and Window Methods

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2023
**Link gốc**: https://javascript.info/popup-windows

## Tóm tắt

`window.open(url, name, params)` mở popup window hoặc tab. Browsers chặn popup nếu gọi ngoài user event handler (chống spam). Use case hiện đại: OAuth login flow.

`window.open()` trả về reference đến new window. Nếu same origin: có thể đọc/ghi properties. Hai-chiều communication: opener có `newWindow` reference; popup có `window.opener` reference về parent.

## Điểm chính

- `window.open(url)` → thường mở tab mới; chỉ popup nếu có `params` (width, height)
- Bị chặn nếu gọi programmatically (không phải trong user event) — popup blocker
- `window.open('url', 'name', 'width=600,height=400')` — cố định size → popup
- `newWin.closed` — check nếu popup đã đóng
- `newWin.focus()` / `newWin.close()`
- `window.opener` — popup truy cập parent window
- Same-origin popups: full access; cross-origin: chỉ `postMessage`

## Khái niệm liên quan

[[sources/cross-window-communication|Cross-Window Communication]], [[concepts/same-origin-policy|Same Origin Policy]]
