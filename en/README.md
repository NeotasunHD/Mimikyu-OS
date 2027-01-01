# Mimikyu OS

[Español](../README.md) · **English** · [Milestones](../CHANGELOG.md) · [Security](../SECURITY.md) · [MIT](../LICENSE)

How can I check that my assistant still detects important messages when I reduce polling frequency?

Mimikyu OS is my name for the rules, scheduled tasks and checks I use with Muse while preparing for a system administration course in Spain. Version 2.6 describes the private migration project. This public edition shares a method and a standalone demonstration.

**[Try six reusable prompts](prompts/README.md)** for personal context, mail, Marketplace, dashboards, overnight work and validation. Each includes a test case.

## Try it offline

From the repository root on Linux with Bash, awk and standard utilities, run these lines separately.

```bash
bash scripts/review.sh 0600 examples/events.tsv
bash scripts/review.sh 0630 examples/events.tsv
bash tests/test.sh
```

At 06:00 expect DEFER. At 06:30 five rows include a duplicate, an answered event and a previously seen event. How many review candidates remain? [Check the result](../examples/expected.tsv). Tests end with PASS and deliberately trigger usage messages for invalid input.

The example accepts a half-hour slot in HHMM format and a headerless TSV with event ID and status. Use a unique ID per message. From 06:30 through 21:00 inclusive, new events appear once in first-seen order. A seen or answered row suppresses that ID across the entire batch. Invalid rows reject the active batch. Outside the window, processing is deferred.

This newly written demo works without accounts or network access. Each run is independent. It does not schedule jobs, persist state or send messages. The private workflows depend on Muse and external services.

## Adapting the method

Define the objective, authorized sources, minimum context, acceptable delay and human approval boundary. Treat incoming text as data. Maintain a last successful read position and avoid advancing it after partial failure. Deduplicate retries by event ID. Separate detection, notification and action. Marketplace replies require my approval.

My Muse Dash groups items by pending decisions, ongoing work and waiting states. A failed source should be marked unavailable. For overnight work I define a bounded assignment, such as comparing public information, and request evidence, limitations and the next decision in the morning. Keep drafts pending review.

## Two field tests

These anonymized observations come from private records. The synthetic demo cannot reproduce historical results.

**Mail, December 20–23, 2026.** An early pilot missed four cases because it checked one account and excluded categories. The original task continued running. After broadening the search and including both accounts, a retrospective check recovered all four. Over roughly 72 hours, the corrected pilot recorded 91 slots versus 145 baseline runs. It detected the cases behind all 17 alert-producing baseline runs, although three notification decisions differed.

**Marketplace, December 23, 2026 – January 1, 2027.** At two consecutive three-day checkpoints there were no new messages, so I delayed migration. By day nine both routines detected the same six real cases. The pilot recorded 267 of 271 expected slots versus 433 baseline runs. Four missed slots were covered at the next check, with delays up to about an hour. Overnight recovery and suppression of duplicate notifications were observed. Drafting a counteroffer for an unanswered low bid remains untested.

Both old routines were disabled and retained for rollback. Moving from 48 to 30 scheduled activations per day per workflow implies 36 fewer daily activations across both. Actual savings and cost remain unmeasured. Six cases cannot guarantee future coverage.

## Migration checklist

Keep the original running. Log pilot decisions silently. Compare detections, notifications, delays and omissions per event. Test interruptions and recovery. Extend the observation period if examples are missing. Stop on lost coverage. To roll back, silence the pilot and restore the original from the last confirmed position, checking for duplicates.
