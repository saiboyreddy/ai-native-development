# The gate: one command, one verdict

Every change passes `check.sh`. It writes everything to `check.log`, which the agent reads to fix problems, and ends with a single line. Condensed output from a real Homlet run:

```
== analyze                                   No issues found!
== test (full build)                         +1319: All tests passed!
== test (family build, no email)             +1273 ~5: All tests passed!
== accessibility (44-pt targets, labels, 1x/2x/3x text)   No findings.
== website (accessibility, languages)        Site check: OK
== licence notices (Rust)                    up to date (246 crates)
RESULT: OK
```

The shape of the script (sanitized):

```bash
flutter analyze;                                   A=$?
flutter test --dart-define=FULL_BUILD=true;        T1=$?
flutter test;                                      T2=$?   # the configuration families get
for scale in 1 2 3; do                                     # accessibility at 1x, 2x, 3x text
  A11Y=1 TEXT_SCALE=$scale flutter test test/screenshots_test.dart || X=1
done
python3 tool/site_check.py;                        W=$?
python3 tool/rust_notices.py --check;              L=$?
[ $A -eq 0 ] && [ $(( T1 || T2 || X || W || L )) -eq 0 ] && echo "RESULT: OK" || echo "RESULT: PROBLEMS"
```

## Testing what unit tests can't: AI answers

Unit tests verify defined behaviours and catch regressions. They can't judge whether an AI's answer is good, so that's measured separately:

- **Answer-check harness:** real conversations with must-pass rules, run nightly on a Windows PC and in longer overnight lab runs across several models.
- **Lab scripts print counts, case ids and verdict codes only,** so sensitive test content stays out of chat transcripts.
- **A custom MCP server** (Python standard library, JSON-RPC over stdio) with four tools: `ask` the real app a question, `run_set` for a question set, `result` to read a run back as compact text, and `jobs`. It runs one job at a time, since the PC has one graphics card. Claude tests the real app's code instead of reading screenshots. It's for test questions only and never reads family chats.
