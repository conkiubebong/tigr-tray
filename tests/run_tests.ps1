# Build and run tigr_tray tests (Windows x64).
#   powershell -NoProfile -ExecutionPolicy Bypass -File tests\run_tests.ps1 [-Compiler daomai.exe] [-Out out]
param(
    [string]$Compiler = 'e:\github\Tigr\work\release\v0.2.4\payload\daomai.exe',
    [string]$Out = ''
)
$ErrorActionPreference = 'Stop'
$root = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
if ($Out -eq '') { $Out = Join-Path $root 'out' }
New-Item -ItemType Directory -Force $Out | Out-Null
Set-Location $root
& $Compiler build tests/test_tray.tg --release --path $root --path e:\github\tigr_win32 -o (Join-Path $Out 'test_tray.exe')
if ($LASTEXITCODE -ne 0) { Write-Host 'build failed: tests/test_tray.tg'; exit 1 }
& (Join-Path $Out 'test_tray.exe')
exit $LASTEXITCODE
