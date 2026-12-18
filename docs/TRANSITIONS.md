# 狀態轉換細則

AGENTS.md 的狀態機之外,orchestrator 在特定節點才用到的步驟。

## debugger 歸類的回退
主對話依 debugger 回報的歸類更新 STATUS.md 的狀態與輪數:

- `實作錯`:`debugging → implementing`,測試 SHA 不變;計入「實作輪數」。
- `測試錯`:`debugging → test-writing`,清空測試 SHA(解除凍結);計入「測試輪數」,不計實作輪數;test-writer 修正後必須重走 `test-verifying`,通過後以新 SHA 凍結,再回 `implementing`。
- `AC 歧義`:不計任何輪數(等使用者決定,非重試);記入 spec 待決事項並問使用者;spec 改動經使用者核准後,依受影響的 AC 走 `test-writing`(測試需改)或 `implementing`(測試不需改)。

## 合併
使用者核准後,依序執行;每步以其完成條件為準:

1. **確認主 worktree**:在主 worktree 執行 `git status --short`,只剩 `STATUS.md` 的變更。完成條件:輸出沒有其他檔案。
2. **squash**:在該功能 worktree 執行(互動式 rebase 在 agent 環境不可用)。完成條件:`git log main..HEAD` 只有一個 commit。

   ```
   git reset --soft "$(git merge-base main HEAD)" && git commit -m "feat(NN-name): <摘要>"
   ```

3. **merge commit**:在主 worktree 合併,保留 merge commit。完成條件:`git log -1 --format=%p` 顯示兩個 parent。

   ```
   git merge --no-ff feat/NN-name -m "Merge feat/NN-name: <摘要>"
   ```

4. **標記 merged**:`STATUS.md` 改為 `merged`,連同 STACK 等文件更新,放進同一個 commit。完成條件:`git status --short` 為空。

## STATUS.md 的 commit 時機
- 狀態轉換期間,`STATUS.md` 的變更留在主 worktree 的工作樹(hook 讀的是該處檔案,不需 commit)。
- spec 核准後,先 commit spec 與相關的 GLOSSARY、ADR、STACK,再建功能 worktree;功能分支才拿得到 spec。

## 交棒前 worktree 須乾淨
test-writer、implementer 結束前必須 commit(合併前才 squash)。主對話在進入 `test-verifying`、`verifying`、`review` 前,於該功能 worktree 確認:

```
git status --porcelain   # 須為空
```

不為空:退回上一個 agent 補 commit,不自己代 commit。原因:verifier 與 reviewer 只看已 commit 的內容,且結束時的唯讀檢查(`.claude/hooks/readonly-check.sh`)以「已追蹤檔案無修改」為前提。debugger、verifier、reviewer 不 commit。
