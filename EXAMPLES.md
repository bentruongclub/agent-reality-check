# Examples

One honest before/after from the first live audit in [`EXAMPLE_AUDIT.md`](./EXAMPLE_AUDIT.md). Summaries below are **reconstructed from that audit** for readability — not new metrics, and not a claim of production telemetry beyond what the audit already records.

## First live reality check (Spark + Science)

### Context

Spark compared live `reality_check.sh` output against memory notes, then Science 🧪 (fresh sub-agent context) audited both the script dump and Spark's reasoning.

### Before — Spark alone

Spark's conclusion (from the audit):

> "Everything checks out — no discrepancies found."

### After — Science in the loop

Science caught issues Spark had marked as matches, including:

| Finding | What went wrong |
|---------|-----------------|
| GPU memory `[N/A]` | nvidia-smi memory fields returned `[N/A]` on NVIDIA GB10; Spark still called them "stable" instead of treating the gap as a blind spot |
| Overclaimed "all cron jobs" | Phrase implied every job was verified; only the new reality-check job was specifically enumerated |
| Temp hand-wave | Temperature characterized as stable without quantifying range (audit notes movement under load) |
| Gateway `ps` gap | Script relied on a generic top-`ps` slice; no explicit gateway health check |

The audit already states that **~3/6 claims had issues** (wrong, incomplete, or overclaimed) — cite that from `EXAMPLE_AUDIT.md`; do not invent a new percentage.

### What NOT to claim

- Do not say "everything checks out" when any field is `[N/A]` or unverified
- Do not treat "list present" as "every item audited"
- Do not invent PASS rates, severity counts, or hardware results beyond the audit
- Do not present reconstructed summaries as verbatim terminal exports

### Full output

See [`EXAMPLE_AUDIT.md`](./EXAMPLE_AUDIT.md) for the complete script dump, claim table, Science findings, and severity summary.
