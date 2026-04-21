# BMad Method — Toàn bộ Commands Overview

> File này tổng hợp tất cả 29 BMad Method commands, được sắp xếp theo 4 phase chính.
> Dành cho người mới bắt đầu — mỗi command có: phase, khi nào chạy, xử lý gì, mục tiêu, required hay không, input, output, và bước tiếp theo.

---

## Tổng quan Phase Flow

```
1-Analysis → 2-Planning → 3-Solutioning → 4-Implementation
   (phân tích)   (lập kế hoạch)   (thiết kế)      (phát triển)
```

**Phase tối thiểu cho CNTTSHOP:**
```
/bmad-product-brief → /bmad-create-prd → /bmad-validate-prd → /bmad-create-ux-design
→ /bmad-create-architecture → /bmad-create-epics-and-stories → /bmad-sprint-planning
→ /bmad-create-story → /bmad-dev-story → /bmad-code-review → ...
```

---

## 📌 ANYTIME — Chạy bất kỳ lúc nào

| Lệnh | Tên | Khi nào chạy | Xử lý gì | Mục tiêu | Required | Input | Output | Bước tiếp theo |
|------|-----|-------------|----------|----------|---------|-------|--------|----------------|
| `/bmad-agent-tech-writer:write` | Write Document | Khi cần viết document | Viết document theo best practices | Documentation rõ ràng, có cấu trúc | ❌ Tùy chọn | Mô tả yêu cầu từ user | Document file | Validate Document (VD) |
| `/bmad-agent-tech-writer:update-standards` | Update Standards | Khi discover document conventions mới | Update documentation standards | Tech writer memory updated | ❌ Tùy chọn | Conventions mới discovered | documentation-standards.md | Dùng khi viết document |
| `/bmad-agent-tech-writer:mermaid` | Mermaid Generate | Khi cần tạo diagram | Tạo Mermaid diagram | Visual explanation cho concept | ❌ Tùy chọn | Mô tả diagram mong muốn | Mermaid diagram file | Nhúng vào document |
| `/bmad-agent-tech-writer:validate` | Validate Document | Sau khi viết document, trước khi share | Validate document vs standards | Document đạt chất lượng | ❌ Tùy chọn | Đường dẫn document | Validation report | Sửa theo suggestions hoặc dùng luôn |
| `/bmad-agent-tech-writer:explain` | Explain Concept | Khi cần giải thích concept phức tạp | Explain concept với examples | Hiểu rõ technical topic | ❌ Tùy chọn | Topic cần giải thích | Explanation file | Dùng trong requirement/design |
| `/bmad-correct-course` | Correct Course | Khi có thay đổi lớn trong sprint | Navigate significant changes | Đề xuất hướng đi mới | ❌ Tùy chọn | Mô tả thay đổi | Change proposal | Update PRD/Architecture/Sprint Plan |
| `/bmad-document-project` | Document Project | Khi cần document brownfield project | Analyze existing project | Project documented for AI context | ❌ Tùy chọn | Project codebase | Documentation set | Dùng cho requirement elicitation |
| `/bmad-generate-project-context` | Generate Project Context | Đầu dự án brownfield | Scan codebase → project-context.md | LLM-optimized context cho dự án | ❌ Tùy chọn | Existing codebase | project-context.md | Dùng làm input cho tất cả workflows |
| `/bmad-quick-dev` | Quick Dev | Khi cần implement nhanh, ít ceremony | Unified intent-in code-out | Code chạy được, ít artifacts | ❌ Tùy chọn | Mô tả feature/bug | Running code | Test và review |

---

## 📌 1-ANALYSIS — Phân tích

| Lệnh | Tên | Khi nào chạy | Xử lý gì | Mục tiêu | Required | Input | Output | Bước tiếp theo |
|------|-----|-------------|----------|----------|---------|-------|--------|----------------|
| `/bmad-product-brief` | Create Brief | Đầu project, trước PRD | Nail down product idea | Product brief rõ ràng | ❌ Tùy chọn | Product concept | Product brief | Market Research (MR) / Domain Research (DR) |
| `/bmad-brainstorming` | Brainstorm Project | Đầu project hoặc khi stuck | Brainstorming session với techniques | Generate ideas mới | ❌ Tùy chọn | Project topic | Brainstorming session results | Market Research (MR) / Technical Research (TR) |
| `/bmad-market-research` | Market Research | Trước khi viết PRD | Market analysis + competitive landscape | Understand market & customers | ❌ Tùy chọn | Product concept | Research documents | Domain Research (DR) hoặc Create PRD (CP) |
| `/bmad-domain-research` | Domain Research | Sau brainstorming, trước PRD | Industry domain deep dive | Hiểu domain, terminology đúng | ❌ Tùy chọn | Industry/topic | Research documents | Brainstorming (BP) hoặc Create PRD (CP) |
| `/bmad-technical-research` | Technical Research | Trước khi viết Architecture | Technical feasibility research | Understand tech options | ❌ Tùy chọn | Technical questions | Research documents | Create Architecture (CA) |

---

## 📌 2-PLANNING — Lập kế hoạch

| Lệnh | Tên | Khi nào chạy | Xử lý gì | Mục tiêu | Required | Input | Output | Bước tiếp theo |
|------|-----|-------------|----------|----------|---------|-------|--------|----------------|
| `/bmad-create-prd` | Create PRD | Sau research, bắt đầu planning | Create Product Requirements Document | PRD đầy đủ, rõ ràng | ✅ Bắt buộc | Research docs, product concept | prd.md | Validate PRD (VP) hoặc Create UX (CU) |
| `/bmad-validate-prd` | Validate PRD | Sau khi tạo PRD | Validate PRD vs BMAD standards | PRD quality check | ❌ Tùy chọn | PRD file path | prd validation report | Edit PRD (EP) hoặc tiếp tục Planning |
| `/bmad-edit-prd` | Edit PRD | Khi PRD cần sửa | Edit existing PRD | PRD updated theo feedback | ❌ Tùy chọn | PRD file path | Updated prd | Validate PRD (VP) |
| `/bmad-create-ux-design` | Create UX | Sau khi tạo PRD, nếu UI là primary | Create UX Design Specification | UX rõ ràng cho development | ❌ Tùy chọn | PRD, optional screenshot | ux-design-specification.md | Create Architecture (CA) |

---

## 📌 3-SOLUTIONING — Thiết kế giải pháp

| Lệnh | Tên | Khi nào chạy | Xử lý gì | Mục tiêu | Required | Input | Output | Bước tiếp theo |
|------|-----|-------------|----------|----------|---------|-------|--------|----------------|
| `/bmad-create-architecture` | Create Architecture | Sau PRD + UX, trước Implementation | Document technical decisions | Architecture complete | ✅ Bắt buộc | PRD, UX Design | architecture.md | Create Epics & Stories (CE) |
| `/bmad-create-epics-and-stories` | Create Epics and Stories | Sau Architecture xong | Break FRs → Epics + Stories | Tất cả epics và stories tạo xong | ✅ Bắt buộc | PRD, Architecture, 34 FRs | epics.md + story-*.md files | Sprint Planning (SP) |
| `/bmad-check-implementation-readiness` | Check Implementation Readiness | Trước khi bắt đầu Implementation | Check PRD + UX + Architecture aligned | Ready for implementation | ❌ Tùy chọn | PRD, UX, Architecture, Epics, Stories | Readiness report | Sprint Planning (SP) |

---

## 📌 4-IMPLEMENTATION — Phát triển

| Lệnh | Tên | Khi nào chạy | Xử lý gì | Mục tiêu | Required | Input | Output | Bước tiếp theo |
|------|-----|-------------|----------|----------|---------|-------|--------|----------------|
| `/bmad-sprint-planning` | Sprint Planning | Đầu Implementation, sau CE | Create Sprint Plan | Sprint plan với stories assigned | ✅ Bắt buộc | Epics, Stories, Architecture | sprint-status.yaml | Create Story (CS) |
| `/bmad-create-story:create` | Create Story | Khi bắt đầu dev 1 story | Prepare 1 story với AC đầy đủ | Story ready để dev | ✅ Bắt buộc | Sprint plan, story designation | story-*.md file | Validate Story (VS) |
| `/bmad-create-story:validate` | Validate Story | Sau CS, trước khi dev | Validate story readiness | Story complete, ready to dev | ❌ Tùy chọn | Story file | Story validation report | Dev Story (DS) |
| `/bmad-dev-story` | Dev Story | Sau VS, thực hiện implementation | Execute story: code + tests + CR | Story implemented, tested, reviewed | ✅ Bắt buộc | Story AC, Architecture | Code + tests | Code Review (CR) hoặc back to DS if fixes |
| `/bmad-code-review` | Code Review | Sau DS, trước next step | Code Review trên story | Code quality verified | ❌ Tùy chọn | Implemented code | Review feedback | Nếu issues → Dev Story (DS); Nếu approved → CS (next story) hoặc ER (nếu epic done) |
| `/bmad-qa-generate-e2e-tests` | QA Automation Test | Sau DS, generate tests | Generate E2E + API tests | Test coverage đầy đủ | ❌ Tùy chọn | Implemented code | Test suite | Dev Story (DS) hoặc Test Review |
| `/bmad-retrospective` | Retrospective | Sau khi epic hoàn thành (tùy chọn) | Retrospective: lessons learned | Improve process, plan epic tiếp | ❌ Tùy chọn | Completed epic work | Retrospective report | Next Epic hoặc Correct Course (CC) |
| `/bmad-sprint-status` | Sprint Status | Bất kỳ lúc nào trong Implementation | Summarize sprint status | Hiểu progress, route đến next action | ❌ Tùy chọn | Sprint status file | Sprint status summary | Route đến SP, CS, DS, CR tùy progress |

---

## 🔑 Key Patterns nhìn thấy

### 1. Required vs Tùy chọn

| | Required ✅ | Tùy chọn ❌ |
|---|---|---|
| **Số lượng** | 5 commands | 24 commands |
| **Lệnh** | `/bmad-create-prd`, `/bmad-create-architecture`, `/bmad-create-epics-and-stories`, `/bmad-sprint-planning`, `/bmad-dev-story` | Tất cả còn lại |

**Ý nghĩa:** Chỉ 5 bước bắt buộc cho flow cơ bản. Phần còn lại dùng **khi cần** — không bắt buộc nhưng hữu ích.

### 2. Phase flow tối thiểu cho CNTTSHOP

```
/bmad-product-brief
    ↓
/bmad-create-prd
    ↓
/bmad-validate-prd
    ↓
/bmad-create-ux-design
    ↓
/bmad-create-architecture
    ↓
/bmad-create-epics-and-stories
    ↓
/bmad-sprint-planning
    ↓
/bmad-create-story → /bmad-dev-story → /bmad-code-review
    ↓ (repeat for each story)
```

### 3. Story Cycle (lặp nhiều lần)

Mỗi story lặp cycle này cho đến khi done:

```
/bmad-create-story → /bmad-create-story:validate → /bmad-dev-story → /bmad-code-review
      ↓                                                ↑
   (fix)                                           (if issues)
```

### 4. Anytime commands

Không thuộc phase nào → dùng **bất kỳ lúc nào** khi cần. Đặc biệt hữu ích:
- `/bmad-agent-tech-writer:write` + `/bmad-agent-tech-writer:validate` — khi viết document
- `/bmad-generate-project-context` — đầu dự án brownfield
- `/bmad-correct-course` — khi có thay đổi lớn
- `/bmad-quick-dev` — khi cần implement nhanh

### 5. Tại sao có nhiều commands "na ná nhau"?

| Lý do | Giải thích |
|-------|-----------|
| **Role khác nhau** | Bob (SM) chạy SP/CE, Amelia (Dev) chạy CS/DS, Quinn (QA) chạy QA |
| **Timing khác nhau** | CE chạy 1 lần (bulk), CS chạy N lần (mỗi story 1 lần) |
| **Scope khác nhau** | CP tạo cả PRD, VS chỉ validate 1 story |
| **Reusability** | CR có thể re-run nếu code fail, không cần chạy lại cả DS |
| **Optional vs Required** | CU tùy chọn (chỉ khi UI primary), CP bắt buộc |

---

## 📊 Summary Stats

| Metric | Count |
|--------|-------|
| Total commands | 29 |
| Anytime | 9 |
| 1-Analysis | 5 |
| 2-Planning | 4 |
| 3-Solutioning | 3 |
| 4-Implementation | 8 |
| Required (bắt buộc) | 5 |
| Optional (tùy chọn) | 24 |

---

*Generated: 2026-04-12*
*Source: _bmad/_config/bmad-help.csv*