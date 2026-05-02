---
title: "The switch Statement"
type: source
tags: [javascript, switch, control-flow]
created: 2026-05-02
updated: 2026-05-02
---

# The switch Statement

**Loại**: tutorial  
**Tác giả**: javascript.info  
**Năm**: 2024  

## Tóm tắt

`switch` so sánh một giá trị với nhiều `case` bằng strict equality (`===`). Nếu không có `break`, thực thi tiếp tục "fall through" sang `case` kế tiếp — đây là tính năng cho phép grouping cases, nhưng cũng là nguồn bug nếu quên `break`.

## Điểm chính

- `switch(x)` so sánh `x` với mỗi `case` bằng `===` (strict, không ép kiểu)
- Thiếu `break` → fall-through: code tiếp tục chạy sang các `case` tiếp theo
- `default` — chạy khi không có `case` nào match
- Grouping cases: để nhiều `case` liên tiếp không có `break` dùng chung một block code
- Kiểu dữ liệu phải match: `case "3":` khác `case 3:`

## Khái niệm liên quan

[[concepts/control-flow|Control Flow]]
