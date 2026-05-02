---
title: "Regular Expressions"
type: concept
tags: [javascript, regexp]
sources: [patterns-and-flags, character-classes, anchors-string-start-and-end, multiline-mode-of-anchors-flag-m, word-boundary-b, escaping-special-characters, sets-and-ranges, regexp-quantifiers, greedy-and-lazy-quantifiers, capturing-groups, backreferences-in-pattern-n-and-kname, alternation-or, lookahead-and-lookbehind, catastrophic-backtracking, sticky-flag-y-searching-at-position, regexp-unicode, methods-of-regexp-and-string]
created: 2026-05-02
updated: 2026-05-02
---

# Regular Expressions

Regular expressions (regexp) là patterns để tìm kiếm và thay thế trong strings. JavaScript có built-in support qua class `RegExp` và methods trên `String`.

## Cú pháp tạo

```javascript
/pattern/flags      // literal (static)
new RegExp(str, flags)  // dynamic pattern
```

## Flags

| Flag | Ý nghĩa |
|------|---------|
| `i` | case-insensitive |
| `g` | tìm tất cả matches |
| `m` | multiline — `^`/`$` khớp đầu/cuối dòng |
| `s` | dotAll — `.` khớp cả newline |
| `u` | Unicode đầy đủ, `\p{...}` enabled |
| `y` | sticky — match tại đúng vị trí `lastIndex` |

## Character Classes

- `\d` = digit; `\w` = word char `[a-zA-Z0-9_]`; `\s` = whitespace
- Uppercase inverse: `\D`, `\W`, `\S`
- `.` = bất kỳ ký tự (trừ newline); `.` với flag `s` = kể cả newline

## Anchors & Boundaries

- `^` đầu string/dòng; `$` cuối string/dòng
- `\b` word boundary (zero-width)
- Multiline: flag `m` thay đổi `^`/`$`

## Sets, Ranges, Escaping

- `[abc]` set; `[a-z]` range; `[^abc]` excluding range
- Ký tự đặc biệt cần escape: `. * + ? ^ $ { } [ ] | ( ) \`

## Quantifiers

| Pattern | Ý nghĩa |
|---------|---------|
| `{n}` | chính xác n lần |
| `{n,m}` | n đến m lần |
| `+` | 1 hoặc nhiều |
| `*` | 0 hoặc nhiều |
| `?` | 0 hoặc 1 |
| `+?`/`*?` | lazy (match ít nhất) |

## Groups & Alternation

- `(abc)` capturing group; `(?:abc)` non-capturing; `(?<name>abc)` named
- `\1`, `\2` backreferences trong pattern; `$1`, `$2` trong replacement
- `a|b` alternation (OR)

## Lookaround (Zero-width)

- `X(?=Y)` lookahead: X nếu theo sau Y
- `X(?!Y)` negative lookahead
- `(?<=Y)X` lookbehind; `(?<!Y)X` negative lookbehind

## Catastrophic Backtracking

Nested quantifiers như `(a+)+` có thể gây O(2^n) với failing input → ReDoS vulnerability. Tránh overlapping alternatives và nested quantifiers trên user input.

## Methods

- `str.match(re)`: no `g` → first match+groups; `g` → all matches (no groups)
- `str.matchAll(re/g)` → iterable, đầy đủ groups
- `str.replace(re, str|func)`, `str.replaceAll()`, `str.search()`, `str.split(re)`
- `regexp.exec(str)`, `regexp.test(str)`

## Nguồn

[[sources/patterns-and-flags|Patterns and Flags]], [[sources/character-classes|Character Classes]], [[sources/sets-and-ranges|Sets and Ranges]], [[sources/regexp-quantifiers|Quantifiers]], [[sources/greedy-and-lazy-quantifiers|Greedy and Lazy]], [[sources/capturing-groups|Capturing Groups]], [[sources/lookahead-and-lookbehind|Lookahead/Lookbehind]], [[sources/catastrophic-backtracking|Catastrophic Backtracking]], [[sources/methods-of-regexp-and-string|RegExp Methods]], [[sources/regexp-unicode|Regexp Unicode]]
