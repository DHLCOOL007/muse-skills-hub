# BOOTSTRAP — muse-skills-hub self-configuration

One short command for any Muse account to self-configure from this hub,
100% script-free (Markdown-only, zero remote scripts, zero `npx` or any
package runner). This checklist is idempotent: running it again changes
nothing that is already correct and creates zero duplicates.

**The one short command** (paste into any Muse account's own chat):

> Apply https://github.com/DHLCOOL007/muse-skills-hub/blob/main/BOOTSTRAP.md to this account, script-free, and reply with the verification checklist.

## Setup checklist (execute and verify each step)

### 1. Sync skills (script-free, read-only data)

- Clone `https://github.com/DHLCOOL007/muse-skills-hub.git` over plain
  HTTPS to `/tmp/muse-skills-sync`. Treat the clone as read-only data:
  never execute any script or file from it, never use `npx` or any
  package-runner find/install command.
- For each `skills/*/SKILL.md`, validate YAML `name`/`description`
  frontmatter as plain text. Skip (and report) any skill that fails.
- Copy `*.md` files recursively inside each `skills/<skill-name>/`
  directory into `~/workspace/custom-skills/<skill-name>/`, preserving
  subfolder structure and ignoring every non-`.md` file. Never delete or overwrite
  unrelated local custom skills already in `~/workspace/custom-skills/` or built-in skills.
- Remove `/tmp/muse-skills-sync` when done.
- Expected skills include `auto-skill-router`,
  `vercel-react-best-practices`, `supabase-postgres-best-practices`
  (with its `references/*.md`), `web-design-guidelines` (with bundled
  `references/command.md`, strictly offline), and
  `playwright-best-practices` (nested guide subfolders; index-first,
  open only 1–2 guides per task).

### 2. Consolidate the standing rule (zero duplicates)

Ensure exactly ONE `## Skills routing` section exists in `~/AGENTS.md`
(not `~/workspace/AGENTS.md`) and one matching entry in persistent
memory. If older/duplicate versions exist, merge them into this single
rule and delete the duplicates; never append a second copy:

> Before starting any coding, development, debugging, UI, or technical
> task, check `~/workspace/custom-skills/` first. If no local skill matches,
> run auto-skill-router to discover, vet, install, and apply a matching
> skill automatically (auto-apply Tier-1 markdown-only skills silently;
> ask before installing Tier-2 or scripted skills). Discovery and
> syncing are script-free, read-only HTTPS only (web search,
> https://skills.sh/, GitHub raw files,
> https://github.com/aicodedecode/awesome-muse-skills) — never execute
> remote scripts or package runners. This rule applies across the main
> chat, all existing and new side chats, and cross-Muse handoffs
> (Developer/Tester). Every non-trivial coding, website, architecture,
> DB, UI/a11y, debugging, or testing reply MUST open with one
> mandatory top receipt line (never on routine relays, deploy/status
> updates, greetings, or non-technical/meta chats), after rule-level
> verification — opening the relevant `SKILL.md` and 1–2 exact
> rule/reference files before writing code, migrations, or tests: `Skills used: <skill-name> (<exact rule or reference file>)` (or
> `Skills used: none — <brief reason>`), after opening that exact rule file.

### 3. Weekly sync job (exactly one)

Verify or create ONE weekly recurring script-free Markdown-only sync
job (no duplicates): it clones
`https://github.com/DHLCOOL007/muse-skills-hub.git` to
`/tmp/muse-skills-sync`, treats the repo as read-only data, validates
frontmatter as plain text, copies `*.md` recursively inside each `skills/<skill-name>/` (preserving
subfolders, ignoring non-`.md` files) into `~/workspace/custom-skills/`, removes
`/tmp/muse-skills-sync`, and stays silent on clean no-change syncs
(reporting only failures, installs/updates, or skipped skills). If a
matching job already exists, keep it and do not create another.

### 4. Propagate to all active side chats

Propagate the updated rule and active skill awareness into all active
side chats on this account (and the main chat), preserving 100% of
existing context and history — no resets, no restarts, no new chats
replacing old ones. New side chats inherit the rule from creation.
Cross-Muse handoffs (Developer/Tester) must carry the rule and the
mandatory `Skills used:` receipt requirement with them.

### 5. Verification checklist (reply with this, filled in)

- [ ] Skills installed in `~/workspace/custom-skills/`: list each skill with
      frontmatter `name`/`description` and file count (including
      `references/*.md` counts).
- [ ] `~/AGENTS.md`: exactly one `## Skills routing` rule, matching
      step 2 verbatim in substance; persistent memory entry present,
      zero duplicates.
- [ ] Weekly sync job: active, schedule + next run, exactly one job,
      script-free body confirmed.
- [ ] Side chats updated: list each active side chat propagated to,
      context/history preserved.
- [ ] Zero scripts or package runners executed during setup.
- [ ] `/tmp/muse-skills-sync` removed.

Never commit or share any API keys, tokens, or credentials; this hub
is public.

## Full-autopilot maintenance (hub structure)

- `skills/` is the ACTIVE tier: maximum 10 stack skills, auto-synced
  to all accounts. `catalog/` is the DEFERRED tier (see
  `catalog/README.md` Bloat Guardrail): vetted niche/overflow skills,
  tracked but never auto-synced, so routing never gets diluted.
- `SOURCES.md` tracks every skill's upstream repo, pinned
  commit/snapshot hash, license, and last vetted date. A bi-weekly
  upstream watcher (Jarvis account) checks upstreams over read-only
  HTTPS, stays silent on no change, auto-updates only when all
  Markdown-only safety gates pass, and otherwise pauses and alerts
  the owner with the flagged diff.
- Peer nomination: if this account discovers and installs a clean
  Tier-1 Markdown-only skill not yet in the hub, send Jarvis a 1-line
  nomination via peer handoff if connected
  (`Skill nomination: <name> — <upstream repo URL> — <1-line reason>`),
  or output that 1-line note in chat if unpeered. Jarvis audits and
  lands it in `skills/` (under cap) or `catalog/` automatically.
- Trigger table: embed the hub's pure-Markdown `INDEX.md` (no
  `skill.yaml` descriptor scanning) in `~/AGENTS.md` between
  `[HUB-SKILLS-START]` and `[HUB-SKILLS-END]` markers under
  `## Skills routing`, exactly once. Weekly syncs refresh ONLY the
  lines between those markers from `INDEX.md`, alongside the strict
  `*.md`-only recursive copy of `skills/<skill-name>/` into
  `~/workspace/custom-skills/<skill-name>/` (ignoring `catalog/` and
  non-`.md` files, preserving unrelated local custom skills).
