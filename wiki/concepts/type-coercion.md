---
title: "Type Coercion"
type: concept
tags: [javascript, type-coercion, implicit-conversion, truthy, falsy, equality]
sources: [data-types, comparisons, basic-operators-maths, logical-operators, conditional-branching]
created: 2026-05-02
updated: 2026-05-02
---

# Type Coercion

Type coercion là quá trình JS tự động chuyển đổi kiểu dữ liệu trong các phép toán. Đây là nguồn gốc của nhiều gotchas phổ biến nhất trong JavaScript.

## Truthy và Falsy

Các giá trị **falsy** (bị coi là `false` trong boolean context):
- `false`, `0`, `0n`, `""`, `''`, ` `` `, `null`, `undefined`, `NaN`

Mọi thứ khác là **truthy** — bao gồm `"0"`, `[]`, `{}`.

## Numeric Conversion

Xảy ra trong phép toán số học (trừ `+` khi có string):

```javascript
"6" / "2"    // 3 — cả hai convert sang number
true + 1     // 2 (true → 1)
false + 1    // 1 (false → 0)
null + 1     // 1 (null → 0)
undefined + 1 // NaN (undefined → NaN)
```

## String Conversion với binary `+`

Nếu **bất kỳ** operand nào là string, operand còn lại cũng convert sang string:

```javascript
"1" + 2      // "12"
2 + "1"      // "21"
2 + 2 + "1"  // "41" (left-to-right: 4, rồi "41")
"1" + 2 + 2  // "122"
```

## Loose vs Strict Equality

```javascript
// == với ép kiểu
0 == false      // true
"" == false     // true
null == undefined // true
null == 0       // false (null chỉ == undefined)

// === không ép kiểu
0 === false     // false
null === undefined // false
```

## Comparison với null/undefined

```javascript
null > 0   // false  (null → 0, nhưng...)
null == 0  // false  (== không ép kiểu null)
null >= 0  // true   (null → 0 trong so sánh số học)
// → Inconsistent! Tránh dùng >/< với giá trị có thể null

undefined > 0   // false (undefined → NaN)
undefined < 0   // false
undefined == 0  // false
```

## || và && với non-boolean

`||` và `&&` trả về **giá trị gốc**, không phải boolean:

```javascript
1 || 0          // 1  (truthy đầu tiên)
null || "hello" // "hello"
0 || false || "x" // "x"

1 && 2          // 2  (falsy đầu tiên, hoặc cuối nếu không có falsy)
null && "hello" // null
```

## ?? vs ||

```javascript
0 ?? "default"  // 0  (0 không phải null/undefined)
0 || "default"  // "default" (0 là falsy)
```

## Liên quan

[[concepts/javascript-data-types|JavaScript Data Types]] · [[concepts/javascript-operators|JavaScript Operators]] · [[sources/comparisons|Comparisons]] · [[topics/javascript-fundamentals|JavaScript Fundamentals]]
