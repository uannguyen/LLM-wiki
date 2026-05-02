---
title: "WeakRef and FinalizationRegistry"
type: source
tags: [javascript, weakref, finalization-registry, memory, gc]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# WeakRef and FinalizationRegistry

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/weakref-finalizationregistry

## Tóm tắt

`WeakRef` tạo weak reference — không ngăn GC thu hồi object. Tạo bằng `new WeakRef(target)`, đọc bằng `deref()` (trả `undefined` nếu đã bị GC). Use case chính: caching (dùng `Map` với values là `WeakRef`), tracking DOM objects.

`FinalizationRegistry` đăng ký cleanup callbacks được gọi khi object bị GC xóa. Tạo bằng `new FinalizationRegistry(callback)`, đăng ký bằng `registry.register(target, heldValue, unregisterToken)`. Kết hợp với WeakRef cache để tự động dọn dead entries. Lưu ý: cleanup callback không đảm bảo được gọi (program exit, registry bị GC). Nên tránh dùng nếu không thật sự cần thiết.

## Điểm chính

- `WeakRef`: weak reference, không giữ object sống
- `deref()`: trả object hoặc `undefined` (đã bị GC)
- `FinalizationRegistry`: cleanup callback khi object bị GC
- `register(target, heldValue)`: đăng ký theo dõi
- Use case: weak cache (Map + WeakRef values + FinalizationRegistry dọn keys)
- Cleanup callback không guaranteed — đừng dùng cho critical logic
- Nên tránh nếu có thể; chỉ dùng khi tối ưu memory thật sự cần

## Khái niệm liên quan

[[concepts/garbage-collection|Garbage Collection]], [[concepts/javascript-data-types|JavaScript Data Types]]
