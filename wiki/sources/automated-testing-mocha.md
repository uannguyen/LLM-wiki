---
title: "Automated Testing with Mocha"
type: source
tags: [javascript, testing, mocha, chai, bdd]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Automated Testing with Mocha

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/testing-mocha

## Tóm tắt

Bài viết giới thiệu Behavior Driven Development (BDD) và automated testing với Mocha, Chai, Sinon. BDD kết hợp 3 yếu tố: tests + documentation + examples trong cùng một spec. Một spec gồm `describe()` (nhóm chức năng), `it()` (use case cụ thể), và `assert.*` (kiểm tra kết quả).

Development flow theo BDD: viết spec trước → implement tối thiểu → chạy test → thêm use cases → sửa implementation → lặp lại. Mỗi `it` block nên chỉ test 1 thứ. Nested `describe` giúp tổ chức test thành nhóm. `before/after` chạy trước/sau toàn bộ test, `beforeEach/afterEach` chạy trước/sau mỗi `it`. Chai cung cấp nhiều assertion: `assert.equal`, `assert.strictEqual`, `assert.isNaN`, `assert.isTrue`...

## Điểm chính

- BDD = tests + documentation + examples trong cùng spec
- `describe()` nhóm chức năng; `it()` mô tả use case cụ thể
- Nguyên tắc: mỗi `it` chỉ test 1 thứ
- Flow: spec trước → implement → test → thêm cases → lặp lại
- Libraries: Mocha (framework), Chai (assertions), Sinon (spies/mocks)
- Nested `describe` cho test subgroups
- `before/after` và `beforeEach/afterEach` cho setup/teardown
- Assertions: `assert.equal`, `assert.strictEqual`, `assert.isNaN`, `assert.isTrue`
- Well-tested code có architecture tốt hơn (testable = modular)

## Khái niệm liên quan

[[concepts/testing|Testing]], [[topics/code-quality|Code Quality]]

## Ghi chú & trích dẫn đáng chú ý

> "BDD is three things in one: tests AND documentation AND examples."

> "To write tests, the code should be organized in such a way that every function has a clearly described task, well-defined input and output. That means a good architecture from the beginning."
