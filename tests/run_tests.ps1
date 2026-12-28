# Builds tests/build_android.tg as an android-arm64 and android-armv7 library.
#   powershell -File tests\run_tests.ps1
param([string]$Daomai = 'daomai')
$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
$stage = Join-Path $root 'work\stage'
if (Test-Path $stage) { Remove-Item $stage -Recurse -Force }
New-Item -ItemType Directory -Force $stage | Out-Null
Copy-Item "$root\android" $stage -Recurse
foreach ($test in 'build_android', 'build_package') {
    Copy-Item "$PSScriptRoot\$test.tg" "$stage\main.tg" -Force
    [IO.File]::WriteAllText("$stage\tigr.toml", "[package]`nname = `"androidcheck`"`nversion = `"0.1.0`"`n`n[[lib]]`nname = `"app`"`npath = `"main.tg`"`n")
    foreach ($target in 'android-arm64', 'android-armv7', 'android-x86_64') {
        & $Daomai build --manifest-path "$stage\tigr.toml" --lib --target=$target --release -o "$root\work\$test-$target.so"
        if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
        "ok   $test $target"
    }
}
