#!/usr/bin/env bash
# Builds the page shown by `curl -L dameng.vercel.app`.
# Edit the text below, then run from the repo root:
#   bash scripts/curl-page.sh > curl.txt
# Keep box text plain ASCII: bash pads by bytes, so emoji would shift the borders.

c() { printf '\033[%sm' "$1"; }
R=$(c 0)                 # reset
TITLE=$(c '1;38;5;157')  # pale green
TEXT=$(c '38;5;114')     # soft green
LINK=$(c '38;5;49')      # mint
CMD=$(c '1;38;5;46')     # bright green
DIM=$(c '38;5;240')      # grey, used for borders
G1=$(c '38;5;83') G2=$(c '38;5;22')  # logo and stripes

logo()  { printf '  %s%s%s    %s%s%s\n' "$1" "$2" "$R" "$3" "$4" "$R"; }
title() { printf '\n  %s%s%s\n\n' "$TITLE" "$1" "$R"; }
item()  { printf '  %s%-9s%s%s%s%s\n' "$TEXT" "$1" "$R" "$LINK" "$2" "$R"; }
cmd()   { printf '  %s$ %-4s%s %-28s%s%s%s\n' "$CMD" "$1" "$R" "$2" "$TEXT" "$3" "$R"; }
# One row of the About and Links boxes: about text, link name, link
row() {
  printf '  %s│%s %-21s %s│ │%s %-8s %s│%s %-37s %s│%s\n' \
    "$DIM" "$TEXT" "$1" "$DIM" "$TITLE" "$2" "$DIM" "$LINK" "$3" "$DIM" "$R"
}

echo
logo "$G1" '██▀▀█▄  ▄█▀▀█▄  ██▄ ▄██  ██▀▀▀▀  ██▄  ██  ▄█▀▀▀█▄' "$TITLE" 'Damon Wu'
logo "$G1" '██  ██  ██  ██  ██▀█▀██  ██▄▄▄   ██▀█▄██  ██     ' "$TEXT"  'Software engineer, Sydney'
logo "$G1" '██  ██  ██▀▀██  ██   ██  ██      ██  ▀██  ██  ▀██' "$TEXT"  'Building AI agents'
logo "$G1" '██▄▄█▀  ██  ██  ██   ██  ██▄▄▄▄  ██   ██  ▀█▄▄▄█▀' "$LINK"  'https://dameng.vercel.app'
# Three stripes from two rows: the first row's background is the middle stripe
logo "$G1$(c '48;5;34')" '▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀' '' ''
logo "$G2" '▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀' '' ''

title 'Learning now'
item 'Bash'    'https://github.com/DamengRandom/bash-recall-102'
item 'Next.js' 'https://github.com/DamengRandom/next-docker-recall-2026'
echo

printf '  %s┌ %sAbout%s ────────────────┐ ┌ %sLinks%s ───┬───────────────────────────────────────┐%s\n' \
  "$DIM" "$TITLE" "$DIM" "$TITLE" "$DIM" "$R"
row '' '' ''
row "G'day! I'm Damon."      'GitHub'   'github.com/damengrandom'
row '12 years shipping web'  'LinkedIn' 'linkedin.com/in/damon-wu-aab280107'
row 'products. Now I build'  'Agents'   'github.com/damengrandom/oh-my-workers'
row 'AI agents for real'     'Podcast'  'ranpod.vercel.app'
row 'business problems.'     ''         ''
row '' '' ''
printf '  %s└───────────────────────┘ └──────────┴───────────────────────────────────────┘%s\n' "$DIM" "$R"

title 'Commands'
cmd 'curl' '-L dameng.vercel.app'       'Get this page'
cmd 'open' 'https://dameng.vercel.app'  'See the full site'
echo
