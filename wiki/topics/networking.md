---
title: "Networking & Data trong JavaScript"
type: topic
tags: [javascript, network, storage, binary]
sources: [fetch, fetch-api, fetch-abort, fetch-cross-origin-requests, fetch-download-progress, xmlhttprequest, websocket, url-objects, formdata, arraybuffer-binary-arrays, blob, file-and-filereader, textdecoder-and-textencoder, cookies-documentcookie, localstorage-sessionstorage, indexeddb, long-polling, server-sent-events, cross-window-communication, resumable-file-upload, popups-and-window-methods]
created: 2026-05-02
updated: 2026-05-02
---

# Networking & Data trong JavaScript

Tổng hợp kiến thức về networking, binary data, và browser storage.

## HTTP Requests

- [[sources/fetch|Fetch]] — API hiện đại, Promise-based
- [[sources/fetch-api|Fetch API Options]] — mode, credentials, cache, integrity, keepalive
- [[sources/fetch-abort|Fetch Abort]] — AbortController
- [[sources/fetch-cross-origin-requests|CORS]] — preflight, credentials
- [[sources/fetch-download-progress|Download Progress]] — ReadableStream, response.body
- [[sources/xmlhttprequest|XMLHttpRequest]] — legacy, upload progress, old browsers
- [[sources/url-objects|URL Objects]] — URL parsing, searchParams
- [[sources/formdata|FormData]] — multipart/form-data upload

## Real-time

- [[sources/long-polling|Long Polling]] — simplest persistent connection
- [[sources/server-sent-events|Server-Sent Events]] — server→client streaming, auto-reconnect
- [[sources/websocket|WebSocket]] — bi-directional, wss://, real-time apps

## Binary Data

- [[sources/arraybuffer-binary-arrays|ArrayBuffer]] — raw binary, TypedArrays, DataView
- [[sources/blob|Blob]] — binary + MIME type, URL.createObjectURL
- [[sources/file-and-filereader|File and FileReader]] — user files, readAsDataURL
- [[sources/textdecoder-and-textencoder|TextDecoder/TextEncoder]] — binary ↔ string

## Browser Storage

- [[sources/cookies-documentcookie|Cookies]] — HTTP, httpOnly, samesite, 4KB
- [[sources/localstorage-sessionstorage|localStorage/sessionStorage]] — 5MB, no expiry
- [[sources/indexeddb|IndexedDB]] — database, transactions, offline apps

## Cross-window

- [[sources/cross-window-communication|Cross-Window Communication]] — postMessage, same-origin policy
- [[sources/popups-and-window-methods|Popups]] — window.open, OAuth flows
- [[sources/resumable-file-upload|Resumable Upload]] — XHR + file.slice

## Concepts

[[concepts/networking|Networking]], [[concepts/browser-storage|Browser Storage]], [[concepts/same-origin-policy|Same Origin Policy]]
