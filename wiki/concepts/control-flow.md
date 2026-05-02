---
title: "Control Flow"
type: concept
tags: [javascript, control-flow, if-else, switch, loops, while, for, break, continue]
sources: [conditional-branching, switch-statement, loops-while-and-for]
created: 2026-05-02
updated: 2026-05-02
---

# Control Flow

## Conditional: if / else if / else

```javascript
if (score >= 90) {
  grade = "A";
} else if (score >= 70) {
  grade = "B";
} else {
  grade = "C";
}
```

Điều kiện chuyển về boolean — xem [[concepts/type-coercion|Type Coercion]] để biết falsy values.

### Ternary operator

```javascript
let result = condition ? valueIfTrue : valueIfFalse;
```

Dùng cho **expressions** (gán giá trị), không dùng cho side effects.

## Switch

```javascript
switch (value) {
  case 1:
    // ...
    break;
  case 2:
  case 3:        // grouping — cùng xử lý
    // ...
    break;
  default:
    // ...
}
```

- So sánh bằng `===` (strict, không ép kiểu)
- Thiếu `break` → **fall-through** sang case kế tiếp (thường là bug)

## Loops

### while

```javascript
while (condition) {
  // kiểm tra trước, có thể không chạy lần nào
}

do {
  // kiểm tra sau, chạy ít nhất 1 lần
} while (condition);
```

### for

```javascript
for (let i = 0; i < 10; i++) {
  // init; condition; step — tất cả đều optional
}
```

Infinite loop: `while (true)` hoặc `for (;;)`

### break / continue

```javascript
break;    // thoát khỏi loop ngay
continue; // bỏ qua iteration hiện tại
```

### Labels cho nested loops

```javascript
outer: for (let i = 0; i < 3; i++) {
  for (let j = 0; j < 3; j++) {
    if (condition) break outer; // thoát cả 2 vòng
  }
}
```

## Liên quan

[[sources/conditional-branching|Conditional Branching]] · [[sources/switch-statement|Switch Statement]] · [[sources/loops-while-and-for|Loops]] · [[topics/javascript-fundamentals|JavaScript Fundamentals]]
