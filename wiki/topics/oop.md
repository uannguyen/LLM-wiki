---
title: "OOP trong JavaScript"
type: topic
tags: [javascript, oop, classes, prototypes, inheritance, mixins]
sources: [prototypal-inheritance, class-basic-syntax, class-inheritance, static-properties-and-methods, class-checking-instanceof, mixins]
created: 2026-05-02
updated: 2026-05-02
---

# OOP trong JavaScript

Tổng hợp kiến thức về lập trình hướng đối tượng trong JavaScript, từ prototypal inheritance đến class syntax.

## Prototypal Inheritance

Nền tảng OOP trong JS. Mọi object có `[[Prototype]]` — reference đến object khác hoặc `null`. Property lookup đi theo prototype chain. Write operations trực tiếp trên object. `this` luôn là object trước dot. Xem: [[sources/prototypal-inheritance|Prototypal Inheritance]].

## Class Syntax

`class` = syntactic sugar cho constructor function + prototype. `constructor()` chạy khi `new`. Methods vào `prototype`. Class fields set trên instance. Bound methods: `click = () => {}`. Xem: [[sources/class-basic-syntax|Class Basic Syntax]].

## Class Inheritance

`extends` thiết lập prototype chain. `super()` gọi parent constructor (bắt buộc trước `this`). `super.method()` gọi parent method. `[[HomeObject]]` giúp `super` resolve đúng. Class field override gotcha. Xem: [[sources/class-inheritance|Class Inheritance]].

## Static Members

`static method()` / `static prop = value` thuộc class, không instance. Inherited qua `extends`. Use cases: factory methods, comparison, database ops. Xem: [[sources/static-properties-and-methods|Static Properties and Methods]].

## instanceof & Type Checking

`instanceof` duyệt prototype chain. `Symbol.hasInstance` cho custom logic. `{}.toString.call()` = "typeof on steroids". Xem: [[sources/class-checking-instanceof|Class Checking: instanceof]].

## Mixins

Workaround cho single inheritance. Copy methods vào prototype bằng `Object.assign()`. EventMixin: reusable event system. Xem: [[sources/mixins|Mixins]].

## Khái niệm liên quan

- [[concepts/prototype-chain|Prototype Chain]] — cơ chế lookup
- [[concepts/this-keyword|this Keyword]] — context trong methods
- [[concepts/objects|Objects]] — cơ bản objects
