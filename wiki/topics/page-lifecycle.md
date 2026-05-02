---
title: "Page Lifecycle"
type: topic
tags: [javascript, page-lifecycle, loading, DOMContentLoaded, script-loading, mutation]
sources: [page-domcontentloaded-load-beforeunload-unload, scripts-async-defer, resource-loading-onload-and-onerror, mutation-observer]
created: 2026-05-02
updated: 2026-05-02
---

# Page Lifecycle

Tổng hợp về vòng đời trang web và loading strategy.

## Page Events

DOMContentLoaded → load → beforeunload/unload. readyState. Xem: [[sources/page-domcontentloaded-load-beforeunload-unload|Page Lifecycle Events]].

## Script Loading

defer vs async vs dynamic scripts. Xem: [[sources/scripts-async-defer|Scripts: async, defer]].

## Resource Loading

onload/onerror cho script, img, link. CORS. Xem: [[sources/resource-loading-onload-and-onerror|Resource Loading]].

## Mutation Observer

MutationObserver, observe config, auto-process DOM changes. Xem: [[sources/mutation-observer|Mutation Observer]].

## Khái niệm liên quan

- [[topics/dom-document|DOM Document]]
- [[topics/dom-events|DOM Events]]
