# Builds tests/build_android.tg as an android-arm64 library.
#   powershell -File tests\run_tests.ps1
param([string]$Daomai = 'daomai')
$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
$stage = Join-Path $root 'work\stage'
if (Test-Path $stage) { Remove-Item $stage -Recurse -Force }
New-Item -ItemType Directory -Force $stage | Out-Null
Copy-Item "$root\android" $stage -Recurse
Copy-Item "$PSScriptRoot\build_android.tg" "$stage\main.tg"
[IO.File]::WriteAllText("$stage\tigr.toml", "[package]`nname = `"androidcheck`"`nversion = `"0.1.0`"`n`n[[lib]]`nname = `"app`"`npath = `"main.tg`"`n")
& $Daomai build --manifest-path "$stage\tigr.toml" --lib --target=android-arm64 --release -o "$root\work\libcheck.so"
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
"ok   $root\work\libcheck.so"
