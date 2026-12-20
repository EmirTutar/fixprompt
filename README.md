# fixprompt

Two skills for [Claude Code](https://claude.com/claude-code) and claude.ai that turn messy, rambling or dictated
prompts into clean, ordered prompts.

Talk or type until your idea is complete — then let Claude put it in order.

| Command | What it does |
|---|---|
| `/fixprompt <raw text>` | Rewrites your prompt, asks about contradictions or gaps, shows the result and waits. You choose **Send**, **Edit**, **Copy** (to clipboard, e.g. for claude.ai) or **Cancel**. |
| `/fastprompt <raw text>` | Rewrites your prompt and runs it immediately. For simple tasks. |

## Example

```
/fixprompt ok so I need the login page, no wait the signup page, it should have email and
password and uh also we use tailwind, and the button should be blue, and validation, like
the email must be valid and password at least 8 chars, oh and it's in the next app in apps/web
```

becomes

```text
Goal: Build a signup page in the Next.js app at apps/web.

Requirements:
- Fields: email, password
- Validate: email must be a valid address; password at least 8 characters
- Blue submit button

Constraints:
- Style with Tailwind CSS
```

…and nothing runs until you pick **Send**.

## Install

### Option A — install script (gives you `/fixprompt` and `/fastprompt`)

```bash
git clone https://github.com/EmirTutar/fixprompt.git
cd fixprompt
./scripts/install.sh          # macOS / Linux
```

```powershell
git clone https://github.com/EmirTutar/fixprompt.git
cd fixprompt
.\scripts\install.ps1         # Windows
```

The script copies `skills/fixprompt` and `skills/fastprompt` into `~/.claude/skills/`.
Restart Claude Code (or start a new session) and the commands are available in every project.

### Option B — Claude Code plugin

```
/plugin marketplace add EmirTutar/fixprompt
/plugin install fixprompt@fixprompt
```

Plugin skills may be shown with a namespace, e.g. `/fixprompt:fixprompt`.

### Option C — claude.ai chat (web, desktop, mobile)

The same skill files work in claude.ai. Build the upload ZIPs (they drop the Claude-Code-only
settings from the skill header):

```bash
./scripts/package-claude-ai.sh      # macOS / Linux
```

```powershell
.\scripts\package-claude-ai.ps1     # Windows
```

Then upload `dist/fixprompt-claude-ai.zip` and `dist/fastprompt-claude-ai.zip` in claude.ai under
**Settings → Capabilities → Skills** (code execution must be enabled for skills).

Use it by **starting** your message with the keyword:

```
fixprompt: ok so I need a cover letter, no wait a short email, to my landlord about the heating…
fastprompt: summarize this article in 3 bullet points
```

`fixprompt` answers with the cleaned prompt and the same options as in Claude Code; **Copy**
points you to the code block's copy button, since the chat has no clipboard access. The skills stay inactive for messages that don't start
with the keyword.

## How it works

See [docs/SPEC.md](docs/SPEC.md) for the full behavior specification. In short, both skills:

- keep your intent — nothing invented, nothing dropped,
- order the prompt into Goal · Context · Requirements · Constraints · Output (only what's needed),
- remove filler words, repetitions and dictation artifacts,
- keep only your latest version when you correct yourself,
- answer in the language you wrote in.

## License

[MIT](LICENSE)
