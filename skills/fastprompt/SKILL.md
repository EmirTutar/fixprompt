---
name: fastprompt
description: Quickly clean up a rough prompt and run it immediately, without questions or confirmation. For simple tasks. Use when the user types /fastprompt followed by raw text.
argument-hint: <your raw prompt>
disable-model-invocation: true
---

# /fastprompt

The user's raw prompt:

<raw_prompt>
$ARGUMENTS
</raw_prompt>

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

Immediately carry out the improved prompt as if the user had typed it as their message,
following all normal rules of this session.

**Safety exception:** if the prompt is so ambiguous that running it could cause a destructive or
irreversible action with an unclear target (deleting, overwriting, force-pushing, sending
messages), do not run it. Say briefly what is unclear and suggest `/fixprompt` instead.
