# AI-native development: how I build with Claude Code

I'm a Business Systems Analyst who builds software by directing AI coding agents. This repository shows how I do it, with sanitized examples from real projects, mainly [Homlet](https://github.com/saiboyreddy/homlet-showcase), an iPhone, iPad and Mac app currently in beta testing via Apple TestFlight.

The short version: **the agent writes most of the code; I own what gets built and whether it's right.** Every step leaves a file behind: a spec, a plan, a review, a test result.

## The loop

| Step | What happens | Example |
|---|---|---|
| 1. Define | Requirements, pass/fail targets and the rules the product must never break, written before code. Project instructions sit next to the code. | [examples/CLAUDE.md](examples/CLAUDE.md) |
| 2. Plan | A written plan for each big piece of work, challenged by a second model before work starts. | [examples/plan-template.md](examples/plan-template.md) |
| 3. Direct | Claude Code implements in separate git worktrees. Long jobs run headless, one task per run, with a chosen model and a tool allow-list. | [examples/review-run.sh](examples/review-run.sh) |
| 4. Review | A different model reviews each change in a fresh session. Every finding is checked against the code, and the evidence decides. | [examples/review-loop.md](examples/review-loop.md) |
| 5. Prove | One command runs analysis, tests, accessibility and licence checks, and prints one verdict. Then real devices. | [examples/check-gate.md](examples/check-gate.md) |

Session handoffs and context management: [examples/handoff-template.md](examples/handoff-template.md).

## Claude Code features: what I've used, and what I haven't

| Feature | Used | Where |
|---|---|---|
| CLAUDE.md project instructions | Yes | Homlet's Mac app: design standards and the UI states to verify |
| Structured plans | Yes | 13 plan documents in Homlet, reviewed before work starts |
| Headless runs (`claude -p`) | Yes | Review and lab scripts |
| Permission configuration | Yes | Per-run `--permission-mode` and `--allowedTools` allow-lists |
| Model selection | Yes | A different model for reviews than for implementation |
| MCP | Yes | A custom MCP server for testing the real app (described in [examples/check-gate.md](examples/check-gate.md)) |
| Git workflows | Yes | Worktrees per branch; delegated changes returned as patches |
| Multi-agent development | Yes | Claude Code builds, a second Claude model reviews, ChatGPT designs and takes delegated jobs |
| Professional use | Yes | Jira tickets implemented and merged with Claude Code at Velixo |
| Hooks, custom slash commands, skills, subagent definitions | Not yet | Not used in these projects, so not claimed |

## Principles

1. **Rules before code.** If I can't say what "correct" means, the agent can't either.
2. **The reviewer isn't the author.** A fresh session on a different model, reading the diff, not the conversation.
3. **Evidence beats opinion, including a reviewer's.** When a proposed fix is plausible but untested, measure both versions.
4. **Agents don't get to edit their own tests.** Review prompts check that the test oracle wasn't changed.
5. **Least privilege.** Reviewers can read code and write a report, and nothing else.
6. **The UI may only promise what the code can do.** Honest status, privacy and error text.
7. **Write it down.** Every session ends with a handoff, which doubles as an audit trail.

---

Examples are sanitized: private paths, hosts, names and product code are removed or shortened. Portfolio: [sai.boyreddy.com](https://sai.boyreddy.com)
