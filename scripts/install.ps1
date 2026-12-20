# Install /fixprompt and /fastprompt into ~/.claude/skills
$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $PSScriptRoot
$src = Join-Path $root "skills"
$base = if ($env:CLAUDE_CONFIG_DIR) { $env:CLAUDE_CONFIG_DIR } else { Join-Path $HOME ".claude" }
$dest = Join-Path $base "skills"
New-Item -ItemType Directory -Force -Path $dest | Out-Null
foreach ($skill in @("fixprompt", "fastprompt")) {
    $target = Join-Path $dest $skill
    if (Test-Path $target) { Remove-Item -Recurse -Force $target }
    Copy-Item -Recurse (Join-Path $src $skill) $target
    Write-Host "Installed /$skill -> $target"
}
Write-Host "Done. Start a new Claude Code session to use /fixprompt and /fastprompt."
