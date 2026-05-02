---
title: "Môi trường phát triển JavaScript"
type: topic
tags: [javascript, devtools, ide, tools, setup]
sources: [developer-console, code-editors]
created: 2026-05-02
updated: 2026-05-02
---

# Môi trường phát triển JavaScript

Tổng hợp về các công cụ cần thiết để phát triển JavaScript hiệu quả.

## Code Editor / IDE

Hai loại chính:

**IDE** (làm việc ở cấp project):
- **VS Code** — free, cross-platform, ecosystem plugin lớn nhất. Lựa chọn mặc định cho hầu hết JS developer
- **WebStorm** — paid (JetBrains), tốt hơn cho project lớn/phức tạp, built-in refactoring mạnh

**Lightweight editor** (mở file nhanh):
- Sublime Text, Vim, Emacs — dùng khi cần sửa nhanh không cần load toàn bộ project

Ranh giới ngày càng mờ: VS Code với đủ plugin gần như là full IDE.

## Browser DevTools

Công cụ debug tích hợp trong browser. Chrome và Firefox có DevTools tốt nhất.

**Mở DevTools:**

| Browser | Phím tắt |
|---------|---------|
| Chrome (Windows/Linux) | F12 hoặc Ctrl+Shift+J |
| Chrome (Mac) | Cmd+Opt+J |
| Firefox | F12 |
| Safari | Cmd+Opt+C (cần bật Develop menu trước) |

**Console tab**: Xem lỗi runtime, chạy JS trực tiếp. Shift+Enter để nhập code nhiều dòng.

## Tài nguyên tra cứu

- **MDN**: Tài liệu API, method — tìm bằng "MDN [term]" trên Google
- **caniuse.com**: Browser support cho CSS/JS features
- **tc39.es/ecma262/**: Đặc tả ECMAScript chính thức (khi cần chắc chắn tuyệt đối)

## Liên quan

[[concepts/javascript-engine|JavaScript Engine]]
[[concepts/ecmascript|ECMAScript]]
[[sources/developer-console|Developer Console]]
[[sources/code-editors|Code Editors]]
