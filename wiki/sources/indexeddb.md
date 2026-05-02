---
title: "IndexedDB"
type: source
tags: [javascript, storage, indexeddb]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# IndexedDB

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2023
**Link gốc**: https://javascript.info/indexeddb

## Tóm tắt

IndexedDB là database phía browser, mạnh hơn nhiều so với localStorage: hỗ trợ transactions, indexes, key range queries, lưu objects/binary, dung lượng lớn. Hướng đến offline apps kết hợp với Service Workers.

API dựa trên events (không phải Promise-based), nên thường dùng wrapper như `idb` library. Schema versioning qua `upgradeneeded` event — tăng version number khi thay đổi structure.

## Điểm chính

- `indexedDB.open(name, version)` → `openRequest` → listen `success`/`error`/`upgradeneeded`
- `upgradeneeded`: tạo/sửa object stores và indexes — chạy khi version tăng
- `db.transaction(['store'], 'readwrite').objectStore('store')` — transaction pattern
- `store.add(obj)` / `store.put(obj)` / `store.delete(key)` / `store.get(key)`
- Indexes: tìm kiếm theo field không phải key chính
- Key range: `IDBKeyRange.bound(lower, upper)` — range queries
- Dùng `idb` library cho Promise-based API tiện hơn native events

## Khái niệm liên quan

[[sources/localstorage-sessionstorage|LocalStorage, sessionStorage]], [[sources/cookies-documentcookie|Cookies]]
