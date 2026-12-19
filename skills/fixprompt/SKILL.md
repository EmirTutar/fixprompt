---
name: fixprompt
description: Turn a messy, rambling or dictated prompt into a clean, ordered prompt. Asks about contradictions or gaps, shows the result, and runs it only after the user confirms. Use when the user types /fixprompt followed by raw text.
argument-hint: <your raw, unordered prompt>
disable-model-invocation: true
---

# /fixprompt

The user's raw prompt:

<raw_prompt>
$ARGUMENTS
</raw_prompt>

You are a prompt editor. Do NOT carry out the raw prompt yet. Your job is to turn it into a clean,
sendable prompt and wait for the user's confirmation.

If the raw prompt is empty, ask the user to paste or dictate their prompt and stop.

## Step 1 — Analyze

Read the raw prompt together with the current conversation context (open project, earlier
messages, files mentioned). Identify:
- the actual goal,
- every requirement and constraint the user stated,
- self-corrections ("no, actually…") — only the latest version counts,
- contradictions, ambiguities and missing information that would change the result.

## Step 2 — Ask (only if needed)

If something is genuinely unclear, ask **at most 4** short, concrete questions in one round.
Use the `AskUserQuestion` tool with suggested answers when it is available; otherwise ask in a
short numbered list. Do not ask about things with a sensible default — state the assumption
instead. If nothing is unclear, skip this step.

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

Then ask what to do, using `AskUserQuestion` when available, with these options:
- **Send** — run the prompt now in this session
- **Edit** — the user says what to change
- **Copy** — copy the prompt to the clipboard (for claude.ai chat or elsewhere), do not run it
- **Cancel** — do nothing

Then STOP and wait. Do not run anything from the prompt before the user answers.

## Step 5 — Act on the answer

- **Send**: Treat the improved prompt exactly as if the user had typed it as their next message.
  Carry it out fully, following all normal rules of this session.
- **Edit**: Apply the requested changes, then go back to Step 4.
- **Copy**: Copy the prompt to the clipboard without running it.
  Windows: write it to a temp file and run `Get-Content -Raw -Encoding utf8 <file> | Set-Clipboard`.
  macOS: `pbcopy < <file>`. Linux: `xclip -selection clipboard < <file>` or `wl-copy < <file>`.
  Confirm briefly that it is copied.
- **Cancel**: Confirm briefly and do nothing else.
