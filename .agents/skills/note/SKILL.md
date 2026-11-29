---
name: note
description: Save something in Luiz Gustavo's Obsidian vault - a demand or task, a meeting, a diary entry, a study roadmap or study note, a flashcard, a reference, or a loose capture. Use when he wants to save, jot down, register, add a task, log a meeting or plan studies. Follows the vault rules of the `vault` skill and the files in `templates/`.
---

# Note

Saves content to the vault. Read the `vault` skill first: it has the vault location, the map and the rules. This skill only says where each kind of content goes and how to write it.

## Where it goes

| Content | Destination | How |
| --- | --- | --- |
| Demand, task, deadline | `vida/demandas.md` | One line: `- [ ] text (prazo DD/MM)`. Under `## Agora` or `## Depois`. When done, move to `## Feito`. Never delete. |
| Meeting | `meetings/YYYY-MM-DD-assunto.md` | From `templates/meeting.md`. The user's next steps also become lines in `demandas.md`, linking the meeting (example below). |
| Diary | `vida/diario/YYYY-MM-DD.md` | From `templates/daily.md`. Save his text exactly as given. |
| Study roadmap | `learning/<trilha>/index.md` | From `templates/roadmap.md`. One checkbox per step. |
| Studied concept | The existing note of that trail or subject | Add to the canonical note, under its existing heading. A new note only inside the trail, and only if no note fits. |
| Flashcard | `flashcards/<assunto>.md` | From `templates/flashcard.md`. Add to the subject's file if it exists. Never touch the `<!--SR:...-->` lines: they are the review schedule. |
| Source or link for consultation | `references/<slug>.md` | Title, link, one to three lines on why it matters. |
| Anything else | `## Capturas` of today's diary note | Say where it went. |

Example of a demand that came from a meeting:

```md
- [ ] Enviar o cronograma ao Jayme (prazo 05/11) [[meetings/2026-09-30-orientacao|reunião]]
```

If two destinations are equally likely, ask. Otherwise capture and report.

## Steps

1. Pick the destination from the table. Do not invent a new one.
2. Search for an existing note on the subject (`vault` skill, Search; `~/Documents/vault`). If one exists, add to it.
3. Otherwise, for a meeting, diary or roadmap, read the file in `<vault>/templates/` and fill it in. For other new notes, use `# Title` and the content, with no frontmatter.
4. Write. Keep it short (see below).
5. Read back what you changed. Check links point to existing notes.
6. Tell the user in one or two lines: the path and what was added.

## How to write

- Informal, direct, short sentences. No corporate speak, no filler. No em dashes: use periods.
- Portuguese for ideas, meetings, study notes and process. English for technical or code-heavy material when the source is in English.
- Bold only for a key term on its first mention. No emoji.
- Math: `$...$` inline, `$$...$$` only for a formula on its own line.
- Distill, do not transcribe. Meeting: summary in up to 3 lines, at most 5 decisions, plain bullets for next steps. If given an audio transcription, keep only the summary, never the full transcription.
- Do not invent participants, dates, decisions or sources. Leave an unknown field empty or leave it out.
- Study notes: keep what the source says apart from the user's own interpretation. Do not fill gaps from memory. If the source or excerpt is missing, say what is missing.
- Files the user is writing (diary, drafts): create only the minimum asked for (title and what he gave). Do not add outlines, questions, summaries or placeholders. Review in chat unless he asks you to save.

## Templates

The templates in `<vault>/templates/` are the source of truth for the format. They use the Obsidian core placeholders `{{title}}` and `{{date}}`: replace them yourself. Do not copy their structure into other notes.
