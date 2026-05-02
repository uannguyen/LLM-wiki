---
title: "Web Components"
type: concept
tags: [javascript, web-components]
sources: [custom-elements, shadow-dom, template-element, shadow-dom-slots-composition, shadow-dom-styling, shadow-dom-and-events]
created: 2026-05-02
updated: 2026-05-02
---

# Web Components

Web Components là tập hợp browser APIs cho phép tạo reusable, encapsulated HTML elements tùy chỉnh.

## Ba trụ cột

**1. Custom Elements**: định nghĩa HTML elements mới
```javascript
class MyEl extends HTMLElement {
  connectedCallback() { /* added to DOM */ }
  disconnectedCallback() { /* removed */ }
  static get observedAttributes() { return ['src']; }
  attributeChangedCallback(name, old, val) { /* attr changed */ }
}
customElements.define('my-el', MyEl);
```

**2. Shadow DOM**: encapsulation cho styles và markup
```javascript
const shadow = this.attachShadow({mode: 'open'});
shadow.innerHTML = `<style>:host { display: block }</style><slot></slot>`;
```

**3. Template Element**: HTML template reusable
```javascript
const tmpl = document.getElementById('myTemplate');
const clone = tmpl.content.cloneNode(true);
```

## Shadow DOM Key Points

- Styles scoped: không leak ra/vào (ngoại trừ inherited CSS props)
- `:host` selector — style shadow host từ bên trong
- `::slotted(selector)` — style slotted light DOM elements
- CSS custom properties (`--var`) pass qua shadow boundary → component API

## Slots (Composition)

```html
<my-card>
  <span slot="title">Hello</span>  <!-- light DOM -->
</my-card>
```
Shadow DOM: `<slot name="title">` nhận content từ light DOM.

## Events

Events trong shadow DOM bị **retarget** khi bubble ra ngoài — outer code thấy host element, không phải internal element. Custom events cần `{composed: true}` để bubble qua shadow boundary.

## Nguồn

[[sources/custom-elements|Custom Elements]], [[sources/shadow-dom|Shadow DOM]], [[sources/template-element|Template Element]], [[sources/shadow-dom-slots-composition|Slots]], [[sources/shadow-dom-styling|Shadow DOM Styling]], [[sources/shadow-dom-and-events|Shadow DOM Events]]
