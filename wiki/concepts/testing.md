---
title: "Testing"
type: concept
tags: [javascript, testing, bdd, mocha, chai]
sources: [automated-testing-mocha]
created: 2026-05-02
updated: 2026-05-02
---

# Testing

## Tổng quan

Automated testing là thực hành viết test riêng biệt với code, chạy tự động để kiểm tra tính đúng đắn. Khác với manual testing (dễ bỏ sót), automated tests đảm bảo mọi use case đều được kiểm tra sau mỗi thay đổi.

## BDD (Behavior Driven Development)

BDD kết hợp 3 yếu tố trong cùng spec file:
- **Tests**: đảm bảo code hoạt động đúng
- **Documentation**: tiêu đề `describe` và `it` mô tả chức năng
- **Examples**: tests là working examples cách sử dụng function

## Cấu trúc spec

```javascript
describe("functionName", function() {
  it("use case description", function() {
    assert.equal(actual, expected);
  });
});
```

- `describe()` — nhóm chức năng
- `it()` — use case cụ thể, nên chỉ test 1 thứ
- `assert.*` — kiểm tra kết quả

## Testing stack phổ biến

| Tool | Vai trò |
|------|---------|
| Mocha | Framework: `describe`, `it`, test runner |
| Chai | Assertions: `assert.equal`, `assert.isNaN`, `assert.isTrue` |
| Sinon | Spies, stubs, mocks |

## Lifecycle hooks

- `before()` / `after()` — chạy trước/sau tất cả tests
- `beforeEach()` / `afterEach()` — chạy trước/sau mỗi `it`

## Nguồn

- [[sources/automated-testing-mocha|Automated Testing with Mocha]]

## Liên quan

- [[topics/code-quality|Code Quality]]
- [[concepts/javascript-functions|JavaScript Functions]]
