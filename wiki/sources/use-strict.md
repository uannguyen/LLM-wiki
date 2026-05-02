---
title: "The Modern Mode, use strict"
type: source
tags: [javascript, use-strict, strict-mode, es5]
created: 2026-05-02
updated: 2026-05-02
---

# The Modern Mode, use strict

**Loại**: tutorial  
**Tác giả**: javascript.info  
**Năm**: 2024  

## Tóm tắt

ES5 (2009) thêm tính năng mới nhưng để đảm bảo backward compatibility, các tính năng cũ vẫn mặc định hoạt động. Directive `"use strict"` bật chế độ hiện đại, thay đổi hành vi của một số cấu trúc cũ và bật thêm các lỗi cần thiết.

`"use strict"` phải đứng đầu script hoặc đầu function. Không có cách tắt sau khi đã bật. Các tính năng hiện đại như `class` và `module` tự động bật strict mode.

## Điểm chính

- `"use strict"` hoặc `'use strict'` phải là câu lệnh đầu tiên (chỉ comments được đặt trước)
- Áp dụng cho toàn bộ script hoặc chỉ một function nếu đặt trong function
- Một khi vào strict mode, không thể quay lại — không có `"no use strict"`
- Class và module tự động dùng strict mode

## Khái niệm liên quan

[[concepts/use-strict|Strict Mode]]

## Ghi chú & trích dẫn đáng chú ý

> "Once we enter strict mode, there's no going back."
