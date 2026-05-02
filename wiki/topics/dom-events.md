---
title: "DOM Events"
type: topic
tags: [javascript, events, bubbling, delegation, mouse, keyboard, pointer]
sources: [introduction-to-browser-events, bubbling-and-capturing, event-delegation, browser-default-actions, dispatching-custom-events, mouse-events, moving-the-mouse-mouseoverout-mouseenterleave, dragndrop-with-mouse-events, pointer-events, keyboard-keydown-and-keyup, scrolling, the-clickjacking-attack]
created: 2026-05-02
updated: 2026-05-02
---

# DOM Events

Tổng hợp về hệ thống events trong browser.

## Event Basics

addEventListener, event object, handleEvent. Xem: [[sources/introduction-to-browser-events|Browser Events]].

## Propagation

Bubbling, capturing, stopPropagation. Xem: [[sources/bubbling-and-capturing|Bubbling and Capturing]].

## Delegation & Default Actions

Event delegation pattern, preventDefault, passive. Xem: [[sources/event-delegation|Event Delegation]], [[sources/browser-default-actions|Browser Default Actions]].

## Custom Events

CustomEvent, dispatchEvent, detail. Xem: [[sources/dispatching-custom-events|Dispatching Custom Events]].

## Mouse & Pointer

click/mousedown/mouseup, mouseover/enter, drag'n'drop, pointer events. Xem: [[sources/mouse-events|Mouse Events]], [[sources/moving-the-mouse-mouseoverout-mouseenterleave|Moving Mouse]], [[sources/dragndrop-with-mouse-events|Drag'n'Drop]], [[sources/pointer-events|Pointer Events]].

## Keyboard & Scroll

keydown/keyup, key vs code, scroll event. Xem: [[sources/keyboard-keydown-and-keyup|Keyboard]], [[sources/scrolling|Scrolling]].

## Security

Clickjacking attack, X-Frame-Options. Xem: [[sources/the-clickjacking-attack|Clickjacking]].
