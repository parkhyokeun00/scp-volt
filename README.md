# SCP Volt

SCP Volt is a recursive SCP knowledge, story, and YouTube script engine.

The human curates sources, directs taste, and decides what is worth keeping.
The LLM reads, links, drafts, audits, and folds useful outputs back into the wiki.

This workspace is built around one creative belief:

> SCP feels electric when one isolated report suddenly connects to another report in a way that feels both inevitable and unsettling.

That means the engine is not just for summarizing SCP articles.
It is for building a compounding web of anomalies, institutions, witnesses, false leads, and delayed payoffs.

## Core Loop

1. Drop source material into `raw/`.
2. Ingest it into `wiki/`.
3. Ask for connections, tensions, and open questions.
4. Use the wiki to draft fiction or YouTube scripts.
5. Distill new insights back into `wiki/`.
6. Run lint passes so errors do not quietly compound.

## Workspace Layout

- `CLAUDE.md`
  - master schema for the agent
- `WORKFLOW.md`
  - practical operating flow
- `raw/`
  - immutable inputs
- `wiki/`
  - compiled SCP knowledge graph in markdown
- `outputs/`
  - reports, scripts, story exports
- `prompts/`
  - copy-paste prompts for ingest, querying, weaving, drafting, and linting
- `templates/`
  - reusable templates for wiki pages, source cards, scripts, and checks
- `projects/`
  - scoped production folders for a specific story, episode, or experiment
- `scripts/`
  - helper scripts for project setup

## Quick Start

1. Read `CLAUDE.md`.
2. Put initial source notes or SCP material in `raw/`.
3. Start with `prompts/INGEST-SOURCE.md`.
4. Build link density with `prompts/LINK-WEAVER.md`.
5. Draft from the wiki with `prompts/STORY-ROOM.md` or `prompts/YOUTUBE-SCRIPT.md`.
6. Save the useful output and recurse it back into the wiki with `prompts/WIKI-GARDENER.md`.

## New Project

Create a scoped production workspace from the template:

```powershell
.\scripts\new-project.ps1 -ProjectId site-19-ghostlight -Title "Site-19 Ghostlight" -Mode hybrid
```

Valid modes are `story`, `youtube`, `hybrid`, and `research`.

## Default Rule

Keep global knowledge in `wiki/`.
Keep one-off production work in `projects/<project-id>/`.
Only promote ideas into the global wiki when they survive contact with sources, drafting, and audit.

