---
name: weekly-review
description: Run the weekly AI OS maintenance — triage 60_inbox, propose promotions to memory/context, update project status. Use when the owner says "weekly review".
---
# Weekly review

## Steps
1. Read `60_inbox/session-log.md` entries from the last 7 days.
2. List every file in `60_inbox/` named `*_proposal_*`. For each, recommend: PROMOTE (to which file), EDIT, or DELETE — one line of reason.
3. For each file in `10_context/projects/` with `status: active`, list open items from the session log and suggest updated "Current state" and "Next actions".
4. Flag any repeated workflow (3+ times in the log) as a skill candidate.
5. Write the result to `70_outputs/YYYY-MM-DD_weekly-review.md`.
6. Ask the owner which proposals to accept. Apply only the ones they accept, then delete the handled proposal files.

## Rules
- Never change protected folders without the owner's yes on that exact change.
- Max 1 page.
