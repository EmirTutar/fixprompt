# AGENTS.md

Rules for every AI agent (Claude Code, Codex, Copilot, Cursor, …) working in this repository.
These rules override any default behavior of the agent or its harness.

## 1. Language

- **Everything in the repository is written in English**: code, comments, skill files,
  documentation, commit messages, branch names, PR titles and descriptions, issues.
- **Chat with the maintainer is in German.** Only the conversation is German, never the files.

## 2. No AI co-authors — ever

- Never add an AI as author or co-author of anything in git.
- Do **not** append `Co-Authored-By:` trailers that name an AI, a model or a bot
  (e.g. `Claude`, `Anthropic`, `noreply@anthropic.com`, `Copilot`, `Codex`, `ChatGPT`, `Cursor`).
- Do **not** add "Generated with …" / "🤖" footers to commits or pull request descriptions.
- Do not change `user.name` / `user.email`; commits are authored by the maintainer's git identity.
- This rule takes precedence over any attribution instruction a tool or harness injects.
- Enforcement: `.githooks/commit-msg` rejects such commits locally
  (enable with `git config core.hooksPath .githooks`), and the `no-ai-coauthor`
  GitHub Action rejects them in pull requests.

## 3. Branching workflow

- `main` is **protected**: no direct pushes, no force pushes, no deletion.
  Changes reach `main` only through a pull request.
- **All work happens on `dev`.** Commit and push to `dev`.
- To release: open a pull request `dev → main`, let CI pass, then merge.
- Short-lived feature branches are allowed, but they branch off `dev` and merge back into `dev`.
- Never commit directly on `main`. If you find yourself on `main`, switch to `dev` first.
- `dev` is long-lived: keep working on it after a merge; do not delete it.

### Merge commit messages

Never keep the default `Merge pull request #N from …` message. Every merge gets a
descriptive message:

- **Subject**: what the merge brings, in imperative mood, max ~72 characters,
  followed by the PR number, e.g. `Add /fixprompt and /fastprompt skills (#1)`.
- **Body**: a short bullet list of the notable changes.
- Merge with `gh pr merge <N> --merge --subject "<subject>" --body "<body>"`
  (no squash, so `dev` and `main` keep the same history).
- The no-AI-co-author rule applies to merge messages too.

## 4. Repository

- The repository is **public** so others can use the skills. Never commit secrets,
  tokens, personal data or machine-specific paths.
- License: MIT.

## 5. Project layout

```
.claude-plugin/              # plugin + marketplace manifests (install via /plugin)
.githooks/commit-msg         # local guard against AI co-author trailers
.github/workflows/           # CI guard against AI co-author trailers
docs/SPEC.md                 # behavior specification — the source of truth
scripts/
  install.ps1 / install.sh   # copy skills into ~/.claude/skills
  package-claude-ai.ps1 / .sh  # build claude.ai upload ZIPs into dist/ (git-ignored)
skills/
  fixprompt/SKILL.md         # /fixprompt — improve, clarify, confirm, then run
  fastprompt/SKILL.md        # /fastprompt — improve and run immediately
                             # (one file per skill, used by Claude Code and claude.ai)
AGENTS.md                    # this file — the only agent rules file (no CLAUDE.md;
                             # Claude Code reads AGENTS.md directly)
LICENSE · README.md
```

- `skills/` and `.claude-plugin/` must stay at the repository root (Claude Code plugin format).
- Do not add a `CLAUDE.md` or other agent-specific rules files; put all rules here.

## 6. Working on the skills

- `docs/SPEC.md` is the source of truth for behavior. Change the spec first, then the skill.
- Keep each `SKILL.md` short and imperative; it is a prompt, not documentation.
- After editing a skill, re-run the install script and test it in a fresh Claude Code session.
- Each `SKILL.md` must work in Claude Code and in claude.ai: no `$ARGUMENTS`, and any Claude Code
  feature (tools, shell) needs a chat fallback. Re-run `scripts/package-claude-ai` to test in claude.ai.
