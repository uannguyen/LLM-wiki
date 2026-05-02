---
title: "Mutation Observer"
type: source
tags: [javascript, dom, MutationObserver, monitoring, changes]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Mutation Observer

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/mutation-observer

## Tóm tắt

`MutationObserver` theo dõi DOM changes. `observer.observe(node, config)` với config: `childList`, `subtree`, `attributes`, `characterData`, etc. Callback nhận `MutationRecord[]`: `type`, `target`, `addedNodes`, `removedNodes`, `oldValue`. Use cases: auto-highlight code snippets khi DOM thay đổi, track third-party modifications. `observer.disconnect()` dừng. `observer.takeRecords()` lấy pending records. Sử dụng microtasks internally.

## Điểm chính

- `new MutationObserver(callback)` → `observe(node, config)`
- Config: `childList`, `subtree`, `attributes`, `characterData`
- `MutationRecord`: `type`, `target`, `addedNodes`, `removedNodes`
- `disconnect()` — dừng observing
- `takeRecords()` — lấy pending, chưa-processed records
- Internal: batches mutations, delivers via microtask
- Use case: auto-process dynamically added content

## Khái niệm liên quan

[[sources/dom-tree|DOM Tree]], [[sources/modifying-the-document|Modifying the Document]]
