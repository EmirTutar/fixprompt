# fixprompt

Two [Claude Code](https://claude.com/claude-code) skills that turn messy, rambling or dictated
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
./install.sh          # macOS / Linux
```

```powershell
git clone https://github.com/EmirTutar/fixprompt.git
cd fixprompt
.\install.ps1         # Windows
```

The script copies `skills/fixprompt` and `skills/fastprompt` into `~/.claude/skills/`.
Restart Claude Code (or start a new session) and the commands are available in every project.

### Option B — Claude Code plugin

```
/plugin marketplace add EmirTutar/fixprompt
/plugin install fixprompt@fixprompt
```

Plugin skills may be shown with a namespace, e.g. `/fixprompt:fixprompt`.

## How it works

See [SPEC.md](SPEC.md) for the full behavior specification. In short, both skills:

- keep your intent — nothing invented, nothing dropped,
- order the prompt into Goal · Context · Requirements · Constraints · Output (only what's needed),
- remove filler words, repetitions and dictation artifacts,
- keep only your latest version when you correct yourself,
- answer in the language you wrote in.

## Contributing

See [AGENTS.md](AGENTS.md). Work happens on `dev`; `main` is protected and only updated via
pull requests. Commits must not list an AI as co-author — enable the local guard with:

```bash
git config core.hooksPath .githooks
```

## License

[MIT](LICENSE)
