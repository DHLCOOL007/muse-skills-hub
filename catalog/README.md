# catalog/ — Bloat Guardrail

Two-tier layout so agent skill routing never gets diluted:

- **`skills/` — active tier, maximum 10 skills.** These are the
  active-stack skills auto-synced to every Muse account
  (`~/workspace/custom-skills/`) by the weekly script-free sync. If it is in
  `skills/`, every account loads awareness of it — so only proven,
  stack-relevant skills belong here.
- **`catalog/` — deferred tier, no auto-sync.** Deferred, niche, or
  overflow skills live here (for example `vercel-composition-patterns`
  once added later, post-freeze). Catalog skills are vetted and
  tracked in `../SOURCES.md` but are NOT synced to accounts and do
  NOT enter routing until promoted.

## Rules

1. Active cap is hard: when `skills/` reaches 10, new clean Tier-1
   skills go to `catalog/` — or an active skill is demoted to
   `catalog/` first. Never exceed 10 active.
2. Promotion (`catalog/` → `skills/`) requires: still 100%
   Markdown-only under the autopilot gates in `../SOURCES.md`,
   relevant to the active stack, and a free active slot.
3. Demotion (`skills/` → `catalog/`) for skills that fall out of the
   active stack or fail in practice; accounts drop them on next sync
   awareness update, nothing is deleted from the hub.
4. Catalog skills follow the same safety gates as active ones:
   Markdown-only, zero scripts, zero `npx`, zero remote-fetch
   snippets, zero hidden instructions, clean secret scan, tracked in
   `../SOURCES.md` with tier `catalog`.
5. Peer nominations that are clean but niche/deferred, or that arrive
   while the active tier is at cap, land here automatically.

## Current catalog

- _(empty — `vercel-composition-patterns` is deferred until
  post-freeze and will land here first when added.)_
