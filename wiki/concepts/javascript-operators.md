---
title: "JavaScript Operators"
type: concept
tags: [javascript, operators, arithmetic, logical, nullish, comparison, bitwise]
sources: [basic-operators-maths, comparisons, logical-operators, nullish-coalescing-operator]
created: 2026-05-02
updated: 2026-05-02
---

# JavaScript Operators

## Arithmetic Operators

| Operator | Mô tả | Lưu ý |
|----------|-------|-------|
| `+` | Cộng / string concatenation | String + bất kỳ = string |
| `-`, `*`, `/` | Trừ, nhân, chia | Convert operands sang number |
| `%` | Remainder (phần dư) | `7 % 3 === 1` |
| `**` | Exponentiation | `2 ** 10 === 1024` |
| `++` / `--` | Increment / decrement | Prefix vs postfix (xem bên dưới) |

### Prefix vs Postfix

```javascript
let a = 1;
let b = ++a; // a = 2, b = 2 (giá trị sau thay đổi)
let c = a++; // a = 3, c = 2 (giá trị trước thay đổi)
```

### Unary `+`

```javascript
+"3"   // 3  (convert string sang number)
+true  // 1
+null  // 0
+""    // 0
```

## Comparison Operators

| Operator | Mô tả |
|----------|-------|
| `==` | Loose equality (có ép kiểu) |
| `===` | Strict equality (không ép kiểu) |
| `!=` | Loose inequality |
| `!==` | Strict inequality |
| `>`, `<`, `>=`, `<=` | So sánh số (hoặc lexicographic với string) |

**Luôn dùng `===` và `!==`** trừ khi cần check `null == undefined`.

## Logical Operators

| Operator | Trả về |
|----------|--------|
| `\|\|` | Truthy đầu tiên, hoặc giá trị cuối |
| `&&` | Falsy đầu tiên, hoặc giá trị cuối |
| `!` | Boolean inverse |
| `??` | Vế phải nếu vế trái là `null`/`undefined` |

## Assignment Operators

`=`, `+=`, `-=`, `*=`, `/=`, `%=`, `**=`, `&&=`, `||=`, `??=`

## Operator Precedence (cao → thấp)

1. Unary `+`, `-`, `!`, `++`, `--`
2. `**`
3. `*`, `/`, `%`
4. `+`, `-`
5. `<`, `>`, `<=`, `>=`
6. `==`, `!=`, `===`, `!==`
7. `&&`
8. `||`, `??`
9. `?:` (ternary)
10. `=`, `+=`, ... (assignments)

## Liên quan

[[concepts/type-coercion|Type Coercion]] · [[sources/basic-operators-maths|Basic Operators, Maths]] · [[sources/comparisons|Comparisons]] · [[sources/logical-operators|Logical Operators]] · [[sources/nullish-coalescing-operator|Nullish Coalescing Operator]]
