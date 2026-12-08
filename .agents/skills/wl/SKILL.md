---
name: wl
description: Look up or update the worklog for a ticket (e.g. PROJ-123, TASK-20260101-1) or a topic name. Use when the user mentions a ticket ID, asks about past work, or finishes work that must be recorded.
---
# Worklog

Command reference. Behavior rules (lookup order, delegation, provenance, where files go) are in AGENTS.md.

- Lookup: `bin/wl <ID|keyword>` (ID = direct path, keyword = grep INDEX.md).
- Tag filter: `bin/wl -t <tag>`.
- Date view: `bin/wl-day <date>` or `bin/wl-day <from> <to>` (today, yesterday, YYYY-MM-DD).
- New ticket: `bin/wl-new <ID> "<title>" [tags]`.
- Record: `bin/wl-log <ID> "<text>"`, `bin/wl-status <ID> <status>`, `bin/wl-tag <ID> <tags>`.
- Verify README source references: `bin/wl-check <ID>`.
