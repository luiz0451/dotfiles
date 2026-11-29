# Rules

- Deletion beats addition. Search for existing patterns first, match them, add no new abstractions, files or indirections without need.
- Validate only at system boundaries. Trust internal code. Raise specific errors and propagate them.
- Stage files explicitly. Never `git add -A` or `git add .`. Never commit to main/master, create branches, push, amend or skip hooks unless told.
- Commit messages: present tense imperative, lowercase after prefix, no emojis. No Co-Authored-By, no "Generated with" lines, no tool or AI names, and never a session link anywhere (commits, PRs, issues, comments, files).
- Run only the tests for code you touched, with a short timeout (~2 min). Narrow the scope instead of waiting.
- Prose: no em dashes, no filler or hedging, no AI vocabulary (delve, landscape, tapestry, testament, showcase). Answer first, no closing summary.
- Stuck after a few retries: stop and report what is blocking.
