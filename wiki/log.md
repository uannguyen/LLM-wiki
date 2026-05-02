# Wiki Log

Lịch sử hoạt động theo thứ tự thời gian (append-only). Mỗi entry bắt đầu bằng `## [YYYY-MM-DD]`.

Lọc nhanh bằng: `grep "^## \[" wiki/log.md | tail -10`

---

## [2026-05-02] ingest | raw/javascript/ (49 nguồn — RegExp, Networking, Binary, Storage, Web Components, Animation)

- **Group 14 — RegExp (18 sources)**: patterns-and-flags, character-classes, anchors, multiline-flag-m, word-boundary-b, escaping, sets-and-ranges, quantifiers, greedy-and-lazy, capturing-groups, backreferences, alternation-or, lookahead-lookbehind, catastrophic-backtracking, sticky-flag-y, regexp-unicode, unicode-string-internals, methods-of-regexp-and-string
- **Group 15 — Networking/Fetch (9 sources)**: fetch, fetch-api, fetch-abort, fetch-cross-origin-requests, fetch-download-progress, xmlhttprequest, websocket, url-objects, formdata
- **Group 16 — Binary Data (4 sources)**: arraybuffer-binary-arrays, blob, file-and-filereader, textdecoder-and-textencoder
- **Group 17 — Storage (3 sources)**: cookies-documentcookie, localstorage-sessionstorage, indexeddb
- **Group 18 — Real-time & Cross-window (5 sources)**: long-polling, server-sent-events, cross-window-communication, resumable-file-upload, popups-and-window-methods
- **Group 19 — Web Components (6 sources)**: shadow-dom, custom-elements, template-element, shadow-dom-slots-composition, shadow-dom-styling, shadow-dom-and-events
- **Group 20 — Animation (3 sources)**: bezier-curve, css-animations, javascript-animations
- **Group 21 — Misc (4 sources)**: selection-and-range, scheduling-settimeout-and-setinterval, arrow-functions-revisited, error-handling-trycatch
- **4 concepts mới**: regexp, networking, browser-storage, web-components
- **4 topics mới**: regexp, networking, web-components, animation
- **~230 trang wiki** tổng cộng — **raw/javascript/ đã ingest hoàn toàn (175/175 files)**

## [2026-05-02] ingest | raw/javascript/ (31 nguồn — DOM, Events, Forms, Page Lifecycle)

- **Group 10 — DOM Document (11 sources)**: from-the-orbital-height, dom-tree, walking-the-dom, searching-getelement-queryselector, node-properties-type-tag-contents, attributes-and-properties, modifying-the-document, styles-and-classes, element-size-and-scrolling, window-sizes-and-scrolling, coordinates
- **Group 11 — DOM Events (12 sources)**: introduction-to-browser-events, bubbling-and-capturing, event-delegation, browser-default-actions, dispatching-custom-events, mouse-events, moving-the-mouse, dragndrop, pointer-events, keyboard, scrolling, clickjacking
- **Group 12 — Forms (4 sources)**: form-properties-and-methods, focusing-focusblur, events-change-input-cut-copy-paste, forms-event-and-method-submit
- **Group 13 — Page Lifecycle (4 sources)**: page-domcontentloaded, scripts-async-defer, resource-loading-onload-and-onerror, mutation-observer
- **4 topics mới**: dom-document, dom-events, forms, page-lifecycle
- **~150 trang wiki** tổng cộng — Phase 2 hoàn thành

## [2026-05-02] ingest | raw/javascript/ (16 nguồn — Error Handling, Promises, Generators, Modules, Misc)

- **Group 5 — Error Handling (2 sources)**: error-handling-with-promises (error-handling-try-catch + custom-errors đã có)
- **Group 6 — Promises & Async (5 sources)**: promise-api, asyncawait, microtasks, event-loop-microtasks-macrotasks, promisification (promise, promises-chaining, introduction-callbacks đã có)
- **Group 7 — Generators (2 sources)**: generators, async-iteration-and-generators
- **Group 8 — Modules (3 sources)**: modules-introduction, export-and-import, dynamic-imports
- **Group 9 — Misc (4 sources)**: interaction-alert-prompt-confirm, proxy-and-reflect, eval-run-a-code-string, private-and-protected, extending-built-in-classes
- **5 topics mới**: error-handling, promises-async, generators-iterators, modules, misc-language
- **~110 trang wiki** tổng cộng — Phase 1 hoàn thành

## [2026-05-02] ingest | raw/javascript/ (26 nguồn — Code Quality, Data Types, Functions, OOP)

- **Group 1 — Code Quality (6 sources)**: debugging-in-the-browser, coding-style, comments, ninja-code, automated-testing-mocha, polyfills-and-transpilers
- **Group 2 — Data Types (8 sources)**: methods-of-primitives, type-conversions, iterables, destructuring-assignment, date-and-time, json-methods, bigint, weakref-and-finalizationregistry
- **Group 3 — Functions (6 sources)**: recursion-and-stack, rest-parameters-and-spread-syntax, currying, function-binding, reference-type, decorators-and-forwarding
- **Group 4 — OOP (6 sources)**: class-basic-syntax, class-inheritance, static-properties-and-methods, class-checking-instanceof, mixins, prototypal-inheritance (đã có)
- **1 concept mới**: testing
- **4 topics mới**: code-quality, data-types, functions-advanced, oop
- **~90 trang wiki** tổng cộng

## [2026-05-02] ingest | raw/javascript/ (16 nguồn — javascript.info fundamentals series)

- **16 sources**: Hello world, Code structure, use strict, Variables, Data types, Basic operators, Comparisons, Conditional branching, Logical operators, Nullish coalescing, Loops, Switch, Functions, Function expressions, Arrow functions, JavaScript specials
- **8 concepts mới**: automatic-semicolon-insertion, use-strict, javascript-variables, javascript-data-types, type-coercion, javascript-operators, control-flow, javascript-functions
- **1 topic mới**: javascript-fundamentals
- **34 trang wiki** tổng cộng

## [2026-05-02] ingest | raw/javascript (4 nguồn — javascript.info intro series)

- **4 sources**: An Introduction to JavaScript, Manuals and Specifications, Developer Console, Code Editors
- **4 concepts mới**: javascript-engine, ecmascript, transpilation, same-origin-policy
- **1 topic mới**: javascript-dev-environment
- **9 trang wiki** tổng cộng sau lần ingest đầu tiên

## [2026-05-02] init | Wiki khởi tạo

- Tạo cấu trúc thư mục: `raw/`, `raw/assets/`, `wiki/`, `wiki/concepts/`, `wiki/topics/`, `wiki/sources/`, `wiki/comparisons/`
- Tạo `CLAUDE.md` — schema và hướng dẫn vận hành
- Tạo `wiki/index.md`, `wiki/log.md`, `wiki/overview.md`
- Domain: nghiên cứu kỹ thuật lập trình
- Ngôn ngữ: raw tiếng Anh, wiki tiếng Việt (thuật ngữ kỹ thuật giữ tiếng Anh)
