---
title: "Recursion and Stack"
type: source
tags: [javascript, recursion, call-stack, linked-list, data-structures]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Recursion and Stack

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/recursion

## Tóm tắt

Recursion là pattern trong đó function gọi chính nó. Mỗi recursive function có **base case** (điều kiện dừng) và **recursive step** (gọi lại với input đơn giản hơn). Khi function gọi nested call, execution context hiện tại được push vào **execution context stack**, nested call thực thi, rồi context cũ được pop ra.

Recursion depth bị giới hạn bởi engine (~10,000). Mỗi level tiêu thụ memory cho context. **Loop thường hiệu quả hơn về memory**, nhưng recursion cho code ngắn và dễ hiểu hơn. Recursive traversal phù hợp với nested structures (company departments, HTML tree). **Linked list** là recursive data structure: `{value, next → list | null}` — fast insert/delete O(1) ở đầu, nhưng random access O(n).

## Điểm chính

- Base case: điều kiện dừng recursion
- Recursive step: gọi lại với input đơn giản hơn
- Execution context stack: lưu trữ state khi nested call
- Recursion depth limit: ~10,000 (engine-dependent)
- Loop > recursion về memory; recursion > loop về readability
- Recursive traversal: duyệt cây/nested objects tự nhiên
- Linked list: `{value, next}` — O(1) insert/delete, O(n) access
- Any recursion có thể rewrite thành loop (nhưng đôi khi rất phức tạp)

## Khái niệm liên quan

[[concepts/execution-context|Execution Context]], [[concepts/javascript-functions|JavaScript Functions]]
