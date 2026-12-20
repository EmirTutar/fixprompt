# Build one ZIP per skill in dist/ for upload in claude.ai (Settings -> Capabilities -> Skills).
# Source is skills/<name>/; Claude-Code-only frontmatter keys are removed from SKILL.md.
$ErrorActionPreference = "Stop"
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem
$root = Split-Path -Parent $PSScriptRoot
$src = Join-Path $root "skills"
$dist = Join-Path $root "dist"
$ccOnly = '^(argument-hint|disable-model-invocation):'
$utf8 = New-Object System.Text.UTF8Encoding($false)
New-Item -ItemType Directory -Force -Path $dist | Out-Null
foreach ($skill in @("fixprompt", "fastprompt")) {
    $zipPath = Join-Path $dist "$skill-claude-ai.zip"
    if (Test-Path $zipPath) { Remove-Item -Force $zipPath }
    $skillDir = Join-Path $src $skill
    $zip = [System.IO.Compression.ZipFile]::Open($zipPath, "Create")
    try {
        Get-ChildItem -Recurse -File $skillDir | ForEach-Object {
            # Forward slashes in entry names so the ZIP is portable
            $rel = $_.FullName.Substring($skillDir.Length + 1) -replace "\\", "/"
            $entryName = "$skill/$rel"
            if ($rel -eq "SKILL.md") {
                $lines = [System.IO.File]::ReadAllLines($_.FullName, $utf8)
                $text = (($lines | Where-Object { $_ -notmatch $ccOnly }) -join "`n") + "`n"
                $writer = New-Object System.IO.StreamWriter($zip.CreateEntry($entryName).Open(), $utf8)
                try { $writer.Write($text) } finally { $writer.Dispose() }
            } else {
                [System.IO.Compression.ZipFileExtensions]::CreateEntryFromFile($zip, $_.FullName, $entryName) | Out-Null
            }
        }
    } finally {
        $zip.Dispose()
    }
    Write-Host "Built $zipPath"
}
Write-Host "Done. Upload the ZIPs in claude.ai under Settings -> Capabilities -> Skills."
