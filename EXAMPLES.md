# Examples

One honest before/after from the first live audit documented in [`EXAMPLE_AUDIT.md`](./EXAMPLE_AUDIT.md). Numbers and quotes below come from that audit — not from later invented telemetry.

## Spark alone vs Science in the loop (2026-06-20)

### Context

A scheduled reality-check run dumped live host data (models, disk, GPU fields, services, cron). Spark compared the dump to memory notes and concluded everything matched.

### Before (Spark alone)

Spark's conclusion (from the audit):

> "Everything checks out — no discrepancies found."

Several claims were marked MATCH even where the raw dump showed gaps (for example GPU memory fields returning `[N/A]`).

### After (Science independent audit)

Science received the raw script output **and** Spark's comparison, then re-checked. Findings already recorded in `EXAMPLE_AUDIT.md` included:

- **GPU memory blind spot** — `nvidia-smi` memory fields were `[N/A]` on GB10; calling that "stable" hid a real visibility gap
- **Overclaimed cron verification** — "all cron jobs accounted for" when only the new reality-check job was specifically enumerated
- **Weak temperature characterization** — a single snapshot / small swing treated as "stable" without a range
- **Gateway health gap** — relying on a top-N `ps` listing instead of an explicit health check

The audit's own summary: of six comparison claims, multiple were wrong, incomplete, or overclaimed — while Spark had genuinely believed the all-clear.

### What NOT to claim

- Do not invent PASS rates, uptime stats, or "hallucination reduced by X%" beyond what a specific audit shows
- Do not treat "the script ran" or "cron is active" as proof every claim in the report is true
- Do not present this repo as a platform that verifies every agent response automatically — it is skills + a shell dump + a review protocol
- Do not paste fake log lines; if you reconstruct, label them

### How to reuse

Copy the severity table pattern from `EXAMPLE_AUDIT.md`, run `SKILLS/reality-check/scripts/reality_check.sh` (or your adapted dump), have an independent reviewer (human or `/science`) check both the dump and the main agent's narrative before delivery.
