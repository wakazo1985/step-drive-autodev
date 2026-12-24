# Jukebox 5b weights for EDGE music-feature extraction; noncommercial research only.
# Downloads original upstream files, not from Git LFS. No music generation.
param([string]$Destination = (Join-Path $HOME ".cache/jukemirlib"))
$ErrorActionPreference = "Stop"
$manifest = Get-Content -Raw (Join-Path $PSScriptRoot "MANIFEST.json") | ConvertFrom-Json
New-Item -ItemType Directory -Force -Path $Destination | Out-Null
foreach ($f in $manifest.files) {
    $path = Join-Path $Destination $f.name
    if (Test-Path -LiteralPath $path) {
        if ((Get-Item -LiteralPath $path).Length -eq $f.bytes -and (Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash.ToLowerInvariant() -eq $f.sha256) { Write-Output ("Verified existing: " + $f.name); continue }
        throw "Existing file mismatch: $path; move it before retrying."
    }
    $tmp = "$path.part"
    & curl.exe --fail --location --retry 3 --continue-at - --output $tmp ($manifest.source + $f.name)
    if ($LASTEXITCODE -ne 0) { throw "Download incomplete; rerun this script to resume: $tmp" }
    if ((Get-Item -LiteralPath $tmp).Length -ne $f.bytes -or (Get-FileHash -LiteralPath $tmp -Algorithm SHA256).Hash.ToLowerInvariant() -ne $f.sha256) { throw "Integrity mismatch: $tmp" }
    Move-Item -LiteralPath $tmp -Destination $path
    Write-Output ("Verified: " + $f.name)
}
