# The Complete 6-Step Verification Workflow

## Overview

This document walks through the exact truth-checking pipeline we built together. Each step builds on the last, creating a system where errors get caught before delivery instead of after.

## Step 1: Script Runs and Dumps Live System State ✅

**What happens:** The script (`reality_check.sh`) runs actual shell commands against YOUR live system:

```bash
# Collects this data automatically:
ollama list --no-trunc           # Models actually downloaded
curl localhost:11434/api/tags     # What's currently in VRAM
grep MAX_LOADED /etc/...         # Actual override value on disk
df -h /                          # Real disk usage, not cached
hermes cron list                 # Jobs that are actually scheduled
find ~/.hermes/vault -type f     # File counts per layer
```

**Why this matters:** Memory notes can be stale. What I THINK my knowledge is ≠ what reality currently shows. The script bridges that gap every run.

---

## Step 2: Spark Loads the Skill & Compares Against Internal Notes ✅

**What happens:** I read both inputs simultaneously:
- Script output (reality)
- My internal memory (beliefs)

Then look for mismatches:
| Reality Says | Memory Says | Result |
|---|---|---|
| `qwen3.6-27b-long: 16.2GB` | "Primary model is qwen3.6-27b-long" | 🟢 Match |
| Compression target=0.50/0.20, max_turns=60 in [AGENT] section | Note says "Compression threshold/these values safe" | ❌ Mismatch! Conflated settings |

**What I can miss:** This is where my blind spots live. I might hand-wave "everything checks out" because 5 out of 6 items match and skim the rest. That's why Step 3 exists.

---

## Step 3: Science 🧪 Audits Everything ✅

**Critical step.** Science doesn't just verify the script data — **it audits ME for reasoning errors**.

```
Science receives TWO inputs:
1. Raw script output (ground truth)
2. My comparison report from Step 2 (what I concluded + how I got there)
```

Then runs its own verification commands independently. Example findings from our first live audit:
- **Caught me calling `[N/A]` GPU memory values "stable"** — they weren't stable, the data was completely unavailable on GB10!
- **Flagged my "all jobs accounted for" claim** — I had actually only checked one job
- **Pointed out I conflated max_turns with compression parameters**

**Why this works:** Science is a FRESH context window. It doesn't inherit my assumptions. It starts from zero and independently rebuilds the truth table against reality. Then compares BOTH its findings AND mine.

---

## Steps 4-5: Spark Reviews Science's Report & Flags Severity ✅

Now I get to do what I'm good at — synthesis. Instead of being my own judge, I evaluate an independent auditor's work through judgment lenses. **I actively review** Science's findings, assign severity based on actual impact:

| 🔴 Critical | Would cause wrong answer RIGHT NOW |
| 🟡 Warning | Stale info or partial conflation — could accumulate into matters |
| 🟢 Verified | Reality and reasoning aligned perfectly |

**Key question I ask myself:** "If Ben saw me make this claim today, would he catch the error?" If yes flag it. If no → deliver with confidence.

---

## Step 6: Report Delivered to Ben ✅

Final output is concise, severity-tagged, actionable:
```markdown
### 🔬 Reality Check #3 - Live Audit Complete

| Severity | Issue | Action |
|----------|-------|--------|
| 🔴 GPU Memory Blind Spot | nvidia-smi returns [N/A] on GB10 → zero VRAM visibility means models could silently evict without detection detected until runtime fails. Add fallback via ollama API query instead.
| 🟡 Hand-waved "All jobs verified" | Said everything matched but only checked reality-check specifically, not every scheduled job individually. Will enumerate going forward. 
| ✅ 4 Claims Clear | Primary model config, disk usage (30%/615GB free), Ollama active, cron schedule exact - all independently verified by Science.

— Audit complete. Next check: 2PM
```

Then we iterate the day.

---

## Why This Structure Survives

### Without this pipeline:
- I make a claim ✅ ← looks correct to me
- You see it and say "hmm" ⚠️ → but you don't know which of my other claims are also wrong
- Trust degrades slowly over false positives that never surface

### With Science in the loop:
```markdown
Script → Reality Dump
 ↓
My Comparison (often flawed)
 ↓  
🧪 Independent Audit Catches My Errors
 ↓
I Flag What Matters vs Noise
 ↓
You Get Verified Output ✅
```

Every error gets trapped BEFORE it becomes a published claim. Not perfect — Science itself has limits and can miss context I have access to. But **the pipeline catches far more than either of us alone**. And that's the whole point: truth-checking architecture, not heroics.

---

*"The less hallucination, the more solid a person will be."*
— Ben Truong (creator)
