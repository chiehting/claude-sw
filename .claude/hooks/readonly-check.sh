#!/usr/bin/env bash
# verifier/reviewer 結束前的閘門:agent 的 worktree 有已追蹤檔案的修改就阻止結束 (exit 2)。
# 只看已追蹤檔案(忽略 untracked,build 產物與 cache 不算);偵測用,不回滾。
# 前提:進入 review/verifying 時 worktree 已乾淨(實作已 commit)。
input=$(cat)
# 已因本 hook 被擋過一次再度停止時放行,避免無限迴圈。
if echo "$input" | grep -q '"stop_hook_active": *true'; then exit 0; fi
cwd=$(echo "$input" | sed -n 's/.*"cwd": *"\([^"]*\)".*/\1/p' | head -n 1)
[ -n "$cwd" ] && cd "$cwd" 2>/dev/null || exit 0
git rev-parse --is-inside-work-tree >/dev/null 2>&1 || exit 0
out=$(git status --porcelain --untracked-files=no 2>&1)
[ -z "$out" ] && exit 0
{
  echo "readonly-check: 本 agent 為唯讀,但已追蹤檔案有修改。請還原後再結束,並在回報中說明為何被改:"
  echo "$out"
} >&2
exit 2
