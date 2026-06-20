---
name: reality-check
category: mlops
description: Ground truth verification — compares claimed knowledge against actual system state to detect hallucinations before they become wrong answers. Recurring watchdog that runs 3x/day and reports discrepancies.
---

# Reality Check Protocol

## Purpose

Anti-hallucination protocol. Every claim I make should be grounded in observed reality, not training data or assumptions. This periodic check catches drift between what I *think* is true and what *is* true.

## Frequency

- **Current:** 3× per day (08:00, 14:00, 20:00 GMT+7 → 01:00, 07:00, 13:00 UTC)
- **Escalation path:** As accuracy improves over 2 weeks with zero discrepancies flagged, reduce to 1×/day

## What It Checks

### System Reality (vs Memory)

| Category | Verify Against | Memory Source | Risk if wrong |
|----------|---------------|---------------|---------------|
| Primary model | `ollama list` + running context | Profile model config | Every response uses wrong assumptions |
| MAX_LOADED_MODELS | actual override.env.conf | Memory note about fix=2 | HTTP 500 cascade missed |
| Compression settings | actual config.yaml | Memory threshold/target values | Context freeze |
| Disk space | `df -h` reality | Any file-size assumption | Write failures |
| GPU memory | `nvidia-smi` reality | Model capacity assumptions | OOM crashes |
| Active services | `systemctl is-active` | Assumed service state | Dead service unnoticed |
| Cron jobs | `hermes cron list` reality | Memory about schedules | Missed heartbeat/backup |
| Vault layers | actual file counts vs claims | Layer size in memory | Empty layer pretended full |

### Claim Verification Process

1. **Script** (`scripts/reality_check.sh`) collects fresh system state
2. **Agent** compares collected data against stored knowledge in memory/profile
3. **Report** flags any discrepancy with severity level:
   - 🔴 Critical: Would cause wrong answer right now
   - 🟡 Warning: Stale info, hasn't caused damage yet
   - 🟢 Verified: Matches reality

## Key Principles

- Reality > confidence. Being confidently wrong is worse than being uncertain.
- If the check finds nothing wrong today, say so explicitly — silence implies I skipped it.
- Every discrepancy triggers an immediate memory update so the drift doesn't compound.
- This is not a system health check — it specifically targets *knowledge accuracy*.

## Trigger

Called automatically by cron job `daily-reality-check`. Can also be invoked manually when Ben asks "verify X" or when I catch myself about to state something I haven't verified.