param([string[]]$Names = @(
    'MultiplicityGeometry', 'MultiplicityResidues', 'MultiplicityRanges', 'MultiplicityReduction',
    'MultiplicityCones', 'MultiplicityConeData', 'MultiplicityRotationProof',
    'MultiplicitySeedCounts', 'MultiplicityEvenCheck', 'MultiplicityTwiceWitnesses',
    'MultiplicityEightWitnesses', 'MultiplicityWritten', 'MultiplicityFinal'
))
$ErrorActionPreference = 'Stop'
$lean = $env:A271775_LEAN_EXE
if (!$lean) { $lean = Join-Path $env:TEMP 'lts-a339991-lean-windows/lean-4.33.1-windows/bin/lean.exe' }
$mathlib = $env:A271775_PINNED_LEAN_PATH
if (!$mathlib) { $mathlib = Join-Path $env:TEMP 'LeftToSolveSecond/winlib' }
$bridge = $env:A271775_NATIVE_BRIDGE
if (!$bridge) { $bridge = Join-Path $PSScriptRoot '../dec03-a271775-prefix-final/native-bridge' }
$build = $env:A271775_CLASSIFICATION_BUILD
if (!$build) { $build = Join-Path $env:TEMP 'a271775-classification-lean' }
New-Item -ItemType Directory -Force $build | Out-Null
$previous = $env:LEAN_PATH
Push-Location $PSScriptRoot
try {
    $env:LEAN_PATH = @($build, $bridge, $mathlib) -join ';'
    if ($env:A271775_REBUILD_BRIDGE -eq '1' -or !(Test-Path (Join-Path $bridge 'Bridge.olean'))) {
        $paths = [ordered]@{
            LegendreThreeSquares = '../dec03-a271775-h2'
            Even = '../dec03-a271775-h2'
            OddTriangles = '../dec03-a271775-h2'
            Rotation = '../dec03-a271775-bridge-final'
            Bridge = '../dec03-a271775-bridge-final'
        }
        foreach ($name in $paths.Keys) {
            $root = Join-Path $PSScriptRoot $paths[$name]
            Write-Output "Lean $name"
            & $lean -j1 '-DElab.async=false' -s 262144 -M 11000 -R $root -o "$build/$name.olean" "$root/$name.lean"
            if ($LASTEXITCODE -ne 0) { throw "Lean returned $LASTEXITCODE for $name" }
        }
    }
    $odd = Join-Path $PSScriptRoot '../dec03-a271775-odd'
    $prerequisites = @()
    if ($Names -contains 'MultiplicityReduction' -or $Names -contains 'MultiplicitySeedCounts' -or
        $Names -contains 'MultiplicityWritten') {
        $prerequisites += 'Uniqueness'
    }
    if ($Names -contains 'MultiplicityCones' -or $Names -contains 'MultiplicityFinal') {
        $prerequisites += 'Geometry'
    }
    if ($Names -contains 'MultiplicityFinal' -or $Names -contains 'GeometryComplete') {
        if ($prerequisites -notcontains 'Geometry') { $prerequisites += 'Geometry' }
        $prerequisites += @('Masks', 'RotData', 'RotCross', 'RotMod3', 'RotMod7',
            'RotMod11', 'RotCones', 'SphereResult', 'GeometryTransfer', 'GeometryComplete')
    }
    foreach ($name in $prerequisites) {
        $source = Join-Path $odd "$name.lean"
        $target = Join-Path $build "$name.olean"
        if (!(Test-Path $target) -or (Get-Item $source).LastWriteTime -gt (Get-Item $target).LastWriteTime) {
            Write-Output "Lean $name"
            & $lean -j1 '-DElab.async=false' -s 262144 -M 11000 -R $odd -o $target $source
            if ($LASTEXITCODE -ne 0) { throw "Lean returned $LASTEXITCODE for $name" }
        }
    }
    foreach ($name in $Names) {
        if ($prerequisites -contains $name) { continue }
        Write-Output "Lean $name"
        & $lean -j1 '-DElab.async=false' -s 262144 -M 11000 -o "$build/$name.olean" "$name.lean"
        if ($LASTEXITCODE -ne 0) { throw "Lean returned $LASTEXITCODE for $name" }
    }
} finally {
    Pop-Location
    $env:LEAN_PATH = $previous
}
