---
title: "Bubbling and Capturing"
type: source
tags: [javascript, events, bubbling, capturing, stopPropagation]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Bubbling and Capturing

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/bubbling-and-capturing

## Tóm tắt

Event propagation: 3 phases — **capturing** (window → target), **target**, **bubbling** (target → window). Hầu hết events bubble (trừ `focus`, `blur`). `event.target` = element gốc phát event; `event.currentTarget` (= `this`) = element handler đang chạy. `event.stopPropagation()` — dừng bubbling; `stopImmediatePropagation()` — dừng cả handlers khác trên cùng element. Capture: `addEventListener(event, handler, {capture: true})`.

## Điểm chính

- 3 phases: capturing → target → bubbling
- Hầu hết events bubble; `focus`/`blur` không bubble
- `event.target` = origin element; `currentTarget` = handler element
- `stopPropagation()` — dừng propagation
- `stopImmediatePropagation()` — dừng cả handlers trên cùng element
- Capture phase: `{capture: true}` hoặc `true` as 3rd arg
- Không nên `stopPropagation()` trừ khi thật cần thiết

## Khái niệm liên quan

[[sources/introduction-to-browser-events|Browser Events]], [[sources/event-delegation|Event Delegation]]
