#!/usr/bin/env bash
# Claude Code status line: model | dir | git branch | ctx | 5h | 7d | cache | badges
in=$(cat)
j() { printf '%s' "$in" | jq -r "$1 // empty" 2>/dev/null; }
c() { printf '\033[38;5;%sm%s\033[0m' "$1" "$2"; }   # p10k-ish 256 colors
# green < 50, yellow < 80, red otherwise
pc() { v=${1%.*}; if [ "$v" -lt 50 ]; then echo 71; elif [ "$v" -lt 80 ]; then echo 178; else echo 167; fi; }

out=()
m=$(j .model.display_name);          [ -n "$m" ] && out+=("$(c 141 "$m")")
d=$(j .workspace.current_dir); [ -z "$d" ] && d=$(j .cwd)
if [ -n "$d" ]; then
  s=${d/#$HOME/\~}; out+=("$(c 75 "$s")")
  b=$(git -C "$d" --no-optional-locks symbolic-ref --short -q HEAD 2>/dev/null || git -C "$d" --no-optional-locks rev-parse --short HEAD 2>/dev/null)
  [ -n "$b" ] && out+=("$(c 76 " $b")")
fi
u=$(j .context_window.used_percentage)
[ -n "$u" ] && out+=("$(c "$(pc "$u")" "ctx $(printf '%.0f' "$u")%")")
# limits + countdown to reset: 4h58m / 1d7h / 12m
rt() { [ -z "$1" ] && return; t=$(( $1 - $(date +%s) )); [ "$t" -lt 0 ] && t=0
  d=$((t/86400)); h=$((t%86400/3600)); m=$((t%3600/60))
  if [ $d -gt 0 ]; then printf ' (%dd%dh)' $d $h; elif [ $h -gt 0 ]; then printf ' (%dh%dm)' $h $m; else printf ' (%dm)' $m; fi; }
for k in five_hour:5h seven_day:7d; do
  v=$(j ".rate_limits.${k%%:*}.used_percentage")
  [ -n "$v" ] && out+=("$(c "$(pc "$v")" "${k#*:} $(printf '%.0f' "$v")%$(rt "$(j ".rate_limits.${k%%:*}.resets_at")")")")
done

# prompt cache warm/cold (only if provider reports caching)
if [ "$(j .prompt_cache.caching_observed)" = "true" ]; then
  if [ "$(printf '%s' "$in" | jq -r '.prompt_cache.warm')" = "true" ]; then
    h=$(j .prompt_cache.hit_ratio)
    out+=("$(c 71 "cache warm${h:+ $(awk -v h="$h" 'BEGIN{printf "%.0f%%", h*100}')}")")
  else
    out+=("$(c 167 "cache cold")")
  fi
fi

sep=$(c 240 " | ")
r=""; for x in "${out[@]}"; do r+="${r:+$sep}$x"; done
printf '%s' "$r"
