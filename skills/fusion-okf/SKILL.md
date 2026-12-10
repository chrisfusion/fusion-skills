---
name: fusion-okf
description: Read, extend and plan with the fusion-okf knowledge bundle - the OKF bundle that holds all cross-repo knowledge about the fusion platform, release 1.0 (as it is on main) and release 2.0 "Citadel" (planned, later implemented). Use this skill whenever the user plans or changes a feature, idea, initiative, decision, milestone or task for 2.0/Citadel or multi-tenancy; whenever knowledge about any fusion-* service, contract, CRD, API, convention, operation or known issue is added, corrected or looked up; whenever a 2.0 feature is implemented and its knowledge has to be recorded; and whenever someone asks "how does X work in fusion" or "what is planned for Y" - even if they don't mention okf or the bundle by name.
---

# fusion-okf

The fusion-okf repo holds one [Open Knowledge Format](https://github.com/open-knowledge-format/open-knowledge-format) (v0.3) bundle with the whole knowledge about the fusion platform. It is a sibling of the fusion-* repos, so from any of them it is `../fusion-okf` (bundle in `bundle/`).

**Read `fusion-okf/README.md` before writing anything.** It is the single source for the page format: required fields, `x-fusion-*` keys, plan fields, release rules, a task template, and the make targets. This skill does not repeat those rules; it says how to work with the bundle.

## Two worlds - always know which one you are in

Every page names its release in `x-fusion-release`:

- **1.0** - the platform as it is today on main. Current-state pages (everything outside `plans/`) describe it and are checked against the repos. The repos' CLAUDE.md files stay as they are for 1.0 work.
- **2.0, named Citadel** - planned under `bundle/plans/`, umbrella `plans/platform-2.0/initiative.md`. It builds on 1.0 but rethinks many decisions. 2.0 is implemented from this bundle: for 2.0 work the bundle wins over the CLAUDE.md files, which only hold Claude-related things. Once a 2.0 feature is implemented, its current-state page is marked `"2.0"` and sits next to the 1.0 pages; the 1.0 pages are not rewritten.

Before answering or writing, decide which world the question is about. If it is unclear, ask. When you answer from the bundle, say which release a statement belongs to - mixing a 2.0 plan into a description of 1.0 is the main mistake this structure exists to prevent.

## Pick the mode

| The user wants to... | Mode |
|---|---|
| plan or change something for 2.0 (idea, requirement, decision, design, milestone, task) | [Planning](#planning-20) |
| add or fix knowledge about the platform as it is | [1.0 knowledge](#10-knowledge) |
| record a 2.0 feature that has been implemented | [2.0 knowledge](#20-knowledge) |
| only know something | Answer from the bundle, name the release, cite the page path |

## Planning (2.0)

The user has a clear idea of how things should work. The job is to write down exactly that, not to design for them.

**Work in small, confirmed steps.**

1. Collect what the user says, in their words. Show the collected points as a numbered list and keep showing the current state after each addition.
2. Write to the bundle only when the user says so ("write it", "add it"). Until then, nothing changes on disk. If they say "collect", keep collecting.
3. After writing, show what changed.

**Do not invent.** No requirements, problems, scope, milestones, tasks, names or `x-fusion-affects` links the user didn't state. Start with the smallest page that fits (usually one `Idea` page in `plans/ideas/`) and add structure only when asked. If a point could be a problem, a requirement, a constraint or an idea, propose a section and let the user decide.

**Ask only about real gaps** - something the user's own words leave ambiguous, or a conflict with existing knowledge. Offer two or three concrete readings instead of an open question. Don't ask about things you imagined.

**Check every point against what exists, and say the result:**

- the original multi-tenancy plan, `fusion-shared/docs/multi-tenancy.md` (cite W-numbers such as W15, and Q-numbers)
- the 1.0 pages the point touches
- earlier 2.0 decisions in `plans/`

Mark each as ✅ matches, ⚠️ changes or contradicts, ➕ new. When the original plan already answers a question, show what it says; the user often answers "take the idea from multi-tenancy". When a point contradicts something, name it and let the user decide - never resolve it silently.

**When the user asks for suggestions** (names, options, how something could work), give a short list with one-line reasons and let them choose. Present design options as options, not as decisions.

**Where things go:**

- one idea → `plans/ideas/<name>.md` (`type: Idea`)
- multi-tenancy → `plans/multi-tenancy/` (initiative, design, `decisions/`, `changes/`, `milestones/`, `tasks/`)
- decisions the user made → a `Decision` page with `x-fusion-lifecycle: accepted`, every point marked ✅/⚠️/➕, and the open issues listed at the end
- the user is the author of planning content: `generated: { by: human:chrisfusion, ... }`

Existing pages that a new decision contradicts are not changed on your own; list them and ask how to handle them.

## 1.0 knowledge

Knowledge about 1.0 comes from the repos, not from memory.

1. Read the source (CLAUDE.md, code, Helm values, CHANGELOG) in the sibling repo.
2. Write or update the page with `x-fusion-release: "1.0"`. Every claim cites a source: a `sources` entry with a `repo://<repo>/<path>` URI and a footnote `[^id]`.
3. Describe only what is on main. Plans are mentioned as a link (`Planned: [x](/plans/...)`), never as text - the checker warns about planning words outside `plans/`.
4. A bug, inconsistency or stale doc you notice goes into `issues/` as a `Known Issue` with `x-fusion-resolution: unresolved`.
5. Bump `generated.at` for meaningful content changes only. A changed page loses its human review; that is intended.

## 2.0 knowledge

When a 2.0 feature is implemented, record it as current state:

1. Write the page from the implementation (sources and footnotes as in 1.0), with `x-fusion-release: "2.0"`.
2. Put it next to the 1.0 page it changes; leave the 1.0 page as it is. Link the two.
3. Set the plan pages that are done to `x-fusion-lifecycle: done` and keep them as history.

## After every change

Run from the fusion-okf root (both run in Docker):

```bash
make index && make check
```

`make index` regenerates every `index.md` and the Relations blocks of plan pages - never edit those by hand. `make check` must end with `0 error(s)`. Warnings about verifications older than `generated.at` mean the user has to re-review that page; report them.

Then add an entry to `bundle/log.md` under today's date (newest date first, no frontmatter).

## Never

- **Mark a page verified** without the user's explicit approval. When they say they reviewed pages, run `make verify PAGES="..."`.
- **Commit or push** - the user commits by hand. Never add AI attribution anywhere.
- **Change other repos** (CLAUDE.md files, fusion-shared docs) unless the user asks; note the need instead.
- **Put internal details into fusion-shared** - it is a public repo.
