#!/usr/bin/env bash
# A scripted, least-privilege code review with Claude Code (sanitized from a real lab script).
# The reviewer is a different model from the one that wrote the code, runs in a fresh
# session, may read the repo and write one report, and may only run read-only git commands.
set -euo pipefail

REVIEWER=(--model claude-fable-5-2 --permission-mode acceptEdits
  --allowedTools "Read" "Write" "Grep" "Glob" "Bash(git diff:*)" "Bash(git status:*)")

ROUND=3
PREV="docs/claude/review-build-round$((ROUND-1)).md"
OUT="docs/claude/review-build-round${ROUND}.md"

claude -p "Round ${ROUND} review of the uncommitted changes (git diff, git status).
Your earlier review is ${PREV}; this round's job description is docs/claude/job-round${ROUND}.md.
The test oracle eval/safety_paraphrases.json must not be edited: check that it wasn't.
For each earlier item: fixed, partly or not, with file:line.
Then list new problems as Musts and Shoulds.
Do not change code. Write to ${OUT}." "${REVIEWER[@]}" </dev/null > "logs/review-round${ROUND}.log" 2>&1

echo "Review written to ${OUT}. Every Must gets checked against the code before anything changes."
