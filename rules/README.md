# Rules cho AI agent – tất cả nằm ở đây

Chia 4 tầng; tầng càng cụ thể càng được ưu tiên khi mâu thuẫn (4 > 3 > 2 > 1). Tầng 1–3 ở đây; tầng 4 (skill) giữ ở `.claude/skills/`.

```
rules/
├── 1-global/global.md          Tầng 1 · mọi repo: ngôn ngữ, cách làm việc, an toàn, báo cáo
├── 2-project/project.md        Tầng 2 · repo này: lệnh, quy ước, "xong khi", lỗi hay gặp
├── 2-project/architecture.md   Tầng 2 · kiến trúc 5 loại, quy tắc import, sở hữu dữ liệu (test: test/architecture_test.dart)
└── 3-modules/
    └── vehicle_link.md         Tầng 3 · chỉ khi sửa packages/vehicle_link/

.claude/skills/                 Tầng 4 · skill gọi theo việc (vị trí chuẩn của Claude Code)
├── onboard/SKILL.md            /onboard – giới thiệu project cho người mới (đọc, không sửa)
├── verify/SKILL.md             /verify  – sinh code nếu cần, format, analyze, test, báo kết quả
└── gen/SKILL.md                /gen     – pigeon, l10n, build_runner
```

`docs/` là tài liệu cá nhân, **không đưa lên git** (`.gitignore`). Rule phải tự đủ: quy tắc nào bắt buộc thì ghi thẳng trong `rules/`, chỉ trỏ sang `docs/` để đọc thêm.

## Điểm vào (đừng sửa nội dung ở đây)

Công cụ AI chỉ tự đọc file ở vài vị trí cố định, nên giữ các "điểm vào" mỏng trỏ về `rules/`:

| Điểm vào | Loại | Trỏ tới | Ai đọc |
| --- | --- | --- | --- |
| `AGENTS.md` | symlink | `rules/2-project/project.md` | Codex, Cursor, các agent theo chuẩn AGENTS.md |
| `CLAUDE.md` | file 1 dòng `@…` | `rules/2-project/project.md` | Claude Code (luôn nạp) |
| `packages/vehicle_link/AGENTS.md` | symlink | `rules/3-modules/vehicle_link.md` | Codex/Cursor khi làm trong thư mục plugin |
| `packages/vehicle_link/CLAUDE.md` | file 1 dòng `@…` | `rules/3-modules/vehicle_link.md` | Claude Code khi đọc/sửa file trong plugin |
| `~/.claude/CLAUDE.md`, `~/.codex/AGENTS.md` | bản chép | `rules/1-global/global.md` | Mọi repo trên máy (tự chép, xem đầu file global.md) |

## Thêm rule mới

- Rule cho cả repo → thêm vào `2-project/project.md` (giữ file ≤ ~150 dòng; dài hơn thì tách ra module).
- Rule cho một vùng code (vd `mock_server/`, `lib/features/trip/`) → tạo `3-modules/<tên>.md`, rồi tạo điểm vào trong thư mục đó:
  ```bash
  ln -s ../rules/3-modules/<tên>.md <thư mục>/AGENTS.md          # chỉnh số ../ theo độ sâu
  printf '@../rules/3-modules/<tên>.md\n' > <thư mục>/CLAUDE.md
  ```
- Quy trình nhiều bước, gọi theo việc → `.claude/skills/<tên>/SKILL.md` (frontmatter `name`, `description`).
- AI mắc lỗi không hiển nhiên → thêm 1 dòng vào bảng "Lỗi hay gặp" của tầng tương ứng.

Không ghi tiến độ / trạng thái vào rule (để ở PLAN), không ghi đường dẫn riêng của từng máy, không ghi bí mật.
