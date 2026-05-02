---
title: "Multiline Mode of Anchors ^ $, Flag m"
type: source
tags: [javascript, regexp]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Multiline Mode of Anchors ^ $, Flag m

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2023
**Link gốc**: https://javascript.info/regexp-multiline-mode

## Tóm tắt

Flag `m` (multiline) thay đổi hành vi của anchor `^` và `$`: thay vì khớp đầu/cuối toàn bộ string, chúng khớp đầu/cuối mỗi dòng (phân cách bởi `\n`).

Điều này hữu ích khi làm việc với multi-line text, ví dụ tìm tất cả các số đứng đầu dòng. Lưu ý: flag `m` chỉ ảnh hưởng `^` và `$`, không ảnh hưởng `.` (cần flag `s` cho việc đó).

## Điểm chính

- Flag `m` → `^` khớp đầu mỗi dòng, `$` khớp cuối mỗi dòng
- Không có flag `m`: `^` chỉ khớp start of string, `$` chỉ khớp end of string
- `/^\d+/gm` tìm tất cả số đứng đầu dòng trong multi-line string
- Flag `m` không làm `.` khớp newline — cần flag `s` riêng cho việc đó

## Khái niệm liên quan

[[concepts/regexp|Regular Expressions]], [[sources/anchors-string-start-and-end|Anchors]]
