---
title: "Greedy and Lazy Quantifiers"
type: source
tags: [javascript, regexp]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# Greedy and Lazy Quantifiers

**Loại**: tutorial
**Tác giả**: javascript.info
**Năm**: 2023
**Link gốc**: https://javascript.info/regexp-greedy-and-lazy

## Tóm tắt

Greedy mode (mặc định): quantifier cố gắng match nhiều ký tự nhất có thể, rồi backtrack từng bước nếu phần còn lại của pattern không khớp. Ví dụ `".+"` trên `'a "witch" and her "broom"'` có thể match toàn bộ string thay vì match từng chuỗi quoted.

Lazy mode (thêm `?`): quantifier match ít nhất có thể, chỉ mở rộng khi cần. `".+?"` sẽ match từng chuỗi quoted riêng biệt. Tuy nhiên lazy không phải lúc nào cũng là giải pháp tốt nhất — đôi khi "fine-tuned greedy" với exclusions như `"[^"]+"` rõ ràng và hiệu quả hơn.

## Điểm chính

- Greedy: match max → backtrack nếu fail (default)
- Lazy (`?` sau quantifier): match min → expand nếu cần
- `".+?"` tốt cho quoted strings, nhưng `"[^"]+"` thường tốt hơn về performance và clarity
- Laziness chỉ ảnh hưởng quantifier được đánh dấu, không ảnh hưởng các phần khác
- Greedy + backtracking có thể gây catastrophic backtracking với input phức tạp

## Khái niệm liên quan

[[concepts/regexp|Regular Expressions]], [[sources/regexp-quantifiers|Quantifiers]], [[sources/catastrophic-backtracking|Catastrophic Backtracking]]

## Ghi chú & trích dẫn đáng chú ý

> "The lazy mode is not a 'panacea' from the greedy search. An alternative is a 'fine-tuned' greedy search, with exclusions."
