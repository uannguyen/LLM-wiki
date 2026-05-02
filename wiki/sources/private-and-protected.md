---
title: "Private and Protected Properties and Methods"
type: source
tags: [javascript, class, private, protected, encapsulation]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Private and Protected Properties and Methods

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/private-protected-properties-methods

## Tóm tắt

**Protected**: convention `_propName` — no language enforcement, nhưng cộng đồng tôn trọng. Dùng getter/setter cho validation. Read-only: chỉ getter, không setter. **Private**: `#propName` — language-level, không accessible bên ngoài class kể cả subclasses. Private methods: `#method()`. Private không có trong prototype — per-instance.

## Điểm chính

- Protected: `_prop` convention + getter/setter
- Private: `#prop` — language enforcement, ES2022
- Private không inherited, không accessible từ ngoài
- Private methods: `#method()` — internal logic
- Read-only pattern: getter only, no setter

## Khái niệm liên quan

[[sources/class-basic-syntax|Class Basic Syntax]], [[sources/property-getters-setters|Property Getters and Setters]]
