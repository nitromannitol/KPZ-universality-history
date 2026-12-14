[CmdletBinding()]
param([switch] $Cache, [switch] $Replay)

$ErrorActionPreference = "Stop"
$oldPath = $env:Path
$oldCache = $env:MATHLIB_CACHE_DIR
$oldThreads = $env:LEAN_NUM_THREADS
Push-Location -LiteralPath $PSScriptRoot
try {
    $localBin = Join-Path $PSScriptRoot ".tools/lean-4.36.0-windows/bin"
    if (Test-Path -LiteralPath (Join-Path $localBin "lake.exe")) {
        $env:Path = $localBin + [IO.Path]::PathSeparator + $oldPath
        if (-not $oldCache) { $env:MATHLIB_CACHE_DIR = Join-Path $PSScriptRoot ".cache" }
    }
    if (-not $oldThreads) { $env:LEAN_NUM_THREADS = "6" }
    $files = Get-ChildItem -LiteralPath "LPP" -Recurse -File -Filter "*.lean"
    $expected = $files | ForEach-Object {
        $_.FullName.Substring($PSScriptRoot.Length + 1).Replace('\', '.').Replace('/', '.') -replace '\.lean$', ''
    }
    $imports = Get-Content -LiteralPath "LPP.lean" -Encoding UTF8 | ForEach-Object {
        if ($_ -match '^public import (LPP\.\S+)') { $Matches[1] }
    }
    $missed = Compare-Object $expected $imports
    if ($missed) {
        $missed | Format-Table
        throw "Update LPP.lean to include all and only the LPP source modules."
    }
    if ($Cache) {
        $deps = $files | Select-String -Pattern '^(?:public )?import (Mathlib\.[A-Za-z0-9_\.]+)' |
            ForEach-Object { $_.Matches[0].Groups[1].Value } | Sort-Object -Unique
        & lake exe cache get @deps
        if ($LASTEXITCODE -ne 0) { throw "Mathlib cache retrieval failed." }
    }
    & lake build
    if ($LASTEXITCODE -ne 0) { throw "LPP build failed." }
    & lake env lean Audit.lean
    if ($LASTEXITCODE -ne 0) { throw "LPP axiom audit failed." }
    if ($Replay) {
        & lake env lean --run Replay.lean
        if ($LASTEXITCODE -ne 0) { throw "LPP kernel replay failed." }
    }
}
finally {
    $env:Path = $oldPath
    $env:MATHLIB_CACHE_DIR = $oldCache
    $env:LEAN_NUM_THREADS = $oldThreads
    Pop-Location
}
