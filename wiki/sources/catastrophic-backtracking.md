---
title: "Catastrophic Backtracking"
type: source
tags: [javascript, regexp, performance]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Catastrophic Backtracking

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2023
**Link gốc**: https://javascript.info/regexp-catastrophic-backtracking

## Tóm tắt

Catastrophic backtracking (hay ReDoS) xảy ra khi regexp engine thử quá nhiều combination khi không tìm được match, dẫn đến thời gian thực thi exponential. Pattern nguy hiểm điển hình: `(a+)+` trên input như `"aaaa!"` — engine thử 2^n cách phân chia.

Nguyên nhân: nested quantifiers `(\d+)*` hoặc overlapping alternatives. Cách phòng tránh: (1) rewrite pattern để loại bỏ ambiguity; (2) dùng lookahead atomic group workaround `(?=(a+))\1`; (3) dùng possessive quantifiers `a++` (không hỗ trợ natively trong JS nhưng có thể emulate).

## Điểm chính

- Pattern `(a+)+` trên failing input: O(2^n) — hang browser/server
- ReDoS (Regular Expression Denial of Service) là attack vector thực tế
- Nguy hiểm khi: nested quantifiers, overlapping alternatives, input do user cung cấp
- Fix 1: rewrite `(\w+\s?)*$` → dùng pattern không ambiguous
- Fix 2: lookahead trick để "atomic" group: `(?=(\w+))\1`
- Luôn test regexp với adversarial input trước khi deploy

## Khái niệm liên quan

[[concepts/regexp|Regular Expressions]], [[sources/greedy-and-lazy-quantifiers|Greedy and Lazy]], [[sources/lookahead-and-lookbehind|Lookahead]]

## Ghi chú & trích dẫn đáng chú ý

> "The root of the problem is that the regexp engine tries many combinations that are obviously wrong for a human."
