---
title: "Dispatching Custom Events"
type: source
tags: [javascript, events, CustomEvent, dispatchEvent]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Dispatching Custom Events

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/dispatch-events

## Tóm tắt

Tạo events: `new Event(type, {bubbles, cancelable})`. Built-in event constructors: `MouseEvent`, `KeyboardEvent`, `FocusEvent`... Custom data: `new CustomEvent(type, {detail: data})`. Dispatch: `elem.dispatchEvent(event)`. Dispatched events = synchronous (handler chạy ngay). `event.isTrusted` — true cho browser events, false cho script-generated. Custom events phải set `bubbles: true` để bubble.

## Điểm chính

- `new Event(type, options)` — tạo event; `dispatchEvent(event)` — fire
- `CustomEvent` — cho custom data trong `detail` property
- `bubbles: true` — enable bubbling (default false)
- `cancelable: true` — cho phép `preventDefault()`
- `dispatchEvent` = synchronous execution
- `event.isTrusted` — true = browser, false = script
- Built-in constructors: `MouseEvent({clientX, clientY})`, etc.

## Khái niệm liên quan

[[sources/introduction-to-browser-events|Browser Events]], [[sources/bubbling-and-capturing|Bubbling and Capturing]]
