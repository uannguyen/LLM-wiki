---
title: "Garbage Collection"
type: source
tags: [javascript, memory, garbage-collection]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Garbage Collection

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024

## Tóm tắt

JavaScript tự động quản lý bộ nhớ qua garbage collection. Khái niệm cốt lõi là *reachability*: một value "reachable" nếu có thể truy cập được từ roots (global variables, current call stack). Garbage collector loại bỏ những object không reachable.

Thuật toán chính là **mark-and-sweep**: bắt đầu từ roots, đánh dấu tất cả objects reachable, sau đó loại bỏ những gì không được đánh dấu. V8 engine tối ưu hóa bằng incremental collection, idle-time collection và generational collection (chia objects thành "young" và "old" generations).

Một "island" (nhóm objects liên kết với nhau) có thể trở nên unreachable nếu không có reference nào từ root đến island đó, dù các objects trong island vẫn tham chiếu lẫn nhau.

## Điểm chính

- Reachability = có thể truy cập từ roots (global, call stack)
- Mark-and-sweep: đánh dấu reachable → sweep unreachable
- Outgoing references từ object không ảnh hưởng; chỉ incoming references mới giữ object "alive"
- Cả một "island" objects có thể bị collect nếu không reachable từ root
- V8 tối ưu: generational GC, incremental marking, idle-time GC

## Khái niệm liên quan

[[concepts/garbage-collection|Garbage Collection]]

## Ghi chú & trích dẫn đáng chú ý

> "The main concept of memory management in JavaScript is reachability."
