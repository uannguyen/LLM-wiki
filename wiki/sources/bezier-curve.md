---
title: "Bezier Curve"
type: source
tags: [javascript, animation, math]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Bezier Curve

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2023
**Link gốc**: https://javascript.info/bezier-curve

## Tóm tắt

Bezier curves được định nghĩa bởi control points. Không phải tất cả points đều nằm trên đường cong — chúng "kéo" đường cong về phía mình. Bậc của curve = số points - 1. Curve luôn nằm trong convex hull của control points.

Trong CSS: `cubic-bezier(x1, y1, x2, y2)` dùng 4 points (2 đầu cố định tại 0,0 và 1,1). Bằng cách điều chỉnh 2 control points trung gian, tạo được mọi easing function.

## Điểm chính

- 2 points = linear (đường thẳng); 3 points = quadratic; 4 points = cubic
- Curve luôn trong convex hull — hữu ích cho intersection optimization
- CSS `cubic-bezier(x1, y1, x2, y2)`: x trong [0,1] (time), y có thể > 1 (overshoot)
- `ease` = `cubic-bezier(0.25, 0.1, 0.25, 1)` (CSS default)
- Điểm đặc biệt: y ngoài [0,1] → bounce/overshoot effect
- Công cụ: cubic-bezier.com để visualize

## Khái niệm liên quan

[[sources/css-animations|CSS Animations]], [[sources/javascript-animations|JavaScript Animations]]
