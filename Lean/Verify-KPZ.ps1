[CmdletBinding()]
param([string] $KPZ = (Join-Path $PSScriptRoot "../../tmp/cjanjigi-KPZ"))

$ErrorActionPreference = "Stop"
$oldPath = $env:Path
$oldLean = $env:LEAN_PATH
$oldThreads = $env:LEAN_NUM_THREADS
$src = (Resolve-Path -LiteralPath $KPZ).Path
$rev = "83ea99685e3882836ca01efc9af37edb7784da4f"
$names = @("IntervalCompactContainment", "CompactHolderTightness",
    "CompactBoxPathGluing", "CountableBoxJointTightness")
Push-Location -LiteralPath $PSScriptRoot
try {
    $bin = Join-Path $PSScriptRoot ".tools/lean-4.36.0-windows/bin"
    if (Test-Path -LiteralPath (Join-Path $bin "lake.exe")) {
        $env:Path = $bin + [IO.Path]::PathSeparator + $oldPath
    }
    if (-not $oldThreads) { $env:LEAN_NUM_THREADS = "4" }
    $head = & git -C $src rev-parse HEAD
    if ($LASTEXITCODE -ne 0 -or $head -ne $rev) { throw "Expected cjanjigi/KPZ at $rev" }
    foreach ($name in $names) {
        & git -C $src diff --quiet HEAD -- "PathLaws/Convergence/$name.lean"
        if ($LASTEXITCODE -ne 0) { throw "Source differs from the pin in $name" }
    }

    & lake build LPP.TightWindow.Uniform LPP.TightWindow.Compact Mathlib.Topology.ContinuousMap.Bounded.ArzelaAscoli
    if ($LASTEXITCODE -ne 0) { throw "Could not build the local prerequisites" }
    $out = Join-Path $PSScriptRoot ".tools/KPZ-$rev"
    New-Item -ItemType Directory -Force -Path "$out/PathLaws/Convergence" | Out-Null
    $lakePath = & lake env | Where-Object { $_ -match '^LEAN_PATH=' }
    if ($LASTEXITCODE -ne 0 -or -not $lakePath) { throw "No Lean search path" }
    $env:LEAN_PATH = $out + [IO.Path]::PathSeparator + $lakePath.Substring(10)
    foreach ($name in $names) {
        $rel = "PathLaws/Convergence/$name"
        & lean -R $src -o "$out/$rel.olean" "$src/$rel.lean"
        if ($LASTEXITCODE -ne 0) { throw "PathLaws build failed for $name" }
    }
    $result = & lean KPZCheck.lean
    $status = $LASTEXITCODE
    $result | Write-Output
    if ($status -ne 0) { throw "KPZ bridge failed" }
    $reports = @($result | Where-Object { $_ -match " depends on axioms:" })
    if ($reports.Count -ne 14) { throw "Missing axiom reports" }
    foreach ($line in $reports) {
        if ($line -notmatch 'depends on axioms: \[propext, Classical\.choice, Quot\.sound\]$') {
            throw "Unexpected axiom report for $line"
        }
    }
}
finally {
    $env:Path = $oldPath
    $env:LEAN_PATH = $oldLean
    $env:LEAN_NUM_THREADS = $oldThreads
    Pop-Location
}
