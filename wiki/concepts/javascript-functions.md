---
title: "JavaScript Functions"
type: concept
tags: [javascript, functions, hoisting, callbacks, arrow-functions, first-class, scope]
sources: [functions, function-expressions, arrow-functions-basics, javascript-specials]
created: 2026-05-02
updated: 2026-05-02
---

# JavaScript Functions

Functions trong JS là **first-class values** — có thể gán vào biến, truyền như argument, return từ function khác.

## 3 Cách Khai Báo

### 1. Function Declaration

```javascript
function greet(name) {
  return `Hello, ${name}!`;
}
```

- **Hoisted**: có thể gọi trước khi khai báo trong cùng scope
- Tạo named function trong scope hiện tại

### 2. Function Expression

```javascript
const greet = function(name) {
  return `Hello, ${name}!`;
};
```

- **Không hoisted**: chỉ dùng được từ dòng này trở đi
- Có thể đặt tên (named function expression) để hỗ trợ recursion và debugging

### 3. Arrow Function

```javascript
const greet = (name) => `Hello, ${name}!`;
// hoặc nhiều dòng:
const greet = (name) => {
  return `Hello, ${name}!`;
};
```

- Cú pháp ngắn gọn nhất
- Không có `this` riêng (quan trọng trong OOP/callbacks)
- Không có `arguments` object

## So sánh 3 dạng

| | Declaration | Expression | Arrow |
|--|-------------|------------|-------|
| Hoisted | ✅ | ❌ | ❌ |
| Có `this` riêng | ✅ | ✅ | ❌ |
| Cú pháp ngắn | ❌ | ❌ | ✅ |
| Dùng làm method | ✅ | ✅ | ⚠️ |

## Parameters & Default Values

```javascript
function connect(host, port = 3000, timeout = 5000) {
  // port và timeout là optional
}

connect("localhost");          // port=3000, timeout=5000
connect("localhost", 8080);    // port=8080, timeout=5000
```

Default value chỉ dùng khi argument là `undefined`.

## Return

Mọi function đều return — không có `return` → trả về `undefined`. `return` không có giá trị cũng trả về `undefined`.

```javascript
// Cảnh báo: ASI sau return
function f() {
  return   // ← ASI chèn ; ở đây!
    { value: 1 };
}
f() // undefined, không phải {value: 1}
```

## Callbacks

```javascript
function doSomething(callback) {
  // ... xử lý ...
  callback(result);
}

doSomething(result => console.log(result)); // arrow function làm callback
```

## Liên quan

[[sources/functions|Functions]] · [[sources/function-expressions|Function Expressions]] · [[sources/arrow-functions-basics|Arrow Functions]] · [[topics/javascript-fundamentals|JavaScript Fundamentals]]
