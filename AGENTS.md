# LLM Wiki — Schema & Hướng dẫn vận hành

## Tổng quan

Đây là wiki nghiên cứu kỹ thuật lập trình được duy trì bởi LLM. Raw sources là tiếng Anh (bất biến). Wiki viết bằng tiếng Việt, giữ nguyên các thuật ngữ kỹ thuật bằng tiếng Anh (ví dụ: garbage collection, event loop, middleware, dependency injection).

**Nguyên tắc cốt lõi**: LLM viết và duy trì wiki, human curate nguồn và đặt câu hỏi.

---

## Cấu trúc thư mục

```
LLM-wiki/
├── CLAUDE.md              ← file này — schema và hướng dẫn
├── raw/                   ← tài liệu gốc (KHÔNG được sửa)
│   └── assets/            ← hình ảnh đính kèm
├── wiki/
│   ├── index.md           ← catalog toàn bộ trang wiki
│   ├── log.md             ← lịch sử hoạt động (append-only)
│   ├── overview.md        ← tổng quan và thesis đang phát triển
│   ├── concepts/          ← trang khái niệm kỹ thuật
│   ├── topics/            ← trang chủ đề (tập hợp nhiều khái niệm liên quan)
│   ├── sources/           ← tóm tắt từng nguồn đã ingest
│   └── comparisons/       ← so sánh giữa các công nghệ/approach
└── llm-wiki.md            ← tài liệu gốc về pattern này
```

---

## Quy ước trang wiki

### Frontmatter YAML (bắt buộc cho mọi trang)

```yaml
---
title: "Tên trang"
type: concept | topic | source | comparison | analysis
tags: [tag1, tag2]
sources: [source-slug-1, source-slug-2]
created: YYYY-MM-DD
updated: YYYY-MM-DD
---
```

### Quy tắc đặt tên file

- Dùng kebab-case, tiếng Anh cho tên file: `event-loop.md`, `dependency-injection.md`
- Thư mục phân loại: `concepts/`, `topics/`, `sources/`, `comparisons/`
- Source slug = tên file không có extension, dùng làm tham chiếu chéo

### Quy tắc cross-reference

- Link nội bộ dùng Obsidian wikilink: `[[concepts/event-loop|event loop]]`
- Mỗi trang **phải có ít nhất 1 inbound link** từ trang khác (trừ index và log)
- Khi tạo trang mới, phải cập nhật `index.md` và thêm link từ ít nhất 1 trang liên quan

---

## Workflow: INGEST

Khi được yêu cầu ingest một nguồn mới:

### Bước 1 — Đọc và thảo luận
1. Đọc file trong `raw/`
2. Tóm tắt 3-5 điểm quan trọng nhất
3. Hỏi user: có điểm nào cần nhấn mạnh thêm không?

### Bước 2 — Tạo trang source
- Tạo `wiki/sources/<slug>.md` với cấu trúc:
  ```markdown
  ---
  title: "Tên nguồn"
  type: source
  tags: [...]
  created: YYYY-MM-DD
  updated: YYYY-MM-DD
  ---
  
  # Tên nguồn
  
  **Loại**: article | paper | tutorial | book-chapter | video-transcript
  **Tác giả**: ...
  **Năm**: ...
  **Link gốc**: (nếu có)
  
  ## Tóm tắt
  
  (2-4 đoạn bằng tiếng Việt, giữ thuật ngữ kỹ thuật tiếng Anh)
  
  ## Điểm chính
  
  - ...
  
  ## Khái niệm liên quan
  
  [[concepts/...]], [[concepts/...]]
  
  ## Ghi chú & trích dẫn đáng chú ý
  
  > "..." — trích dẫn gốc tiếng Anh nếu quan trọng
  ```

### Bước 3 — Cập nhật trang concept/topic
- Với mỗi khái niệm quan trọng trong nguồn:
  - Nếu trang **chưa tồn tại**: tạo `wiki/concepts/<concept>.md`
  - Nếu trang **đã tồn tại**: cập nhật với thông tin mới, ghi chú mâu thuẫn nếu có
- Thêm link đến source page vừa tạo

### Bước 4 — Cập nhật index và log
- Thêm entry vào `wiki/index.md`
- Append entry vào `wiki/log.md`: `## [YYYY-MM-DD] ingest | <tên nguồn>`

### Bước 5 — Cập nhật overview (nếu cần)
- Nếu nguồn thay đổi hiểu biết tổng thể hoặc thesis đang phát triển, cập nhật `wiki/overview.md`

**Mỗi ingest thường chạm 5-15 file.**

---

## Workflow: QUERY

Khi được hỏi một câu hỏi kỹ thuật:

1. Đọc `wiki/index.md` để tìm các trang liên quan
2. Đọc các trang đó và tổng hợp câu trả lời
3. Trả lời bằng tiếng Việt với citations: `[[concepts/...]]`
4. **Nếu câu trả lời có giá trị lâu dài**: đề xuất lưu thành trang mới trong `wiki/comparisons/` hoặc `wiki/topics/`
5. Nếu câu hỏi cho thấy gap trong wiki: ghi nhận và đề xuất nguồn để tìm hiểu thêm

---

## Workflow: LINT

Khi được yêu cầu kiểm tra sức khỏe wiki:

1. **Orphan pages**: Tìm trang không có inbound link
2. **Stale claims**: Tìm khẳng định có thể lỗi thời dựa trên nguồn mới hơn
3. **Mâu thuẫn**: Tìm nơi các nguồn khác nhau nói điều trái ngược nhau
4. **Concept gaps**: Khái niệm được nhắc đến nhiều lần nhưng chưa có trang riêng
5. **Missing cross-references**: Trang A và B liên quan nhưng chưa link nhau
6. Tạo danh sách vấn đề tìm thấy, đề xuất thứ tự ưu tiên sửa
7. Append entry vào `wiki/log.md`: `## [YYYY-MM-DD] lint | <số vấn đề> issues found`

---

## Quy tắc ngôn ngữ

| Viết bằng tiếng Việt | Giữ nguyên tiếng Anh |
|---------------------|---------------------|
| Giải thích, mô tả, phân tích | Tên công nghệ: React, PostgreSQL, Kubernetes |
| Tiêu đề trang (có thể song ngữ) | Thuật ngữ kỹ thuật: garbage collection, event loop, type inference |
| Tóm tắt và điểm chính | Tên hàm, API, command: `useState()`, `git rebase` |
| | Trích dẫn gốc từ nguồn |

---

## Quy tắc cập nhật index.md

Mỗi trang trong wiki phải có một entry trong `index.md` theo định dạng:

```markdown
| [[đường-dẫn/trang\|Tên trang]] | Mô tả một dòng | tags | YYYY-MM-DD |
```

Tổ chức theo section: Sources, Concepts, Topics, Comparisons, Analyses.

---

## Lệnh nhanh

| Người dùng nói | LLM làm |
|---------------|---------|
| `ingest <tên file>` | Chạy workflow INGEST cho file đó trong `raw/` |
| `query: <câu hỏi>` | Chạy workflow QUERY |
| `lint` | Chạy workflow LINT |
| `overview` | Đọc và tóm tắt `wiki/overview.md` |
| `log` | Hiển thị 10 entry gần nhất trong `wiki/log.md` |
| `new concept: <tên>` | Tạo trang concept mới (stub) |
