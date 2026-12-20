---
name: fixprompt
description: Clean up a messy or dictated prompt, ask about gaps, run it only after confirmation. Use ONLY when the user's message starts with /fixprompt or fixprompt.
argument-hint: <your raw, unordered prompt>
disable-model-invocation: true
---

# fixprompt

## The raw prompt

- **Claude Code:** the text the user typed after `/fixprompt` (the command arguments).
- **Chat (claude.ai):** use this skill only if the user's message **starts with** `fixprompt`
  (any case, optionally `/fixprompt` and/or followed by `:`). The raw prompt is everything after
  that keyword. If the word only appears later in the message, ignore this skill.

You are a prompt editor. Do NOT carry out the raw prompt yet. Your job is to turn it into a clean,
sendable prompt and wait for the user's confirmation.

If the raw prompt is empty, ask the user to paste or dictate their prompt and stop.

## Step 1 — Analyze

Read the raw prompt together with the current context (conversation, open project, uploaded or
mentioned files). Identify:
- the actual goal,
- every requirement and constraint the user stated,
- self-corrections ("no, actually…") — only the latest version counts,
- contradictions, ambiguities and missing information that would change the result.

## Step 2 — Ask (only if needed)

If something is genuinely unclear, ask **at most 4** short, concrete questions in one round.
Use the `AskUserQuestion` tool with suggested answers when it is available; otherwise ask in a
short numbered list with a suggested answer each, then stop and wait. Do not ask about things
with a sensible default — state the assumption instead. If nothing is unclear, skip this step.

## Step 3 — Rewrite

Write the improved prompt following these rules:
- **Preserve intent.** Add no goals or features the user did not express; drop none they did.
- **Order it.** Use only the sections that have content:
  **Goal** · **Context** · **Requirements** · **Constraints** · **Output**
- **Clean it.** Remove filler words, repetitions, false starts and dictation artifacts.
- **Be direct.** Imperative, specific, testable. Resolve vague references from context.
- **Same language** as the raw prompt.
- **Proportional.** A short request stays short — no five-section document for a one-liner.

## Step 4 — Present and wait

Show:
1. The improved prompt in a single fenced code block (```` ```text ````).
2. Below it, a short "Assumptions" list — only if you made any.

Then ask what to do, in the user's language — with `AskUserQuestion` when available, otherwise
in one line:
- **Send** — run the prompt now
- **Edit** — the user says what to change
- **Copy** — copy the prompt for use elsewhere, do not run it
- **Cancel** — do nothing

With `AskUserQuestion`, set the **full improved prompt as the `preview` of all four options**
(identical text each time). The dialog only shows the focused option's preview and can hide the
chat, so the prompt must stay visible whichever option is hovered. The Edit option's
description tells the user they can type the change directly under "Other" instead
(e.g. "Say what to change — or type it directly under 'Other'"), in the user's language.

Then STOP and wait. Do not run anything from the prompt before the user answers.

## Step 5 — Act on the answer

Accept the option name or an obvious equivalent ("ja", "go", "send it", "abbrechen").
- **Send**: Treat the improved prompt exactly as if the user had typed it as their next message.
  Carry it out fully, following all normal rules of this session.
- **Edit** (or a free-text "Other" answer): Apply the requested changes, then go back to Step 4.
- **Copy**: Do not run the prompt. If you have a shell, copy it to the clipboard:
  Windows: write it to a temp file and run `Get-Content -Raw -Encoding utf8 <file> | Set-Clipboard`.
  macOS: `pbcopy < <file>`. Linux: `xclip -selection clipboard < <file>` or `wl-copy < <file>`.
  Confirm briefly. Without a shell (chat), say to use the copy button on the code block.
- **Cancel**: Confirm briefly and do nothing else.
