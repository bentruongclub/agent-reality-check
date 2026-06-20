# Agent Reality Check Protocol 🧪

**Anti-hallucination architecture for AI agents.** A systematic truth-checking pipeline that reduces hallucinations through automated verification before every response reaches the user.

## Philosophy

> *"The less hallucination, the more solid a person will be."* — Ben Truong

AI agents, like humans, have blind spots. They make assumptions instead of verifying facts, present stale knowledge as current truth, and can't tell the difference between what they remember and what is actually true. This project provides a systematic way to catch those errors before they become responses.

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
│ 3: Science (🧪)      │ ← Independent sub-agent audits BOTH the script output
│    audits everything │   AND Spark's reasoning for errors, assumptions, gaps
└──────────┬──────────┘
           ▼
┌─────────────────────┐
│ 4-5: Spark reviews   │ ← Main agent evaluates Science's findings, flags severity
│    & flags severity  │   🔴 Critical | 🟡 Warning | 🟢 Verified
└──────────┬──────────┘
           ▼
┌───────────────┐
│ 6: Report to   │
│    the user ✅  │
└───────────────┘
```

## What This Actually Does

**Without verification:** Spark might say *"Your compression is safe at 0.50/0.20"* when it mixed up config sections. **The error goes undetected.**

**With Science in the loop:** Same claim gets caught before delivery — "max_turns=60 is an AGENT setting, not compression" — flagged as 🟡 Warning, corrected, then delivered.

## Components

| Component | Purpose | Runs |
|-----------|---------|------|
| `reality_check.sh` | Collects live system state | 3× daily (cron) |
| `science` skill | Independent audit agent | On-demand + after every check |
| `reality-check` cron | Orchestrates the pipeline | Scheduled automatically |

## Results from First Live Audit

When this was tested, Science caught **things Spark missed**:
- GPU memory reporting completely unavailable on NVIDIA GB10 (labeled `[N/A]`) — Spark called it "stable"
- Overclaimed "all cron jobs verified" instead of actually checking each one
- Conflated agent max_turns with compression parameters

## Setup

1. Copy skills into `~/.hermes/skills/`
2. Install script to `~/.hermes/scripts/reality_check.sh`
3. Schedule cron job with verification toolsets enabled:
   ```yaml
   enabled_toolsets: ["terminal", "delegation"]
   ```
4. Configure your frequency (start 3×/day, reduce as accuracy improves)

## Who This Is For

Any AI agent system that wants to:
- ✅ Reduce hallucinated facts and assumptions
- ✅ Verify internal knowledge against external reality
- ✅ Catch reasoning errors before delivery to users
- ✅ Build trust through verifiable accuracy over time

The protocol works with any LLM, any toolset, any deployment. The principle is universal: **verify before you deliver.**

---

*"Physics-based reasoning: ground every claim in real data — run actual commands, execute code, show terminal output, verify before asserting."* — Ben Truong

*"Structure over intention: accountability through protocol, not confidence."* — Spark
