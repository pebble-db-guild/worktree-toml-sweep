#!/usr/bin/env sh
cfg="${1:-worktrees.toml}"
limit="$(awk -F= '/max_age/{gsub(/ /,"",$2); print $2}' "$cfg")"
count="$(git worktree list --porcelain 2>/dev/null | grep -c '^worktree ' || true)"
printf 'config=%s\n' "$cfg"
printf 'max_age=%s\n' "${limit:-7}"
printf 'worktrees=%s\n' "$count"
printf 'color=off\n'