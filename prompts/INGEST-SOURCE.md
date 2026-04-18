# Ingest Source Prompt

```text
Read `CLAUDE.md` first.

Then ingest `[FILENAME]` from `raw/`.

Process it as a recursive SCP knowledge-base update:

1. Read the full source.
2. Separate direct claims, implications, and open questions.
3. Create or update the most relevant wiki page.
4. Update any related concept, relation, faction, event, or question pages.
5. Add backlinks where older pages gain new meaning.
6. Flag contradictions explicitly.
7. Propose at least 3 possible connections:
   - grounded connection
   - plausible speculative connection
   - delayed-payoff connection worth saving for later
8. Append the ingest to `wiki/log.md`.

Keep citations in `[Source: ...]` format.
Do not modify the raw source.
```

