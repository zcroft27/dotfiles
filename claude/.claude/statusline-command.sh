#!/bin/bash
# Claude Code statusLine script
# Displays: session cost | context usage | git branch | model name

input=$(cat)

cwd=$(echo "$input" | jq -r '.workspace.current_dir // .cwd // empty')
model=$(echo "$input" | jq -r '.model.display_name // "unknown"')
cost=$(echo "$input" | jq -r '.cost.total_cost_usd // empty')
used_pct=$(echo "$input" | jq -r '.context_window.used_percentage // empty')

# --- Cost ---
if [ -n "$cost" ]; then
  cost_str=$(printf '$%.2f' "$cost")
else
  cost_str="\$0.00"
fi

# --- Context usage ---
if [ -n "$used_pct" ]; then
  ctx_str=$(printf 'ctx %.0f%%' "$used_pct")
else
  ctx_str="ctx n/a"
fi

# --- Git branch (skip optional locks to avoid contention) ---
branch=""
if [ -n "$cwd" ] && git --no-optional-locks -C "$cwd" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  branch=$(git --no-optional-locks -C "$cwd" branch --show-current 2>/dev/null)
  if [ -z "$branch" ]; then
    branch=$(git --no-optional-locks -C "$cwd" rev-parse --short HEAD 2>/dev/null)
  fi
fi

# --- Assemble output ---
status="$cost_str | $ctx_str"
if [ -n "$branch" ]; then
  status="$status | $branch"
fi
status="$status | $model"

printf '%s' "$status"
