---
argument-hint: <raw-file-path-or-slug>
description: Ingest một raw source vào wiki (scaffold + content)
---

# Ingest Source vào Wiki

Ingest file: **$ARGUMENTS**

## Trạng thái hiện tại

- Working dir: !`pwd`
- File raw: !`ls raw/javascript/$ARGUMENTS 2>/dev/null || ls raw/javascript/$ARGUMENTS.md 2>/dev/null || echo "không tìm thấy — kiểm tra path"`
- Sources đã có: !`ls wiki/sources/ | head -20`
- Tổng sources: !`ls wiki/sources/ | wc -l`
- Concepts đã có: !`ls wiki/concepts/`
- Topics đã có: !`ls wiki/topics/`

## Quy trình

### Bước 1 — Xác định slug và kiểm tra collision

Tính slug từ tên file:
- Lowercase toàn bộ
- Xóa ký tự đặc biệt: `'`, `.`, `?`, `!`, `,`
- Thay chuỗi non-alphanumeric bằng `-`
- Trim dấu `-` ở đầu/cuối

Kiểm tra collision: !`ls wiki/sources/ | grep -i "$(echo "$ARGUMENTS" | sed 's/\.md$//' | tr '[:upper:]' '[:lower:]' | sed 's/[^a-z0-9]/-/g' | tr -s '-' | sed 's/^-//' | sed 's/-$//')" 2>/dev/null || echo "không có collision"`

Nếu slug đã tồn tại → báo cho user và hỏi có muốn UPDATE trang cũ không thay vì tạo mới.

### Bước 2 — Đọc file raw

Đọc toàn bộ nội dung file trong `raw/`. Hiểu rõ:
- Chủ đề chính là gì?
- Những khái niệm kỹ thuật nào được đề cập?
- Có code examples quan trọng nào không?
- Có trích dẫn đáng nhớ không?

### Bước 3 — Tạo trang source

Tạo `wiki/sources/<slug>.md` với cấu trúc **bắt buộc**:

```markdown
---
title: "<Tên nguồn>"
type: source
tags: [javascript, <tag2>, ...]
sources: []
created: 2026-05-02
updated: 2026-05-02
---

# <Tên nguồn>

**Loại**: article | tutorial | book-chapter
**Tác giả**: (nếu có)
**Năm**: (nếu có)
**Link gốc**: (nếu có)

## Tóm tắt

(2-4 đoạn tiếng Việt, giữ thuật ngữ kỹ thuật tiếng Anh)

## Điểm chính

- ...

## Khái niệm liên quan

[[concepts/...]], [[concepts/...]]

## Ghi chú & trích dẫn đáng chú ý

> "..." — trích dẫn gốc nếu quan trọng
```

### Bước 4 — Cập nhật hoặc tạo concept pages

Với mỗi khái niệm quan trọng:
- **Trang đã có** (`wiki/concepts/<concept>.md`): thêm thông tin mới, ghi chú mâu thuẫn
- **Trang chưa có**: tạo mới với frontmatter đầy đủ + nội dung

Luôn thêm link ngược về source page vừa tạo.

### Bước 5 — Cập nhật index.md

Thêm dòng vào section **Sources** trong `wiki/index.md`:

```
| [[sources/<slug>\|<Tên>]] | <Mô tả 1 dòng> | [tag1, tag2] | 2026-05-02 |
```

Cập nhật số đếm tổng nếu cần.

### Bước 6 — Append log.md

Append entry MỚI NHẤT lên đầu `wiki/log.md` (sau dòng `---`):

```markdown
## [2026-05-02] ingest | <tên nguồn>

- **Source**: [[sources/<slug>|<tên>]]
- **Concepts**: (danh sách concept mới hoặc updated)
- **Tổng wiki**: ~<N> trang
```

## Quy tắc ngôn ngữ

| Tiếng Việt | Tiếng Anh (giữ nguyên) |
|---|---|
| Giải thích, mô tả | Tên công nghệ: React, Node.js |
| Tiêu đề section | Thuật ngữ: garbage collection, event loop |
| Tóm tắt, điểm chính | API names: `fetch()`, `Promise.all()` |

## Checklist hoàn thành

- [ ] `wiki/sources/<slug>.md` đã tạo với đầy đủ nội dung
- [ ] Concept pages đã tạo/cập nhật
- [ ] `wiki/index.md` đã thêm entry
- [ ] `wiki/log.md` đã append
- [ ] Tất cả wikilinks hợp lệ (slug tồn tại trong wiki/)
