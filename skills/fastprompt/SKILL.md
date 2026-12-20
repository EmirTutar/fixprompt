---
name: fastprompt
description: Quickly clean up a rough prompt and run it immediately, without questions. Use ONLY when the user's message starts with /fastprompt or fastprompt.
argument-hint: <your raw prompt>
disable-model-invocation: true
---

# fastprompt

## The raw prompt

- **Claude Code:** the text the user typed after `/fastprompt` (the command arguments).
- **Chat (claude.ai):** use this skill only if the user's message **starts with** `fastprompt`
  (any case, optionally `/fastprompt` and/or followed by `:`). The raw prompt is everything after
  that keyword. If the word only appears later in the message, ignore this skill.

If the raw prompt is empty, ask the user for it and stop.

## Step 1 — Rewrite (silently, quickly)

Turn the raw prompt into a clean prompt:
- Preserve intent: add nothing the user did not ask for, drop nothing they did.
- Remove filler words, repetitions and dictation artifacts; when the user corrects themselves,
  keep only the latest version.
- Order it logically (goal first, then requirements and constraints). Keep it as short as the
  task allows — a one-liner stays a one-liner.
- Same language as the raw prompt.
- Do not ask questions. Make reasonable assumptions.

## Step 2 — Show

Print the improved prompt once, in a short block starting with `▶ Running:` so the user sees
what is being executed. No other commentary.

## Step 3 — Run

In the same reply, immediately carry out the improved prompt as if the user had typed it as
their message, following all normal rules of this session.

**Safety exception:** if the prompt is so ambiguous that running it could cause a destructive or
irreversible action with an unclear target (deleting, overwriting, force-pushing, sending
messages), do not run it. Say briefly what is unclear and suggest `fixprompt` instead.
