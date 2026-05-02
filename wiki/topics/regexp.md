---
title: "Regular Expressions trong JavaScript"
type: topic
tags: [javascript, regexp]
sources: [patterns-and-flags, character-classes, anchors-string-start-and-end, multiline-mode-of-anchors-flag-m, word-boundary-b, escaping-special-characters, sets-and-ranges, regexp-quantifiers, greedy-and-lazy-quantifiers, capturing-groups, backreferences-in-pattern-n-and-kname, alternation-or, lookahead-and-lookbehind, catastrophic-backtracking, sticky-flag-y-searching-at-position, regexp-unicode, methods-of-regexp-and-string, unicode-string-internals]
created: 2026-05-02
updated: 2026-05-02
---

# Regular Expressions trong JavaScript

Tổng hợp kiến thức về regular expressions từ cơ bản đến nâng cao.

## Foundations

- [[sources/patterns-and-flags|Patterns and Flags]] — syntax, 6 flags (`i`, `g`, `m`, `s`, `u`, `y`)
- [[sources/character-classes|Character Classes]] — `\d`, `\w`, `\s`, dot `.`
- [[sources/escaping-special-characters|Escaping]] — ký tự đặc biệt, double-escape trong `new RegExp`

## Anchors & Boundaries

- [[sources/anchors-string-start-and-end|Anchors]] — `^`, `$` zero-width
- [[sources/multiline-mode-of-anchors-flag-m|Multiline Mode]] — flag `m`
- [[sources/word-boundary-b|Word Boundary]] — `\b`, `\B`

## Sets & Quantifiers

- [[sources/sets-and-ranges|Sets and Ranges]] — `[abc]`, `[a-z]`, `[^abc]`
- [[sources/regexp-quantifiers|Quantifiers]] — `{n}`, `+`, `*`, `?`
- [[sources/greedy-and-lazy-quantifiers|Greedy and Lazy]] — default greedy, `?` suffix for lazy

## Groups & Advanced

- [[sources/capturing-groups|Capturing Groups]] — `()`, named `(?<n>)`, non-capturing `(?:)`
- [[sources/backreferences-in-pattern-n-and-kname|Backreferences]] — `\1`, `\k<name>` trong pattern
- [[sources/alternation-or|Alternation]] — `|`
- [[sources/lookahead-and-lookbehind|Lookaround]] — `(?=)`, `(?!)`, `(?<=)`, `(?<!)`

## Unicode

- [[sources/regexp-unicode|Regexp Unicode]] — flag `u`, `\p{Letter}`, `\p{sc=Han}`
- [[sources/unicode-string-internals|Unicode Internals]] — surrogate pairs, normalization

## Performance & Tools

- [[sources/catastrophic-backtracking|Catastrophic Backtracking]] — ReDoS, nested quantifiers nguy hiểm
- [[sources/sticky-flag-y-searching-at-position|Sticky Flag]] — flag `y` cho tokenizers
- [[sources/methods-of-regexp-and-string|RegExp Methods]] — `match`, `matchAll`, `exec`, `replace`

## Concept

[[concepts/regexp|Regular Expressions]]
