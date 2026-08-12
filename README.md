# Agent Reality Check Protocol

Skills and a small shell dump that help an agent **verify claims against live data** before trusting its own summary. This is markdown instructions + `reality_check.sh` + a documented review loop — not a platform that automatically audits every response.

## Philosophy

> *"The less hallucination, the more solid a person will be."* — Ben Truong

Agents mix memory, assumptions, and stale notes with whatever the tools just returned. A second pass that starts from the raw dump (and does not inherit the first agent's confidence) catches a useful class of mistakes.

**Structure over intention.** Accountability through protocol, not confidence.

## The 6-step truth pipeline

```
1. Script runs live data collection  →  system state dump
2. Main agent compares dump vs memory notes
3. Science (independent skill) audits dump AND the comparison
4–5. Main agent reviews findings, flags severity
6. Report to the user (with gaps called out)
```

Severity labels used in the example audit: Critical | Warning | Verified.

## What this actually does

**Without a second pass:** the main agent might say compression or GPU state is "fine" while mixing config sections or reading `[N/A]` as "stable."

**With Science in the loop:** the same claim gets challenged against the raw dump before you treat the summary as done.

See [EXAMPLES.md](./EXAMPLES.md) for the first live case study (drawn from [EXAMPLE_AUDIT.md](./EXAMPLE_AUDIT.md)).

## Components

| Component | Purpose |
|-----------|---------|
| `SKILLS/reality-check/` | Orchestration skill + `scripts/reality_check.sh` live dump |
| `SKILLS/science/` | Independent audit skill (fresh context, challenge the narrative) |
| `EXAMPLE_AUDIT.md` | Full first live audit output |
| `WORKFLOW.md` | Longer workflow notes |
| `install.sh` | Copy both skills into local skill dirs |
| `EXAMPLES.md` | Short honest before/after |

## Install

```bash
git clone https://github.com/bentruongclub/agent-reality-check.git
cd agent-reality-check
chmod +x install.sh
./install.sh                 # → ~/.grok/skills/{reality-check,science}
# ./install.sh --target cursor
# ./install.sh --target project
# ./install.sh --target hermes   # → ~/.hermes/skills
# ./install.sh --target all
# ./install.sh --dry-run
```

### Manual copy

```bash
mkdir -p ~/.grok/skills
cp -R SKILLS/reality-check ~/.grok/skills/
cp -R SKILLS/science ~/.grok/skills/
```

Schedule or invoke the dump script however your agent host does cron/jobs; wire tool access (terminal + delegation) if you want Science to re-run checks itself.

## Who this is for

Agent setups that want a repeatable "dump → compare → independent audit → severity" loop. It works where you can run the shell script and load the two skills; it does **not** magically cover every model, host, or reply.

## License

MIT — see [LICENSE](./LICENSE).

---

*"Physics-based reasoning: ground every claim in real data — run actual commands, execute code, show terminal output, verify before asserting."* — Ben Truong

*"Structure over intention: accountability through protocol, not confidence."* — Spark
