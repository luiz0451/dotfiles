---
name: vault
description: Find, read and keep order in Luiz Gustavo's Obsidian vault, his second brain (demands, meetings, diary, study roadmaps, flashcards, references). Use for anything that reads or touches the vault - searching notes, "o que eu tenho sobre", briefings, checking demands or meetings - and before writing there. Holds the vault map and the rules that keep it small and readable. To save new content, also use the `note` skill.
---

# Vault

Second brain of Luiz Gustavo, shared by him and by agents. Humans read it on phone and laptop, so it stays short and plain. Agents must not add disorder: when in doubt, change less.

## Vault location

`<vault>` is `~/Documents/vault` (the Obsidian app on the MacBook). Check it exists before use; if not, ask.

The folder is synced to every device by Self-hosted LiveSync, so a write shows up everywhere within seconds, and so does a deletion. Use the system date (`date +%F`) whenever a date is needed.

## Map

| Path | What it is |
| --- | --- |
| `vida/demandas.md` | Every demand. The only task list. Sections `Agora`, `Depois`, `Feito`. |
| `meetings/` | One note per meeting: `YYYY-MM-DD-assunto.md`. |
| `vida/diario/` | One note per day: `YYYY-MM-DD.md`. Personal text. |
| `vida/` | A few small loose notes (`planos.md`, `quotes.md`). |
| `learning/<trilha>/` | Study roadmaps and notes. Each trail has its own `index.md`. |
| `flashcards/` | Spaced-repetition cards, one file per subject. |
| `references/` | Consultation material, one note per source. |
| `templates/` | `meeting.md`, `daily.md`, `roadmap.md`, `flashcard.md`. |

There is no central index. Navigate by folder and by search. Never create one.

## Rules

1. **Closed set.** Do not create top-level folders, note types, tags, or index files. If nothing fits, ask.
2. **Search before creating.** If a note on the subject exists, add to it. A new note only when there is no place for the content.
3. **Tasks live only in `vida/demandas.md`.** A meeting note records decisions and next steps as plain bullets. The checkbox goes to `demandas.md`, with a link to the meeting. The only other checkboxes are the steps of a roadmap.
4. **Short.** A new note fits one phone screen (about 40 lines). Bullets, no filler. Longer: split by subject or summarize.
5. **Names.** Lowercase, kebab-case, no accents. Dates are ISO, `YYYY-MM-DD`.
6. **Links.** `[[folder/note|Title]]`, only to notes that exist. Check before linking.
7. **Do not reformat existing notes.** Edit only what was asked. Keep their frontmatter and style. Never rewrite the user's own text, especially the diary.
8. **New notes have no frontmatter.** Date is in the filename, type is in the folder. Do not add tags.
9. **No destination?** Append to `## Capturas` at the end of today's diary note (create it from `templates/daily.md` if missing) and tell the user where it went.
10. **Sync safety.**
    - Never delete, rename or overwrite a whole note unless the user asked for that exact change. Prefer appending or a targeted edit.
    - If asked to delete, move to `<vault>/.trash/` instead of removing.
    - Do not touch `.obsidian/`.
    - Ask before any operation that changes more than a handful of files.

## Search

There is no search index on the Mac. Use the harness search tools (grep and glob), or `rg` and `find` in the shell. Scope to the folder that fits the question. Never search `.obsidian/`.

```bash
rg -l "exact phrase" ~/Documents/vault/meetings --type md
find ~/Documents/vault -name "*slug*" -not -path "*/.obsidian/*"
```

For a vague question, try several keywords and synonyms (Portuguese and English) before saying nothing was found.

Use snippets before reading whole notes. Read a note in full only when asked, or when the snippet cuts off what matters.

## Answering

Default: a short list of matching notes, one line each, then ask which to open. For "tudo sobre X" or "briefing", give: where it appears, key points, open demands, and sources (paths). Synthesize, do not paste note text.

Reply in the user's voice: direct, informal, no AI-speak.
