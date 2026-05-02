---
title: "Debugging in the Browser"
type: source
tags: [javascript, debugging, devtools, chrome]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Debugging in the Browser

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/debugging-chrome

## Tóm tắt

Bài viết hướng dẫn cách sử dụng Chrome DevTools để debug JavaScript. Panel Sources có 3 phần chính: File Navigator (duyệt file), Code Editor (xem source), và JavaScript Debugging pane (đặt breakpoint, theo dõi biến).

Có 3 cách chính để pause script: đặt breakpoint bằng cách click vào số dòng, dùng lệnh `debugger` trong code, hoặc bật auto-pause khi có error. Khi script đang pause, ta có thể xem Watch expressions, Call Stack, và Scope (local/global variables). Các nút điều khiển gồm: Resume (F8), Step (F9), Step over (F10), Step into (F11), Step out (Shift+F11).

Ngoài breakpoint thông thường, có thể tạo conditional breakpoint (chỉ trigger khi condition truthy). `console.log()` cũng là công cụ logging hiệu quả để debug mà không cần dùng debugger.

## Điểm chính

- Sources panel: File Navigator + Code Editor + Debugging pane
- Breakpoint: click vào số dòng hoặc dùng `debugger` statement
- Conditional breakpoint: right-click số dòng, chỉ trigger khi expression truthy
- Step (F9) đi vào function, Step over (F10) bỏ qua nội bộ function
- Step into (F11) khác Step ở chỗ theo dõi cả async calls
- Watch: theo dõi expression tùy chỉnh; Scope: xem local/global variables
- `console.log()` là phương pháp logging bổ sung cho breakpoint debugging

## Khái niệm liên quan

[[concepts/javascript-dev-environment|JavaScript Dev Environment]], [[topics/code-quality|Code Quality]]

## Ghi chú & trích dẫn đáng chú ý

> "There are three main ways to pause a script: A breakpoint, the debugger statements, an error (if dev tools are open and the button is on)."
