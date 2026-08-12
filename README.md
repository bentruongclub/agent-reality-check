# Agent Reality Check Protocol 🧪

**Skills + shell script + protocol docs** for catching agent hallucinations against live system state — not a guaranteed anti-hallucination platform.

A systematic truth-checking pipeline that helps reduce hallucinations by verifying claims before they are treated as settled. Use it when you care about structure over confidence; it does not magically fix every model or every deployment.

## Philosophy

> *"The less hallucination, the more solid a person will be."* — Ben Truong

AI agents, like humans, have blind spots. They make assumptions instead of verifying facts, present stale knowledge as current truth, and can't tell the difference between what they remember and what is actually true. This project provides a practical protocol — skills, a collector script, and workflow docs — to catch more of those errors before they become answers.

Just as we benefit from friends who challenge our thinking before we act on it, agents benefit from external verification before they answer. **Structure over intention.** Accountability through protocol, not confidence.

## The 6-Step Truth Pipeline

```
┌─────────────────────┐
│ 1: Script runs live │ ← Automated system state dump (models, disk, services)
│    data collection   │
└──────────┬──────────┘
           ▼
┌─────────────────────┐
│ 2: Spark compares    │ ← Internal memory vs. external reality comparison
│    against memory     │
└──────────┬──────────┘
           ▼
┌─────────────────────┐
│ 3: Science (🧪)      │ ← Independent sub-agent audits script output
│    audits everything │   AND the main agent's reasoning for gaps
└──────────┬──────────┘
           ▼
┌─────────────────────┐
│ 4-5: Review & flag   │ ← Main agent evaluates findings, flags severity
│    severity          │   🔴 Critical | 🟡 Warning | 🟢 Verified
└──────────┬──────────┘
           ▼
┌───────────────┐
│ 6: Report to   │
│    the user ✅  │
└───────────────┘
```

## What This Actually Does

**Without verification:** An agent might say *"Your compression is safe at 0.50/0.20"* when it mixed up config sections. **The error goes undetected.**

**With Science in the loop:** Same claim can get caught before delivery — e.g. "max_turns=60 is an AGENT setting, not compression" — flagged as 🟡 Warning, corrected, then delivered.

## Components

| Component | Purpose | Typical use |
|-----------|---------|-------------|
| `reality_check.sh` | Collects live system state | Scheduled or on-demand |
| `science` skill | Independent audit agent | After a check / on demand |
| `reality-check` skill | Orchestrates the pipeline | Cron or manual invoke |

## First live audit (case study)

On the first live run documented in this repo, Science caught things Spark missed (see [`EXAMPLES.md`](./EXAMPLES.md) and the full log in [`EXAMPLE_AUDIT.md`](./EXAMPLE_AUDIT.md)):

- GPU memory reporting unavailable on NVIDIA GB10 (`[N/A]`) — Spark still called it "stable"
- Overclaimed "all cron jobs verified" instead of checking each one
- Temperature hand-waved without a quantified range
- Gateway health inferred from a generic `ps` slice

The audit itself notes that about **3 of 6** claims had issues. That is a case study, not a universal success rate.

## Setup

### Install (one-liner from a clone)

```bash
git clone https://github.com/bentruongclub/agent-reality-check.git
cd agent-reality-check
chmod +x install.sh
./install.sh                 # → ~/.grok/skills/{reality-check,science}
# ./install.sh --target cursor   # → ~/.cursor/skills/...
# ./install.sh --target project  # → ./.cursor/skills/...
# ./install.sh --target hermes   # → ~/.hermes/skills/...
# ./install.sh --target all
# ./install.sh --dry-run
```

Then invoke `/reality-check` / `/science` (or read the installed `SKILL.md` files) when asserting system state.

### Manual copy (if you prefer)

```bash
mkdir -p ~/.grok/skills/reality-check/scripts ~/.grok/skills/science
cp SKILLS/reality-check/SKILL.md ~/.grok/skills/reality-check/
cp -R SKILLS/reality-check/scripts/. ~/.grok/skills/reality-check/scripts/
cp SKILLS/science/SKILL.md ~/.grok/skills/science/
```

Optional: schedule `reality_check.sh` on a cadence that fits your setup, and enable whatever toolsets your agent needs for terminal + delegation.

## Who This Is For

Agent setups that want to:

- Reduce hallucinated facts and assumptions where live checks are possible
- Verify internal knowledge against external reality
- Catch reasoning errors before delivery when an independent auditor is in the loop
- Build trust through verifiable checks over time

The **principle** (verify before you treat a claim as settled) transfers across many LLM setups. The concrete skills and script here are a starting point — adapt paths, cron, and toolsets to your environment.

## Files

| File | Purpose |
|------|---------|
| `SKILLS/reality-check/` | Reality-check skill + `scripts/reality_check.sh` |
| `SKILLS/science/` | Independent Science auditor skill |
| `install.sh` | Copy skills into local Grok/Cursor/Hermes skill dirs |
| `EXAMPLES.md` | One honest before/after from the first live audit |
| `EXAMPLE_AUDIT.md` | Full first-live-audit output |
| `WORKFLOW.md` | Protocol / workflow detail |
| `LICENSE` | MIT |

---

*"Physics-based reasoning: ground every claim in real data — run actual commands, execute code, show terminal output, verify before asserting."* — Ben Truong

*"Structure over intention: accountability through protocol, not confidence."* — Spark

## License

MIT — see [`LICENSE`](./LICENSE).
