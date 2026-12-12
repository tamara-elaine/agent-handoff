# agent-handoff

A file-based pattern for letting one AI agent plan and another do the work, without losing track of what was asked or whether it happened.

The planner writes a handoff file. The executor reads it cold and does the work. The planner then checks the real result, not the executor's report.

## Why files

- An executor starts with zero context. The file has to carry everything.
- The file is the audit trail: what was asked, what was claimed, what was proven.
- You never relay prompts by hand. The planner writes the file and launches the executor itself.

## The rules

1. **One file per task**, named `HANDOFF-<topic>-<date>.md`. Use `HANDOFF-TEMPLATE.md`.
2. **Say why, then what.** Put the diagnosis and evidence first, then numbered requirements with exact paths and values.
3. **Define done as an artifact.** A state file, a passing test, a live URL, a screenshot. Never "it works."
4. **The executor appends a Result section** to the same file.
5. **Verify at the destination.** Re-read the files, re-run the cheap test, recount the numbers yourself. Executors report false greens: stale logs read as current, counts from the wrong source.
6. **Do not run two executors on the same files at once.** Sequence them.
7. **Report only what survived verification,** and flag every discrepancy plainly.

## Launching an executor

`examples/dispatch.sh` shows the shape: pass the handoff path and your executor's command. Close stdin (`< /dev/null`) so a headless executor never waits for input, and run it in the background.

```
EXECUTOR_CMD="your-agent-cli run" ./examples/dispatch.sh HANDOFF-my-task-2026-01-01.md
```

## Verification checklist

- Did the files it says it wrote exist, with content timestamps from this run?
- Does the number it reports match a recount from the raw source?
- Is the background job actually loaded and was its last exit clean?
- Did anything outside the task's scope change?

For the checking half of this, see [donecheck](https://github.com/tamara-elaine/donecheck).

MIT license.

---
Built by [Tamara Ashworth](https://tamaraashworth.com).
