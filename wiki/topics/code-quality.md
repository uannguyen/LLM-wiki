---
title: "Code Quality"
type: topic
tags: [javascript, code-quality, testing, linting, debugging]
sources: [debugging-in-the-browser, coding-style, comments, ninja-code, automated-testing-mocha, polyfills-and-transpilers]
created: 2026-05-02
updated: 2026-05-02
---

# Code Quality

Tổng hợp các thực hành và công cụ đảm bảo chất lượng code JavaScript.

## Debugging

Chrome DevTools là công cụ chính để debug JavaScript trong browser. Panel Sources cho phép đặt breakpoint, step through code, và theo dõi biến. Ba cách pause script: breakpoint (click số dòng), lệnh `debugger`, và auto-pause on error. Xem chi tiết: [[sources/debugging-in-the-browser|Debugging in the Browser]].

## Coding Style

Coding style nhất quán giúp code dễ đọc và giảm lỗi. Các quy tắc quan trọng: Egyptian braces, giới hạn line length (80-120), dùng spaces cho indentation, luôn dùng semicolons, giảm nesting bằng early return. ESLint là linter tự động phổ biến nhất. Style guides phổ biến: Google, Airbnb, StandardJS. Xem chi tiết: [[sources/coding-style|Coding Style]].

## Comments

Comment tốt giải thích *why* chứ không phải *what*. Code nên self-descriptive — nếu cần comment giải thích logic thì nên refactor code. Good comments: architecture overview, JSDoc, giải thích lý do chọn solution. Xem chi tiết: [[sources/comments|Comments]].

## Anti-patterns (Ninja Code)

Bài học ngược (satire): liệt kê các anti-patterns phổ biến — biến 1 chữ cái, tên trừu tượng vô nghĩa, prefix không nhất quán, shadow variables, side-effects ẩn. Xem chi tiết: [[sources/ninja-code|Ninja Code]].

## Automated Testing

BDD (Behavior Driven Development) kết hợp tests + documentation + examples. Stack phổ biến: Mocha (framework) + Chai (assertions) + Sinon (mocks). Nguyên tắc: mỗi test kiểm tra 1 thứ, viết spec trước implement. Xem chi tiết: [[sources/automated-testing-mocha|Automated Testing with Mocha]].

## Transpilers & Polyfills

Transpiler (Babel) dịch syntax mới sang cũ; Polyfill (core-js) bổ sung functions mới cho engine cũ. Cả hai tích hợp vào build system (webpack). Xem chi tiết: [[sources/polyfills-and-transpilers|Polyfills and Transpilers]].

## Khái niệm liên quan

- [[concepts/transpilation|Transpilation]] — chuyển đổi code sang phiên bản JS cũ hơn
- [[concepts/automatic-semicolon-insertion|ASI]] — gotcha quan trọng cần hiểu để coding style đúng
- [[concepts/testing|Testing]] — automated testing với BDD
- [[topics/javascript-dev-environment|JavaScript Dev Environment]] — tools và IDE
