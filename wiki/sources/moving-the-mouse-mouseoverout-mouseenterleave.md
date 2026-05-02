---
title: "Moving the Mouse: mouseover/out, mouseenter/leave"
type: source
tags: [javascript, events, mouseover, mouseout, mouseenter, mouseleave, relatedTarget]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Moving the Mouse: mouseover/out, mouseenter/leave

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/mousemove-mouseover-mouseout-mouseenter-mouseleave

## Tóm tắt

`mouseover/mouseout` — fire khi mouse enters/leaves element HOẶC child. `event.relatedTarget` — element vừa rời/vào. `mouseenter/mouseleave` — KHÔNG bubble, KHÔNG fire cho child transitions. Gotcha: fast mouse movement có thể skip intermediate elements. `mousemove` — fire thường xuyên nhưng không cho MỌI pixel. Delegation với `mouseover/mouseout` cần check `relatedTarget` cẩn thận.

## Điểm chính

- `mouseover/mouseout` — bubble, fire cho child transitions
- `mouseenter/mouseleave` — no bubble, ignore children
- `event.relatedTarget` — previous/next element (có thể `null`)
- Fast movement: có thể skip elements
- `mousemove` — không guaranteed mọi pixel
- Delegation: dùng `mouseover/out` (bubble), check `relatedTarget`

## Khái niệm liên quan

[[sources/mouse-events|Mouse Events]], [[sources/event-delegation|Event Delegation]]
