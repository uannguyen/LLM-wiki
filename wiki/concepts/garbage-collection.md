---
title: "Garbage Collection"
type: concept
tags: [javascript, memory-management, garbage-collection]
sources: [garbage-collection]
created: 2026-05-02
updated: 2026-05-02
---

# Garbage Collection

JavaScript quản lý bộ nhớ tự động qua garbage collection. Developer không cần manually allocate/free memory — engine tự làm.

## Reachability

Khái niệm cốt lõi: một value "reachable" nếu có thể truy cập từ **roots**:
- Global variables
- Call stack (local variables/params của executing functions)
- Closures đang active

Objects reachable từ roots (dù qua nhiều bước tham chiếu) được giữ lại. Không reachable → eligible for collection.

```javascript
let user = { name: "John" };
user = null;  // object { name: "John" } giờ không reachable → sẽ bị collect
```

## Mark-and-sweep

Thuật toán chuẩn:
1. **Mark**: bắt đầu từ roots, đánh dấu (mark) tất cả reachable objects đệ quy
2. **Sweep**: thu hồi bộ nhớ của những object không được đánh dấu

Key insight: **incoming references** giữ object alive. Outgoing references không quan trọng. Một "island" của objects liên kết nhau nhưng không có incoming reference từ root → toàn bộ island bị collect.

## V8 Optimizations

- **Generational GC**: chia heap thành "young generation" (objects mới, collect thường xuyên) và "old generation" (objects sống lâu, collect ít)
- **Incremental marking**: mark theo từng phần nhỏ thay vì dừng toàn bộ execution
- **Idle-time collection**: chạy GC lúc JS engine idle

## Thực hành

- Tránh giữ references không cần thiết trong closures hoặc global scope
- [[concepts/objects|WeakMap/WeakSet]] cho phép giữ references mà không prevent garbage collection
- Circular references không phải vấn đề với mark-and-sweep (khác reference counting)

## Liên quan

- [[concepts/objects|Objects]] — reference semantics
- [[sources/garbage-collection|Source: Garbage Collection]]
