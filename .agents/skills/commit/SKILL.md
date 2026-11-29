---
name: commit
description: "Concise commit on the current branch with guardrails. Use when: commit, commit this, save changes, git commit, stage and commit."
---

# Commit

Commit what's changed, on the current non-main branch. No branch creation, no PRs, no push.

## Flow

1. `git status --short` and `git diff` (staged + unstaged). Know what's in.
2. `git branch --show-current`. On `main`/`master`: stop and tell me. Never commit there.
3. Group by logical change. More than one concern in the diff: make separate commits.
4. Commit with the eval `commit` namespace (below).
5. `git log -1 --stat` to confirm. Stop.

## Committing

Prefer the eval `commit` namespace: it captures only lines written in this session and leaves other agents' staged and unstaged work alone.

```js
d = await commit.draft()
await d.commit("fix: handle nil payload", ["optional why line"])
```

Fallback, only if the namespace is unavailable: `git add <explicit paths>` then `git commit`. Never `git add -A` or `git add .`.

## Message

```
<type>: <what, imperative, lowercase, <=60 chars>

<optional: one to three lines on WHY, only if the diff can't say it>
```

Types: `feat`, `fix`, `refactor`, `test`, `chore`, `docs`. Scope only if the repo already uses it.

- Subject alone is the default. Add a body only for a non-obvious decision, constraint, or trade-off.
- Never restate the diff. No file lists.
- Human voice: no AI/agent mentions, no Co-Authored-By, no emojis, no dashes as punctuation.
- Match the repo's existing style if `git log --oneline -10` disagrees with the above.

## Guardrails

Stop and tell me instead of committing when:

- The current branch is `main`/`master`. Ask me to switch; don't switch for me.
- Changed files look like secrets: `.env*`, `*.pem`, `*.key`, credentials, tokens in the diff.
- Large or generated files (build output, lockfiles you didn't change on purpose, binaries) are in the set.
- Debug leftovers in the diff: `console.log`, `print`, `dbg!`, `binding.pry`, `debugger`, stray `TODO`s you added.
- The project's check (manifest `test`/`check`/`lint` script) fails. Run only the cheap one; skip if none exists.
- Working tree has unrelated changes I didn't mention: leave them out, don't sweep them in.

Never, unless I say so explicitly:

- Create or switch branches.
- `git push`, open PRs, tag.
- `--amend`, rebase, reset, force anything.
- `--no-verify`. If a hook fails, fix the cause and make a new commit.

## Output

After committing, reply with one line: short hash + subject. Nothing else unless a guardrail tripped.
