# SPEC — fixprompt

## Problem

When people type or dictate quickly, their prompts come out unordered: the goal appears in the
middle, constraints are scattered, thoughts repeat or contradict each other, and filler words
(from speech-to-text) add noise. The user wants to **finish their thought first**, then have it
turned into a clean, ordered, sendable prompt — and decide whether it gets sent.

## Solution

Two skills, usable in Claude Code (as slash commands) and in claude.ai chat (keyword-triggered):

| Command        | Use case                      | Asks questions? | Waits for confirmation? |
|----------------|-------------------------------|-----------------|-------------------------|
| `/fixprompt`   | Complex or messy ideas        | Yes, if needed  | Yes — always            |
| `/fastprompt`  | Simple, quick tasks           | No              | No — runs immediately   |

Usage: `/fixprompt <raw text>` or `/fastprompt <raw text>` in Claude Code; in claude.ai, start the
message with `fixprompt` or `fastprompt` (see "claude.ai"). The raw text can be any length and any
language, typed or dictated.

## Shared rewriting rules

Both skills turn the raw input into an improved prompt by:

1. **Preserving intent.** Never add goals, features or requirements the user did not express.
   Never drop a requirement the user did express.
2. **Ordering.** Structure the prompt as needed (omit empty sections):
   - **Goal** — one or two sentences: what should be achieved.
   - **Context** — relevant background, files, environment.
   - **Requirements** — concrete, testable bullet points.
   - **Constraints** — what must not happen, limits, preferences.
   - **Output** — what the result should look like / when it is done.
3. **Cleaning.** Remove filler words, repetitions, false starts and dictation artifacts.
   Merge duplicate statements. When the user corrects themselves ("no, actually…"),
   keep only the latest version.
4. **Clarity.** Use direct, imperative language. Resolve vague references ("that thing",
   "like before") from the conversation context when possible.
5. **Language.** The improved prompt is written in the same language as the raw input.
   Chat messages to the user also follow the user's language.
6. **Proportionality.** A short request stays short. Do not inflate a one-liner into a
   five-section document.

## `/fixprompt` — flow

1. **Analyze** the raw input and the current conversation context.
2. **Detect issues** — contradictions, ambiguities, missing information that changes the result
   (e.g. which file, which framework, which of two conflicting options).
3. **Ask** — if there are issues, ask at most 4 short, concrete questions in one round
   (use the `AskUserQuestion` tool with suggested answers when available).
   Skip this step when nothing is unclear. Do not ask about things with a sensible default;
   state the assumption instead.
4. **Present** the improved prompt in a fenced code block, followed by a short list of
   assumptions made (if any).
5. **Wait for confirmation.** Offer exactly these options:
   - **Send** — execute the improved prompt in this session.
   - **Edit** — the user describes changes; go back to step 4.
   - **Copy** — copy the prompt to the clipboard (for use in claude.ai chat or elsewhere)
     and do not execute it.
   - **Cancel** — do nothing.

   When the options are shown with `AskUserQuestion`, attach the **full improved prompt as the
   `preview` of every option**. The dialog shows only the preview of the focused option and may
   hide the chat above it, so the prompt must stay readable (and scrollable) whichever option
   the pointer is on. The free-text "Other" answer counts as an edit request, and the **Edit**
   option's description says so (type the change under "Other" to skip the follow-up question).
6. **Execute only on explicit confirmation.** On "Send", treat the improved prompt exactly as if
   the user had typed it as their next message, and carry it out fully.
   Nothing from the raw input is executed before confirmation.

## `/fastprompt` — flow

1. Rewrite the raw input using the shared rules. Do not ask questions; make reasonable
   assumptions.
2. Show the improved prompt in one short block (so the user can see what is being executed).
3. Immediately execute it as if the user had typed it.

If the input is so ambiguous that executing it could cause damage (destructive or irreversible
actions with unclear target), `/fastprompt` stops and recommends `/fixprompt` instead.

## Distribution

- Repository is public on GitHub, MIT-licensed.
- Install options:
  1. Script: `scripts/install.ps1` (Windows) / `scripts/install.sh` (macOS, Linux) copies `skills/*` into
     `~/.claude/skills/`, making `/fixprompt` and `/fastprompt` available in every project.
  2. Plugin: `/plugin marketplace add <owner>/fixprompt` then `/plugin install fixprompt`.
  3. claude.ai: upload the ZIPs built by the packaging script (see "claude.ai").

## claude.ai

There is **one `SKILL.md` per skill** (in `skills/`), used for both Claude Code and claude.ai.
claude.ai (web, desktop and mobile chat) supports uploaded skills but none of the Claude Code
command features: no custom slash commands, no `$ARGUMENTS`, no `AskUserQuestion`, no shell or
clipboard. Claude decides on its own when to load a skill, based on its description. So:

- **Raw prompt.** The skill body does not use `$ARGUMENTS`. In Claude Code the command arguments
  are appended automatically; in claude.ai the raw prompt is the message text after the keyword.
- **Trigger in claude.ai.** A skill runs only when the user's message **starts with** its keyword:
  `fixprompt` or `fastprompt` (case-insensitive, optionally with a leading `/` and/or a trailing
  `:`). It never runs for messages that merely mention the word or for ordinary prompts.
  The description says this and stays under 200 characters.
- **Fallbacks.** Without `AskUserQuestion`, questions and options are a short numbered list /
  one line of options. Without a shell, **Copy** points to the copy button of the code block
  instead of writing to the clipboard. Answers like "ja", "go", "send it" count as **Send**.
- **Packaging.** `scripts/package-claude-ai.ps1` / `scripts/package-claude-ai.sh` build one ZIP per skill in
  `dist/` (not committed), each containing `<skill>/SKILL.md`. They remove the Claude-Code-only
  frontmatter keys (`argument-hint`, `disable-model-invocation`) so claude.ai sees only `name`
  and `description`. Upload in claude.ai under Settings → Capabilities → Skills.

## Non-goals

- No automatic interception of every message (no hooks that rewrite all input).
- No external API calls or services; everything runs inside the current Claude session.
- No persistent storage of prompts.

## Acceptance criteria

- `/fixprompt <messy text>` never executes anything before the user picks "Send".
- `/fixprompt` asks questions only when something is genuinely unclear, at most 4 per round.
- `/fastprompt <text>` shows the improved prompt and executes it without any question.
- The improved prompt contains every requirement from the raw input and nothing invented.
- Both commands work after running the install script, in any project.
- In claude.ai, `fixprompt <messy text>` behaves like `/fixprompt` (nothing runs before "Send"),
  and neither skill activates for messages that do not start with its keyword.
