# claude-reviewer

A `/reviewer` slash command for [Claude Code](https://claude.ai/code) that turns your session into a skeptical, structured code reviewer.

## What it does

When you type `/reviewer`, Claude:

1. Reads your project's context files (`CLAUDE.md`, `AGENTS.md`, `.agents/state.md`, `README.md`) — whichever exist.
2. Checks `git log` and `git diff` to understand what is in flight.
3. Enters a persistent reviewer role for the rest of the session.

It reviews across seven categories with explicit severity ratings:

| Category | What it catches |
|---|---|
| **Architecture** | Layer violations, inappropriate coupling, premature abstractions |
| **Performance** | Hot-path allocations, unbounded collections, blocking I/O, memory leaks |
| **Testing** | Untestable code, missing edge cases, mock overuse, happy-path-only coverage |
| **Safety / Security** | Injection risks, trust boundary gaps, hardcoded secrets, insecure defaults |
| **Socket / Real-Time** | Missing lifecycle, no backpressure, fixed reconnect loops, frame assumptions |
| **Concurrency** | Unsynchronized shared state, TOCTOU, deadlock risk, stale caches |
| **Correctness / Clarity** | Logic errors, silent state mutations, misleading names |

Every finding includes: location, category, severity (Critical / High / Medium / Low), problem, and a concrete suggestion.

## Install

Clone this repo once, then run `install.sh` from (or pointing at) each project you want to add the command to:

```bash
git clone https://github.com/YOUR_USERNAME/claude-reviewer.git
```

Then, in the project you want to review:

```bash
bash /path/to/claude-reviewer/install.sh
```

This copies `commands/reviewer.md` into `.claude/commands/reviewer.md` in the current directory.

You can also pass the target path explicitly:

```bash
bash /path/to/claude-reviewer/install.sh /path/to/my-project
```

## Usage

Open Claude Code in the project, then type:

```
/reviewer
```

Claude reads the project context and enters reviewer mode. Then either show it specific files, paste a diff, or say "review the current diff" — it will walk through findings grouped by severity.

## Uninstall

Delete `.claude/commands/reviewer.md` from the project.
