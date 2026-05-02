---
title: "Interaction: alert, prompt, confirm"
type: source
tags: [javascript, browser, alert, prompt, confirm, modal]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Interaction: alert, prompt, confirm

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2024
**Link gốc**: https://javascript.info/alert-prompt-confirm

## Tóm tắt

3 browser modal functions: `alert(message)` — hiện message, đợi OK. `prompt(question, default)` — input field, trả string hoặc null (Cancel). `confirm(question)` — Yes/No, trả true/false. Tất cả đều modal — pause script, block interaction. Style do browser quyết định, không customizable.

## Điểm chính

- `alert(msg)` — hiện message, pause
- `prompt(q, default)` → string | null
- `confirm(q)` → true | false
- Modal: pause script + block UI
- Không custom được style

## Khái niệm liên quan

[[concepts/javascript-functions|JavaScript Functions]]
