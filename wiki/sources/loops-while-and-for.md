---
title: "Loops: while and for"
type: source
tags: [javascript, loops, while, for, break, continue, labels]
created: 2026-05-02
updated: 2026-05-02
---

# Loops: while and for

**Loại**: tutorial  
**Tác giả**: javascript.info  
**Năm**: 2024  

## Tóm tắt

Ba loại loop trong JS: `while` (kiểm tra trước), `do...while` (kiểm tra sau), `for` (khởi tạo + điều kiện + bước). `break` thoát khỏi loop; `continue` bỏ qua iteration hiện tại. Labels cho phép `break`/`continue` thoát khỏi nested loops — label đặt trước vòng lặp ngoài.

## Điểm chính

- `while (condition) { ... }` — điều kiện kiểm tra trước mỗi iteration
- `do { ... } while (condition)` — body chạy ít nhất một lần
- `for (init; condition; step) { ... }` — có thể bỏ bất kỳ phần nào (infinite: `for(;;)`)
- `break` — thoát vòng lặp ngay lập tức
- `continue` — bỏ qua phần còn lại của iteration, chuyển sang iteration tiếp theo
- Labels: `outer: for(...)` + `break outer` để thoát vòng lặp ngoài từ vòng lặp trong
- Labels không cho phép nhảy đến vị trí tùy ý — chỉ với `break`/`continue` từ bên trong vòng lặp đó

## Khái niệm liên quan

[[concepts/control-flow|Control Flow]]

## Ghi chú & trích dẫn đáng chú ý

> "A label is the only way for break/continue to escape a nested loop to go to an outer one."
