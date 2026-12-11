#!/usr/bin/env bash
# ~/.claude/statusline.sh
# Status line for Claude Code
# Format: <dir> · <branch>[*] · <model> · ctx:<pct>% · $<cost>

input=$(cat)

# ANSI colors
C_RESET=$'\033[0m'
C_DIM=$'\033[2m'
C_CYAN=$'\033[36m'
C_GREEN=$'\033[32m'
C_YELLOW=$'\033[33m'
C_RED=$'\033[31m'
C_MAGENTA=$'\033[35m'
C_BLUE=$'\033[34m'
C_BOLD=$'\033[1m'

# 1. Current directory basename
cwd=$(echo "$input" | jq -r '.workspace.current_dir // .cwd // ""')
dir=$(basename "$cwd")

# 2. Git branch + dirty indicator
branch=""
branch_color="$C_GREEN"
if [ -n "$cwd" ]; then
  raw_branch=$(git -C "$cwd" rev-parse --abbrev-ref HEAD 2>/dev/null)
  if [ -n "$raw_branch" ]; then
    dirty=$(git -C "$cwd" status --porcelain 2>/dev/null)
    if [ -n "$dirty" ]; then
      branch="${raw_branch}*"
      branch_color="$C_YELLOW"
    else
      branch="$raw_branch"
    fi
  fi
fi

# 3. Short model name
model_display=$(echo "$input" | jq -r '.model.display_name // .model.id // ""')
model_short=$(echo "$model_display" | tr '[:upper:]' '[:lower:]' | sed 's/claude //' | tr ' ' '-')

# 4. Context usage percentage (color depending on threshold)
ctx_pct=$(echo "$input" | jq -r '.context_window.used_percentage // empty')
ctx_color="$C_GREEN"
if [ -n "$ctx_pct" ]; then
  ctx_int=$(printf "%.0f" "$ctx_pct")
  if [ "$ctx_int" -ge 80 ]; then
    ctx_color="$C_RED"
  elif [ "$ctx_int" -ge 50 ]; then
    ctx_color="$C_YELLOW"
  fi
fi

# 5. Session cost in USD
cost_usd=$(echo "$input" | jq -r '.cost.total_cost_usd // empty')

# Build colored status line
sep="${C_DIM} · ${C_RESET}"
parts=()
[ -n "$dir" ]         && parts+=("${C_BOLD}${C_CYAN}${dir}${C_RESET}")
[ -n "$branch" ]      && parts+=("${branch_color}${branch}${C_RESET}")
[ -n "$model_short" ] && parts+=("${C_MAGENTA}${model_short}${C_RESET}")
if [ -n "$ctx_pct" ]; then
  ctx_fmt=$(printf "ctx:%.0f%%" "$ctx_pct")
  parts+=("${ctx_color}${ctx_fmt}${C_RESET}")
fi
if [ -n "$cost_usd" ]; then
  cost_fmt=$(printf "\$%.2f" "$cost_usd")
  parts+=("${C_GREEN}${cost_fmt}${C_RESET}")
fi

# Join with dim separator
result=""
for part in "${parts[@]}"; do
  if [ -z "$result" ]; then
    result="$part"
  else
    result="${result}${sep}${part}"
  fi
done

echo "$result"
