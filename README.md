# Claude 軟體開發框架

用 Claude Code agents 分階段開發多個功能的 repo 範本:先寫 spec、再實作、獨立驗證、除錯、審查,最後經使用者核准才合併。

## 快速開始

1. `/project-rename`:把範本佔位名稱換成真正的專案名稱。
2. `/init-stack`:訪談並定義技術棧與驗證指令,生成 `docs/STACK.md`、ADR 與 `Makefile` 的 `verify`、`test`。
3. `/write-spec`:訪談需求,產出 `docs/features/NN-name/spec.md`。
4. spec 經使用者核准後,依下方流程進行實作與驗證。

## 開發流程

```text
spec(草稿) → spec(已核准) → test-writing → test-verifying → implementing → verifying → debugging → review → merged
```

## 目錄結構

```text
.
├── AGENTS.md            # 工作流程規則
├── Makefile             # make verify、make test(由 /init-stack 生成)
├── .claude/             # agents、skills、hooks、settings
├── docs/
│   ├── STACK.md         # 技術棧(SSOT)
│   ├── GLOSSARY.md      # 領域術語
│   ├── NOTES.md         # 已知注意事項(專案特有、讀程式碼看不出來的事項)
│   ├── adr/             # 設計決策紀錄
│   ├── retro/           # 功能回顧(歷史;穩定結論併入 NOTES.md、ADR 或 agent 檔)
│   └── features/        # STATUS.md 與各功能 spec
├── src/                 # 原始碼
└── tests/               # 測試
```

## 文件

- 規則細節:[`AGENTS.md`](AGENTS.md)
- 技術棧:[`docs/STACK.md`](docs/STACK.md)
- 術語:[`docs/GLOSSARY.md`](docs/GLOSSARY.md)
- 已知注意事項:[`docs/NOTES.md`](docs/NOTES.md)
- 設計決策:[`docs/adr/`](docs/adr/)
