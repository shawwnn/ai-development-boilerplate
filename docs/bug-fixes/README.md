# Bug-Fix Library

This directory is a searchable, wiki-style library of specific bugs and errors that agents actually investigated and
fixed. Every agent must add one entry for each bug fix or error resolution, using the template in
`BUG-FIX-TEMPLATE.md`.

The library explains the problem, reason or root cause, fix and evidence. `docs/CHANGELOG.md` remains the human-facing
project history and should contain a concise summary of the change; it does not replace the detailed bug-fix entry.

## Search and naming

- Use one Markdown file per specific bug or error.
- Name entries `YYYY-MM-DD-short-searchable-slug.md`.
- Put the exact error text, affected area and useful search terms in the title and symptom section.
- Keep this index updated with one row per entry. Search the directory with `rg -n "term" docs/bug-fixes`.
- Do not create an entry for a suspected issue that was not investigated, or for a fix that was not actually made.

## Entries

No bug-fix entries have been recorded yet.

| Date | Title and search terms | Area | Status | Entry |
|---|---|---|---|---|

## Required record fields

Each entry must identify the specific bug or error, symptoms and impact, reason or root cause, chosen fix, affected
files, verification evidence, status, remaining risk and links to the related story, changelog and handoff when
available.
