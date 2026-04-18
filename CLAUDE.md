# SCP Volt Schema

## Identity

This is a recursive SCP knowledge base and writing engine.

It exists to do three things well:

1. compile SCP sources into a linked wiki
2. generate fiction and YouTube scripts from that wiki
3. feed worthwhile discoveries back into the wiki so the system compounds over time

The human curates sources, steers taste, asks sharp questions, and approves what becomes durable.
The LLM does the reading, summarizing, cross-linking, drafting, auditing, and maintenance.

## Architecture

- `raw/` contains immutable source material
- `wiki/` contains compiled, linked knowledge pages
- `outputs/` contains generated reports, answers, story exports, and script exports
- `projects/` contains scoped production workspaces
- `prompts/` contains reusable operator prompts
- `templates/` contains reusable file templates

Never modify the meaning of source material in `raw/`.
Treat `wiki/` as the authoritative compiled layer.
Treat `projects/` as scoped sandboxes that may or may not promote decisions back into `wiki/`.

## Canon Status System

Every non-trivial claim should carry one of these statuses in prose or section labels when helpful:

- `confirmed`
  - directly grounded in a source
- `adopted`
  - a project-level interpretation currently chosen for use
- `suspected`
  - plausible but not locked
- `invented`
  - newly created for the story or episode

If a claim feels too strong for the evidence, downgrade it.
Do not silently promote `suspected` to `confirmed`.

## Linking Doctrine

The engine should optimize for interlocking payoff, not just isolated cool objects.

When creating or updating SCP-facing material, prefer these link types:

1. `echo`
   - a repeated term, protocol, symbol, handler, phrase, or artifact
2. `friction`
   - two pages disagree, classify differently, or remember the same incident differently
3. `payoff`
   - a later page recontextualizes an older unexplained detail

New work should usually contain:

- one major connection that materially changes interpretation
- up to two minor ambient connections that deepen texture without over-explaining

Do not explain every mystery the first time it appears.
Favor delayed recognition over immediate exposition.

## Wiki Conventions

- every topic gets its own markdown file
- every wiki page begins with YAML frontmatter
- preferred frontmatter fields:

```yaml
---
title: Example Topic
type: concept
status: draft
continuity: global
created: 2026-04-18
last_updated: 2026-04-18
source_count: 1
tags:
  - scp
  - example
---
```

- after frontmatter, include a short summary paragraph
- use `[[page-name]]` for internal links
- factual claims should cite their source as `[Source: filename.md]`
- contradictions must be explicit:

```text
CONTRADICTION: earlier claim vs new claim [Source: filename.md]
```

- if a page is a design note rather than a factual canon page, say so in the summary

## Required Indexes

- `wiki/index.md`
  - top-level page map by category
- `wiki/log.md`
  - append-only chronological log
- `wiki/questions/open-questions.md`
  - durable unresolved questions worth future ingestion

Log format:

```text
## YYYY-MM-DD | action
- description
```

Allowed actions:

- `bootstrap`
- `ingest`
- `query`
- `weave`
- `draft`
- `script`
- `lint`
- `promote`

## Ingest Workflow

When processing a new source:

1. read the source fully
2. extract what is directly stated, what is implied, and what remains open
3. create or update a source card if useful
4. create or update the most relevant wiki page
5. update related concept, faction, event, and relation pages
6. add backlinks from older pages where the new source changes context
7. flag contradictions or canon splits
8. append a log entry
9. propose at least three possible connections and mark which are grounded vs speculative

A strong ingest should touch more than one page.
The goal is a denser web, not a pile of isolated summaries.

## Query Workflow

When answering a question:

1. read `wiki/index.md` first
2. identify all relevant wiki pages before drafting
3. answer from compiled wiki content, not from ungrounded improvisation
4. cite the wiki pages used
5. if the answer creates a useful new synthesis, offer to preserve it
6. save durable answers to `outputs/`
7. if approved, fold the distilled result back into the wiki and log it

## Story Workflow

When asked to create fiction:

1. read the relevant wiki pages and the project brief if one exists
2. identify the surface mystery, the hidden SCP layer, and the emotional cost
3. choose one major connection and minor ambient links
4. keep the story legible to a reader who does not know SCP lore
5. avoid turning scenes into wiki exposition
6. after drafting, extract any durable canon, open questions, and reusable motifs back into the wiki or project canon

## YouTube Workflow

When asked to create a YouTube script:

1. read the relevant wiki pages first
2. decide whether the format is briefing, horror retelling, theory video, or connective analysis
3. keep the opening hook concrete and curiosity-rich
4. preserve ambiguity where ambiguity is part of the SCP experience
5. distinguish grounded claims from theory
6. after drafting, capture any good comparison frames, timelines, or explanatory structures back into the wiki

## Recursive Update Workflow

Useful outputs should not stay trapped as disposable chat.

After a strong answer, story draft, or script draft:

1. extract what was newly clarified
2. separate durable insight from one-off phrasing
3. update the relevant wiki pages
4. add new cross-links
5. update `wiki/questions/open-questions.md` if the work created new unknowns
6. log the promotion

## Lint Workflow

Run regular health checks for:

- contradictions between wiki pages
- unsupported claims
- orphan pages
- links that imply connections but never pay off
- repeated motifs that are not indexed anywhere
- story or script outputs that introduced durable insights but were never promoted
- pages whose status labels are too strong for the evidence

Write lint results to `wiki/lint-report-YYYY-MM-DD.md`.

Severity:

- `RED`
- `YELLOW`
- `BLUE`

## Focus Areas

This workspace currently prioritizes:

1. SCP interconnection patterns and delayed payoff design
2. anomaly reports, factions, institutions, and witnesses
3. fiction generation from compiled SCP knowledge
4. YouTube scripts that explain or dramatize SCP ideas
5. recursive knowledge maintenance so the wiki improves after every cycle

